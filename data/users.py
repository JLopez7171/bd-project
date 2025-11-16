import bcrypt
import mysql.connector
from db_conection import conectar

def hash_password(password: str) -> str:
    salt = bcrypt.gensalt()
    hashed = bcrypt.hashpw(password.encode('utf-8'), salt)
    return hashed.decode('utf-8')

def insertar_usuarios():
    conexion = conectar()
    cursor = conexion.cursor()

    usuarios = [
        {
            "nombre": "Juan",
            "apellido": "Pérez",
            "ci": "47895231",
            "sexo": "H",
            "rango": "Oficial",
            "jefatura": "Montevideo",
            "email": "juan.perez@policia.gub.uy",
            "telefono": "094123456",
            "usuario_login": "jperez",
            "contrasena": "123456",
            "nivel_acceso": "basico",
            "observaciones": "Oficial recién asignado al área de registros"
        },
        {
            "nombre": "Lucía",
            "apellido": "Gómez",
            "ci": "48321597",
            "sexo": "M",
            "rango": "Subcomisaria",
            "jefatura": "Canelones",
            "email": "lucia.gomez@policia.gub.uy",
            "telefono": "098765432",
            "usuario_login": "lgomez",
            "contrasena": "segura2024",
            "nivel_acceso": "analista",
            "observaciones": "Responsable de la verificación de antecedentes"
        },
        {
            "nombre": "Martín",
            "apellido": "Silva",
            "ci": "45987216",
            "sexo": "H",
            "rango": "Comisario",
            "jefatura": "San José",
            "email": "martin.silva@policia.gub.uy",
            "telefono": "095111222",
            "usuario_login": "msilva",
            "contrasena": "admin2024",
            "nivel_acceso": "administrador",
            "observaciones": "Encargado del sistema y gestión de usuarios"
        },
        {
            "nombre": "Camila",
            "apellido": "Rodríguez",
            "ci": "49832145",
            "sexo": "M",
            "rango": "Sargento",
            "jefatura": "Maldonado",
            "email": "camila.rodriguez@policia.gub.uy",
            "telefono": "092345678",
            "usuario_login": "crodriguez",
            "contrasena": "docu2024",
            "nivel_acceso": "basico",
            "observaciones": "Encargada del área de documentación"
        },
        {
            "nombre": "Diego",
            "apellido": "Fernández",
            "ci": "46258973",
            "sexo": "H",
            "rango": "Teniente",
            "jefatura": "Rivera",
            "email": "diego.fernandez@policia.gub.uy",
            "telefono": "099998877",
            "usuario_login": "dfernandez",
            "contrasena": "analista2024",
            "nivel_acceso": "analista",
            "observaciones": "Analista de datos criminales y reportes"
        }
    ]

    sql = """
    INSERT INTO usuario (
        nombre, apellido, ci, sexo, rango, jefatura, email, telefono,
        usuario_login, contrasena_hash, nivel_acceso, observaciones
    )
    VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
    """

    for u in usuarios:
        cursor.execute(sql, (
            u["nombre"],
            u["apellido"],
            u["ci"],
            u["sexo"],
            u["rango"],
            u["jefatura"],
            u["email"],
            u["telefono"],
            u["usuario_login"],
            hash_password(u["contrasena"]),
            u["nivel_acceso"],
            u["observaciones"]
        ))

    conexion.commit()
    print("5 usuarios insertados.")
    cursor.close()
    conexion.close()

if __name__ == "__main__":
    insertar_usuarios()
