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
sumatoria 

--3 CORREGIR ?
maximo :: [Int] -> Int
maximo [] = 0
maximo t | longitud(t)==1 = head(t)
         | head (t) <= head (tail(t)) = maximo (quitar (head(t)) t) 
         | head (t) >= head (tail(t)) = maximo (quitar (head(tail(t))) t)
--9
ordenar :: [Int] -> [Int]
ordenar t | t==[] = []
          | longitud(t)==1 = t
          | otherwise = (maximo t) : (ordenar (quitar (maximo t) t))
