-- -- EJERCICIO 2 --
--a
absoluto :: Int -> Int
absoluto x | x<0 = -x
           | otherwise = x
-- b
maximoAbsoluto :: Int -> Int -> Int
maximoAbsoluto a b | absoluto(a) > absoluto(b) = absoluto(a)
                   | absoluto(a) < absoluto(b) = absoluto(b)
                   | absoluto(a) == absoluto(b) = absoluto(a)
-- c
maximo3 :: Int -> Int -> Int-> Int 
maximo3 x y z | x>=y && x>=z = x
              | y>=x && y>=z = y 
              | otherwise = z
--d
algunoEs0 :: Float -> Float -> Bool
algunoEs0 x y | x==0 || y==0 = True
              | otherwise = False
--con pattern matching:
algunoEs02 :: Float -> Float -> Bool
algunoEs02  x y = x==0 || y==0
-- e
ambosSon0 :: Float -> Float -> Bool
ambosSon0 x y |x==0 && y==0 = True
              | otherwise = False
-- con pattern matching
son02 :: Float ->Float -> Bool
son02 x y = x==0 && y==0
-- f 
mismoIntervalo :: Float -> Float -> Bool
mismoIntervalo x y | x<=3 && y<=3 = True
                   | x<=7 && y<=7 && x>3 && y>3 = True
                   | x>7 && y>7 = True
                   | otherwise = False
-- g
sumaDistintos :: Int -> Int -> Int -> Int 
sumaDistintos x y z | x /= z && x /= y && z /= y = x + y + z
                    | x == y && x /= z || x /= y && z == y = x + z
                    | x /= y && x == z = x + y
--h
esMultiploDe :: Int -> Int -> Bool
esMultiploDe x y | mod y x == 0 = True
                 | otherwise = False
--i
digitoUnidades :: Int -> Int 
digitoUnidades x | x>=0 = mod x 10
                 | x<0 = mod (absoluto x) 10
--j
digitoDecenas :: Int -> Int 
digitoDecenas x = div (mod (absoluto x) 100) 10
-- EJERCICIO 3 --
estanRelacionados :: Int -> Int -> Bool
estanRelacionados a b  | a/=0 && b/=0 && -(div a b)*b == -a = True
                       | otherwise = False
-- EJERCICIO 4 --
--a
prodInt :: (Float,Float) -> (Float,Float) -> (Float,Float)
prodInt (x,y) (a,b) = (x*a,y*b)
--b
todoMenor2 :: (Float,Float) -> (Float,Float) -> Bool
todoMenor2 (a,b) (c,d)| fst(a,b)<fst(c,d) && snd(a,b)<snd(c,d) = True 
                      | otherwise = False  
--c
distanciaPuntos :: (Float,Float) -> (Float,Float) -> Float
distanciaPuntos (a,b) (x,y) = sqrt ((a-x)*(a-x)+(b-y)*(b-y)) 
-- d
sumaTerna :: (Int,Int,Int) -> Int
sumaTerna (x,y,z) = x+y+z
--e
sumarSoloMultiplos :: (Int,Int,Int) -> Int -> Int
sumarSoloMultiplos (x,y,z) a | esMultiploDe a y && esMultiploDe a x && esMultiploDe a z = x+y+z
                             | esMultiploDe a y && esMultiploDe a x = y+x
                             | esMultiploDe a y && esMultiploDe a z = y+z
                             | esMultiploDe a x && esMultiploDe a z = x+z
                             | otherwise = 0
--f
posPrimerPar :: (Int,Int,Int) -> Int
posPrimerPar (a,b,c) | mod a 2 == 0 = 1
                     | mod b 2 == 0 = 2
                     | mod c 2 == 0 = 3
                     | otherwise = 4
--g
crearPar :: t1 -> t2 -> (t1,t2)
crearPar t1 t2 = (t1,t2)
-- h
invertir :: (t1,t2) -> (t2,t1)
invertir (t1,t2)=(t2,t1)
-- EJERCICIO 5 -- 
f :: Int-> Int
f n | n<=7 = n*n
    | n>7 = 2*n -1
g :: Int -> Int
g n | mod n 2==0 = div n 2
    | otherwise = 3*n +1
todosMenores :: (Int,Int,Int) -> Bool
todosMenores (a,b,c) = f(a)>g(a) && f(b)>g(b) && f(c)>g(c)
-- EJERCICIO 6 --
bisiesto :: Int -> Bool
bisiesto x | (mod x 4 /= 0) || (mod x 100 == 0 && mod x 400 /= 0) = False
           | otherwise = True

bisiesto2 :: Int -> Bool
bisiesto2 x | mod x 100 == 0 = mod x 400 == 0
            | otherwise = mod x 4 == 0

-- EJERCICIO 7 --
absoluto2 :: Float -> Float
absoluto2 x | x<0 = -x
           | otherwise = x

distanciaManhattan :: (Float,Float,Float) -> (Float,Float,Float) -> Float
distanciaManhattan (a,b,c) (x,y,z) = absoluto2(a-x) + absoluto2(b-y) + absoluto2(c-z) 

-- EJERCICIO 8 --
sumaUltimosDigitos :: Int -> Int
sumaUltimosDigitos a = digitoDecenas(a) + digitoUnidades(a)

comparar :: Int -> Int -> Int
comparar x y | sumaUltimosDigitos(x) < sumaUltimosDigitos(y) = 1
             | sumaUltimosDigitos(x) > sumaUltimosDigitos(y) = -1
             | sumaUltimosDigitos(x) == sumaUltimosDigitos(y) = 0
-- EJERCICIO 9 --
--a: recibe un numero real n, si n es igual a 0 la funcion devuelve 1, sino devuelve 0.
--b: recibe un numero real n, si n es igual a 1 devuelve 15, si n es igual a -1 devuelve -15
--c: recibe un numero real n, si n es menor o igual a 9 devuelve 7, si es mayor o igual a 3 devuelve 5
--d: recibe dos numeros reales x e y, y devuelve el promedio
--e: recibe una dupla de reales y devuelve el promedio de sus elementos
--f: recibe un real y un entero y devuelve True si, y solo si, la parte entera del real es igual al entero