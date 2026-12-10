import Std

/-! Scalar inequalities for the all-graph one-third strict-seed obstruction.
The graph, cycle-space, witness-incidence and counting bridges are analytic. -/
namespace StrictSeedThird33

theorem capped_pair_ratio (g z : Int) (hg : 2 <= g) (hz : 0 <= z) :
    min (g-2) z * (z+2) <= z*g := by
  by_cases h : g-2 <= z
  · rw [Int.min_eq_left h]
    grind
  · rw [Int.min_eq_right (by omega)]
    have hp := Int.mul_le_mul_of_nonneg_left (show z+2 <= g by omega) hz
    exact hp

theorem degree_ratio (z : Int) (hz : 1 <= z) :
    3*(z+4) <= 5*(z+2) := by omega

theorem pair_component_budget (r a U Z W S : Int)
    (hr : 0 <= r)
    (h1 : 12*S <= 6*r*a+r*U+5*r*Z)
    (h2 : U+2*a <= 2*W-Z) (hU : 0 <= U) :
    6*S <= 3*r*W+r*Z := by
  have p := Int.mul_le_mul_of_nonneg_left h2 hr
  have ha : 2*a <= 2*W-Z := by omega
  have q := Int.mul_le_mul_of_nonneg_left ha hr
  grind

theorem overlap_budget (T E V D p ell : Int)
    (h : 2*E >= 4*T+V-D-ell*p) (hV : 0 <= V) (hE : 0 <= E) :
    4*(T-E) <= D+ell*p := by omega

theorem combined_budget (r R p W Z K S ell : Int)
    (hW : W = 2*R-p)
    (h1 : 4*K <= 4*r*R+(ell-2*r)*p-r*Z)
    (h2 : 6*S <= 3*r*W+r*Z) :
    4*K+6*S <= 10*r*R+(ell-5*r)*p := by
  subst W
  simp only [Int.mul_sub, Int.sub_mul, Int.mul_add, Int.add_mul] at h1 h2 ⊢
  grind

theorem first_cut (r R k ell K : Int)
    (hr : 1 <= r) (hR : 1 <= R) (hell : 1 <= ell)
    (hK : (k-1-2*r)*R+ell-1 <= K) (hupper : K <= 2*r*R) :
    k <= 5*r := by
  by_cases hgood : k <= 5*r
  · exact hgood
  · have h : 0 < k-1-4*r := by omega
    have hp := Int.mul_pos h (show 0 < R by omega)
    grind

theorem main_cut (r R k ell K S p : Int)
    (hr : 1 <= r) (hR : 1 <= R) (hell : 1 <= ell)
    (hp : 0 <= p) (hcap : ell <= 5*r)
    (hK : (k-1-2*r)*R+ell-1 <= K)
    (hS : (k-1-2*r)*R-1 <= S)
    (hupper : 4*K+6*S <= 10*r*R+(ell-5*r)*p) :
    k <= 3*r+1 := by
  have ha := Int.mul_nonpos_of_nonpos_of_nonneg (show ell-5*r <= 0 by omega) hp
  by_cases hgood : k <= 3*r+1
  · exact hgood
  · have hb : 1 <= k-1-3*r := by omega
    have hc := Int.mul_le_mul_of_nonneg_right hb (show 0 <= R by omega)
    grind

theorem boundary_cut (r p ell R c K S : Int)
    (hr : 1 <= r) (hR : 1 <= R) (hell : 1 <= ell)
    (hc : 1 <= c) (hp : 0 <= p) (hcap : ell <= 5*r)
    (hK : r*R+3*r*(c-1)+ell-1 <= K)
    (hS : r*R+3*r*(c-1)-1 <= S)
    (hupper : 4*K+6*S <= 10*r*R+(ell-5*r)*p) :
    c=1 ∧ (ell=1 ∨ ell=2) ∧ (5*r-ell)*p <= 10-4*ell := by
  have a := Int.mul_nonneg (show 0 <= 5*r-ell by omega) hp
  have b := Int.mul_nonneg (show 0 <= r by omega) (show 0 <= c-1 by omega)
  have he : c=1 := by
    by_cases hgood : c = 1
    · exact hgood
    · have hb := Int.mul_le_mul_of_nonneg_left (show 1 <= c-1 by omega) (show 0 <= r by omega)
      grind
  subst c
  grind

theorem two_bad (r p : Int) (hr : 1 <= r) (hp : 0 <= p)
    (h : (5*r-2)*p <= 2) : p=0 := by
  by_cases hgood : p = 0
  · exact hgood
  · have hm := Int.mul_le_mul_of_nonneg_left (show 1 <= p by omega) (show 0 <= 5*r-2 by omega)
    grind

theorem one_bad_large (r R a K : Int)
    (hr : 2 <= r) (hR : 1 <= R) (h1 : r*R <= K)
    (h2 : K <= a) (h3 : 3*a <= 4*R) : False := by
  have h := Int.mul_le_mul_of_nonneg_right hr (show 0 <= R by omega)
  grind

theorem one_bad_unit (R p H a K E : Int)
    (hp : 0 <= p) (hp1 : 4*p <= 6)
    (hH : 2*H <= 2*R-p) (ha : a <= p+H)
    (hK : R <= K) (hE : 0 <= E) (hT : K=a-E) :
    p+H=a ∧ E=0 := by omega

#print axioms capped_pair_ratio
#print axioms degree_ratio
#print axioms pair_component_budget
#print axioms overlap_budget
#print axioms combined_budget
#print axioms first_cut
#print axioms main_cut
#print axioms boundary_cut
#print axioms two_bad
#print axioms one_bad_large
#print axioms one_bad_unit
end StrictSeedThird33
