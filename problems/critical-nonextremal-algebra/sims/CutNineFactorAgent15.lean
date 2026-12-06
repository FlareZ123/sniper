import Std

/-! Finite cut-pattern and scalar checks for the cutoff-nine rank-one reduction.
The tensor support, rank-specialization, and saturated interval arguments are analytic. -/
namespace CutNineFactorAgent15

def cut (m i : Nat) : Bool :=
  decide (2 ≤ i ∧ i ≤ 7) && m.testBit (i-2)

def admissible (m : Nat) : Bool :=
  (List.range 9).any (cut m) &&
  (List.range 9).all (fun i => !(cut m i && cut m (i+1)))

def crossing (m k : Nat) : Bool :=
  (List.range 9).any (fun l =>
    decide (1 ≤ l ∧ l+k ≤ 8) && !cut m l && !cut m (l+k) &&
    (List.range 9).any (fun c => cut m c && decide (l<c ∧ c<l+k)))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cutCoverage : ∀ m : Fin 64, admissible m.val = true →
    (crossing m.val 2 && crossing m.val 3 && crossing m.val 4 &&
     crossing m.val 5 && crossing m.val 7) = true ∧
    (crossing m.val 6 = true ↔ (cut m.val 2 && cut m.val 7) = false) := by
  decide

theorem firstBudget (w1 w2 w3 w4 w5 w6 w7 w8 w9 : Nat)
    (h1 : 9 ≤ w1) (h3 : 5 ≤ w3) (h4 : 5 ≤ w4) (h5 : 5 ≤ w5)
    (h6 : 4 ≤ w6) (h7 : 3 ≤ w7) (h8 : 4 ≤ w8) (h9 : 1 ≤ w9)
    (bad : w1+w2+w3+w4+w5+w6+w7+w8+w9 ≤ 44) : w2 ≤ 8 := by omega

theorem finalBudget (w1 w2 w3 w4 w5 w6 w7 w8 w9 : Nat)
    (h1 : 9 ≤ w1) (h2 : 5 ≤ w2) (h3 : 5 ≤ w3) (h4 : 5 ≤ w4)
    (h5 : 5 ≤ w5) (h6 : 5 ≤ w6) (h7 : 5 ≤ w7) (h8 : 4 ≤ w8)
    (h9 : 1 ≤ w9) (bad : w1+w2+w3+w4+w5+w6+w7+w8+w9 ≤ 44) :
    w1 = 9 ∧ w2 = 5 ∧ w3 = 5 ∧ w4 = 5 ∧ w5 = 5 ∧
    w6 = 5 ∧ w7 = 5 ∧ w8 = 4 ∧ w9 = 1 := by omega

theorem adjacentRank (x y : Nat) (hx : 2 ≤ x) (hy : 2 ≤ y) (h : x*y ≤ 8) :
    x ≤ 4 ∧ y ≤ 4 := by
  have h1 := Nat.mul_le_mul_left x hy
  have h2 := Nat.mul_le_mul_right y hx
  omega

theorem crossHigh (x y : Nat) (hx : 3 ≤ x) (hy : 2 ≤ y) : 6 ≤ x*y := by
  exact Nat.mul_le_mul hx hy

theorem fourKernel (rank image : Nat) (h : rank = 4 + image) (hr : rank ≤ 5) :
    image ≤ 1 := by omega

theorem markerMargin (d q : Nat) (hd : 8 ≤ d) (hq : d ≤ q + 2) : 6 ≤ q := by omega

theorem mixedCount (a l r : Nat) : a*l + a*r = a*(l+r) := by
  rw [Nat.mul_add]

#print axioms cutCoverage
#print axioms firstBudget
#print axioms finalBudget
#print axioms adjacentRank
#print axioms crossHigh
#print axioms fourKernel
#print axioms markerMargin
#print axioms mixedCount
end CutNineFactorAgent15
