-- practice2.hs
--
-- A second set of practice problems for the CMPT 383 Haskell quiz, in the
-- same style as practice.hs. Parts 1-5 focus on the trickier topics:
--
--   Part 1: helper functions ("go") and loops written as recursion
--   Part 2: searching lists, including infinite lists (builds up to goldbach)
--   Part 3: working out types and type-class constraints
--   Part 4: recursion that builds a new list from one or two lists
--   Part 5: writing Bool functions directly
--
-- Part 6 reviews topics you already know well (guards, foldr, point-free,
-- data types, Maybe), and Part 7 has no-coding questions.
--
-- Each function is stubbed out with "undefined" so this file loads in GHCi
-- right away. Replace each "undefined" with your own code, then reload and
-- test it against the examples in the comments:
--
--   > :load practice2.hs
--   > :reload
--
-- Rules of the game:
--   - Stick to the basic Haskell features used in the notes and example.hs.
--     No list comprehensions.
--   - Don't use a standard function that solves the problem for you (e.g.
--     don't use lookup to write mylookup).
--   - Try these without AI! Working them out yourself is how you learn.
--
-- Solutions are in practice2_sol.hs, but try each problem before looking.
-- Once you've finished, you can check all your answers at once by loading
-- practice2_sol.hs and running main: it should print a list of all True.

---------------------------------------------------------------------------
-- Part 1: Helper functions and "loops" written as recursion
---------------------------------------------------------------------------
-- Haskell has no loops. To loop, write a helper (often called go) whose
-- arguments are the loop variables, and "update" them by calling go again
-- with new values. Define go in a where clause so it can see the outer
-- function's arguments.

-- 1. countUp n returns [1,2,...,n]. Don't use [1..n]; use a helper go i that
-- starts at 1 and counts up.
-- e.g. countUp 4 = [1,2,3,4], countUp 0 = []
countUp :: Int -> [Int]
countUp n = undefined

-- 2. pairsUpTo n returns all pairs (a, b) with 1 <= a < b <= n, ordered by a
-- and then b. Use a helper go a b (two loop variables, like two nested loops).
-- e.g. pairsUpTo 3 = [(1,2),(1,3),(2,3)], pairsUpTo 1 = []
pairsUpTo :: Int -> [(Int, Int)]
pairsUpTo n = undefined

-- 3. sumPairs n target returns all pairs (a, b) with 1 <= a <= b <= n and
-- a + b == target. Note: a <= b this time, not a < b.
-- e.g. sumPairs 5 8 = [(3,5),(4,4)]
sumPairs :: Int -> Int -> [(Int, Int)]
sumPairs n target = undefined

-- 4. Like triples from the problem set: addTriples n returns all (a, b, c)
-- with 1 <= a < b < c <= n and a + b == c. Use a helper go a b c.
-- e.g. addTriples 5 = [(1,2,3),(1,3,4),(1,4,5),(2,3,5)]
addTriples :: Int -> [(Int, Int, Int)]
addTriples n = undefined

-- 5. Reverse a list using a helper go with an *accumulator*: go xs acc moves
-- elements from xs onto the front of acc, one at a time. Don't use reverse
-- or ++.
-- e.g. rev [1,2,3] = [3,2,1]
--      (go [1,2,3] [] = go [2,3] [1] = go [3] [2,1] = ...)
rev :: [a] -> [a]
rev xs = undefined

-- 6. digits n returns the digits of a non-negative number. Hint: n `mod` 10
-- is the last digit, and n `div` 10 is everything before it.
-- e.g. digits 1234 = [1,2,3,4], digits 0 = [0]
digits :: Int -> [Int]
digits n = undefined

-- 7. The Collatz rule: if n is even, the next number is n / 2; if it's odd,
-- the next number is 3n + 1. collatzSteps n returns how many steps it takes
-- to reach 1. Use guarded equations.
-- e.g. collatzSteps 6 = 8   (6,3,10,5,16,8,4,2,1)
--      collatzSteps 1 = 0
collatzSteps :: Int -> Int
collatzSteps n = undefined

