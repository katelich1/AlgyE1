-- EJERCICIO 1 --
fibonacci :: Int -> Int
fibonacci n | n == 0 || n == 1 = n
            | n > 0 = fibonacci (n-1) + fibonacci (n-2)

listaDeFibonacci :: Int -> Int -> [Int]
listaDeFibonacci n i | fibonacci n >= i = [fibonacci n]  
                     | otherwise = fibonacci n : listaDeFibonacci (n+1) i

-- EJERCICIO 2 --
parteEntera :: Float -> Int
parteEntera x | x >= 0 && x <1 = 0
              | x >= -1 && x<0 = -1 -- ESTE CASO BASE ES INNECESARIO -- 
              | x >= 1 = 1 + parteEntera (x-1)
              | x < -1 = -1 + parteEntera(x+1)

-- -- EJERCICIO 3 -- 
esDivisible :: Int -> Int -> Bool
esDivisible x y | abs(x)==abs(y) = True
                | abs(x)>abs(y) = esDivisible x x == esDivisible x (y+1)
                | otherwise = False
-- EJERCICIO 4 --
sumaImpares :: Int -> Int 
sumaImpares n | n==1 = 1
              | n>1 = (n-1) + n  + sumaImpares(n-1)
-- EJERCICIO 5 --
medioFact :: Int -> Int
medioFact n | n==0 = 1
            | n==(-1) = 1
            | n>0 = n*medioFact(n-2)
-- EJERCICIO 6 -- 
sumaDigitos :: Int -> Int
sumaDigitos x | x<10 = x
              | otherwise = mod x 10 + sumaDigitos ( div x 10)
-- EJERCICIO 7 --
-- IDEA: comparo los ultimos 2 digitos, saco el ultimo, comparo de nuevo, repito.
todosDigitosIguales :: Int -> Bool 
todosDigitosIguales n | n>0 && n<10 = True -- (EL REQUIERE YA ME DICE N>0, PUEDO NO PONERLO) -- 
                      | n>=10 = dameUnidad n == mod (nSU n) 10 && todosDigitosIguales (nSU n) 
                      where  nSU n = div n 10
                             dameUnidad n = mod n 10

-- nSU :: Int -> Int (otra opcion sin usar el where)
-- nSU n = div n 10

-- EJERCICIO 8 -- PROBAR A MANO ALGUN EJEMPLO Y REEMPLAZAR EN EL ASEGURA LOS DATOS PARA VERIFICAR 
cantDigitos :: Int -> Int
cantDigitos n | n<10 = 1
              | n>= 10 = 1 + cantDigitos (div n 10)

iesimoDigito :: Int -> Int -> Int
iesimoDigito n i | i==cantDigitos n =  mod n 10
                 | i<cantDigitos n = iesimoDigito ( div n 10) i

-- EJERCICIO 9 -- 
esCapicua :: Int -> Bool
esCapicua n | cantDigitos n == 1 = True
            | iesimoDigito n 1 == iesimoDigito n (cantDigitos n) = True
            | otherwise = False

-- EJERCICIO 10 --PENDIENTE ESPECIFICAR
--a
f1 :: Int -> Int
f1 n | n==0 = 1
     | n>0 = 2^n + f1 (n-1)
--b
f2 :: Int -> Int -> Int
f2 n q | q==1 = n
       | q/=1 = (div (q^(n+1)-1) (q-1)) -1
--c 
f3 :: Int -> Int -> Int
f3 n q | q==1 = 2*n
       | q/=1 = (div (q^(2*n +1) -1) (q-1)) -1
--d
f4 :: Int -> Int -> Int
f4 n q | q==1 = n+1
       | q/=1 = div (q^(2*n+1)-q^n) (q-1)

-- EJERCICIO 11 -- 
--a
factorial :: Int -> Int
factorial x | x==0 = 1
            | otherwise = x* factorial(x-1)
            
