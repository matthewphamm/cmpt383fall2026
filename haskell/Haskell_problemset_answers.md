# Haskell Problem Set — Answer Key

Study tip: try each question yourself first, then check here. Each answer has
the **solution**, a **how it works** note, and **common mistakes** where they help.

---

## Question 1: Predicting output

| Expression | Result | Why |
|---|---|---|
| `take 3 (drop 2 [10,20,30,40,50,60])` | `[30,40,50]` | `drop 2` → `[30,40,50,60]`, then `take 3` → first three |
| `reverse (tail "haskell")` | `"lleksa"` | `tail` drops the head → `"askell"`, then reversed |
| `zip [1,2,3] "xyz"` | `[(1,'x'),(2,'y'),(3,'z')]` | pairs elements by position; a `String` is a `[Char]` |

**Remember:**
- Work from the **innermost** expression outward.
- `zip` stops at the shorter list: `zip [1,2,3] "xy"` → `[(1,'x'),(2,'y')]`.
- `tail` of an empty list is a runtime error.

---

## Question 2: Second-to-last

```haskell
secondLast :: [a] -> a
secondLast [x, _]  = x                -- exactly two elements left: take the first
secondLast (_:xs)  = secondLast xs    -- otherwise drop the head and recurse
```

**How it works:** `[x, _]` matches a list of *exactly* two elements. Pattern
order matters: the two-element case must come first, or `(_:xs)` would match
it and recurse past the answer.

```haskell
secondLast [1,2,3,4]
= secondLast [2,3,4]
= secondLast [3,4]      -- matches [x,_]
= 3
```

**Alternatives** (also no `!!`):
```haskell
secondLast lst = head (tail (reverse lst))
secondLast lst = last (init lst)
```

**Type:** `[a] -> a`: it works on any list type, so the type variable `a` makes it as general as possible.

---

## Question 3: Working out types

| Expression | Type | Reasoning |
|---|---|---|
| a. `('a', True, "cat")` | `(Char, Bool, String)` | a 3-tuple; `"cat"` is a `String` (same as `[Char]`) |
| b. `(:)` | `a -> [a] -> [a]` | "cons": puts an element on the front of a list of the same type |
| c. `\x y -> x : y` | `a -> [a] -> [a]` | the same as `(:)`: `x` is an element, `y` is a list of that element type |
| d. `filter` | `(a -> Bool) -> [a] -> [a]` | takes a predicate, a list, and returns the elements that pass |

**Tips:**
- `String` and `[Char]` are the same type, so either answer is correct.
- Wrapping an operator in parentheses, as in `(:)` or `(+)`, turns it into a normal prefix function.
- (c) shows that a lambda which only calls an operator has the same type as the operator.

---

## Question 4: Currying

**Explanation (for a C++ programmer):**

In Haskell, **every function takes exactly one argument**. A "two-argument"
function like `add x y` is really a function that takes `x` and **returns a new
function** that waits for `y`. That is currying. The type shows it:

```haskell
add :: Int -> Int -> Int      -- read as: Int -> (Int -> Int)
add x y = x + y
```

So you can give a function **fewer arguments than it expects** (*partial
application*) and you get back a new function that remembers the arguments
already given. It is like a C++ lambda that captures a value, except you
don't have to write the lambda yourself.

```haskell
add5 = add 5        -- add5 :: Int -> Int
add5 10             -- 15
```

Function application associates to the **left**: `add 5 10` means `(add 5) 10`.

**Examples with `map` and `filter`:**

```haskell
-- map :: (a -> b) -> [a] -> [b]
doubleAll :: [Int] -> [Int]
doubleAll = map (*2)          -- map given only its function argument

> doubleAll [1,2,3]
[2,4,6]

-- filter :: (a -> Bool) -> [a] -> [a]
onlyEvens :: [Int] -> [Int]
onlyEvens = filter even       -- filter given only its predicate

> onlyEvens [1,2,3,4,5,6]
[2,4,6]
```

In both cases the list argument is missing, so the result is a new function from
lists to lists.

---

## Question 5: Grading with guards

```haskell
letterGrade :: Int -> String
letterGrade score
  | score >= 90 = "A"
  | score >= 80 = "B"
  | score >= 70 = "C"
  | score >= 60 = "D"
  | otherwise   = "F"
```

**How it works:** Guards are checked **top to bottom** and the first `True`
one wins. Because 90+ is already handled, the `score >= 80` guard only sees
scores below 90, so you don't need `score >= 80 && score < 90`.

**Common mistakes:**
- Putting `=` after the function name (`letterGrade score = | ...`). Guards come straight after the parameters.
- Forgetting `otherwise` (it is just `True`). If no guard matches, the program crashes at runtime.
- Writing the guards in the wrong order, such as `>= 60` first, so everything 60 or above becomes `"D"`.

---

## Question 6: Taking and Dropping