---------------------------------------------------------------------------
-- Part 2: Searching lists (including infinite ones)
---------------------------------------------------------------------------
-- Useful patterns:
--   head (filter p xs)       -- first element that satisfies p
--   head (dropWhile p xs)    -- first element that does NOT satisfy p
--   takeWhile p xs           -- elements up to the first failure
-- Laziness means these work on infinite lists, as long as an answer exists.

-- isPrime and primes, as in example.hs
isPrime :: Int -> Bool
isPrime n = n > 1 && all nonDivisor candidates
            where nonDivisor d = n `mod` d /= 0
                  leqSquare d  = d * d <= n
                  candidates   = takeWhile leqSquare [2..]

primes :: [Int]
primes = filter isPrime [2..]

-- 8. firstWhere p xs returns Just the first element of xs that satisfies p,
-- or Nothing if there isn't one. Use plain recursion.
-- e.g. firstWhere even [1,3,4,5] = Just 4, firstWhere even [1,3] = Nothing,
--      firstWhere (> 100) [1..] = Just 101
firstWhere :: (a -> Bool) -> [a] -> Maybe a
firstWhere p xs = undefined

-- 9. firstBigSquare n returns the first perfect square that is bigger than
-- n. Use an infinite list of squares.
-- e.g. firstBigSquare 50 = 64, firstBigSquare 49 = 64
firstBigSquare :: Int -> Int
firstBigSquare n = undefined

-- 10. nextPrime n returns the smallest prime bigger than n. Use primes.
-- e.g. nextPrime 10 = 11, nextPrime 13 = 17
nextPrime :: Int -> Int
nextPrime n = undefined

-- 11. goldbach, step by step (this is practice.hs question 31):
--
--   a. primesUpTo n returns all the primes <= n.
--      e.g. primesUpTo 20 = [2,3,5,7,11,13,17,19]
--
--   b. goldbachAll n returns all pairs of primes (p, q) with p <= q and
--      p + q == n. Hint: if p is prime, then q must be n - p, so you only
--      need to try each prime p up to n `div` 2 and check if n - p is prime.
--      Use filter and map.
--      e.g. goldbachAll 28 = [(5,23),(11,17)]
--
--   c. goldbach n returns the first pair from goldbachAll.
--      e.g. goldbach 28 = (5,23), goldbach 4 = (2,2)
primesUpTo :: Int -> [Int]
primesUpTo n = undefined

goldbachAll :: Int -> [(Int, Int)]
goldbachAll n = undefined

goldbach :: Int -> (Int, Int)
goldbach n = undefined

-- 12. Twin primes are pairs of primes that differ by 2. Define twinPrimes to
-- be the infinite list of all twin prime pairs, using primes, filter, and map.
-- e.g. take 4 twinPrimes = [(3,5),(5,7),(11,13),(17,19)]
twinPrimes :: [(Int, Int)]
twinPrimes = undefined

-- 13. position x xs returns Just the index (starting at 0) of the first x in
-- xs, or Nothing if x isn't there. Use a helper go i that tracks the index.
-- e.g. position 'c' "abcd" = Just 2, position 9 [1,2,3] = Nothing
position :: Eq a => a -> [a] -> Maybe Int
position x xs = undefined

---------------------------------------------------------------------------
-- Part 3: Types and type classes
---------------------------------------------------------------------------

-- 14. Give the most general type of each of the following. Work it out
-- yourself before checking with :type in GHCi.
--
--   a. map fst
--   b. filter even
--   c. \x y -> x == y
--   d. \x -> x > 0
--   e. zip [1,2,3]
--   f. take 3
--   g. \f x -> f (f x)
--   h. head . tail
--
-- Hint for a, b, e, f: these are partly applied. Write out the full type of
-- the function first, then cross off the arguments that have been given.

{-
14. Answers

-}