eAprox :: Int -> Float 
eAprox e | e==0 = 1        
         | otherwise = ((eAprox (e-1)) + (1/(fromIntegral (factorial (e)))))
--b
e :: Float
e = eAprox(10)
-- EJERCICIO 12 -- 
sucesionAn :: Int -> Float
sucesionAn n | n==1 = 2
             | otherwise = 2 + (1/(sucesionAn (n-1)))
raizDe2Aprox :: Int -> Float
raizDe2Aprox n = ((sucesionAn (n))-1)
-- EJERCICIO 13 -- 
funcionNM :: Int -> Int -> Float
funcionNM n m | n==1 && m==1 = 1
              | n==0 = 0
              | otherwise = funcionElevo n m + funcionNM (n-1) m
funcionElevo :: Int -> Int -> Float
funcionElevo n m | m==1 = fromIntegral n
                 | otherwise = fromIntegral n^m + funcionElevo n (m-1)
-- EJERCICIO 14 --
sumaPotencias :: Int -> Int -> Int -> Int
sumaPotencias q n m |  n==1 && m==1 = q^ fromIntegral 2
                    | otherwise = ((primeraPotencia q m) * (primeraPotencia q n))

primeraPotencia :: Int -> Int -> Int
primeraPotencia q m | m==1 = q
                    | otherwise = q^ fromIntegral (m+1) + primeraPotencia q (m-1) 

-- EJERCICIO 15 -- 
sumaRacionales :: Int -> Int -> Float
sumaRacionales n m | n==1 && m==1 = 1
                   | otherwise = ((auxiliarP n) * (auxiliarQ m))

auxiliarP :: Int -> Float
auxiliarP p | p==1 = 1
            | otherwise = fromIntegral p + auxiliarP (p-1)

auxiliarQ :: Int -> Float
auxiliarQ q | q==1 = 1
            | otherwise = ((1 / ( fromIntegral q ) +  auxiliarQ (q-1)))

-- EJERCICIO 16 -- 
-- a
menorDivisor :: Int -> Int
menorDivisor n = buscoRestoCero n 2

buscoRestoCero :: Int -> Int -> Int
buscoRestoCero n i | mod n i == 0 = i
                   | otherwise = buscoRestoCero n (i+1)
-- b
esPrimo :: Int -> Bool
esPrimo n | n==1 = False
          | otherwise = menorDivisor n == n 
--c ME AYUDE CON CHAT GPT PARA JUNTAR LOS DIVISORES, pero al final no lo use
-- juntoDivisores :: Int -> [Int]
-- juntoDivisores n = divisoresRecursivos n 2 []

-- divisoresRecursivos :: Int -> Int -> [Int] -> [Int]
-- divisoresRecursivos n i acc
--     | i > n = acc
--     | mod n i == 0 = divisoresRecursivos n (i + 1) (acc ++ [i])
--     | otherwise = divisoresRecursivos n (i + 1) acc

sonCoprimos :: Int -> Int -> Bool
sonCoprimos n m = not (buscoRestoCero n 2 == buscoRestoCero m 2 )

buscoElemento :: Int -> [Int] -> Int --REQUIERE t/=[]
buscoElemento n (x:xs) | n==1 = x
                       | otherwise = buscoElemento (n-1) (xs)

listaDePrimos :: Int -> [Int]
listaDePrimos n | esPrimo n = n : listaDePrimos (n+1)
                | otherwise = listaDePrimos (n+1)

nEsimoPrimo :: Int -> Int
nEsimoPrimo n = (buscoElemento n (listaDePrimos 2))

-- EJERCICIO 17 --
pertenece :: (Eq t) => t -> [t]-> Bool
pertenece _ [] = False
pertenece x (y:xs) | x==y =True
                   | otherwise = pertenece x xs

esFibonacci :: Int -> Bool
esFibonacci n = pertenece n (listaDeFibonacci 1 n)

