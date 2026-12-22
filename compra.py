productos = [
    {
        "nombre": "Cuaderno",
        "precio": 5000,
        "cantidad": 2
    },
    {
        "nombre": "Lápiz",
        "precio": 2000,
        "cantidad": 3
    }
]


def calcular_subtotal(precio, cantidad):
    subtotal = precio * cantidad
    return subtotal


def validar_producto(precio, cantidad):
    return precio > 0 and isinstance(cantidad, int) and cantidad > 0


total = 0

for producto in productos:
    precio = producto["precio"]
    cantidad = producto["cantidad"]
    nombre = producto["nombre"]

    if not validar_producto(precio, cantidad):
        print("Producto inválido")
        continue

    subtotal = calcular_subtotal(precio, cantidad)

    print(nombre, subtotal)

    total = total + subtotal


print("Total de compra:", total)

# Proyecto de gestion de ventas