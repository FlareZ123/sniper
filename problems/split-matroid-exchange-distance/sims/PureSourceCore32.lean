import Std

namespace PureSourceCore32

/-- The selected globally unique bad labels inject into the unique target slots. -/
theorem directional_core (k s u R q : Nat)
    (hs : s ≤ R) (hinj : k ≤ s + u) (hslots : u + R ≤ 3*s + q) :
    k + R ≤ 4*s + q := by omega

/-- Each repeated label contributes at least two incidences. -/
theorem core_bound (k s R r q : Nat)
    (hs : s ≤ R) (hq : q ≤ r) (hr : 2*r ≤ R)
    (h : k + R ≤ 4*s + q) :
    k ≤ 3*R + r ∧ 2*k ≤ 7*R := by omega

/-- Removing fixed rows or pairs leaves the induction budget unchanged. -/
theorem residual_budget (k l spent residual R r : Nat)
    (hl : 1 ≤ l) (hlk : l ≤ k) (hc : spent ≤ 3*(k-l))
    (hres : residual + 2 ≤ 4*l) (hcore : l ≤ 3*R+r) :
    spent + residual ≤ 3*(k-1)+3*R+r+1 := by omega

/-- One-sided preparation costs and one crossing swap. -/
theorem cut_budget (p q e f : Nat)
    (hp : p ≤ 1+e) (hq : q ≤ 1+f) (he : e ≤ 1) (hf : f ≤ 1) :
    p+q+1 ≤ 3+e+f ∧ p+q+1 ≤ 5 := by omega

/-- A forbidden triple cannot occur more than twice per basis. -/
theorem saturated_pair_impossible (old new : Nat) (hold : old = 4)
    (hnew : new = old+1) (hcap : new ≤ 4) : False := by omega

#print axioms directional_core
#print axioms core_bound
#print axioms residual_budget
#print axioms cut_budget
#print axioms saturated_pair_impossible

end PureSourceCore32
