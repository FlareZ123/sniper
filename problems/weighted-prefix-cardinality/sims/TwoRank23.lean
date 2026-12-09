import Std
namespace TwoRank23

def step (prior demand stock cap : Nat) : Nat :=
  min cap (min (prior+demand) (stock/2))

-- The maximal feasible number of split groups dominates every other choice.
theorem step_dominates (p p' d t t' c y : Nat)
    (hp : p' ≤ p) (ht : t' ≤ t)
    (hc : y ≤ c) (hd : y ≤ p'+d) (hs : 2*y ≤ t') :
    y ≤ step p d t c := by
  unfold step
  omega

theorem step_extends (p d t c : Nat)
    (hc : p ≤ c) (ht : 2*p ≤ t) : p ≤ step p d t c := by
  unfold step
  omega

theorem step_bounds (p d t c : Nat) :
    step p d t c ≤ c ∧ step p d t c ≤ p+d ∧
      2*step p d t c ≤ t := by
  unfold step
  omega

-- A frozen exact count: twice the available capacity minus 11*k.
def margin (k x sd : Int) : Int :=
  k*(k-1)-2*(k-2)*x+2*sd-11*k

theorem margin_increment (k x sd : Int) :
    margin (k+1) x sd = margin k x sd + 2*k-2*x-11 := by
  unfold margin
  simp [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub]
  omega

theorem frozen_margin (k x sd : Int) (h : x+6 ≤ k)
    (hm : 0 ≤ margin k x sd) : 0 ≤ margin (k+1) x sd := by
  rw [margin_increment]
  omega

#print axioms step_dominates
#print axioms step_extends
#print axioms step_bounds
#print axioms margin_increment
#print axioms frozen_margin
end TwoRank23
