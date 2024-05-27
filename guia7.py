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

