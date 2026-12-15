import Lean
open Lean.Grind Std
namespace AwanConcaveKernel74
set_option linter.unusedSectionVars false
attribute [local instance] Semiring.natCast

section Ordered
variable {R : Type} [CommRing R] [LE R] [LT R]
  [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem sqNonneg (x : R) : 0 ≤ x*x := by
  by_cases hx : 0≤x
  · exact OrderedRing.mul_nonneg hx hx
  · have hn : 0≤ -x := by grind
    have h := OrderedRing.mul_nonneg hn hn
    grind

theorem powNonneg (x : R) (hx : 0≤x) (k : Nat) : 0≤x^k := by
  induction k with
  | zero =>
    rw [Semiring.pow_zero]
    have h : (0:R)<1 := OrderedRing.zero_lt_one
    grind
  | succ k ih =>
    rw [Semiring.pow_succ]
    exact OrderedRing.mul_nonneg ih hx

-- R_{k+1} = t R_k + k s^(k-1) (t-s)^2.
theorem posPowTangent (s t : R) (hs : 0≤s) (ht : 0≤t) (k : Nat) :
    0 ≤ t^(k+1)-s^(k+1)-(Nat.cast (R := R) (k+1))*s^k*(t-s) := by
  induction k with
  | zero =>
    simp [Semiring.pow_one, Semiring.pow_zero, Semiring.natCast_succ,
      Semiring.natCast_zero]
    grind
  | succ k ih =>
    have h1 := OrderedRing.mul_nonneg ht ih
    have h2 := powNonneg s hs k
    have hk : (0:R) ≤ (Nat.cast (R := R) (k+1)) := OrderedRing.natCast_nonneg
    have h3 := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hk h2) (sqNonneg (t-s))
    rw [Semiring.pow_succ s k] at h1
    rw [Semiring.pow_succ t (k+1), Semiring.pow_succ s (k+1),
      Semiring.pow_succ s k, Semiring.natCast_succ (k+1)]
    grind

-- Even powers are powers of the square.
theorem evenPowSquare (x : R) (k : Nat) : x^(2*k)=(x*x)^k := by
  induction k with
  | zero => simp [Semiring.pow_zero]
  | succ k ih =>
    rw [show 2*(k+1)=2*k+2 by omega, Semiring.pow_add x (2*k) 2,
      ih, Semiring.pow_two, Semiring.pow_succ (x*x) k]

theorem evenTangent (x y : R) (k : Nat) :
    0 ≤ y^(2*k+2)-x^(2*k+2)-(Nat.cast (R := R) (2*k+2))*x^(2*k+1)*(y-x) := by
  have h := posPowTangent (x*x) (y*y) (sqNonneg x) (sqNonneg y) k
  have hk : (0:R) ≤ (Nat.cast (R := R) (k+1)) := OrderedRing.natCast_nonneg
  have hn := powNonneg (x*x) (sqNonneg x) k
  have hh := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hk hn) (sqNonneg (y-x))
  rw [show 2*k+2=2*(k+1) by omega, evenPowSquare y, evenPowSquare x,
    Semiring.pow_succ x (2*k), evenPowSquare x k]
  have he : (Nat.cast (R := R) (2*(k+1))) = (Nat.cast (R := R) (k+1))+(Nat.cast (R := R) (k+1)) := by
    rw [show 2*(k+1)=(k+1)+(k+1) by omega, Semiring.natCast_add]
  rw [he]
  grind

def sumX (xs : List (R × R × R)) (n : Nat) : R :=
  xs.foldr (fun q a => q.1*q.2.1^n+a) 0

def sumY (xs : List (R × R × R)) (n : Nat) : R :=
  xs.foldr (fun q a => q.1*q.2.2^n+a) 0

def slope (xs : List (R × R × R)) (k : Nat) : R :=
  xs.foldr (fun q a => q.1*(Nat.cast (R := R) (2*k+2))*q.2.1^(2*k+1)*(q.2.2-q.2.1)+a) 0

theorem weightedTangent (xs : List (R × R × R)) (k : Nat)
    (hc : ∀ q ∈ xs, 0≤q.1) : 0 ≤ sumY xs (2*k+2)-sumX xs (2*k+2)-slope xs k := by
  induction xs with
  | nil => simp [sumX, sumY, slope]; grind
  | cons q qs ih =>
    have hq : 0≤q.1 := hc q (by simp)
    have hqs : ∀ q' ∈ qs, 0≤q'.1 := by
      intro q' h
      exact hc q' (by simp [h])
    have h := ih hqs
    have he := OrderedRing.mul_nonneg hq (evenTangent q.2.1 q.2.2 k)
    simp only [sumX, sumY, slope, List.foldr_cons] at h ⊢
    grind

theorem stationaryNegativeSum (xs : List (R × R × R)) (k : Nat) (C : R)
    (hc : ∀ q ∈ xs, 0≤q.1) (h0 : C-sumX xs (2*k+2)=0) (hd : slope xs k=0) :
    C-sumY xs (2*k+2) ≤ 0 := by
  have h := weightedTangent xs k hc
  grind

-- A factor-kernel point v, an ear point u, and a positive-annihilator
-- displacement share the same positive Euler contribution C.  The
-- assumptions are exactly the stationarity and strict ear positivity.
theorem noPositiveShift (xs : List (R × R × R)) (k : Nat) (C : R)
    (hc : ∀ q ∈ xs, 0≤q.1) (h0 : C-sumX xs (2*k+2)=0) (hd : slope xs k=0)
    (hu : 0<C-sumY xs (2*k+2)) : False := by
  have h := stationaryNegativeSum xs k C hc h0 hd
  grind

end Ordered

#print axioms sqNonneg
#print axioms powNonneg
#print axioms posPowTangent
#print axioms evenPowSquare
#print axioms evenTangent
#print axioms weightedTangent
#print axioms stationaryNegativeSum
#print axioms noPositiveShift
end AwanConcaveKernel74
