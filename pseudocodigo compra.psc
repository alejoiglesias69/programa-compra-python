
	Funcion subtotal <- calcular_subtotal(precio, cantidad)
		Definir subtotal Como Real
		subtotal <- precio * cantidad
FinFuncion


Funcion resultado <- validar_producto(precio, cantidad)
    Definir resultado Como Logico
	
    Si precio > 0 Y cantidad > 0 Y cantidad = TRUNC(cantidad) Entonces
        resultado <- Verdadero
    SiNo
        resultado <- Falso
    FinSi
FinFuncion


Algoritmo compra
	
    Definir nombres Como Caracter
    Definir precios, cantidades Como Real
    Definir total, subtotal Como Real
    Definir i Como Entero
	
    Dimension nombres[2]
    Dimension precios[2]
    Dimension cantidades[2]
	
    nombres[1] <- "Cuaderno"
    precios[1] <- 5000
    cantidades[1] <- 2
	
    nombres[2] <- "Lapiz"
    precios[2] <- 2000
    cantidades[2] <- 3
	
    total <- 0
	
    Para i <- 1 Hasta 2 Hacer
		
        Si NO validar_producto(precios[i], cantidades[i]) Entonces
            Escribir "Producto invalido"
        SiNo
			
            subtotal <- calcular_subtotal(precios[i], cantidades[i])
			
            Escribir nombres[i], " ", subtotal
			
            total <- total + subtotal
			
        FinSi
		
    FinPara
	
    Escribir "Total de compra: ", total
	
FinAlgoritmo
