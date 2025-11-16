from components.login import verificar_usuario, cerrar_sesion
from components.busqueda_imputado import menu_busqueda
from data.db_conection import registrar_movimiento

def main():
    print("=== Sistema Prontuario Policial ===")
    usuario_login = input("Usuario: ")
    contrasena = input("Contraseña: ")

    usuario = verificar_usuario(usuario_login, contrasena, ip_origen="127.0.0.1", dispositivo="PC-Oficina")

    if usuario:
        print(f"\nBienvenido {usuario['nombre']} {usuario['apellido']} ({usuario['rango']})")


        menu_busqueda(usuario)
        input("\nPresione Enter para cerrar sesión...")
        cerrar_sesion(usuario['id_usuario'])
        print("Sesión cerrada correctamente.")
    else:
        print("\nUsuario o contraseña incorrectos.")


if __name__ == "__main__":
    main()