-- EJERCICIO 18 --
mayorDigitoPar :: Int -> Int 
mayorDigitoPar n | (cantDigitos n == 1 && mod n 2 == 0) = n
                 | (cantDigitos n == 1 && mod n 2 /= 0) = -1
                 | maximo (listaPares n) == 0 = -1
                 | otherwise = maximo (listaPares n)

listaPares :: Int -> [Int]
listaPares n | cantDigitos n == 1 && mod n 2 == 0 = [n]
             | cantDigitos n == 1 && mod n 2 /=0 = []
             | mod (iesimoDigito n (cantDigitos n)) 2 == 0 = iesimoDigito n (cantDigitos n) : listaPares ( div n 10)
             | otherwise = listaPares (div n 10)

maximo :: [Int] -> Int
maximo [] = 0
maximo [x]=x
maximo (x:xs) | x>ultimo(xs) = x
              | x<ultimo(xs) = ultimo(x:xs)
maximo (x:y:xs)    | x>=y = maximo (x:xs)
                   | otherwise = maximo (y:xs)

ultimo :: [t] -> t
ultimo [x] = x
ultimo (_:xs) = ultimo xs

quitar :: (Eq t) => t -> [t] -> [t]
quitar x xs | pertenece x xs == False = xs
            | head (xs) == x = tail (xs)
            | pertenece x (tail (xs)) == True = (head (xs) : quitar x (tail (xs)))

longitud :: (Eq t) => [t] -> Int
longitud [] = 0
longitud (x:xs) = 1 + longitud (xs)

-- EJERCICIO 19 -- 
esSumaInicialDePrimos :: Int -> Bool
esSumaInicialDePrimos n = pertenece n (listaSumaMPrimos n)

sumaMPrimos :: Int -> Int
sumaMPrimos m | m==1 = 2
              | otherwise = sumaMPrimos (m-1) + (nEsimoPrimo m)

listaSumaMPrimos :: Int -> [Int]
listaSumaMPrimos n | n==1 = [nEsimoPrimo n] 
                   | otherwise = sumaMPrimos n : listaSumaMPrimos (n-1)
-- EJERCICIO 20 --
tomaValorMax :: Int -> Int-> Int
tomaValorMax a b | a==b = a
           | (sumaDivisores a)<(sumaDivisores b) = tomaValorMax (a+1) b
           | otherwise = tomaValorMax a (b-1)
sumaDivisores :: Int -> Int
sumaDivisores 0 = 0
sumaDivisores n = sumaDivAux n 1
sumaDivAux :: Int -> Int -> Int 
sumaDivAux n i | n==i = n
               | mod n i == 0 = i + sumaDivAux n (i+1)
               | otherwise = sumaDivAux n (i+1)

-- EJERCICIO 21 -- 
-- pitagoras :: Int -> Int -> Int -> Int
-- pitagoras _ _ 0 = 1
-- pitagoras m n r = pitagorasAux 0 0 m n r
-- pitagorasAux :: Int -> Int -> Int -> Int -> Int -> Int 
-- pitagorasAux p q limiteP limiteQ r
--  | p> limiteP = 0
--  | q> limiteQ = pitagorasAux (p+1) 0 limiteP limiteQ r
--  | pitagorasEc p q r = 1 + pitagorasAux p (q+1) limiteP limiteQ r
--  |otherwise = pitagorasAux p (q+1) limiteP limiteQ r
-- pitagorasEc :: Int -> Int -> Int -> Bool
-- pitagorasEc x y z = (x^2 + y^2) <= z^2

pitagoras :: Integer ->Integer ->Integer ->Integer
pitagoras m n r | m == -1 = 0
                | otherwise = cuantosMenores m n r + pitagoras (m-1) n r


cuantosMenores :: Integer -> Integer -> Integer -> Integer
cuantosMenores a b r    | b == -1 = 0
                        | a^2 + b^2 <= r^2 = 1 + cuantosMenores a (b-1) r
                        | otherwise = cuantosMenores a (b-1) r
                      







                      
                      
