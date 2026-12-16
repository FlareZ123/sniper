import Std

namespace Hankel96

-- Literal rank recurrence, with zero padding for indices outside support.
def coeff (q E : Int) : Nat → Int → Int
  | 0, i => if i = 0 then 1 else 0
  | 1, i => if i = 0 ∨ i = 2 then 1 else if i = 1 then E-1 else 0
  | d+2, i => coeff q E (d+1) i + (E-1)*q^(d+1)*coeff q E (d+1) (i-1)
    + coeff q E (d+1) (i-2) + (q^(d+1)-1)*(1+E*q^d)*coeff q E d (i-2)

def det : (n : Nat) → (Nat → Nat → Int) → Int
  | 0, _ => 1
  | n+1, A => ((List.range (n+1)).map fun j =>
    (if j%2 = 0 then 1 else -1)*A 0 j*det n (fun a b => A (a+1) (if b < j then b else b+1))).sum

def solid (q E : Int) (D r : Nat) (i : Int) : Int :=
  det r (fun a b => coeff q E D (i + Int.ofNat b - Int.ofNat a))

def hankel (q E : Int) (D : Nat) : Int :=
  det 4 (fun a b => coeff q E D (Int.ofNat (a+b)))

-- Literal counterexamples to the universal negative-Hankel assertion.
theorem hankel_rank3_q2_E3 : hankel 2 3 3 = 277419980 := by decide

theorem hankel_rank4_q2_E3 : hankel 2 3 4 = 2657260548008 := by decide

theorem hankel_rank4_q2_E10 : hankel 2 10 4 = 23929590160100001296 := by decide

theorem hankel_q2_E2_small :
    hankel 2 2 3 = -272832 ∧ hankel 2 2 4 = -1103855152 ∧
    hankel 2 2 5 = -1851033517344 ∧ hankel 2 2 6 = 2810149763279040 := by decide

-- These quantify over every feasible solid at each order 1 through 4.
theorem rank3_strict_solids : ∀ (r : Fin 4) (i : Fin 7),
    0 < solid 2 3 3 (r.val+1) (Int.ofNat i.val) := by decide

theorem rank4_strict_solids : ∀ (r : Fin 4) (i : Fin 9),
    0 < solid 2 3 4 (r.val+1) (Int.ofNat i.val) := by decide

theorem rank3_order5_failure : solid 2 3 3 5 1 = -20426 := by decide

theorem rank4_order5_failure : solid 2 3 4 5 1 < 0 := by decide

-- Exact sign of condensation at an isolated zero (no division assumption).
theorem condensation_zero (next prev edge left right : Int)
    (h : next*prev = edge*edge-left*right) (he : edge=0)
    (hp : 0<prev) (hl : 0<left) (hr : 0<right) : next<0 := by
  have h1 : 0 < left*right := Int.mul_pos hl hr
  by_cases hn : next < 0
  · exact hn
  · have h2 : 0 ≤ next*prev := Int.mul_nonneg (by omega) (by omega)
    subst edge
    simp at h
    omega

-- Weak-top sign transfer, the scalar kernel of the Pluecker argument.
theorem plucker_nonnegative (target den child1 child2 lower1 lower2 : Int)
    (h : target*den = child1*lower1+child2*lower2)
    (hd : 0<den) (hc1 : 0≤child1) (hc2 : 0≤child2)
    (hl1 : 0<lower1) (hl2 : 0<lower2) : 0≤target := by
  have p1 := Int.mul_nonneg hc1 (Int.le_of_lt hl1)
  have p2 := Int.mul_nonneg hc2 (Int.le_of_lt hl2)
  by_cases hn : 0 ≤ target
  · exact hn
  · have hneg : target*den<0 := Int.mul_neg_of_neg_of_pos (by omega) hd
    omega

theorem plucker_zero_children (target den child1 child2 lower1 lower2 : Int)
    (h : target*den = child1*lower1+child2*lower2) (ht : target=0)
    (hc1 : 0≤child1) (hc2 : 0≤child2)
    (hl1 : 0<lower1) (hl2 : 0<lower2) : child1=0 ∧ child2=0 := by
  have p1 := Int.mul_nonneg hc1 (Int.le_of_lt hl1)
  have p2 := Int.mul_nonneg hc2 (Int.le_of_lt hl2)
  subst target
  simp at h
  constructor
  · by_cases hn : child1 = 0
    · exact hn
    · have hp := Int.mul_pos (show 0<child1 by omega) hl1
      omega
  · by_cases hn : child2 = 0
    · exact hn
    · have hp := Int.mul_pos (show 0<child2 by omega) hl2
      omega

#print axioms hankel_rank3_q2_E3
#print axioms hankel_rank4_q2_E3
#print axioms hankel_rank4_q2_E10
#print axioms hankel_q2_E2_small
#print axioms rank3_strict_solids
#print axioms rank4_strict_solids
#print axioms rank3_order5_failure
#print axioms rank4_order5_failure
#print axioms condensation_zero
#print axioms plucker_nonnegative
#print axioms plucker_zero_children
end Hankel96