-- 15. Each function below is already written, but it's missing its type
-- signature. Write the most general signature above each one, including any
-- constraints it needs (Eq, Ord, Num, Show, ...). Then check with :type.
--
-- Ask yourself: which operations are used on the type variable? == needs Eq,
-- < and > need Ord, + and number literals need Num, show needs Show.

largest x y = if x > y then x else y

allEqual []       = True
allEqual [_]      = True
allEqual (x:y:ys) = x == y && allEqual (y:ys)

sumSquares xs = sum (map (^ 2) xs)

showAll xs = map show xs

countPositive xs = length (filter (> 0) xs)

---------------------------------------------------------------------------
-- Part 4: Recursion that builds lists
---------------------------------------------------------------------------
-- Pattern: handle the empty case(s), then for (x:xs) put something on the
-- front of the recursive result:  x : recursiveCall xs

-- 16. interleave xs ys alternates elements from xs and ys. When one list runs
-- out, the rest of the other list is added on the end.
-- e.g. interleave [1,2,3] [10,20,30,40] = [1,10,2,20,3,30,40]
interleave :: [a] -> [a] -> [a]
interleave xs ys = undefined

-- 17. your own version of zipWith: it combines two lists using a function,
-- stopping when either list runs out.
-- e.g. myzipWith (+) [1,2,3] [10,20,30] = [11,22,33]
myzipWith :: (a -> b -> c) -> [a] -> [b] -> [c]
myzipWith f xs ys = undefined

-- 18. mylookup key pairs returns Just the value paired with key, or Nothing
-- if key isn't there. Hint: you can pattern match a pair inside a list:
-- ((k, v):rest)
-- e.g. mylookup 2 [(1,"one"),(2,"two")] = Just "two"
--      mylookup 3 [(1,"one")] = Nothing
mylookup :: Eq k => k -> [(k, v)] -> Maybe v
mylookup key pairs = undefined

-- 19. removeAll x xs removes every x from xs. Use plain recursion.
-- e.g. removeAll 'a' "banana" = "bnn"
removeAll :: Eq a => a -> [a] -> [a]
removeAll x xs = undefined

-- 20. your own version of concat, using plain recursion and ++
-- e.g. myconcat [[1,2],[3],[]] = [1,2,3]
myconcat :: [[a]] -> [a]
myconcat xss = undefined

---------------------------------------------------------------------------
-- Part 5: Writing Bool functions directly
---------------------------------------------------------------------------

-- 21. Each function below works, but it uses if-then-else or guards just to
-- return True or False. A comparison like x == y is already a Bool, so you
-- can return it directly. Rewrite each one as a single expression with no if
-- and no guards.

isTeen :: Int -> Bool
isTeen n = if n >= 13 && n <= 19 then True else False

isTeen' :: Int -> Bool
isTeen' n = undefined

isPalindrome :: Eq a => [a] -> Bool
isPalindrome lst | reverse lst == lst = True
                 | otherwise          = False

isPalindrome' :: Eq a => [a] -> Bool
isPalindrome' lst = undefined

bothEven :: Int -> Int -> Bool
bothEven x y | even x    = if even y then True else False
             | otherwise = False

bothEven' :: Int -> Int -> Bool
bothEven' x y = undefined

---------------------------------------------------------------------------
-- Part 6: Review
---------------------------------------------------------------------------

-- 22. waterState c returns "ice" if c is below 0, "water" if it's from 0 to
-- 99, and "steam" if it's 100 or more. Use guarded equations.
-- e.g. waterState (-5) = "ice", waterState 50 = "water", waterState 100 =
-- "steam"
waterState :: Int -> String
waterState c = undefined

-- 23. Implement each of these using foldr (no explicit recursion):
--   myproduct xs    -- multiplies all the numbers; myproduct [] = 1
--   countTrue bs    -- how many True values are in the list
--   myconcat' xss   -- same as myconcat
--   anyNegative xs  -- True if any number is < 0
-- e.g. myproduct [2,3,4] = 24, countTrue [True,False,True] = 2,
--      myconcat' ["ab","","c"] = "abc", anyNegative [1,-2,3] = True
myproduct :: [Int] -> Int
myproduct xs = undefined

