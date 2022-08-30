module Main (main) where

import Test.Hspec
import Test.QuickCheck
import Hello (sayHelloTo)

main :: IO ()
main = hspec $ do
  -- Package
  describe "Getting Started" $ do

    -- Module
    describe "Hello" $ do

      -- Function
      describe "sayHelloTo" $ do

        it "should greet the world" $ do
          sayHelloTo "World" `shouldBe` "Hello, World!"

        it "should greet any input string" $ property $
         \s -> sayHelloTo s == "Hello, " ++ s ++ "!"
