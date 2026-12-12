import Std
open Lean.Grind

namespace MedialChargeDisintegration90

-- x is z divided by the positive charge cap. n is the common-mark count.
def lhs (n x : Rat) : Rat := (if n=0 then 0 else 1) + x/4
def rhs (n x : Rat) : Rat :=
    let y := n+x/2
    (3*y-y*y+n)/3 + x/6*(2*n-n*(n-1)-1)

theorem gap0 (x : Rat) : rhs 0 x-lhs 0 x = x*(1-x)/12 := by
  simp [rhs,lhs]
  grind

theorem gap1 (x : Rat) : rhs 1 x-lhs 1 x = x*(1-x)/12 := by
  simp [rhs,lhs]
  grind

theorem gap2 (x : Rat) : rhs 2 x-lhs 2 x = (1-x)*(x+4)/12 := by
  simp [rhs,lhs]
  grind

theorem gap3 (x : Rat) : rhs 3 x-lhs 3 x = -(11*x+x*x)/12 := by
  simp [rhs,lhs]
  grind

theorem gap0_nonneg (x : Rat) (h0 : 0<=x) (h1 : x<=1) : 0<=rhs 0 x-lhs 0 x := by
  rw [gap0]
  have h : 0 <= 1-x := by grind
  have p := Rat.mul_nonneg h0 h
  have d : 0 <= (1/12 : Rat) := by decide +kernel
  have hp := Rat.mul_nonneg p d
  grind

theorem gap1_nonneg (x : Rat) (h0 : 0<=x) (h1 : x<=1) : 0<=rhs 1 x-lhs 1 x := by
  rw [gap1, ←gap0]
  exact gap0_nonneg x h0 h1

theorem gap2_nonneg (x : Rat) (h0 : 0<=x) (h1 : x<=1) : 0<=rhs 2 x-lhs 2 x := by
  rw [gap2]
  have h : 0 <= 1-x := by grind
  have h' : 0 <= x+4 := by grind
  have p := Rat.mul_nonneg h h'
  have d : 0 <= (1/12 : Rat) := by decide +kernel
  have hp := Rat.mul_nonneg p d
  grind

theorem gap3_slack (x s : Rat) (h0 : 0<=x) (h1 : x<=s) :
    0 <= (11*s+s*s)/12 + rhs 3 x-lhs 3 x := by
  have h := gap3 x
  have hm : 0 <= s-x := by grind
  have hn : 0 <= 11+s+x := by grind
  have hp := Rat.mul_nonneg hm hn
  have d : 0 <= (1/12 : Rat) := by decide +kernel
  have hpd := Rat.mul_nonneg hp d
  grind

#print axioms gap0
#print axioms gap1
#print axioms gap2
#print axioms gap3
#print axioms gap0_nonneg
#print axioms gap1_nonneg
#print axioms gap2_nonneg
#print axioms gap3_slack
end MedialChargeDisintegration90
