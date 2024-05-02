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
-- --4 
-- reverso :: (Eq t) => [t] -> [t]
-- reverso t | (longitud(t) == 1 || longitud(t) == 0) = t
--           | otherwise = ultimo(t) : reverso (principio(t))

-- -- EJERCICIO 2 --
-- -- 1
-- pertenece :: (Eq t) => t -> [t]-> Bool
-- pertenece e s | s==[] = False
--               | e==head s = True
--               | otherwise = pertenece e (tail (s))
-- -- 2 
-- todosIguales :: (Eq t) => [t] -> Bool
-- todosIguales t | reverso t == t = True
--                | otherwise = False
-- -- 3 
-- seRepiteElUltimo :: (Eq t) => [t] -> Bool
-- seRepiteElUltimo t | (longitud(t) == 1 || longitud(t) == 0) = False
--                    | ultimo(t) == head (t) = True
--                    | otherwise = seRepiteElUltimo (tail(t))
-- -- todosDistintos :: (Eq t) => [t] -> Bool
-- -- todosDistintos t | seRepiteElUltimo(t)== True = False
-- --                  | otherwise = todosDistintos (principio(t))

-- todosDistintos :: (Eq t) => [t] -> Bool
-- todosDistintos [] = True
-- todosDistintos (x:xs) = x `notElem` xs && todosDistintos xs
-- --4
-- hayRepetidos :: (Eq t) => [t] -> Bool
-- hayRepetidos t | t==[] = False
--                | otherwise = (pertenece (head(t)) (tail(t)))
-- --5
-- quitar :: (Eq t) => t -> [t] -> [t]
-- quitar x xs | pertenece x xs == False = xs
--             | head (xs) == x = tail (xs)
--             | pertenece x (tail (xs)) == True = (head (xs) : quitar x (tail (xs)))
-- -- 6 
-- quitarTodos :: (Eq t) => t -> [t] -> [t]
-- quitarTodos x xs | pertenece x xs == False = xs
--                  | otherwise = quitarTodos x (quitar x (quitar x xs))
-- -- 7 
-- eliminarRepetidos :: (Eq t) => [t] -> [t]
-- eliminarRepetidos t | todosDistintos (t) == True = t
--                     | seRepiteElUltimo (t) == True = eliminarRepetidos (ultimo(t) : (quitarTodos (ultimo(t)) t ))
--                     | seRepiteElUltimo(t) == False = eliminarRepetidos (ultimo(t): principio(t))

-- eliminarRepetidos :: (Eq t) => [t] -> [t]
-- eliminarRepetidos t | todosDistintos (t) = t
--                     | seRepiteElUltimo (t)  = eliminarRepetidos (ultimo(t) : (quitarTodos (ultimo(t)) t ))
--                     | not(seRepiteElUltimo(t)) = eliminarRepetidos (ultimo(t): principio(t))
-- elR :: (Eq t) => [t] -> [t]
-- elR (x:xs) | pertenece x xs = elR (xs)
--            | otherwise = x : elR (xs)

-- -- EJERCICIO 3 --
-- --3
-- maximo :: [Int] -> Int
-- maximo t | t==[] = 0
--          | longitud(t)==1 = head(t)
--          | head (t) <= head (tail(t)) = maximo (quitar (head(t)) t) 
--          | head (t) >= head (tail(t)) = maximo (quitar (head(tail(t))) t)
-- --9
-- ordenar :: [Int] -> [Int]
-- ordenar t | t==[] = []
--           | longitud(t)==1 = t
--           | otherwise = (maximo t) : (ordenar (quitar (maximo t) t))