# EJERCICIO 1
import math
def imprimir_hola_mundo ():
    print("¡Hola mundo!")

def imprimir_un_verso():
    print(" Detras del humo no se ve\n No\n No se ve")

def raizDe2()-> float :
    return round((math.sqrt(2)), (4))

def factorial_de_dos() -> int:
    return math.factorial(2)

def perimetro() -> float:
    return 2*math.pi

# EJERCICIO 2
def imprimir_saludo(nombre:str):
    print ("Hola " + nombre)

def raiz_cuadrada_de(numero:int)->float:
    return math.sqrt(numero)

def fahrenheit_a_celsius(t:float)->float:
    return ((t-32)*5)/9

def imprimir_dos_veces(estribillo:str):
    print (estribillo + "\n" + estribillo)

def es_multiplo_de(n:int,m:int)->bool:
    return  n%m==0

def es_par(num:int)->bool:
    return es_multiplo_de(num,2)

def cantidad_de_pizzas(comensales:int, min_can_porciones:int)->int:
     return math.ceil((comensales*min_can_porciones)/8)

# EJERCICIO 3
def alguno_es_0(n1:float,n2:float)->bool:
    return n1==0 or n2==0

def ambos_son_0(n1:float,n2:float)->bool:
    return n1==0 and n2==0

def es_nombre_largo(nombre:str)->bool:
    return len(nombre)>=3 and len(nombre)<=8 

def es_bisiesto(año:int)->bool:
    return (año%400==0 or (año%4== 0 and not(año%100==0)))

# EJERCICIO 4 (DONDE USO MIN Y MAX??)
def peso_pino(altura:float)->float:
    if altura<=3:
        res = altura*300
    else: 
        res= 900 + (altura-3)*200
    return res
def es_peso_util (peso:float) -> bool:
    if peso<400:
        res= False
    else:
        if peso>1000: 
            res= False
        else: 
            res=True
        return res
    return res
def sirve_pino(altura: float) -> bool:
    if altura<=(1.33):
        res=False
    else:
        if altura>(3.50):
            res=False
        else:
            res=True
        return res
    return res
def sirve_pino2(altura:float) -> bool:
    return es_peso_util(peso_pino(altura))

# EJERCICIO 5 (FALTA ARMAR LA ESPECIFICACION)
def devolver_el_doble_si_es_par(num:float) -> float:
    if es_par(num):
        res=num*2
    else:
        res=num
    return res
def devolver_valor_si_es_par_sino_el_que_sigue(num:float)->float:
    if es_par(num):
        res=num
    else:
        res=num+1
    return res
def devolver_el_doble_si_es_multiplo3_el_triple_si_es_multiplo9(num:float)->float:
    if es_multiplo_de(num,9):
        res=num*3
    else:
        if es_multiplo_de(num,3):
            res=num*2
        else:
            res=num
        return res
    return res
def lindo_nombre(nom:str)->str:
    if len(nom)>=5:
        res="Tu nombre tiene muchas letras!"
    else:
        res="Tu nombre tiene menos de 5 caracteres"
    return res
def elRango(num:float)->str:
    if num<5:
        res= "Menor a 5"
    else:
        if num>=10 and num<=20:
            res="Entre 10 y 20"
        else:
            if num>20:
                res="Mayor a 20"
            else:
                res=" "
            return res
        return res
    return res
def trabajo_o_vacaciono (sexo:str,edad:int)->str:
    if ((sexo=="F" and 18<edad<60) or (sexo=="M" and 18<edad<65)):
         res=print("Te toca trabajar")
    else: 
        res=print("Andá de vacaciones")
    return res
# EJERCICIO 6
def num1al10():
    i=1
    while i<11:
        res=print(i)
        i=i+1
    return res
def numPares1al40():
    i=1
    while i<41:
        if es_par(i):
            res=print(i)
        i=i+1
    return res
def eco():
    i=1
    while i<11:
        res=print("eco")
        i=i+1
    return res
def despegue (n:int):
    i=n
    while i>0:
        res=print(i)
        i=i-1
    return res
def viaje_en_tiempo(añoP:int,añoLL:int) ->str:
    i=añoP-1
    while i>=añoLL:
        res=print("Viajó un año al pasado, estamos en el año:" + repr(i))
        i=i-1
    return res
def viaje_temporal2(añoP:int) -> str:
    i=añoP-20
    while i>=(-384):
        if i>=0:
            res=print("Viajó 20 años al pasado, estamos en el año:" + repr(i))
        else:
            res=print("Viajó 20 años al pasado, estamos en el año:" + repr(-i) + " a.c")
        i=i-20
    return res

# FALTAN EJ 7,8,9
