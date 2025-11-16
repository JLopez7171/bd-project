from data.db_conection import conectar

def ver_auditoria():
    conexion = conectar()
    cursor = conexion.cursor(dictionary=True)

    sql = """
    SELECT m.id_movimiento, m.tipo_accion, m.descripcion, m.fecha_hora,
           m.ip_origen, m.dispositivo, m.resultado,
           m.tabla_referencia, m.referencia_id,
           u.nombre, u.apellido
    FROM movimiento_usuario m
    LEFT JOIN usuario u ON m.id_usuario = u.id_usuario
    ORDER BY m.fecha_hora DESC
    LIMIT 100;
    """

    cursor.execute(sql)
    registros = cursor.fetchall()

    cursor.close()
    conexion.close()
    return registros


def mostrar_auditoria(registros):
    print("\n===== REGISTRO DE AUDITORÍA (últimos 100 eventos) =====\n")

    if not registros:
        print("No hay movimientos registrados.")
        return

    for r in registros:
        print(f"ID Movimiento: {r['id_movimiento']}")
        print(f"Usuario: {r['nombre']} {r['apellido']}")
        print(f"Acción: {r['tipo_accion']}")
        print(f"Descripción: {r['descripcion']}")
        print(f"Fecha/Hora: {r['fecha_hora']}")
        print(f"IP: {r['ip_origen']} | Dispositivo: {r['dispositivo']}")
        print(f"Resultado: {r['resultado']}")
        print(f"Referencia: {r['tabla_referencia']} (ID {r['referencia_id']})")
        print("-" * 50)
