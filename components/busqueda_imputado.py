import mysql.connector
from data.db_conection import conectar, registrar_movimiento
from components.auditoria import ver_auditoria, mostrar_auditoria


def buscar_por_campo(campo, valor, id_usuario, nivel_acceso):
    conexion = conectar()
    cursor = conexion.cursor(dictionary=True)

    if campo == "peligrosidad" and valor.lower() == "alta" and nivel_acceso != "administrador":
        registrar_movimiento(
            id_usuario=id_usuario,
            tipo_accion="bloqueo",
            descripcion="Intento de acceso no autorizado a imputado de peligrosidad ALTA",
            tabla="imputado",
            resultado="denegado"
        )
        print("\nNo tenés permisos para acceder a personas con peligrosidad ALTA.")
        return []

    sql = f"SELECT * FROM imputado WHERE {campo} LIKE %s"
    cursor.execute(sql, (f"%{valor}%",))
    resultados = cursor.fetchall()


    registrar_movimiento(
        id_usuario=id_usuario,
        tipo_accion="busqueda",
        descripcion=f"Búsqueda de imputado por {campo}={valor}",
        tabla="imputado",
        resultado="exitoso"
    )

    cursor.close()
    conexion.close()
    return resultados

def mostrar_resultados(resultados, conexion, nivel_acceso):
    if not resultados:
        print("No se encontraron resultados.")
        return

    print("\nResultados encontrados:\n")
    
    for r in resultados:
        print(f"ID: {r['id_imputado']}")
        print(f"Nombre: {r['nombre']} {r['apellido']}")
        print(f"CI: {r['ci']}")
        print(f"Alias: {r['alias'] or '-'}")
        print(f"Peligrosidad: {r['peligrosidad']}")
        print(f"Fecha de registro: {r['fecha_registro']}")
        print("-" * 40)
    while True:
        try:
            seleccion = int(input("Ingrese el ID del imputado para ver toda su información: "))
            break
        except ValueError:
            print("Debe ingresar un número válido.")

    cursor = conexion.cursor(dictionary=True)
    cursor.execute("SELECT peligrosidad FROM imputado WHERE id_imputado = %s", (seleccion,))
    imputado = cursor.fetchone()
    cursor.close()

    if not imputado:
        print("El imputado seleccionado no existe.")
        return

    if imputado['peligrosidad'] == "alta" and nivel_acceso != "administrador":
        print("\nACCESO DENEGADO")
        print("Este imputado tiene peligrosidad ALTA.")
        print("Solo administradores pueden acceder a su información completa.\n")
        return

    mostrar_informacion_completa(seleccion, conexion)

