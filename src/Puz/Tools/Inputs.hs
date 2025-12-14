module Puz.Tools.Inputs where

replace :: Char -> Char -> (String -> String)
replace old new = map (\x -> if x == old then new else x)

getPuzzlePath :: String -> String
getPuzzlePath puzzle = "./data/inputs/" ++ replace '.' '/' puzzle ++ ".puz"

getInput :: String -> IO String
getInput = readFile . getPuzzlePath