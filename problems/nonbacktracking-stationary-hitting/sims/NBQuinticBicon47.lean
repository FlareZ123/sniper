import Std

set_option maxRecDepth 8192
set_option maxHeartbeats 0

namespace NBQuinticBicon47

def low (t j b : Int) : Int :=
  let l := max 2 (t*(6-t)-j)
  l + (b-l)%2

def feasible (t j r b : Int) : Prop :=
  let a := r-b
  let u := 2*a+3*b
  1 ≤ t ∧ 0 ≤ j ∧ j ≤ 3*t ∧ 1 ≤ r ∧ 0 ≤ b ∧ b ≤ r ∧
  (t-j-b)%2=0 ∧ low t j b ≤ u ∧ low t j b ≤ 5*t-j-2*(t-1) ∧
  (t=1 → u-(5-j) ≥ 2*(r-1))

instance (t j r b : Int) : Decidable (feasible t j r b) := by
  unfold feasible low
  infer_instance

def bonus (t j r b : Int) : Int :=
  if t=6 ∧ j=0 ∧ r=1 ∧ b=0 then 26 else 0

def reserve (t j r b : Int) : Prop :=
  75*(r-b)+40*b ≤ 30*t+75*j+120*(r-2)+bonus t j r b

instance (t j r b : Int) : Decidable (reserve t j r b) := by
  unfold reserve bonus
  infer_instance

theorem finite_cases : ∀ (t : Fin 7) (j : Fin 3) (r b : Fin 5),
    feasible (t.val : Int) (j.val : Int) (r.val : Int) (b.val : Int) →
    reserve (t.val : Int) (j.val : Int) (r.val : Int) (b.val : Int) := by
  decide

theorem tail (t j r b : Int) (ht : 1 ≤ t) (hj : 0 ≤ j) (hr : 1 ≤ r)
    (hb : 0 ≤ b) (_hbr : b ≤ r) (big : 7 ≤ t ∨ 3 ≤ j ∨ 5 ≤ r) :
    reserve t j r b := by
  unfold reserve bonus
  split <;> omega

-- The exact cleared margin after subtracting 3s/10000.
theorem large_margin (s k : Int) (hs : 3 ≤ s) (hk : 0 ≤ k)
    (big : (33 ≤ s ∧ 1 ≤ k) ∨ 9 ≤ k ∨ 37 ≤ s) :
    7166433*s+26816750*k-260840500 ≥ 0 := by
  omega

def cutFeasible (t j z : Int) : Prop :=
  1 ≤ t ∧ 0 ≤ j ∧ j ≤ 3*t ∧ (t-j-z)%2=0 ∧ t*(6-t)-j ≤ z

instance (t j z : Int) : Decidable (cutFeasible t j z) := by
  unfold cutFeasible
  infer_instance

theorem finite_branch : ∀ (t : Fin 7) (j : Fin 4),
    (cutFeasible (t.val : Int) (j.val : Int) 2 →
      6 ≤ (t.val : Int)+3*(j.val : Int) ∧ 18 ≤ 3*(t.val : Int)+5*(j.val : Int)) ∧
    (cutFeasible (t.val : Int) (j.val : Int) 3 →
      7 ≤ (t.val : Int)+3*(j.val : Int)) := by
  decide

theorem branch_tail (t j : Int) (ht : 1 ≤ t) (hj : 0 ≤ j)
    (h : 7 ≤ t ∨ 4 ≤ j) : 7 ≤ t+3*j ∧ 18 ≤ 3*t+5*j := by
  omega

-- Cleared-denominator identities, avoiding opaque Rat arithmetic.
theorem affine_additive : (105253 : Int)*3 + 382536 + 3*80959*5 = 1912680 := by decide

theorem leaf_slack : (8 : Int)*(7*3-20)*13*150 = 13*60*20 := by decide

theorem singleton_twelve :
    (46732332000 : Int) + 56615328000 - 23589720000 - 28307664
      - 94288040000 + 57522080000 - 1510884375 - 43247820000
      + 3931620000 - 2096864000 = 39723961 := by decide

#print axioms finite_cases
#print axioms tail
#print axioms large_margin
#print axioms finite_branch
#print axioms branch_tail
#print axioms affine_additive
#print axioms leaf_slack
#print axioms singleton_twelve

end NBQuinticBicon47
