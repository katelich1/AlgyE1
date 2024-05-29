def imprimir_archivo(archivo:str) -> str:
    res:str=[]
    archivo = open(archivo)
    contenido = archivo.read()
    res= print(contenido)
    return res

def contar_lineas(archivo:str) -> int:
    res:int=0
    archivo = open(archivo)
    contenido = archivo.readline()
    while contenido != '':
        res=res+1
        contenido=archivo.readline()
    return res

#POR EL PROFE: #me armo ejemplos p entender, archivos vacio, con 1,2 y 3 lineas, algo asi como unas casos de test
def contar_lineas2(nombrearchivo:str) -> int:
    res:int=1
    archivo=open(nombrearchivo)
    contenido:str=archivo.read()
    for i in range(0,len(contenido)):
        if contenido[i]=='\n': #es un solo caracter
            res = res + 1
    archivo.close() #(AGREGAR ESTO AL RESTO DE CODIGOS)
    return res


def lista_palabras(linea:str) -> list[str]:
    mispalabras=[]
    palabra_actual= ''
    for l in linea:
        if (l != ' ') and (l != "\n"):
            palabra_actual +=l
        elif palabra_actual != '':
            mispalabras.append(palabra_actual)
            palabra_actual=''
    if palabra_actual != '':
        mispalabras.append(palabra_actual)
    return mispalabras

def existe_palabra(palabra:str,nombrearchivo:str) -> bool:
    archivo=open(nombrearchivo)
    res:bool=False
    for a in archivo:
        if palabra in lista_palabras(a):
            res=True
    return res
             
def cantidad_de_apariciones(nombrearchivo:str,palabra:str) -> int:
    res:int=0
    archivo=open(nombrearchivo)
    for a in archivo:
        if palabra in lista_palabras(a):
            res+=1
    return res

