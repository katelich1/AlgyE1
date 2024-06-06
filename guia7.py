from typing import List, Dict, Tuple
import random
# PARTE 1
# EJERCICIO 1
def pertenece(s:List[int],e:int)-> bool: #otra opc, sin definir res, simplemente return
    res:bool=False
    for i in range(len(s)):
        if s[i]==e:
            res=True
    return res
#de nuevo, puedo poner for i in s, y despues if i==e
#veamos con while
def pertenece2(s:List[int],e:int)->bool:
    res:bool=False
    i:int=0
    longitud_lista=len(s)
    while i<longitud_lista: #NO menor o igual, porque arranca en s[0], si long es 4, el ultimo elem es s[3]
        if s[i]==e:
            res=True
        i=i+1
    return res
# EJERCICIO 2
def divide_a_todos(s:List[int],e:int) -> bool:
    res:bool=False
    i:int=0
    contador_divisores:int=0
    while i<len(s) :
        if (s[i])%e==0:
            contador_divisores=contador_divisores+1
        i=i+1
    res=contador_divisores==(len(s))
    return res
# EJERCICIO 3
def suma_total (s:List[int]) -> int:
    res:int=0 # tambien puedo poner for i in s, y luego res= res + i
    for i in range(len(s)): #0,1,....,len(s), podria poner range(2,len(s),23 y ahi arranca desde 2 y se  mueve de a 3 pasos
        res = res + s[i]
    return res
# EJERCICIO 4
def ordenados(s:List[int]) -> bool:
    res:bool=False
    i:int=0
    cuento_orden:int=0
    longitud_acotada:int=(len(s)-1)
    while i<longitud_acotada:
       if s[i]<s[i+1]:
           cuento_orden = cuento_orden+1
       i=i+1
    res=cuento_orden==(len(s)-1)
    return res
# EJERCICIO 5
def palabra_long7(s:List[str])->bool:
    res:bool=False
    i:int=0
    contador_palabras7:int=0
    while i<len(s):
        if len(s[i])>7:
            contador_palabras7=1
        i=i+1
    res=(contador_palabras7>0)
    return res
# EJERCICIO 6
def palindromo(s:str)->bool:
    res:bool=False
    i:int=0
    j:int=1
    contador_iguales:int=0
    while i < (len(s)-j):
        if s[i]==s[(len(s)-j)]:
            contador_iguales=contador_iguales+1
        i=i+1
        j=j+1
    if len(s)%2==0:
        res=(contador_iguales==(len(s)/2))
    else:
        res=(contador_iguales==((len(s)-1)/2))
    return res
    return res
# EJERCICIO 7
def fortaleza(contraseña:str) -> str: #otra opc, una funcion q recibe 3 parametro para ver si tiene, veo si tiene mayus, minus y num.(ej funcion ver_char('A','Z',contraseña))
    res:str="AMARILLO"
    tiene_minuscula:bool=False
    tiene_mayus:bool=False
    tiene_num:bool=False
    for caracter in contraseña:
        if caracter>='a' and caracter<='z':
            tiene_minuscula=True 
        if caracter>='A' and caracter<='Z':
            tiene_mayus=True
        if caracter>='0' and caracter<= '9':
            tiene_num=True
    if tiene_minuscula and tiene_mayus and tiene_num and len(contraseña)>8:
        res="VERDE"
    elif len(contraseña)<5:
        res="ROJO"
    return res

# EJERCICIO 8
def saldo_actual(movimientos:List[(str,int)]) -> int:
    res:int=0
    saldo_a_favor:int=0
    saldo_en_contra:int=0
    for movimiento in movimientos:
        if movimiento[0]=="R":
            saldo_en_contra=saldo_en_contra+movimiento[1]
        elif movimiento[0]=="I":
            saldo_a_favor=saldo_a_favor+movimiento[1]
    res=saldo_a_favor-saldo_en_contra
    return res
# EJERCICIO 9
def tiene_3_vocales (palabra:str) -> bool:
    res:bool=False
    vocales:List[chr]=['a','e','i','o','u','A','E','I','O','U']
    cantvoc:int=0
    for letra in palabra:
        for vocal in vocales:
            if letra==vocal:
                cantvoc += 1
    return (cantvoc>=3)
# SEGUNDA PARTE
# EJERCICIO 1
def lista_nums(s:List[int]) -> List[int]:
    i:int=0
    for i in range(len(s)):
        if s[i]%2==0:
            s[i]=0
    return s
# OTRA OPC
# def lista_nums(s: [int]) -> [int]:
#     for num in s:
#         if num % 2 == 0:
#             s[s.index(num)] = 0  
#     return s

#EJERCICIO 2
def l_nums(s:List[int])->List[int]:
    res:List[int]=[]
    for num in s:
        if num%2==0:
            res.append(0)
        else:
            res.append(num)
    return res
#EJERCICIO 3
def sin_vocales(palabra:List[chr])-> List[chr]:
    res:List[chr]=''
    vocales:List[chr]=['a','e','i','o','u','A','E','I','O','U']
    i:int=0
    for i in range (len(palabra)):
        if palabra[i] not in vocales:
            res += palabra[i]
        i=i+1
    return res
