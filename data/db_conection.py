import mysql.connector

def conectar():
    return mysql.connector.connect(
        host="localhost",
        user="root",
        password="Negraybebu12+",
        database="prontuario",
        charset="utf8mb4",
        collation="utf8mb4_unicode_ci"
    )


def registrar_movimiento(id_usuario, tipo_accion, descripcion,
                         tabla=None, ref_id=None, resultado="exitoso",
                         ip=None, dispositivo=None):
    conexion = conectar()
    cursor = conexion.cursor()
    cursor.execute("""
        INSERT INTO movimiento_usuario 
        (id_usuario, tipo_accion, descripcion, tabla_referencia, referencia_id, resultado, ip_origen, dispositivo)
        VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
    """, (id_usuario, tipo_accion, descripcion, tabla, ref_id, resultado, ip, dispositivo))
    conexion.commit()
    conexion.close()