Algoritmo Energia_Hogar
	Dimensionar consumo(24), consumoSim(24)
	Definir precio, total, totalSim, reduccionNoche, reduccionTarde, ahorroKwh, ahorroDinero Como Real
	Definir opcion, i, horaPico Como Entero
	Definir continuar Como Lógico
	continuar <- Verdadero
	// Inicializamos valores (índices 1..24)
	Para i<-1 Hasta 24 Hacer
		consumo[i] <- 0
		consumoSim[i] <- 0
	FinPara
	Repetir
		Limpiar Pantalla
		Escribir '=============================================='
		Escribir '     ENERGÍA HOGAR: CONSUMO Y SIMULACIÓN DE AHORRO'
		Escribir '=============================================='
		Escribir '1. Capturar consumo de 24 horas'
		Escribir '2. Mostrar reporte base'
		Escribir '3. Simular ahorro por franjas'
		Escribir '4. Comparar base vs simulado'
		Escribir '5. Salir'
		Escribir '=============================================='
		Escribir 'Seleccione una opción: 'Sin Saltar
		Leer opcion
		Según opcion Hacer
			1:
				// Captura de consumo
				Para i<-1 Hasta 24 Hacer
					Repetir
						Escribir 'Ingrese el consumo (kWh) de la hora ', (i-1), ': 'Sin Saltar
						Leer consumo[i]
						Si consumo[i]<0 Entonces
							Escribir 'Error: el valor no puede ser negativo.'
						FinSi
					Hasta Que consumo[i]>=0
				FinPara
				Repetir
					Escribir 'Ingrese el precio por kWh (MXN): 'Sin Saltar
					Leer precio
					Si precio<0 Entonces
						Escribir 'Error: el precio no puede ser negativo.'
					FinSi
				Hasta Que precio>=0
				Escribir 'Datos capturados correctamente.'
				Esperar Tecla
			2:
				// Reporte base
				total <- 0
				horaPico <- 1
				Para i<-1 Hasta 24 Hacer
					total <- total+consumo[i]
					Si consumo[i]>consumo[horaPico] Entonces
						horaPico <- i
					FinSi
				FinPara
				Limpiar Pantalla
				Escribir '=== REPORTE BASE ==='
				Escribir 'Hora', '     kWh', '      Costo (MXN)'
				Para i<-1 Hasta 24 Hacer
					Escribir (i-1), '       ', consumo[i], '         ', (consumo[i]*precio)
				FinPara
				Escribir '-------------------------------------------'
				Escribir 'Consumo total: ', total, ' kWh'
				Escribir 'Costo total: $', total*precio
				Escribir 'Hora pico: ', (horaPico-1), ':00 con ', consumo[horaPico], ' kWh'
				Si (horaPico-1)>=18 Y (horaPico-1)<=23 Entonces
					Escribir 'Recomendación: reducir consumo en horario pico (18:00-23:00).'
				FinSi
				Esperar Tecla
			3:
				// Simulación de ahorro
				Repetir
					Escribir 'Ingrese porcentaje de reducción entre 00:00-06:00 (0-100): 'Sin Saltar
					Leer reduccionNoche
					Si (reduccionNoche<0) O (reduccionNoche>100) Entonces
						Escribir 'Porcentaje inválido. Debe ser entre 0 y 100.'
					FinSi
				Hasta Que (reduccionNoche>=0) Y (reduccionNoche<=100)
				Repetir
					Escribir 'Ingrese porcentaje de reducción entre 18:00-23:00 (0-100): 'Sin Saltar
					Leer reduccionTarde
					Si (reduccionTarde<0) O (reduccionTarde>100) Entonces
						Escribir 'Porcentaje inválido. Debe ser entre 0 y 100.'
					FinSi
				Hasta Que (reduccionTarde>=0) Y (reduccionTarde<=100)
				// consumo simulado
				totalSim <- 0
				Para i<-1 Hasta 24 Hacer
					consumoSim[i] <- consumo[i]
					Si (i-1)>=0 Y (i-1)<=6 Entonces
						consumoSim[i] <- consumo[i]*(1-reduccionNoche/100)
					SiNo
						Si (i-1)>=18 Y (i-1)<=23 Entonces
							consumoSim[i] <- consumo[i]*(1-reduccionTarde/100)
						FinSi
					FinSi
					totalSim <- totalSim+consumoSim[i]
				FinPara
				Escribir 'Simulación realizada correctamente.'
				Esperar Tecla
			4:
				// Comparativo base vs simulado
				total <- 0
				totalSim <- 0
				Para i<-1 Hasta 24 Hacer
					total <- total+consumo[i]
					totalSim <- totalSim+consumoSim[i]
				FinPara
				ahorroKwh <- total-totalSim
				ahorroDinero <- ahorroKwh*precio
				Limpiar Pantalla
				Escribir '=== COMPARATIVO BASE VS SIMULADO ==='
				Escribir 'Consumo total original: ', total, ' kWh'
				Escribir 'Consumo total simulado: ', totalSim, ' kWh'
				Escribir 'Ahorro energético: ', ahorroKwh, ' kWh'
				Escribir 'Ahorro económico: $', ahorroDinero
				Esperar Tecla
			5:
				continuar <- Falso
			De Otro Modo:
				Escribir 'Opción inválida. Intente nuevamente.'
				Esperar Tecla
		FinSegún
	Hasta Que continuar=Falso
	Escribir 'Gracias por usar el sistema Energía Hogar.'
FinAlgoritmo