# EJERCICIO 4
def reemplazar_vocales(s:List[chr]) -> List[chr]:
    res:List[chr]=''
    vocales:List[chr]=['a','e','i','o','u']
    i:int=0
    for i in range (len(s)):
        if s[i] in vocales:
            res += '-'
        else:
            res += s[i]
        i += 1
    return res
# EJERCICIO 5
def da_vuelta_str(s:List[chr])->List[chr]:
    res:List[chr]=''
    i:int=0
    for i in range (len(s)):
        res += s[(len(s)-i-1)]
        i +=1
    return res
# o uso s.reverse() ?

# EJERCICIO 6 (USO '' O []??)
def eliminar_repetidos(s:List[chr])->List[chr]:
    res = []
    for letra in s:
        if letra not in res:
            res.append(letra)
    return ''.join(res)

#otra idea: whiel s.count(letra)!=1 : remove.(letra). Sino del s[letra] (?)

# TERCERA PARTE
def aprobado (notas:List[int]) -> int:
    re:int=0
    i:int=0
    mayores_a_4:int=0
    total_notas:int=0
    for i in range (len(notas)):
        if notas[i]>=4:
            mayores_a_4 += 1
            total_notas += notas[i]
        elif notas[i]<4:
            total_notas += notas[i]
        i +=1
    promedio:float=(total_notas)/(len(notas))
    if mayores_a_4==len(notas) and promedio>=7:
          res=1
    elif mayores_a_4==len(notas) and 4<=promedio<7:
        res=2
    else:
        res=3
    return res

# CUARTA PARTE
# EJERCICIO 1
def nombres ()->List[str]:
    res:List[str]=[]
    nombre= input("Ingrese los nombres de los estudiantes. Para finalizar, ingrese 'listo'")
    while nombre.lower() != "listo":
        res.append(nombre)
        nombre= input("Ingrese los nombres de los estudiantes. Para finalizar, ingrese 'listo'")
    return res
# EJERCICIO 2
def historial_monedero() -> List[Tuple[str,int]]:
    res:List[Tuple[str,int]]=[]
    accion=input("Seleccione 'C' para cargar creditos, 'D' para descontar creditos o 'X' para finalizar\n")
    while accion.lower() != "x":
        if accion.lower() == "c":
            monto= input("Ingrese el monto a cargar\n")
            res +=[("C",monto)]
            accion=input("Seleccione 'C' para cargar creditos, 'D' para descontar creditos o 'X' para finalizar\n")
        elif accion.lower() == "d":
            montoD=input("Ingrese el monto a descontar\n")
            res += [("D",montoD)]
            accion=input("Seleccione 'C' para cargar creditos, 'D' para descontar creditos o 'X' para finalizar\n")
        else:
            accion=input("Por favor ingrese una letra valida: C, D o X\n")
    return res
# EJERCICIO 3
def juego() -> List[int]:
    numeros:List[int]=[0,1,2,3,4,5,6,7,10,11,12]
    NUMno:List[int]=[10,11,12]
    res:List[int]=[]
    suma:float=0
    while suma < 7.5:
        primerNum=random.choice(numeros)
        res.append(primerNum)
        print(primerNum)
        if primerNum in NUMno:
            suma += (1/2)
        else:
            suma += primerNum
        if suma >= 7.5:
            break
        elegi=input("Desea sacar otra carta o plantarse? Para plantarse escriba 'fin', para continuar ingrese cualquier palabra o caracter\n")
        if elegi.lower() == "fin":
            break
    return res
# QUINTA PARTE
# EJERCICIO 1
def pertenece_a_cada_uno(s:List[List[int]],e:int,res:List[bool]) -> None:
    i:int=0
    for i in range (len(s)):
        if pertenece(s[i], e):
            res.append(True)
        else:
            res.append(False)
        i +=1
    return res

# la DIFERENCIA es el asegura sobre la longitud de res, en la version dos tengo que si o si limpiar 'clean' el res para saber que longitud estoy manejando.
# EJERCICIO 2
def pertenece_a_cada_uno2 (s:List[List[int]],e:int,res:List[bool])->None: #ver especificacion, no hay nada en salida, el out esta con los parametros
   # res = [] esto es una refe LOCAL , no me sirve para la variable OUT
   res.clear #(borra todo y me deja la lista vacia) (si es inout no lo limpio)
   # res.append(x ej:True)
   i:int=0
   for i in s:
       if pertenece(s[i],e):
            res.append(True)
       else:
           res.append(False)
       return res
       i=i+1
   return res

# EJERCICIO 3
def es_matriz(s:List[List[int]]) -> bool:
    res:bool=False
    i:int=0
    verdades:int=0
    if len(s)>0 and len(s[0])>0:
        verdades +=1
    for i in range (len(s)):
        if len(s[i])==len(s[0]):
            verdades +=1
    res= verdades==(len(s)+1)
    return res

# EJERCICIO 4 (la especificacion dice i in range len(res), q onda eso?)
def filas_ordenadas(m:List[List[int]],res:List[bool]) -> None:
    res.clear()
    i:int=0
    for i in range (len(m)):
        if ordenados(m[i]):
            res.append(True)
        else:
            res.append(False)
    return res
# FALTA EJ 5, EL ULTIMO
