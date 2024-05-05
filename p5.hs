--EJERCICIO 1 --
--1
longitud :: (Eq t) => [t] -> Int
longitud [] = 0
longitud (x:xs) = 1 + longitud (xs)
--2 -- ARREGLADO CON CHATGPT
ultimo :: [t] -> t
ultimo [x] = x
ultimo (_:xs) = ultimo xs
--3
principio :: (Eq t) => [t] -> [t]
principio [ ] = [ ]
principio (x:xs) | longitud (x:xs) == 1 || longitud (x:xs) == 2 = [x]
                 | otherwise = x : principio (xs) 
--4 
reverso :: (Eq t) => [t] -> [t]
reverso t | (longitud(t) == 1 || longitud(t) == 0) = t
          | otherwise = ultimo(t) : reverso (principio(t))

-- EJERCICIO 2 --
-- 1
pertenece :: (Eq t) => t -> [t]-> Bool
pertenece _ [] = False
pertenece y (x:xs) | y==x = True
                   | otherwise = pertenece y (xs)
-- 2 
todosIguales :: (Eq t) => [t] -> Bool
todosIguales t | reverso t == t = True
               | otherwise = False
-- 3 
seRepiteElUltimo :: (Eq t) => [t] -> Bool
seRepiteElUltimo [] = False
seRepiteElUltimo (x:xs) | longitud(x:xs) == 1 = False
                        | ultimo(x:xs) == x = True
                        | otherwise = seRepiteElUltimo (xs)
todosDistintos :: (Eq t) => [t] -> Bool
todosDistintos [] = True
todosDistintos t | longitud(t)==1 = True 
                 | seRepiteElUltimo(t)== True = False
                 | otherwise = todosDistintos (principio(t))

-- todosDistintos :: (Eq t) => [t] -> Bool
-- todosDistintos [] = True
-- todosDistintos (x:xs) = x `notElem` xs && todosDistintos xs
--4
hayRepetidos :: (Eq t) => [t] -> Bool
hayRepetidos [] = False
hayRepetidos (x:xs) = (pertenece (x) (xs))
--5
quitar :: (Eq t) => t -> [t] -> [t]
quitar _ [] = []
quitar y (x:xs) | pertenece y (x:xs) == False = (x:xs)
                | y == x = xs
                | pertenece y (xs) == True = (x : quitar y ((xs)))
-- 6 
quitarTodos :: (Eq t) => t -> [t] -> [t]
quitarTodos _ [] = []
quitarTodos x xs | pertenece x xs == False = xs
                 | otherwise = quitarTodos x (quitar x (quitar x xs))
-- 7 
eliminarRepetidos :: (Eq t) => [t] -> [t]
eliminarRepetidos [] = []
eliminarRepetidos (x:xs) | todosDistintos (x:xs) = (x:xs)
                         | seRepiteElUltimo (x:xs)  = eliminarRepetidos (ultimo(x:xs) : (quitarTodos (ultimo(x:xs)) (x:xs) ))
                         | not(seRepiteElUltimo(x:xs)) = eliminarRepetidos (ultimo(x:xs): principio(x:xs))
-- 8
mismosElementos :: (Eq t) => [t] -> [t] -> Bool
mismosElementos [] [] = True
mismosElementos (x:xs) (y:ys) = todosPertenecen (x:xs) (y:ys) && todosPertenecen (y:ys) (x:xs)

todosPertenecen :: (Eq t) => [t] -> [t] -> Bool
todosPertenecen (x:xs) [] = False
todosPertenecen [] (ys) = True
todosPertenecen (x:xs) ys = pertenece x (ys) && todosPertenecen (xs) (ys)

-- 9
capicua :: (Eq t) => [t] -> Bool
capicua [] = True
capicua (x:xs) = reverso (x:xs) == (x:xs)

-- EJERCICIO 3 --
-- 1
sumatoria :: [Int] -> Int
sumatoria [] = 0
sumatoria (x:xs) | longitud(x:xs)==1 = x
                 | otherwise = x + sumatoria(xs)
