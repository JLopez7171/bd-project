import bcrypt
from data.db_conection import conectar, registrar_movimiento


def verificar_usuario(usuario_login, contrasena, ip_origen=None, dispositivo=None):
    conexion = conectar()
    cursor = conexion.cursor(dictionary=True)

    cursor.execute("SELECT * FROM usuario WHERE usuario_login = %s", (usuario_login,))
    usuario = cursor.fetchone()
    conexion.close()

    if not usuario:
        return None

    # Verificamos la contraseña
    if bcrypt.checkpw(contrasena.encode('utf-8'), usuario['contrasena_hash'].encode('utf-8')):
        # Registrar inicio de sesión
        registrar_movimiento(
            id_usuario=usuario['id_usuario'],
            tipo_accion="inicio_sesion",
            descripcion=f"Inicio de sesión exitoso del usuario {usuario_login}",
            ip=ip_origen,
            dispositivo=dispositivo
        )
        return usuario
    else:
        # Registrar intento fallido
        registrar_movimiento(
            id_usuario=usuario['id_usuario'],
            tipo_accion="inicio_sesion",
            descripcion=f"Intento fallido de inicio de sesión del usuario {usuario_login}",
            resultado="fallido",
            ip=ip_origen,
            dispositivo=dispositivo
        )
        return None


def cerrar_sesion(usuario_id, ip_origen=None, dispositivo=None):
    registrar_movimiento(
        id_usuario=usuario_id,
        tipo_accion="cierre_sesion",
        descripcion="Cierre de sesión del usuario",
        ip=ip_origen,
        dispositivo=dispositivo
    )
