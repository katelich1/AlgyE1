-- EJERCICIO 1 --
longitud :: [(String,String)] -> Int
longitud t | t== [] = 0
           | otherwise = 1 + longitud (tail(t))

comparoComponentes :: [(String,String)] -> Bool
comparoComponentes s | longitud (s)==0 = False -- [] DEVUELVE TRUE
                     | fst(head(s)) == snd(head(s)) = True
                     | otherwise = comparoComponentes (tail(s))


comparoDupla :: [(String,String)] -> Bool --PONER UN NOMBRE Q DEJE EN CLARO, por ej: estarepetida (True seria q si), o NO esta repetida (True seria que no)
comparoDupla s | longitud(s)== 0 || longitud (s)==1 = False 
               | fst (head(s)) == fst (head(tail(s))) && snd(head(s))==snd(head(tail(s))) || fst (head(s)) == snd(head(tail(s))) && snd(head(s))==fst (head(tail(s))) = True
               | otherwise = comparoDupla (head(s):(tail((tail(s)))))
-- en vez de tanto fst, head, tail, etc, conviene usar por ej:
-- (a,b) (x:xs), entonces (a,b) puede llamar a sus componentes a b y a su upla (a,b), y luego x es otra upla, y xs es el resto de la lista


relacionesValidas :: [(String,String)] -> Bool
relacionesValidas (s) | longitud (s) == 0 = False -- ESTO NO VA, para [] devuelve True --
                      | ((comparoDupla (s) == False) && (comparoComponentes (s) == False)) = True
                      | otherwise = False


personas :: [(String,String)] -> [String]
personas t | t== [] = ["nadie"] --ESTO NO, [] devuelve []
           | otherwise = (fst (head(t))):[(snd (head(t)))]

pertenece :: String -> [(String,String)] -> Bool
pertenece t s | s== [] = False
              | t==fst(head(s)) || t==snd(head(s)) = True
              | otherwise = pertenece t (tail (s))

quitar :: (Eq t) => t -> [t] -> [t]
quitar x (y:ys)| x == y = ys
               | otherwise = y : quitar x ys 

-- amigosDe :: String -> [(String,String)] -> [String]
-- amigosDe t s | t=="nadie" && s==[] = ["nadie"] -- aca devuelve []
--              | pertenece t s == True = [(quitar (not pertenece t s):s)] CUALQUIER COSA ACA METI UN BOOL EN QUITAR

personaConMasAmigos :: [(String,String)] -> String
personaConMasAmigos t | t==[] = "yo"