-- 2
productoria :: [Int] -> Int
productoria [] = 0 
productoria (x:xs) | longitud(x:xs)==1 = x
                   | otherwise = x * productoria (xs)

--3 
maximo :: [Int] -> Int
maximo [] = 0
maximo [x] = x
maximo (x:y:xs) | longitud(x:y:xs) == 2 && x>y = x
                | longitud(x:y:xs) == 2 && x<=y = y
                | longitud(x:y:xs) >2 && x <= y = maximo (y:xs)
                | otherwise = maximo(x:xs)
-- 4
sumarN :: Int -> [Int] -> [Int]
sumarN n [] = [n]
sumarN n (x:xs) | longitud(x:xs)==1 = [x+n]
                | otherwise = (x+n) : sumarN n (xs)
-- 5
sumarElPrimero :: [Int] -> [Int]
sumarElPrimero [] = []
sumarElPrimero (x:xs) = sumarN x (x:xs)
-- 6
sumarElUltimo :: [Int] -> [Int]
sumarElUltimo [] = []
sumarElUltimo (x:xs) = sumarN (ultimo(x:xs)) (x:xs)
-- 7 
pares :: [Int] -> [Int]
pares [] = []
pares (x:xs) | longitud (x:xs) == 1 && mod x 2 == 0 = [x]            
             | longitud (x:xs) == 1 && mod x 2 /= 0 = [] 
             | mod x 2 /= 0 = pares (xs)
             | mod x 2 == 0 = x : pares (xs)
-- 8 
multiplosDeN :: Int -> [Int] -> [Int] 
multiplosDeN _ [] = []
multiplosDeN 0 _ = []
multiplosDeN n (x:xs) | longitud(x:xs)==1 && mod x n == 0 = [x] 
                      | longitud(x:xs)==1 && mod x n /= 0 = []
                      | mod x n == 0 = x : multiplosDeN n (xs)
                      | mod x n /= 0 = multiplosDeN n (xs)
--9
ordenar :: [Int] -> [Int]
ordenar [] = []
ordenar (x:xs) | longitud (x:xs)==1 = [x] 
               | longitud(x:xs)== 2 && maximo(x:xs)==ultimo(x:xs) = (x:xs)
               | longitud(x:xs)==2 && maximo(x:xs)==x = reverso(x:xs)
               | longitud(x:xs)>2 && ultimo(x:xs)== maximo(x:xs) = (ordenar (principio(x:xs))) ++ [maximo(x:xs)]
               | otherwise = (ordenar(quitar (maximo (x:xs)) (x:xs))) ++ [maximo (x:xs)]
-- EJERCICIO 4 --
type Texto = [Char] -- Rta: no cambia 4)b.--
-- a 
sacarBlancosRepetidos :: [Char] -> [Char]
sacarBlancosRepetidos [] = []
sacarBlancosRepetidos [x] = [x]
sacarBlancosRepetidos (x:y:xs) | x==y && esBlanco x = sacarBlancosRepetidos (x:xs)
                               | otherwise = x: sacarBlancosRepetidos(y:xs)
esBlanco :: Char -> Bool
esBlanco ' '=True
esBlanco letra=False
-- b
contarPalabras :: [Char] -> Int
contarPalabras [] = 0
contarPalabras [x] | esBlanco x = 0
                   | otherwise = 1
contarPalabras (x:y:xs) | not (esBlanco x) && esBlanco y = 1 + contarPalabras (xs)
                        | otherwise = contarPalabras (y:xs)
-- c INTENTAR HACER SOLA
palabras :: [Char] -> [[Char]]
palabras "" = []
palabras (l:ls) | l == ' ' = palabras ls
 | otherwise = [fst (tomarPalabra (l:ls))]++(palabras (snd (tomarPalabra (l:ls))))

