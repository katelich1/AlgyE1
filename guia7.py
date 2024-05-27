# EJERCICIO 1
def pertenece(s:list[int],e:int)-> bool: #otra opc, sin definir res, simplemente return
    res:bool=False
    for i in range(len(s)):
        if s[i]==e:
            res=True
    return res
#de nuevo, puedo poner for i in s, y despues if i==e
#veamos con while
def pertenece2(s:list[int],e:int)->bool:
    res:bool=False
    i:int=0
    longitud_lista=len(s)
    while i<longitud_lista: #NO menor o igual, porque arranca en s[0], si long es 4, el ultimo elem es s[3]
        if s[i]==e:
            res=True
        i=i+1
    return res

def suma_total (s:list[int]) -> int:
    res:int=0 # tambien puedo poner for i in s, y luego res= res + i
    for i in range(len(s)): #0,1,....,len(s), podria poner range(2,len(s),23 y ahi arranca desde 2 y se  mueve de a 3 pasos
        res = res + s[i]
    return res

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

def pertenece_a_cada_uno2 (s:list[list[int]],e:int,res:list[bool])->None: #ver especificacion, no hay nada en salida, el out esta con los parametros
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


#pertenece_a_cada_uno ejemplos:
# s= [[1,2,3],[4,5]]
# e= 5
# res= [False,True]
