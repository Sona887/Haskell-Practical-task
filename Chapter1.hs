-- Chapter One: Functional Programming Basics
-- HC1T1 - HC1T8

import Data.List (sortBy)

-- HC1T1 - Task 1: Function Composition
double :: Int -> Int
double x = x * 2

increment :: Int -> Int
increment x = x + 1

doubleThenIncrement :: Int -> Int
doubleThenIncrement = increment . double


-- HC1T2 - Task 2: Pure Function Example
circleArea :: Floating a => a -> a
circleArea r = pi * r * r


-- HC1T3 - Task 3: Checking if a Number is Greater than 18
greaterThan18 :: Int -> Bool
greaterThan18 x = x > 18


-- HC1T4 - Task 4: Composing a Function to Process Player Data
type Player = (String, Int)

extractPlayers :: [Player] -> [String]
extractPlayers players = [name | (name, _) <- players]

sortByScore :: [Player] -> [Player]
sortByScore = sortBy (\(_, s1) (_, s2) -> compare s2 s1)

topThree :: [Player] -> [Player]
topThree players = take 3 players

getTopThreePlayers :: [Player] -> [String]
getTopThreePlayers = extractPlayers . topThree . sortByScore


-- HC1T5 - Task 5: Laziness in Haskell
infiniteNumbers :: [Int]
infiniteNumbers = [1..]

firstN :: Int -> [Int]
firstN n = take n infiniteNumbers


-- HC1T6 - Task 6: Using Type Signatures
addNumbers :: Int -> Int -> Int
addNumbers x y = x + y


-- HC1T7 - Task 7: Converting Fahrenheit to Celsius
fToC :: Floating a => a -> a
fToC f = (f - 32) * (5 / 9)


-- HC1T8 - Task 8: Higher-Order Functions
applyTwice :: (a -> a) -> a -> a
applyTwice f x = f (f x)


-- Main function for testing all tasks
main :: IO ()
main = do
    putStrLn "=== HC1T1: Function Composition ==="
    print (doubleThenIncrement 3)        -- 7

    putStrLn "=== HC1T2: Pure Function ==="
    print (circleArea 5)                 -- 78.53981633974483

    putStrLn "=== HC1T3: Greater Than 18 ==="
    print (greaterThan18 20)             -- True
    print (greaterThan18 15)             -- False

    putStrLn "=== HC1T4: Top Three Players ==="
    let players = [("Alice", 50), ("Bob", 80), ("Charlie", 70), ("Diana", 90)]
    print (getTopThreePlayers players)   -- ["Diana","Bob","Charlie"]

    putStrLn "=== HC1T5: Laziness ==="
    print (firstN 10)                    -- [1,2,3,4,5,6,7,8,9,10]

    putStrLn "=== HC1T6: Add Numbers ==="
    print (addNumbers 10 15)             -- 25

    putStrLn "=== HC1T7: Fahrenheit to Celsius ==="
    print (fToC 212)                     -- 100.0

    putStrLn "=== HC1T8: Higher-Order Function ==="
    print (applyTwice increment 5)       -- 7
    print (applyTwice double 3)          -- 12
