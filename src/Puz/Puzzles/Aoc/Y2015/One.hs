module Puz.Puzzles.Aoc.Y2015.One where

import Puz.Tools.Inputs

commandToNumber :: Char -> Integer
commandToNumber '(' = 1
commandToNumber ')' = -1
commandToNumber invalid = error $ "Invalid command: " ++ show invalid

solveOne :: String -> Integer
solveOne = sum . map commandToNumber

solveTwo :: String -> Integer
solveTwo = fst . head . filter ((< 0) . snd) . zip [0 .. ] . scanl (+) 0 . map commandToNumber

main :: IO ()
main = do
  input <- getInput "aoc.2015.1"

  let one = solveOne input
  let two = solveTwo input

  putStrLn $ "The final floor santa ends up on is " ++ show one
  putStrLn $ "Santa first enters the basement on instruction " ++ show two