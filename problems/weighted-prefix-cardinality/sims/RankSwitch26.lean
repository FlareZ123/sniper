import Std

/-! Exact arithmetic of the rank-switch proof. Mass inequalities are stated
in integer units after a common denominator has been cleared. This file
checks the finite arithmetic, not the analytic UD pressure or full tree. -/
namespace RankSwitch26

/-- The ordered carry process preserves the number of complete pure-tail
bundles when crossing another dyadic denomination. -/
theorem pair_floor (a b : Nat) : (a / 2 + b) / 2 = (a + 2*b) / 4 := by
  omega

theorem pure_prefix_pairs (a total : Nat) (h : a ≤ total) :
    a / 2 ≤ total / 2 := by omega

theorem iterated_pair_floor (a k : Nat) : (a / 2^k) / 2 = a / 2^(k+1) := by
  rw [Nat.div_div_eq_div_mul, Nat.pow_succ]

/-- Exact payment using unit bundles before denomination-two coins. -/
theorem pay_units (r U n : Nat) (h : r ≤ U + 2*n)
    (hp : r % 2 = 0 ∨ 0 < U) :
    ∃ z t : Nat, z ≤ U ∧ t ≤ n ∧ r = z + 2*t ∧
      min r U ≤ z + 1 := by
  by_cases hr : r ≤ U
  · exact ⟨r,0,hr,by omega,by omega,by omega⟩
  · by_cases he : (r-U) % 2 = 0
    · refine ⟨U,(r-U)/2,by omega,?_,?_,by omega⟩ <;> omega
    · have hU : 0 < U := by omega
      refine ⟨U-1,(r-(U-1))/2,by omega,?_,?_,by omega⟩ <;> omega

/-- If at most one two-unit coin is paid while the axis remains, the
expanded inventory's two rank-one nodes leave a rank-one survivor. -/
theorem axis_survivor (n x w : Nat) (hn : 2 ≤ n) (hx : 2*x ≤ w)
    (hw : w < 4) : 1 ≤ n-x := by omega

/-- Clear denominators in the bundle-tail lower bound. The complete tail
bundles have mass F, losing <u to rounding; the number selected loses at
most one unit to parity. -/
theorem bundle_tail_payment (T W a u Z U F paid : Int)
    (hu : 0 ≤ u) (ha : 0 ≤ a) (hf : F ≤ U)
    (hfloor : T ≤ F+u) (hz : min (W-a) U ≤ Z+u)
    (hpaid : min Z F ≤ paid) :
    T-paid ≤ max 0 (T-W) + a + 2*u := by omega

/-- A mandatory marker and axis contribute only a bounded extra error. -/
theorem marker_payment (T T' W m A E : Int)
    (hm : 0 ≤ m) (hT : T' ≤ T) (hA : A ≤ max 0 (T'-(W-m))+E) :
    A ≤ max 0 (T-W)+E+m := by omega

/-- Bernoulli expansion's numerator: normalized 2:1 children preserve a
common absolute comparison error. -/
theorem expand_comparison (a0 a1 b0 b1 E : Int)
    (h0 : a0 ≤ b0+E) (h1 : a1 ≤ b1+E) :
    2*a0+a1 ≤ 2*b0+b1+3*E := by omega

/-- A reference tree pays no more than the source. Its arbitrary payment
can only remove at most the source's target from a given tail. -/
theorem tail_comparison (A B W E err afterA afterB : Int)
    (hE : 0 ≤ E) (hA : A ≤ B+E)
    (ha : afterA ≤ max 0 (A-W)+err)
    (hb0 : 0 ≤ afterB) (hb : B-W ≤ afterB) :
    afterA ≤ afterB+E+err := by omega

/-- If the high-only test fails, all retained high mass after ordinary
payment is bounded by the local rounding error. -/
theorem reset_loss (H W err rem : Int) (h : H < W)
    (hr : rem ≤ max 0 (H-W)+err) : rem ≤ err := by omega

/-- Small accumulated discard and high-tail error preserve at least half
of a large scalar residual in the low-rank forest. -/
theorem low_mass (S D X high : Int) (h : S ≥ 2*(D+high))
    (hX : X ≥ S-D-high) : 2*X ≥ S := by omega

/-- The decisive switch inequality after a long high-only run. -/
theorem long_run_gap (S Z delta retained : Int)
    (h1 : 2*Z ≤ retained) (h2 : retained ≤ S)
    (h3 : S ≤ delta+Z) : Z ≤ delta ∧ S ≤ 2*delta := by omega

/-- General reflected rank-one and rank-two stock deletion inequality,
including the exceptional bbb case with f_s-f_(s-1). -/
theorem reflected_deletion (H v prev r2 : Int)
    (hv : 0 ≤ v) (hp : 0 ≤ prev) (hr : 0 ≤ r2) :
    let c := max 0 (-(H+prev))
    let r1 := H+prev+c
    let d := max 0 (v-r1-r2)
    c+d ≤ max 0 (v-H) := by omega

theorem exceptional_defect (H v f g c d : Int)
    (hf : H-v=f-g) (hd : c+d ≤ max 0 (v-H)) :
    c+d ≤ max f (-f)+max g (-g) := by omega

/-- Exact weight splitting in a terminal-tag lane. -/
theorem tag_weight (k D j : Nat) (hj : j ≤ D) (hk : D ≤ k) :
    2^(D-j)*2^(k-D) = 2^(k-j) := by
  rw [← Nat.pow_add]
  congr 1
  omega

#print axioms pair_floor
#print axioms pure_prefix_pairs
#print axioms iterated_pair_floor
#print axioms pay_units
#print axioms axis_survivor
#print axioms bundle_tail_payment
#print axioms marker_payment
#print axioms expand_comparison
#print axioms tail_comparison
#print axioms reset_loss
#print axioms low_mass
#print axioms long_run_gap
#print axioms reflected_deletion
#print axioms exceptional_defect
#print axioms tag_weight
end RankSwitch26
