-- practice2_sol.hs
--
-- Solutions to practice2.hs. Try each problem in practice2.hs before looking!

---------------------------------------------------------------------------
-- Part 1: Helper functions and "loops" written as recursion
---------------------------------------------------------------------------

-- 1.
countUp :: Int -> [Int]
countUp n = go 1
  where go i | i > n     = []
             | otherwise = i : go (i + 1)

-- 2.
pairsUpTo :: Int -> [(Int, Int)]
pairsUpTo n = go 1 2
  where go a b | a >= n    = []                  -- outer loop done
               | b > n     = go (a + 1) (a + 2)  -- next a, reset b
               | otherwise = (a, b) : go a (b + 1)

-- 3.
sumPairs :: Int -> Int -> [(Int, Int)]
sumPairs n target = go 1 1
  where go a b | a > n            = []
               | b > n            = go (a + 1) (a + 1)
               | a + b == target  = (a, b) : go a (b + 1)
               | otherwise        = go a (b + 1)

-- 4.
addTriples :: Int -> [(Int, Int, Int)]
addTriples n = go 1 2 3
  where go a b c | a > n      = []
                 | b > n      = go (a + 1) (a + 2) (a + 3)
                 | c > n      = go a (b + 1) (b + 2)
                 | a + b == c = (a, b, c) : go a b (c + 1)
                 | otherwise  = go a b (c + 1)

-- 5. acc holds the reversed part built so far
rev :: [a] -> [a]
rev xs = go xs []
  where go [] acc     = acc
        go (y:ys) acc = go ys (y : acc)

-- 6.
digits :: Int -> [Int]
digits n | n < 10    = [n]
         | otherwise = digits (n `div` 10) ++ [n `mod` 10]

-- 7.
collatzSteps :: Int -> Int
collatzSteps 1 = 0
collatzSteps n | even n    = 1 + collatzSteps (n `div` 2)
               | otherwise = 1 + collatzSteps (3 * n + 1)

---------------------------------------------------------------------------
-- Part 2: Searching lists (including infinite ones)
---------------------------------------------------------------------------

isPrime :: Int -> Bool
isPrime n = n > 1 && all nonDivisor candidates
            where nonDivisor d = n `mod` d /= 0
                  leqSquare d  = d * d <= n
                  candidates   = takeWhile leqSquare [2..]

primes :: [Int]
primes = filter isPrime [2..]

-- 8.
firstWhere :: (a -> Bool) -> [a] -> Maybe a
firstWhere _ [] = Nothing
firstWhere p (x:xs) | p x       = Just x
                    | otherwise = firstWhere p xs

-- 9. dropWhile skips the small ones; head takes the first one left
firstBigSquare :: Int -> Int
firstBigSquare n = head (dropWhile (<= n) (map (^ 2) [1..]))

-- 10.
nextPrime :: Int -> Int
nextPrime n = head (dropWhile (<= n) primes)

-- 11a.
primesUpTo :: Int -> [Int]
primesUpTo n = takeWhile (<= n) primes

-- 11b. only try p up to n/2 so that p <= q; q is then n - p
goldbachAll :: Int -> [(Int, Int)]
goldbachAll n = map (\p -> (p, n - p)) (filter (\p -> isPrime (n - p)) (primesUpTo (n `div` 2)))

-- 11c.
goldbach :: Int -> (Int, Int)
goldbach n = head (goldbachAll n)

-- 12. keep each prime p where p + 2 is also prime
twinPrimes :: [(Int, Int)]
twinPrimes = map (\p -> (p, p + 2)) (filter (\p -> isPrime (p + 2)) primes)

-- 13. i is the index of the element we're looking at
position :: Eq a => a -> [a] -> Maybe Int
position x xs = go 0 xs
  where go _ [] = Nothing
        go i (y:ys) | y == x    = Just i
                    | otherwise = go (i + 1) ys

---------------------------------------------------------------------------
-- Part 3: Types and type classes
---------------------------------------------------------------------------

{-
14. Answers
      a. map fst           :: [(a, b)] -> [a]
           map needs a function (a -> b) and a list; fst :: (x, y) -> x fills
           in the function, so what's left is the *list* argument: a list of
           pairs.
      b. filter even       :: Integral a => [a] -> [a]
           even needs Integral (whole-number types like Int and Integer).
      c. \x y -> x == y    :: Eq a => a -> a -> Bool
      d. \x -> x > 0       :: (Ord a, Num a) => a -> Bool
           > needs Ord; the literal 0 needs Num.
      e. zip [1,2,3]       :: Num a => [b] -> [(a, b)]
      f. take 3            :: [a] -> [a]
      g. \f x -> f (f x)   :: (a -> a) -> a -> a
           f's output is fed back into f, so its input and output types match.
      h. head . tail       :: [a] -> a

    GHCi may pick different variable names (e.g. [(b1, b2)] -> [b1] or
    (t -> t) -> t -> t). The names don't matter, only the shape.

    Rule of thumb: a constraint is needed only when a *type variable* is used
    with a class operation (==, <, +, show, ...). With a concrete type like
    Int, no constraint is needed.
-}

