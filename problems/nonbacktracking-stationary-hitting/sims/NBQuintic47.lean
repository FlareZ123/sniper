import Std

set_option maxRecDepth 8192
set_option maxHeartbeats 0

namespace NBQuintic47

def need (s h2 h3 : Int) : Int :=
  let h := h2+h3
  let q := h2 * max 0 (2-s) + h3 * max 0 (3-s)
  max ((q+1)/2) (q-h*(h-1)/2)

def feasible (s k r b h2 h3 : Int) : Prop :=
  let a := r-b
  let u := 2*a+3*b
  1 ≤ s ∧ 1 ≤ r ∧ 0 ≤ a ∧ 0 ≤ h2 ∧ h2 ≤ a ∧ 0 ≤ h3 ∧ h3 ≤ b ∧
  (s-k-b)%2=0 ∧ max 2 (s*(6-s)-k) ≤ u ∧
  ¬ (s=1 ∧ k=0 ∧ r=2 ∧ a=1 ∧ b=1) ∧
  2*need s h2 h3 + max 2 (s*(6-s)-k) ≤ u ∧
  (r=1 → need s h2 h3 ≤ 0)

instance (s k r b h2 h3 : Int) : Decidable (feasible s k r b h2 h3) := by
  unfold feasible need
  infer_instance

def reserve (s k r b h2 h3 : Int) : Prop :=
  43*s+114*k+171*(r-2) ≥ 75*(r-b)+40*b+12*h2+60*h3

instance (s k r b h2 h3 : Int) : Decidable (reserve s k r b h2 h3) := by
  unfold reserve
  infer_instance

theorem tail (s k r b h2 h3 : Int)
  (hs : 1 ≤ s) (hk : 0 ≤ k) (hr : 1 ≤ r) (hb : 0 ≤ b) (hbr : b ≤ r)
  (hh2 : h2 ≤ r-b) (hh3 : h3 ≤ b)
  (big : 7 ≤ s ∨ 2 ≤ k ∨ 5 ≤ r) : reserve s k r b h2 h3 := by
  unfold reserve
  omega

-- All inputs are small integers, so kernel reduction checks the remaining cases.
theorem finite_cases : ∀ (s : Fin 7) (k : Fin 2) (r b h2 h3 : Fin 5),
    feasible (s.val : Int) (k.val : Int) (r.val : Int) (b.val : Int) (h2.val : Int) (h3.val : Int) →
    reserve (s.val : Int) (k.val : Int) (r.val : Int) (b.val : Int) (h2.val : Int) (h3.val : Int) := by
  decide

theorem charge_constants : 75+40 = 43+12+60 := by decide

-- A bound for the final dual gap, in integer-cleared units.
theorem large_margin (s k : Int) (hs : 1 ≤ s) (hk : 0 ≤ k)
    (h : 797 ≤ s ∨ 35 ≤ k) :
    61470000*s + 1219210000*k - 41329580000 ≥ 9563400*s := by
  omega

#print axioms tail
#print axioms finite_cases
#print axioms charge_constants
#print axioms large_margin
end NBQuintic47