```haskell
myTakeWhile :: (a -> Bool) -> [a] -> [a]
myTakeWhile _ [] = []
myTakeWhile p (x:xs)
  | p x       = x : myTakeWhile p xs   -- keep x, continue
  | otherwise = []                     -- first failure: stop

myDropWhile :: (a -> Bool) -> [a] -> [a]
myDropWhile _ [] = []
myDropWhile p (x:xs)
  | p x       = myDropWhile p xs       -- discard x, continue
  | otherwise = x : xs                 -- first failure: return the rest unchanged
```

```haskell
> myTakeWhile (< 3) [1,2,3,4,1]
[1,2]
> myDropWhile (< 3) [1,2,3,4,1]
[3,4,1]
```

**Key point:** Both functions stop at the **first** element that fails the test.
They are not `filter`. In the example the trailing `1` is not taken by
`myTakeWhile` and not dropped by `myDropWhile`.

**Useful fact:** `myTakeWhile p xs ++ myDropWhile p xs == xs`.

---

## Question 7: Explain the bug

```haskell
average :: [Int] -> Int
average xs = sum xs / length xs     -- type error
```

**What's wrong:**
1. `/` is **fractional division**. Its type is `Fractional a => a -> a -> a`, and
   `Int` is not a `Fractional` type, so you can't use `/` on `Int`s.
2. `length` always returns an `Int`, so even if `sum xs` were a `Double` the two
   sides of `/` would have different types. Haskell never converts numeric
   types for you.

**Fix 1: integer division** (keeps the `Int` result and truncates):
```haskell
average :: [Int] -> Int
average xs = sum xs `div` length xs
```

**Fix 2: real average** (usually what you want):
```haskell
average :: [Int] -> Double
average xs = fromIntegral (sum xs) / fromIntegral (length xs)
```
`fromIntegral` converts an integral value (`Int`/`Integer`) to any numeric type,
which lets `/` work.

**Bonus edge case:** `average []` divides by zero. With `div` this crashes; with
`Double` it returns `NaN`. You could add the equation `average [] = 0` first.

---

## Question 8: Lambdas and sections

```haskell
addOne = map (+1)
```
`(+1)` is a **section**: an operator with one argument filled in. It means `\x -> x + 1`.

```haskell
halves :: [Double] -> [Double]
halves = map (/2)

> halves [1, 4, 7]
[0.5,2.0,3.5]
```

**Watch the side of the section:**
| Section | Means | Example |
|---|---|---|
| `(/2)` | `\x -> x / 2` | `(/2) 10` → `5.0` |
| `(2/)` | `\x -> 2 / x` | `(2/) 10` → `0.2` |

**Gotchas:**
- `(-1)` is the number negative one, **not** a section. Use `(subtract 1)` instead.
- For `Int`s use ``map (`div` 2)``, because `/` needs a `Fractional` type (see Q7).

---

## Question 9: Pythagorean triples

```haskell
triples :: Int -> [(Int, Int, Int)]
triples n = go 1 2 3
  where
    go a b c
      | a > n             = []                        -- outer loop done
      | b > n             = go (a+1) (a+2) (a+3)      -- next a, reset b and c
      | c > n             = go a (b+1) (b+2)          -- next b, reset c
      | a^2 + b^2 == c^2  = (a, b, c) : go a b (c+1)  -- found one: keep it
      | otherwise         = go a b (c+1)              -- next c
```

```haskell
> triples 20
[(3,4,5),(5,12,13),(6,8,10),(8,15,17),(9,12,15),(12,16,20)]
```

**How it works:** The helper `go` acts like three nested loops (`a` outer,
`c` inner) written as recursion. Guards are checked top to bottom:
- When `c` passes `n`, move to the next `b` and restart `c` at `b+1`.
- When `b` passes `n`, move to the next `a` and restart `b` at `a+1`.
- When `a` passes `n`, stop with `[]`.
- Starting `b` at `a+1` and `c` at `b+1` keeps `a < b < c`, so there are no
  duplicates like `(4,3,5)`. Because `a` is the outer loop, the results come
  out ordered by `a` and then `b`, which matches the expected output.

**Trace of the start of `triples 5`:**
```haskell
go 1 2 3  -- 1+4 /= 9,  next c
go 1 2 4  -- 1+4 /= 16, next c
go 1 2 5  -- 1+4 /= 25, next c
go 1 2 6  -- c > 5, so next b: go 1 3 4
...
go 3 4 5  -- 9+16 == 25, keep (3,4,5)
```

---

## Question 10: A List Pattern

```haskell
notDivisible :: Int -> [Int]
notDivisible n = filter (\x -> x `mod` 3 /= 0 && x `mod` 5 /= 0) [1..n]
```

```haskell
> notDivisible 15
[1,2,4,7,8,11,13,14]
```

**How it works:** `filter` keeps the numbers in `[1..n]` for which the lambda
returns `True`. Both tests are joined with `&&`, so `x` is kept only if it is
divisible by neither 3 nor 5.