-- 15.
largest :: Ord a => a -> a -> a
largest x y = if x > y then x else y

allEqual :: Eq a => [a] -> Bool
allEqual []       = True
allEqual [_]      = True
allEqual (x:y:ys) = x == y && allEqual (y:ys)

sumSquares :: Num a => [a] -> a
sumSquares xs = sum (map (^ 2) xs)

showAll :: Show a => [a] -> [String]
showAll xs = map show xs

countPositive :: (Ord a, Num a) => [a] -> Int
countPositive xs = length (filter (> 0) xs)

---------------------------------------------------------------------------
-- Part 4: Recursion that builds lists
---------------------------------------------------------------------------

-- 16.
interleave :: [a] -> [a] -> [a]
interleave [] ys         = ys
interleave xs []         = xs
interleave (x:xs) (y:ys) = x : y : interleave xs ys

-- 17.
myzipWith :: (a -> b -> c) -> [a] -> [b] -> [c]
myzipWith _ [] _          = []
myzipWith _ _ []          = []
myzipWith f (x:xs) (y:ys) = f x y : myzipWith f xs ys

-- 18.
mylookup :: Eq k => k -> [(k, v)] -> Maybe v
mylookup _ [] = Nothing
mylookup key ((k, v):rest) | key == k  = Just v
                           | otherwise = mylookup key rest

-- 19.
removeAll :: Eq a => a -> [a] -> [a]
removeAll _ [] = []
removeAll x (y:ys) | x == y    = removeAll x ys
                   | otherwise = y : removeAll x ys

-- 20.
myconcat :: [[a]] -> [a]
myconcat []       = []
myconcat (xs:xss) = xs ++ myconcat xss

---------------------------------------------------------------------------
-- Part 5: Writing Bool functions directly
---------------------------------------------------------------------------

-- 21. a comparison already *is* a Bool, so just return it
isTeen :: Int -> Bool
isTeen n = if n >= 13 && n <= 19 then True else False

isTeen' :: Int -> Bool
isTeen' n = n >= 13 && n <= 19

isPalindrome :: Eq a => [a] -> Bool
isPalindrome lst | reverse lst == lst = True
                 | otherwise          = False

isPalindrome' :: Eq a => [a] -> Bool
isPalindrome' lst = reverse lst == lst

bothEven :: Int -> Int -> Bool
bothEven x y | even x    = if even y then True else False
             | otherwise = False

bothEven' :: Int -> Int -> Bool
bothEven' x y = even x && even y

---------------------------------------------------------------------------
-- Part 6: Review
---------------------------------------------------------------------------

-- 22.
waterState :: Int -> String
waterState c | c < 0     = "ice"
             | c < 100   = "water"
             | otherwise = "steam"

-- 23.
myproduct :: [Int] -> Int
myproduct xs = foldr (*) 1 xs

countTrue :: [Bool] -> Int
countTrue bs = foldr (\b acc -> if b then 1 + acc else acc) 0 bs

myconcat' :: [[a]] -> [a]
myconcat' xss = foldr (++) [] xss

anyNegative :: [Int] -> Bool
anyNegative xs = foldr (\x acc -> x < 0 || acc) False xs

-- 24.
countVowels :: String -> Int
countVowels = length . filter (`elem` "aeiou")

totalLength :: [String] -> Int
totalLength = sum . map length

doubleKeepBig :: [Int] -> [Int]
doubleKeepBig = filter (> 10) . map (* 2)

-- 25.
data Coin = Penny | Nickel | Dime | Quarter
  deriving (Eq, Show)

value :: Coin -> Int
value Penny   = 1
value Nickel  = 5
value Dime    = 10
value Quarter = 25

totalValue :: [Coin] -> Int
totalValue = sum . map value

-- 26.
data Temp = Celsius Float | Fahrenheit Float
  deriving Show

toCelsius :: Temp -> Float
toCelsius (Celsius c)    = c
toCelsius (Fahrenheit f) = (f - 32) * 5 / 9

isFreezing :: Temp -> Bool
isFreezing t = toCelsius t <= 0

-- 27.
safeIndex :: [a] -> Int -> Maybe a
safeIndex [] _ = Nothing
safeIndex (x:xs) n | n < 0     = Nothing
                   | n == 0    = Just x
                   | otherwise = safeIndex xs (n - 1)

---------------------------------------------------------------------------
-- Part 7: No coding: predict and explain
---------------------------------------------------------------------------

