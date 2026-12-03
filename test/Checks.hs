-- Sanity checks for HW 10. Run with ./run-tests; don't edit this file.
--
-- These run a few of your proofs on ordinary values. They are NOT the real
-- test: the type signature is the proposition, and GHC's strict check is what
-- confirms your proof. Functions whose results involve F can't be run on
-- ordinary values, so they are checked by the strict check only.
module Main where

import Control.Exception (SomeException, evaluate, try)
import Data.List (isInfixOf)
import HW10

data Result = Pass | Todo | Fail String

check :: (Eq a, Show a) => a -> a -> IO Result
check actual expected = do
  r <- try (evaluate (actual == expected)) :: IO (Either SomeException Bool)
  pure $ case r of
    Right True  -> Pass
    Right False -> Fail ("got " ++ show actual ++ ", expected " ++ show expected)
    Left e
      | "hole" `isInfixOf` show e -> Todo
      | "HW10.hs:" `isInfixOf` show e -> Fail "doesn't type-check yet; see step 1"
      | otherwise -> Fail ("crashed: " ++ takeWhile (/= '\n') (show e))

tests :: [(String, String, IO Result)]
tests =
  [ ("1A", "or_from_and_right (And 1 'c')",
      check (or_from_and_right (And (1 :: Int) 'c')) (OrR 'c'))
  , ("1B", "swap_and (And True 'z')",
      check (swap_and (And True 'z')) (And 'z' True))
  , ("1C", "swap_or (OrR 'q')",
      check (swap_or (OrR 'q' :: Or Int Char)) (OrL 'q'))
  , ("1C", "swap_or (OrL 7)",
      check (swap_or (OrL 7 :: Or Int Char)) (OrR 7))
  , ("2A", "modus_ponens ((+ 1), 4)",
      check (modus_ponens ((+ 1), 4 :: Int)) 5)
  , ("2C", "transitivity_3 ((+ 1), (* 2), show) 3",
      check (transitivity_3 ((+ 1), (* 2), show) (3 :: Int)) "8")
  , ("3C", "imp_from_and_imp (\\(And a b) -> a - b) 10 3",
      check (imp_from_and_imp (\(And a b) -> a - b) 10 (3 :: Int)) 7)
  , ("3D", "and_imp_from_imp (-) (And 10 3)",
      check (and_imp_from_imp (-) (And 10 (3 :: Int))) 7)
  ]

main :: IO ()
main = do
  results <- mapM run tests
  let passed = length (filter id results)
  putStrLn ("Sanity checks: " ++ show passed ++ "/" ++ show (length tests) ++ " pass")
  where
    run (part, label, act) = do
      r <- act
      case r of
        Pass     -> putStrLn ("  PASS  " ++ part ++ "  " ++ label) >> pure True
        Todo     -> putStrLn ("  TODO  " ++ part ++ "  " ++ label ++ "  (hole not filled yet)") >> pure False
        Fail msg -> putStrLn ("  FAIL  " ++ part ++ "  " ++ label ++ "  (" ++ msg ++ ")") >> pure False
