module Puz.Puzzles.Euler.One where

multiple :: Integer -> (Integer -> Bool)
multiple n = (== 0) . (`mod` n)

naturals :: [Integer]
naturals = [1 ..]

predicate :: Integer -> Bool
predicate = or . flip map [multiple 3, multiple 5] . flip id

solve :: Integer
solve = sum $ filter predicate $ takeWhile (< 1000) naturals

main :: IO ()
main = do
    putStrLn $ "The sum of all natural numbers below 1000 which are multiples of 3 or 5 is " ++ show solve