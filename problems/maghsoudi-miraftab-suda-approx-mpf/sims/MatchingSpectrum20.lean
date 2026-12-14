import Std

namespace MatchingSpectrum20

def err (a b : Bool) : Nat := if a == b then 0 else 1

theorem err_symmetric (a b : Bool) : err a b = err b a := by
  cases a <;> cases b <;> decide

theorem pair_lower (c a b : Bool) :
    err a b ≤ err c a + err c b := by
  cases c <;> cases a <;> cases b <;> decide

theorem pair_witness (a b : Bool) :
    err a a + err a b = err a b := by
  cases a <;> cases b <;> decide

theorem duplicate_comparison (a b : Bool) :
    err a (!b) + err b (!a) = 2 * err a (!b) := by
  cases a <;> cases b <;> decide

theorem crossblock_even (a b c d : Bool) :
    err a (!d) + err d (!a) + err b (!c) + err c (!b) =
      2 * (err a (!d) + err b (!c)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

def totalErr : List (Bool × Bool × Bool) → Nat
  | [] => 0
  | (a,b,c)::xs => err c a + err c b + totalErr xs

def forcedErr : List (Bool × Bool × Bool) → Nat
  | [] => 0
  | (a,b,_)::xs => err a b + forcedErr xs

theorem totalErr_lower (xs : List (Bool × Bool × Bool)) :
    forcedErr xs ≤ totalErr xs := by
  induction xs with
  | nil => simp [forcedErr, totalErr]
  | cons h t ih =>
    rcases h with ⟨a,b,c⟩
    simp only [forcedErr, totalErr]
    have hp := pair_lower c a b
    omega

def chooseOpt : List (Bool × Bool) → List (Bool × Bool × Bool)
  | [] => []
  | (a,b)::xs => (a,b,a)::chooseOpt xs

def targetSum : List (Bool × Bool) → Nat
  | [] => 0
  | (a,b)::xs => err a b + targetSum xs

theorem attain_all (xs : List (Bool × Bool)) :
    totalErr (chooseOpt xs) = targetSum xs := by
  induction xs with
  | nil => simp [chooseOpt, totalErr, targetSum]
  | cons h t ih =>
    rcases h with ⟨a,b⟩
    simp only [chooseOpt, totalErr, targetSum]
    have hw := pair_witness a b
    omega

end MatchingSpectrum20
