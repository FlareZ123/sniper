import Std

namespace CleanRowReduction32

/-- A nonpeelable instance has at most as many clean rows as unique target
    slots in its dirty rows. These three cardinality inequalities imply the
    finite core bound. The mathematical injection is proved in the manuscript. -/
theorem core_bound (k D R : Nat) (hD : D ≤ 2*R)
    (hR : R ≤ 3*D) (hinj : k-D ≤ 3*D-R) : k ≤ 7*R := by omega

theorem sharper_core_bound (k D R : Nat) (hR : R ≤ 3*D)
    (hinj : k-D ≤ 3*D-R) : k ≤ 4*D-R := by omega

theorem peel_budget (k l p c : Nat) (hk : k = l+p) (hl : 1 ≤ l) (hp : c ≤ 3*p) :
    c+3*(l-1) ≤ 3*(k-1) := by omega

theorem additive_budget (k l R p c d : Nat) (hk : k = l+p)
    (hl : 1 ≤ l) (hcore : l ≤ 7*R) (hp : c ≤ 3*p)
    (hd : d ≤ 4*l-2) : c+d ≤ 3*(k-1)+7*R+1 := by omega

theorem residual_four_thirds (l W C d : Nat) (hl : 1 ≤ l)
    (hW : W ≤ 3*l) (hc : 1 ≤ C) (hfull : W = 3*l → 2 ≤ C)
    (hd : 3*d+3*C ≤ 4*W) : d ≤ 4*l-2 := by
  by_cases h : W = 3*l
  · have := hfull h
    omega
  · omega

#print axioms core_bound
#print axioms sharper_core_bound
#print axioms peel_budget
#print axioms additive_budget
#print axioms residual_four_thirds
end CleanRowReduction32