def mostrar_informacion_completa(id_imputado, conexion):
    cursor = conexion.cursor(dictionary=True)

    cursor.execute("""
        SELECT *
        FROM imputado
        WHERE id_imputado = %s
    """, (id_imputado,))
    imputado = cursor.fetchone()

    if not imputado:
        print("No se encontró el imputado.")
        return

    print("\n===== INFORMACIÓN COMPLETA DEL IMPUTADO =====\n")
    print(f"ID: {imputado['id_imputado']}")
    print(f"Nombre: {imputado['nombre']} {imputado['apellido']}")
    print(f"CI: {imputado['ci']}")
    print(f"Alias: {imputado['alias'] or 'N/A'}")
    print(f"Fecha de nacimiento: {imputado['fecha_nacimiento']}")
    print(f"Sexo: {imputado['sexo']}")
    print(f"Descripción física: {imputado['descripcion_fisica'] or 'No registrada'}")
    print(f"Antecedentes generales: {imputado['antecedentes'] or 'No registrados'}")
    print(f"Peligrosidad: {imputado['peligrosidad']}")
    print(f"Fecha de registro: {imputado['fecha_registro']}")

    print("\n===== ANTECEDENTES =====")
    cursor.execute("""
        SELECT *
        FROM antecedente
        WHERE id_imputado = %s
    """, (id_imputado,))
    antecedentes = cursor.fetchall()

    if not antecedentes:
        print("No tiene antecedentes registrados.")
    else:
        for a in antecedentes:
            print("\n--- Antecedente ---")
            print(f"Delito: {a['tipo_delito']}")
            print(f"Descripción: {a['descripcion']}")
            print(f"Fecha del delito: {a['fecha_delito']}")
            print(f"Lugar: {a['lugar']}")
            print(f"Sentencia: {a['sentencia']}")
            print(f"Estado de causa: {a['estado_causa']}")

    print("\n===== RECLUSIONES =====")
    cursor.execute("""
        SELECT r.*, p.nombre AS prision, p.ciudad
        FROM reclusion r
        JOIN prision p ON r.id_prision = p.id_prision
        WHERE r.id_imputado = %s
    """, (id_imputado,))
    
    reclusiones = cursor.fetchall()

    if not reclusiones:
        print("No tiene registros de reclusión.")
    else:
        for r in reclusiones:
            print("\n--- Reclusión ---")
            print(f"Prisión: {r['prision']} ({r['ciudad']})")
            print(f"Fecha ingreso: {r['fecha_ingreso']}")
            print(f"Fecha salida: {r['fecha_salida'] or 'Aún internado'}")
            print(f"Motivo: {r['motivo']}")
            print(f"Sentencia: {r['sentencia']}")
            print(f"Estado: {r['estado']}")
            print(f"Observaciones: {r['observaciones'] or 'N/A'}")

    print("\n===== FIN =====\n")


def menu_busqueda(usuario):
    conexion= conectar()
    while True:
        print("\n===== MENÚ DE BÚSQUEDA DE IMPUTADOS =====")
        print("1. Buscar por nombre")
        print("2. Buscar por apellido")
        print("3. Buscar por cédula")
        print("4. Buscar por peligrosidad")
        print("5. Buscar por fecha de registro")
        print("6. Ver Auditoria")
        print("0. Volver al menú principal")

        try:
            opcion = input("\nSeleccione una opción: ")
            match opcion:
                case "1":
                    campo = "nombre"
                    valor = input("Ingrese el nombre: ")
                    resultados = buscar_por_campo(campo, valor, usuario['id_usuario'], usuario['nivel_acceso'])
                    mostrar_resultados(resultados, conexion, usuario['nivel_acceso'])
                case "2":
                    campo = "apellido"
                    valor = input("Ingrese el apellido: ")
                    resultados = buscar_por_campo(campo, valor, usuario['id_usuario'], usuario['nivel_acceso'])
                    mostrar_resultados(resultados, conexion, usuario['nivel_acceso'])
                case "3":
                    campo = "ci"
                    valor = input("Ingrese la cédula: ")
                    resultados = buscar_por_campo(campo, valor, usuario['id_usuario'], usuario['nivel_acceso'])
                    mostrar_resultados(resultados, conexion, usuario['nivel_acceso'])
                case "4":
                    campo = "peligrosidad"
                    valor = input("Ingrese la peligrosidad (baja, media, alta): ")
                    resultados = buscar_por_campo(campo, valor, usuario['id_usuario'], usuario['nivel_acceso'])
                    mostrar_resultados(resultados, conexion, usuario['nivel_acceso'])
                case "5":
                    campo = "fecha_registro"
                    valor = input("Ingrese la fecha (YYYY-MM-DD): ")
                    resultados = buscar_por_campo(campo, valor, usuario['id_usuario'], usuario['nivel_acceso'])
                    mostrar_resultados(resultados, conexion, usuario['nivel_acceso'])
                case "0":
                    print("Volviendo...")
                    break
                case "6":
                    if usuario['nivel_acceso'] == 'administrador':
                        registros = ver_auditoria()
                        mostrar_auditoria(registros)
                    else:
                        print("No tienes permisos suficientes para acceder a esta función")
                case _:
                    print("Por favor, ingrese una opción válida")
        except ValueError:
            print("Para avanzar, ingrese un valor entre 0 y 6\n")
        