countTrue :: [Bool] -> Int
countTrue bs = undefined

myconcat' :: [[a]] -> [a]
myconcat' xss = undefined

anyNegative :: [Int] -> Bool
anyNegative xs = undefined

-- 24. Write these as one-line *point-free* functions using composition (.):
--
--   countVowels s returns how many lowercase vowels (a, e, i, o, u) are in s.
--   Hint: (`elem` "aeiou") is a section.
--   e.g. countVowels "haskell is fun" = 4
--
--   totalLength lst returns the total number of characters in a list of
--   strings
--   e.g. totalLength ["ab","cde",""] = 5
--
--   doubleKeepBig lst doubles every number, then keeps only the results
--   bigger than 10
--   e.g. doubleKeepBig [3,6,8] = [12,16]
countVowels :: String -> Int
countVowels = undefined

totalLength :: [String] -> Int
totalLength = undefined

doubleKeepBig :: [Int] -> [Int]
doubleKeepBig = undefined

-- 25. Declare a data type Coin with constructors Penny, Nickel, Dime, and
-- Quarter, deriving Eq and Show. Write value, which returns a coin's value in
-- cents, and a point-free totalValue for a list of coins.
-- e.g. value Dime = 10, totalValue [Quarter, Dime, Penny, Penny] = 37
--
-- (Uncomment these lines once you've declared Coin.)

-- value :: Coin -> Int
-- value c = undefined

-- totalValue :: [Coin] -> Int
-- totalValue = undefined

-- 26. Here's a data type whose constructors hold values. Write toCelsius
-- (C = (F - 32) * 5 / 9), and then isFreezing, which is True if a temperature
-- is at or below 0 Celsius. Use toCelsius in isFreezing.
-- e.g. toCelsius (Fahrenheit 212) = 100.0, isFreezing (Fahrenheit 32) = True
data Temp = Celsius Float | Fahrenheit Float
  deriving Show

toCelsius :: Temp -> Float
toCelsius t = undefined

isFreezing :: Temp -> Bool
isFreezing t = undefined

-- 27. safeIndex xs n returns Just the element at index n (starting at 0), or
-- Nothing if n is out of range (including negative n). Don't use !!.
-- e.g. safeIndex "abc" 1 = Just 'b', safeIndex "abc" 5 = Nothing
safeIndex :: [a] -> Int -> Maybe a
safeIndex xs n = undefined

---------------------------------------------------------------------------
-- Part 7: No coding: predict and explain
---------------------------------------------------------------------------

-- 28. Without running GHCi, work out what each expression evaluates to:
--
--   a. map fst [(1,'a'),(2,'b')]
--   b. filter (\(a,b) -> a < b) [(1,2),(3,1),(2,5)]
--   c. take 3 (filter isPrime [20..])
--   d. head (dropWhile (< 10) (map (* 3) [1..]))
--   e. foldr (\x acc -> x : x : acc) [] [1,2]
--   f. (map (* 2) . filter even) [1..6]
--   g. takeWhile (/= ' ') "hello world"
--   h. go 4 1, where
--        go 0 acc = acc
--        go n acc = go (n - 1) (acc * n)

{-
28. Answers

-}

-- 29. Explain what's wrong with each of these, and how to fix it:
--
--   a. lessThan :: a -> a -> Bool
--      lessThan x y = x < y
--
--   b. countdown :: Int -> [Int]
--      countdown n = n : countdown (n - 1)
--      -- meant to give countdown 3 = [3,2,1]
--
--   c. firstEven :: [Int] -> Int
--      firstEven xs = head (filter even xs)
--      -- what happens with firstEven [1,3,5]?
--
--   d. secondLast :: [a] -> a
--      secondLast (_:xs) = secondLast xs
--      secondLast [x,_]  = x

{-
29. Answers

-}
