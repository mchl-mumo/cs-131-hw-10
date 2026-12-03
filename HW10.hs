{-# LANGUAGE EmptyCase #-}
{-# LANGUAGE EmptyDataDecls #-}
{-# OPTIONS_GHC -Wincomplete-patterns #-}

-- CS 131 - Homework 10: Curry-Howard, Programs as Proofs
--
-- Work through the REQUIRED proof functions below, replacing each typed hole (_)
-- with a total, pure Haskell expression of the stated type.
--
-- DO NOT change any supplied type signatures, type definitions, or completed
-- examples. DO NOT use undefined, error, admit, unsafeCoerce, recursion,
-- exceptions, or other ways of inventing a value that you do not possess.
--
-- With holes remaining, you may explore the file in GHCi using:
--   ghci -fdefer-typed-holes HW10.hs
-- The compiler reports the type expected at each hole. Deferred holes are
-- useful during development but DO NOT count as completed proofs.
--
-- To verify a final submission, run:
--   ghc -fno-code -fno-defer-typed-holes -Werror=incomplete-patterns HW10.hs
-- This must succeed with NO remaining holes or incomplete pattern matches.
-- ./run-tests runs that check for you, plus a few extra sanity checks.
--
-- All REQUIRED proof functions have holes. OPTIONAL problems are below them.

module HW10 where

--------------------------------------------------------------------------------
-- Part 0. Propositions as types: PROVIDED, DO NOT CHANGE
--------------------------------------------------------------------------------

-- The empty type represents falsity / contradiction (bottom, or Falsehood).
-- It has no constructors, so total code cannot construct a value of F.
data F

-- Negation means: given a proof of p, derive a contradiction.
type Not p = p -> F

-- A proof of p OR q identifies a side and provides evidence for that side.
data Or p q = OrL p | OrR q deriving (Eq, Show)

-- A proof of p AND q carries evidence of both.
data And p q = And p q deriving (Eq, Show)

-- From contradiction, any proposition follows. This is valid because F has
-- NO constructors, so the empty case analysis below covers every possibility.
absurd :: F -> p
absurd impossible = case impossible of {}

--------------------------------------------------------------------------------
-- Part 0. Examples and proof-building tools: PROVIDED, DO NOT CHANGE
--------------------------------------------------------------------------------

id' :: p -> p
id' p = p

and_intro :: (p, q) -> And p q
and_intro (p, q) = And p q

and_elim_left :: And p q -> p
and_elim_left (And p _) = p

and_elim_right :: And p q -> q
and_elim_right (And _ q) = q

or_intro_left :: p -> Or p q
or_intro_left = OrL

or_intro_right :: q -> Or p q
or_intro_right = OrR

-- Worked example: extract evidence for p, then introduce p OR q.
or_from_and_left :: And p q -> Or p q
or_from_and_left both = or_intro_left (and_elim_left both)

-- Worked example: reasoning by cases on a disjunction.
simple_or_example :: Or p q -> Or p q
simple_or_example (OrL p) = OrL p
simple_or_example (OrR q) = OrR q

-- Worked example: implication transitivity is function composition.
transitivity :: (a -> b, b -> c) -> a -> c
transitivity (a_to_b, b_to_c) a = b_to_c (a_to_b a)

-- Worked example: given p and not-p, derive a contradiction, then any q.
contradiction :: (p, Not p) -> q
contradiction (p, not_p) = absurd (not_p p)

--------------------------------------------------------------------------------
-- Part 1. Conjunction and disjunction (REQUIRED)
--------------------------------------------------------------------------------

-- 1A: Derive p OR q from the *right* conjunct q.
or_from_and_right :: And p q -> Or p q
or_from_and_right both = _

-- 1B: Swap the order of the two proofs in a conjunction.
swap_and :: And p q -> And q p
swap_and both = _

-- 1C: Swap a disjunction by handling BOTH possible constructors.
-- The first branch is already implemented as a hint.
swap_or :: Or p q -> Or q p
swap_or (OrL p) = OrR p
swap_or (OrR q) = _

--------------------------------------------------------------------------------
-- Part 2. Implication and function composition (REQUIRED)
--------------------------------------------------------------------------------

-- 2A: Modus ponens: from p -> q and p, obtain q.
modus_ponens :: (p -> q, p) -> q
modus_ponens (p_to_q, p) = _

-- 2B: Modus tollens: from p -> q and Not q, obtain Not p.
-- A proof of Not p is itself a function that takes p and returns F.
modus_tollens :: (p -> q, Not q) -> Not p
modus_tollens (p_to_q, not_q) p = _

-- 2C: Chain three implications into a function from a to d.
transitivity_3 :: (a -> b, b -> c, c -> d) -> a -> d
transitivity_3 (a_to_b, b_to_c, c_to_d) a = _

--------------------------------------------------------------------------------
-- Part 3. Negation, contradiction, and rearranging implications (REQUIRED)
--------------------------------------------------------------------------------

-- 3A: Law of non-contradiction: NOT (p AND NOT p).
-- Expand the type alias mentally: And p (p -> F) -> F.
non_contra :: Not (And p (Not p))
non_contra both = _

-- 3B: From a AND NOT b, show NOT (a -> b).
-- To prove a negation, assume the thing being negated and derive F.
and_with_neg_imp_not_neg :: And a (Not b) -> Not (a -> b)
and_with_neg_imp_not_neg both a_to_b = _

-- 3C: Turn a function that takes a conjunction into a curried function.
imp_from_and_imp :: (And p q -> r) -> p -> q -> r
imp_from_and_imp pq_to_r p q = _

-- 3D: Go the other direction: from a curried function to a function that
-- accepts a conjunction.
and_imp_from_imp :: (p -> q -> r) -> And p q -> r
and_imp_from_imp p_to_q_to_r both = _

--------------------------------------------------------------------------------
-- Part 4. Additional challenges (OPTIONAL)
--
-- These are optional. Do not leave these functions as typed-hole definitions
-- in the FINAL file. To submit the core-only assignment, simply leave this
-- section commented out. Uncomment a definition only if you plan to solve it.
--------------------------------------------------------------------------------

{-
-- 4A: Extract a component from the result of a function.
imp_and_elim_left :: (p -> And q r) -> p -> q
imp_and_elim_left p_to_both p = _

imp_and_elim_right :: (p -> And q r) -> p -> r
imp_and_elim_right p_to_both p = _

-- 4B: Distribute implication over conjunction.
dist_imp_over_and :: (p -> And q r) -> And (p -> q) (p -> r)
dist_imp_over_and p_to_both = _

-- 4C: Use a proposition to construct one side of an OR for a function.
or_left_imp_elim :: (Or p q -> r) -> p -> r
or_left_imp_elim or_to_r p = _

or_right_imp_elim :: (Or p q -> r) -> q -> r
or_right_imp_elim or_to_r q = _

-- 4D: Distribute a conjunction across a disjunction. Both branches matter.
dist_and_over_or :: Or (And p q) r -> And (Or p r) (Or q r)
dist_and_over_or either = _

-- 4E: Disjunctive syllogism: p OR q and NOT p imply q.
disjunctive_syllogism :: (Or p q, Not p) -> q
disjunctive_syllogism (either, not_p) = _

-- 4F: Factor a common input p out of a disjunction of implications.
-- Write ONE total implementation that handles both constructors.
factor_imp_out_of_or :: Or (p -> q) (p -> r) -> p -> Or q r
factor_imp_out_of_or either p = _

-- 4G: Contrapositive reasoning.
contrapositive_1 :: (p -> q) -> Not q -> Not p
contrapositive_1 p_to_q not_q = _

-- 4H: DOUBLE-NEGATION INTRODUCTION (not elimination).
-- p -> Not (Not p) is constructively provable; Not (Not p) -> p is not
-- generally provable.
double_negation_intro :: p -> Not (Not p)
double_negation_intro p not_p = _

-- 4I: Two equivalent ways to use a disjunction with a negated side.
imp_from_or :: Or (Not p) q -> p -> q
imp_from_or either p = _

imp_from_or' :: Or p q -> Not p -> q
imp_from_or' either not_p = _
-}
