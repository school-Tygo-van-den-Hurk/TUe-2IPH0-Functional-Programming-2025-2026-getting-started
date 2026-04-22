{-|
   Module: Hello
   Description: Obligatory "hello world" program in Haskell
   Copyright: "Tygo van den Hurk (1705709)"

   This is a simple Haskell test file with the obligatory "hello world" program in it. Use this file to check if your Haskell environment is up and running.
-}
module Hello (sayHelloTo) where


-- Fix the following function so running @cabal test@ succeeds

-- |Say hello to someone. For example, say hello to the world:
--
-- >>>  sayHelloTo "World"
-- "Hello, World!"
sayHelloTo    ::  String -- ^ The subject to greet
              ->  String -- ^ The greeting
sayHelloTo s  =   "Hello, " ++ s ++ "!"
