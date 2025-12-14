module Main where

import Data.Char (toLower)
import Data.List (intercalate)
import qualified Puz.Puzzles.Euler.One as EulerOne
import qualified Puz.Puzzles.Aoc.Y2015.One as Aoc2015One
import System.Environment (getArgs)

puzzles :: [(String, IO ())]
puzzles =
  [ ("euler.one", EulerOne.main)
  , ("aoc.2015.1", Aoc2015One.main)
  ]

main :: IO ()
main = do
  args <- getArgs
  if null args
    then putStrLn "Usage: puz <category> <identifier...> (e.g., puz aoc 2025 1)"
    else do
      let key = map toLower (intercalate "." args)
      case lookup key puzzles of
        Just action -> action
        Nothing -> putStrLn $ "Puzzle not found: " ++ key