**Equivalent with plain recursion:**
```haskell
notDivisible n = go 1
  where
    go x
      | x > n                             = []
      | x `mod` 3 /= 0 && x `mod` 5 /= 0  = x : go (x+1)
      | otherwise                         = go (x+1)
```

**Common mistake:** using `||`, as in `x mod 3 /= 0 || x mod 5 /= 0`. That only
removes numbers divisible by **both** 3 and 5, such as 15 and 30.

---

## Question 11: Recursive power

```haskell
myPower :: Int -> Int -> Int
myPower _    0  = 1                          -- base case: anything^0 = 1
myPower base ex = base * myPower base (ex - 1)
```

**Trace:**
```haskell
myPower 2 3
= 2 * myPower 2 2
= 2 * (2 * myPower 2 1)
= 2 * (2 * (2 * myPower 2 0))
= 2 * (2 * (2 * 1))
= 8
```

**Notes:**
- The base case must come **first**, or the general case would match `0` too
  and the recursion would never stop.
- A more general type also works: `myPower :: Num a => a -> Int -> a`, which
  lets the base be a `Double`.
- A negative `ex` would recurse forever, which is why the question says non-negative.

---

## Question 12: A point-free pipeline

```haskell
sumSquaresOdd :: [Int] -> Int
sumSquaresOdd = sum . map (^2) . filter odd
```

**Read it right to left:** `filter odd`, then `map (^2)`, then `sum`.

```haskell
sumSquaresOdd [1,2,3,4,5]
filter odd  → [1,3,5]
map (^2)    → [1,9,25]
sum         → 35
```

**Point-free** means the argument (the list) is never named. Compare:
```haskell
sumSquaresOdd xs = sum (map (^2) (filter odd xs))   -- not point-free
```

`(f . g) x = f (g x)`, so composition applies the right-most function first.

---

## Question 13: Folding to a Bool

```haskell
allPositive :: [Int] -> Bool
allPositive = foldr (\x acc -> x > 0 && acc) True
```

**How it works:**
- `foldr f z [x1, x2, x3] = f x1 (f x2 (f x3 z))`
- **Starting value `True`:** an empty list has no failing numbers, and `True`
  is the identity for `&&`.
- **Combining function:** "this element is positive, **and** the rest are all positive."

```haskell
allPositive [3, -1, 5]
= 3 > 0 && (-1 > 0 && (5 > 0 && True))
= True  && (False  && ...)
= False
```

**Bonus:** Because Haskell is lazy and `&&` short-circuits, the fold stops at the
first non-positive number. The rest of the list (even an infinite one) is never
checked.

---

## Question 14: A new data type

```haskell
data Season = Spring | Summer | Fall | Winter
  deriving (Eq, Show)

nextSeason :: Season -> Season
nextSeason Spring = Summer
nextSeason Summer = Fall
nextSeason Fall   = Winter
nextSeason Winter = Spring
```

**Notes:**
- `Season` is the **type**. `Spring`, `Summer`, `Fall` and `Winter` are its
  **constructors** (its values). Both start with a capital letter.
- `deriving Show` lets GHCi print values (`Fall`). `deriving Eq` allows `==` and `/=`.
- One equation per constructor covers every case (the pattern match is *exhaustive*).

---

## Question 15: Letter Frequencies

```haskell
letterFrequency :: String -> [(Char, Int)]
letterFrequency s = map count ['a'..'z']
  where count c = (c, length (filter (== c) s))
```

**How it works:**
- `['a'..'z']` is the range of all 26 lowercase letters, so the result always
  has length 26, in alphabetical order.
- `map count` turns each letter `c` into a pair. In the pair, `filter (== c) s`
  keeps the matching characters of `s` and `length` counts them.
- The `where` clause defines the helper `count`. It can use `s` because it is
  inside `letterFrequency`.

**Alternative with a lambda instead of `where`:**
```haskell
letterFrequency s = map (\c -> (c, length (filter (== c) s))) ['a'..'z']
```

**Note:** Only lowercase letters are counted, so `'A'` is ignored. To count
uppercase letters too, apply `map toLower` to `s` first (needs
`import Data.Char (toLower)`).

---

## Quick-reference summary

| Concept | Key syntax |
|---|---|
| Pattern matching | `f [] = ...`, `f (x:xs) = ...`, `f [x,_] = ...` |
| Guards | `\| cond = result`, ends with `\| otherwise = ...` |
| Loop as recursion | `go i \| i > n = [] \| otherwise = ... go (i+1)` |
| Map / filter | `map f xs`, `filter p xs` |
| Section | `(+1)`, `(/2)`, `(2/)`, `` (`div` 2) `` |
| Composition | `(f . g) x = f (g x)`, applies right to left |
| Fold | `foldr f start list` |
| Data type | `data T = A \| B deriving (Eq, Show)` |
| Numeric conversion | `fromIntegral` (Int → any `Num`) |