{-
28. Answers
      a. [1,2]
      b. [(1,2),(2,5)]        -- keeps the pairs where the first is smaller
      c. [23,29,31]           -- laziness: only checks until 3 primes are found
      d. 12                   -- [3,6,9,12,...]: drop 3,6,9; the first left is 12
      e. [1,1,2,2]            -- 1 : 1 : (2 : 2 : [])
      f. [4,8,12]             -- filter even first: [2,4,6], then double
      g. "hello"
      h. 24                   -- go 4 1 = go 3 4 = go 2 12 = go 1 24 = go 0 24 = 24

29. Answers
      a. x < y needs Ord, but the signature says a can be *any* type. Some
         types can't be compared, so GHC rejects it.
         Fix: lessThan :: Ord a => a -> a -> Bool

      b. There's no base case, so countdown never stops: countdown 3 =
         [3,2,1,0,-1,-2,...] forever.
         Fix: add  countdown 0 = []  as the first equation.

      c. If there are no even numbers, filter returns [] and head [] crashes.
         Fix: return a Maybe:
           firstEven :: [Int] -> Maybe Int
           firstEven xs = firstWhere even xs     -- from question 8

      d. Patterns are tried top to bottom, and (_:xs) matches *every*
         non-empty list, including two-element ones. So [x,_] is never
         reached, the recursion runs down to [], and there's no equation for
         [], so it crashes.
         Fix: swap the two equations so [x,_] is checked first.
-}

---------------------------------------------------------------------------
-- Self-check: > main  should print all True
---------------------------------------------------------------------------

main :: IO ()
main = print
  [ countUp 4 == [1,2,3,4], countUp 0 == []
  , pairsUpTo 3 == [(1,2),(1,3),(2,3)], pairsUpTo 1 == []
  , sumPairs 5 8 == [(3,5),(4,4)]
  , addTriples 5 == [(1,2,3),(1,3,4),(1,4,5),(2,3,5)]
  , rev [1,2,3] == [3,2,1], rev "" == ""
  , digits 1234 == [1,2,3,4], digits 0 == [0]
  , collatzSteps 6 == 8, collatzSteps 1 == 0
  , firstWhere even [1,3,4,5] == Just 4, firstWhere even [1,3] == Nothing
  , firstWhere (> 100) [1..] == Just 101
  , firstBigSquare 50 == 64, firstBigSquare 49 == 64
  , nextPrime 10 == 11, nextPrime 13 == 17
  , primesUpTo 20 == [2,3,5,7,11,13,17,19]
  , goldbachAll 28 == [(5,23),(11,17)]
  , goldbach 28 == (5,23), goldbach 4 == (2,2)
  , take 4 twinPrimes == [(3,5),(5,7),(11,13),(17,19)]
  , position 'c' "abcd" == Just 2, position 9 [1,2,3] == Nothing
  , largest 3 7 == 7, allEqual "aaa", not (allEqual [1,2])
  , sumSquares [1,2,3] == 14, showAll [1,2] == ["1","2"]
  , countPositive [-1,2,3] == 2
  , interleave [1,2,3] [10,20,30,40] == [1,10,2,20,3,30,40]
  , myzipWith (+) [1,2,3] [10,20,30] == [11,22,33]
  , mylookup 2 [(1,"one"),(2,"two")] == Just "two"
  , mylookup 3 [(1,"one")] == Nothing
  , removeAll 'a' "banana" == "bnn"
  , myconcat [[1,2],[3],[]] == [1,2,3]
  , all (\n -> isTeen n == isTeen' n) [0..30]
  , all (\s -> isPalindrome s == isPalindrome' s) ["", "a", "ab", "aba", "abca"]
  , all (\x -> all (\y -> bothEven x y == bothEven' x y) [0..4]) [0..4]
  , map waterState [-5, 0, 50, 99, 100] == ["ice","water","water","water","steam"]
  , myproduct [2,3,4] == 24, myproduct [] == 1
  , countTrue [True,False,True] == 2
  , myconcat' ["ab","","c"] == "abc"
  , anyNegative [1,-2,3], not (anyNegative [])
  , countVowels "haskell is fun" == 4
  , totalLength ["ab","cde",""] == 5
  , doubleKeepBig [3,6,8] == [12,16]
  , value Dime == 10, totalValue [Quarter, Dime, Penny, Penny] == 37
  , toCelsius (Fahrenheit 212) == 100.0, toCelsius (Celsius 5) == 5.0
  , isFreezing (Fahrenheit 32), not (isFreezing (Celsius 1))
  , safeIndex "abc" 1 == Just 'b', safeIndex "abc" 5 == Nothing
  , safeIndex "abc" (-1) == Nothing
  -- question 28
  , map fst [(1,'a'),(2,'b')] == [1,2]
  , filter (\(a,b) -> a < b) [(1,2),(3,1),(2,5)] == [(1,2),(2,5)]
  , take 3 (filter isPrime [20..]) == [23,29,31]
  , head (dropWhile (< 10) (map (* 3) [1..])) == 12
  , foldr (\x acc -> x : x : acc) [] [1,2] == [1,1,2,2]
  , (map (* 2) . filter even) [1..6] == [4,8,12]
  , takeWhile (/= ' ') "hello world" == "hello"
  , let go 0 acc = acc; go n acc = go (n - 1) (acc * n) in go 4 1 == 24
  ]
