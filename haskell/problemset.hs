-- Question 4

doublePositive :: [Int] -> [Int]
doublePositive = map (* 2)

onlyEvens :: [Int] -> [Int]
onlyEvens = filter even


myPower :: Int -> Int -> Int
myPower _    0  = 1                          -- base case: anything^0 = 1
myPower base ex = base * myPower base (ex - 1)