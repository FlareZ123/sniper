import Std

namespace BalancedProductCheckAgent69

def maxRange (f : Nat -> Nat) : Nat -> Nat
  | 0 => f 0
  | n+1 => max (maxRange f n) (f (n+1))

theorem le_maxRange (f : Nat -> Nat) :
    ∀ n x, x ≤ n -> f x ≤ maxRange f n := by
  intro n
  induction n with
  | zero =>
    intro x hx
    have : x = 0 := by omega
    subst x
    simp [maxRange]
  | succ n ih =>
    intro x hx
    by_cases h : x = n+1
    · subst x
      simp [maxRange]
    · have hx' : x ≤ n := by omega
      have hh := ih x hx'
      simp only [maxRange]
      exact le_trans hh (Nat.le_max_left _ _)

def maxProd : Nat -> Nat -> Nat
  | 0, _ => 1
  | k+1, m => maxRange (fun x => x * maxProd k (m-x)) m

theorem term_le_maxProd (k m x : Nat) (hx : x ≤ m) :
    x * maxProd k (m-x) ≤ maxProd (k+1) m := by
  exact le_maxRange (fun y => y * maxProd k (m-y)) m x hx

theorem prod_le_maxProd (xs : List Nat) (m : Nat) (h : xs.sum ≤ m) :
    xs.prod ≤ maxProd xs.length m := by
  induction xs generalizing m with
  | nil => simp [maxProd]
  | cons a xs ih =>
    have ha : a ≤ m := by
      have hh := h
      simp only [List.sum_cons] at hh
      omega
    have htail : xs.sum ≤ m-a := by
      have hh := h
      simp only [List.sum_cons] at hh
      omega
    have hp := ih (m-a) htail
    have ht := term_le_maxProd xs.length m a ha
    have hm := Nat.mul_le_mul_left a hp
    simpa [List.prod_cons] using Nat.le_trans hm ht

def balanced (k m : Nat) : Nat :=
  if m < k then 0 else (m/k)^(k-m%k) * (m/k+1)^(m%k)

def check : Bool :=
  (List.range 11).all fun k =>
    (List.range 14).all fun m => decide (balanced k m = maxProd k m)

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem check_true : check = true := by decide

theorem balanced_eq_maxProd_small (k m : Nat) (hk : k ≤ 10) (hm : m ≤ 13) :
    balanced k m = maxProd k m := by
  have hk' : k ∈ List.range 11 := by simp [List.mem_range]; omega
  have hm' : m ∈ List.range 14 := by simp [List.mem_range]; omega
  have h := List.all_eq_true.mp check_true k hk'
  have h' := List.all_eq_true.mp h m hm'
  exact of_decide_eq_true h'

theorem prod_le_balanced_small (xs : List Nat) (m : Nat)
    (hk : xs.length ≤ 10) (hm : m ≤ 11) (hs : xs.sum ≤ m) :
    xs.prod ≤ balanced xs.length m := by
  calc
    xs.prod ≤ maxProd xs.length m := prod_le_maxProd xs m hs
    _ = balanced xs.length m := (balanced_eq_maxProd_small xs.length m hk hm).symm

#print axioms check_true
#print axioms prod_le_balanced_small
end BalancedProductCheckAgent69