tomarPalabra :: [Char] -> ([Char], [Char])
tomarPalabra [] = ([], [])
tomarPalabra (l:ls) | l == ' ' = ([], ls)
 | otherwise = (l:(fst (tomarPalabra ls)), snd (tomarPalabra ls))

-- d
palabraMasLarga :: [Char] -> [Char]
palabraMasLarga (l:ls)= (contarAux (palabras(l:ls))) 

contarAux :: [[Char]] -> [Char] 
contarAux [] = []
contarAux [p]=p
contarAux (p1:p2:ps) | longitud(p1)>=longitud(p2) = contarAux (p1:ps)
                     | longitud(p2)>longitud(p1) = contarAux(p2:ps)
-- e
aplanar :: [[Char]] -> [Char]
aplanar [] = []
aplanar (p1:ps) = p1 ++ aplanar(ps) 
-- f
aplanarConBlancos :: [[Char]] -> [Char] 
aplanarConBlancos [] = []
aplanarConBlancos [p1] = p1
aplanarConBlancos (p1:ps) = p1 ++ " " ++ aplanarConBlancos(ps)
-- g
aplanarConNBlancos :: [[Char]] -> Int -> [Char]
aplanarConNBlancos [] _ = []
aplanarConNBlancos [p] _ = p
aplanarConNBlancos (p1:ps) n = p1 ++ nBlancos n ++ aplanarConNBlancos(ps) n

nBlancos :: Int -> [Char]
nBlancos 0 = []
nBlancos n | n==1 = " "
           | n>1 = " " ++ nBlancos (n-1)
-- EJERCICIO 5 --
-- 1
sumaAcumulada :: (Num t) => [t] -> [t]
sumaAcumulada [] = []
sumaAcumulada [x] = [x]
sumaAcumulada (x:y:xs) = x : sumaAcumulada (x+y:xs)
-- 2 
descomponerEnPrimos :: [Int] -> [[Int]]
descomponerEnPrimos [] = []
descomponerEnPrimos (x:xs) = ((factorizacionDesde x 2): (descomponerEnPrimos(xs)))

factorizacionDesde :: Int -> Int -> [Int] -- YOUTUBE
factorizacionDesde n m | m==n && esPrimo m = [m]
                       | m==n = []
                       | esPrimo m && mod n m == 0 =(m : (factorizacionDesde (div n m) m))
                       | otherwise = factorizacionDesde n (m+1)

-- descomponerAux :: [Int] -> Int -> [[Int]] ESTA MAL PERO NO TAN MAL
-- descomponerAux [] _ = []
-- descomponerAux (x:xs) i | esPrimo x = [x] : descomponerAux (xs) i
--                         | mod x j == 0 && esPrimo t= [[j] ++ [t]] ++ descomponerAux (xs) i
--                         | mod x j == 0 && not(esPrimo t)= ([(j)] : (descomponerAux [t] i)) ++ descomponerAux (xs) i
--                         | otherwise = descomponerAux (x:xs) (i+1)
--                         where t = (div x (nEsimoPrimo i))
--                               j = nEsimoPrimo i

menorDivisor :: Int -> Int
menorDivisor n = buscoRestoCero n 2

buscoRestoCero :: Int -> Int -> Int
buscoRestoCero n i | mod n i == 0 = i
                   | otherwise = buscoRestoCero n (i+1)
-- b
esPrimo :: Int -> Bool
esPrimo n | n==1 = False
          | otherwise = menorDivisor n == n 

listaDePrimos :: Int -> [Int]
listaDePrimos n | esPrimo n = n : listaDePrimos (n+1)
                | otherwise = listaDePrimos (n+1)

nEsimoPrimo :: Int -> Int
nEsimoPrimo n = (buscoElemento n (listaDePrimos 2))

buscoElemento :: Int -> [Int] -> Int --REQUIERE t/=[]
buscoElemento n (x:xs) | n==1 = x
                       | otherwise = buscoElemento (n-1) (xs)
