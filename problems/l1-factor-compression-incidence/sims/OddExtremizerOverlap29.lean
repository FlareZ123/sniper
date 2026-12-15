import Lean
open Lean
open Lean.Grind

namespace OddExtremizerOverlap29

private theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  rcases (show 0 ≤ x ∨ 0 ≤ -x by grind) with h | h
  · exact Rat.mul_nonneg h h
  · have hh := Rat.mul_nonneg h h
    grind

theorem separating_slack (K tau ell : Rat) (h : tau*tau ≤ K) :
    (tau-2*ell)*(tau-2*ell) ≤ K-4*ell*(tau-ell) := by
  grind

theorem two_separating_slacks (K J u v ell d : Rat)
    (hK : u*u ≤ K) (hJ : v*v ≤ J) (hd : 0 ≤ d)
    (hgap : d ≤ u-v) :
    d*d ≤ 2*((K-4*ell*(u-ell))+(J-4*ell*(v-ell))) := by
  have hp := Rat.mul_nonneg (show 0 ≤ u-v-d by grind) (show 0 ≤ u-v+d by grind)
  have hs := sq_nonneg (u+v-4*ell)
  grind

theorem cross_leakage_strict (a m b d s : Rat)
    (hm : 2 ≤ m) (ha : 0 < a+1) (hd : 0 < d)
    (hs : 2*b < s) (hprod : d*s=a+1) :
    0 < (a+1)*m-4*b*d := by
  have h1 := Rat.mul_pos hd (show 0 < s-2*b by grind)
  have h2 := Rat.mul_nonneg (show 0 ≤ m-2 by grind) (show 0 ≤ a+1 by grind)
  grind

theorem identity_cross_slack (a m c z : Rat)
    (ha : 1 ≤ a) (hm : 0 ≤ m) (hc : m ≤ c) (hz : z ≤ 1) :
    (a-1)*m ≤ (a+1)*c-2*m*z := by
  have h1 := Rat.mul_nonneg (show 0 ≤ a+1 by grind) (show 0 ≤ c-m by grind)
  have h2 := Rat.mul_nonneg hm (show 0 ≤ 1-z by grind)
  grind

theorem half_sum_slack (S eta P N : Rat)
    (hP : eta*P ≤ S) (hN : eta*N ≤ S) :
    eta*(P+N) ≤ 2*S := by grind

theorem mixed_row_bound (a b u v w P Q z : Rat)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hw : 0 ≤ w)
    (ha : a ≤ w) (hb : b ≤ w) (hP : u ≤ P) (hQ : v ≤ Q)
    (hza : z ≤ a*u) (hzb : z ≤ b*v) :
    z ≤ w*P ∧ z ≤ w*Q := by
  have h1 := Rat.mul_nonneg hu (show 0 ≤ w-a by grind)
  have h2 := Rat.mul_nonneg hv (show 0 ≤ w-b by grind)
  have h3 := Rat.mul_nonneg hw (show 0 ≤ P-u by grind)
  have h4 := Rat.mul_nonneg hw (show 0 ≤ Q-v by grind)
  grind

theorem overlap_absorption (c W omega eta M : Rat)
    (hc : c ≤ W) (ho : 0 ≤ omega) (hM : 0 ≤ M)
    (hbudget : 4*W*omega ≤ eta) :
    4*c*omega*M ≤ eta*M := by
  have h1 := Rat.mul_nonneg (show 0 ≤ W-c by grind) ho
  have h2 := Rat.mul_nonneg (show 0 ≤ eta-4*c*omega by grind) hM
  grind

theorem tangent_cap (S r beta x : Rat)
    (hS : S ≤ r*beta) (hx : x+(r-2)*beta ≤ S) :
    x ≤ 2*beta := by grind

#print axioms separating_slack
#print axioms two_separating_slacks
#print axioms cross_leakage_strict
#print axioms identity_cross_slack
#print axioms half_sum_slack
#print axioms mixed_row_bound
#print axioms overlap_absorption
#print axioms tangent_cap

end OddExtremizerOverlap29
