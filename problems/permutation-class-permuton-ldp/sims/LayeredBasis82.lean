import Std

/-! Arbitrary-length signed atom path bound underlying the sharp basis-size
    refinement for layered/colayered sums. The permutation-to-word reduction
    is proved analytically in the accompanying manuscript. -/
namespace LayeredBasis82

inductive Atom where
  | ordinary | identity | special
  deriving DecidableEq, Repr

open Atom

def isI : Atom → Bool
  | identity => true
  | _ => false

def flag (b : Bool) : Nat := if b then 1 else 0

def headI : List Atom → Bool
  | [] => false
  | a :: _ => isI a

def countI : List Atom → Nat
  | [] => 0
  | a :: xs => flag (isI a) + countI xs

def countD : List Atom → Nat
  | [] => 0
  | ordinary :: xs => 1 + countD xs
  | _ :: xs => countD xs

def countS : List Atom → Nat
  | [] => 0
  | special :: xs => 1 + countS xs
  | _ :: xs => countS xs

def covered (prevI : Bool) : List Atom → Prop
  | [] => True
  | a :: xs => (a = ordinary → prevI = true ∨ headI xs = true) ∧
      covered (isI a) xs

def separated (prevI : Bool) : List Atom → Prop
  | [] => True
  | a :: xs => (prevI = true → isI a = false) ∧ separated (isI a) xs

def weight (xs : List Atom) : Nat := 2 * countD xs + countI xs + 3 * countS xs

/-- The left boundary can give one credit, while a leading identity loses one
    of its two potential internal neighbors. Each ordinary atom is covered. -/
theorem covered_credit (xs : List Atom) (prev : Bool) (h : covered prev xs) :
    countD xs + flag (headI xs) ≤ 2 * countI xs + flag prev := by
  induction xs generalizing prev with
  | nil => simp [countD, countI, headI, flag]
  | cons a xs ih =>
    cases a with
    | ordinary =>
      have hc : (prev = true ∨ headI xs = true) ∧ covered false xs := ⟨h.1 rfl, h.2⟩
      have ht := ih false hc.2
      change countD xs + flag (headI xs) ≤ 2 * countI xs at ht
      simp only [countD, countI, headI, isI, flag, Bool.false_eq_true, ite_false, Nat.add_zero, Nat.zero_add]
      rcases hc.1 with hprev | hhead
      · simp [hprev, flag]; omega
      · rw [hhead] at ht
        simp [flag] at ht
        omega
    | identity =>
      have ht := ih true h.2
      simp [countD, countI, headI, isI, flag] at ht ⊢
      omega
    | special =>
      have ht := ih false h.2
      simp [countD, countI, headI, isI, flag] at ht ⊢
      omega

theorem count_partition (xs : List Atom) :
    countD xs + countI xs + countS xs = xs.length := by
  induction xs with
  | nil => rfl
  | cons a xs ih => cases a <;> simp [countD, countI, countS, isI, flag] at * <;> omega

/-- For r+1 atoms, one special atom and the covered ordinary atoms force at
    least ceil(r/3) identities; hence the sharp weighted bound. -/
theorem sharp_bound (xs : List Atom) (r : Nat) (hc : covered false xs)
    (hs : countS xs = 1) (hl : xs.length = r + 1) :
    (r + 2) / 3 ≤ countI xs ∧ weight xs ≤ 2 * r + 3 - (r + 2) / 3 := by
  have h := covered_credit xs false hc
  have hp := count_partition xs
  simp [flag] at h
  unfold weight
  omega

def tail (t : Nat) : List Atom :=
  if t = 0 then [] else if t = 1 then [identity] else [identity, ordinary]

def pack (q t : Nat) : List Atom :=
  match q with
  | 0 => tail t
  | q + 1 => ordinary :: identity :: ordinary :: pack q t

theorem pack_covered (q t : Nat) (prev : Bool) : covered prev (pack q t) := by
  induction q generalizing prev with
  | zero =>
    by_cases h0 : t = 0
    · simp [pack, tail, h0, covered]
    · by_cases h1 : t = 1 <;> simp [pack, tail, h0, h1, covered, isI]
  | succ q ih =>
    simp [pack, covered, headI, isI, ih]

theorem pack_separated (q t : Nat) : separated false (pack q t) := by
  induction q with
  | zero =>
    by_cases h0 : t = 0
    · simp [pack, tail, h0, separated]
    · by_cases h1 : t = 1 <;> simp [pack, tail, h0, h1, separated, isI]
  | succ q ih => simp [pack, separated, isI, ih]

theorem pack_counts (q t : Nat) (ht : t < 3) :
    countI (pack q t) = q + (if t = 0 then 0 else 1) ∧
    countD (pack q t) = 2*q + (if t = 2 then 1 else 0) ∧
    countS (pack q t) = 0 ∧ (pack q t).length = 3*q+t := by
  induction q with
  | zero =>
    have ht' : t = 0 ∨ t = 1 ∨ t = 2 := by omega
    rcases ht' with h | h | h <;> subst t <;> decide
  | succ q ih =>
    simp [pack, countI, countD, countS, isI, flag] at *
    omega

def optimalWord (r : Nat) : List Atom := special :: pack (r / 3) (r % 3)

/-- Sharpness is witnessed for every r by triples D I D and a final remainder.
    Separation and the unique special atom are included, not just arithmetic. -/
theorem optimal_word (r : Nat) :
    covered false (optimalWord r) ∧ separated false (optimalWord r) ∧
    countS (optimalWord r) = 1 ∧ (optimalWord r).length = r + 1 ∧
    countI (optimalWord r) = (r+2)/3 ∧
    weight (optimalWord r) = 2*r+3-(r+2)/3 := by
  have hc := pack_covered (r/3) (r%3) false
  have hd := pack_separated (r/3) (r%3)
  have hp := pack_counts (r/3) (r%3) (by omega)
  simp [optimalWord, covered, separated, isI, hc, hd, countS, countI, countD, flag, weight]
  rcases (show r%3=0 ∨ r%3=1 ∨ r%3=2 by omega) with h | h | h <;> simp [h] at hp ⊢ <;> omega

#print axioms covered_credit
#print axioms count_partition
#print axioms sharp_bound
#print axioms pack_covered
#print axioms pack_separated
#print axioms pack_counts
#print axioms optimal_word
end LayeredBasis82
