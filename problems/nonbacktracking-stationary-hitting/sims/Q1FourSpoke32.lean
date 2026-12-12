import Std

namespace FourSpoke32

theorem four_spoke_degree_bound (b d : Int) (hb : 3 <= b)
    (h : d*(2*b-5) < 12*(b-1)) : d <= 23 := by
  by_cases hn : d <= 23
  · exact hn
  · have hh := Int.mul_le_mul_of_nonneg_right (show 24 <= d by omega) (show 0 <= 2*b-5 by omega)
    grind

-- A saturated cubic hidden vertex has label sum 3..6 and forces these
-- divisibilities, which fail for both remaining possible label sums.
theorem saturated_star8 (L m : Int) (hL : 3 <= L ∧ L <= 6) (hm : 0 < m)
    (h : 7*m = 24*(3*L-13)) : False := by omega

theorem saturated_star9 (L m : Int) (hL : 3 <= L ∧ L <= 6) (hm : 0 < m)
    (h : 11*m = 9*(9*L-40)) : False := by omega

-- Matching boundary: row-energy identity and branch budget leave exactly
-- the five listed scalar cases. k is the integral branch label count.
theorem matching_m_candidates (d r e f m k : Int)
    (hd : d=8 ∨ d=9) (hr : 3<=r ∧ r<d)
    (he : e=1 ∨ e=2) (hf : f=1 ∨ (f=2 ∧ r=3)) (hm : 0<m)
    (h : m*(2*r-3)=(d+(3*d-3)*e)*(2*r-3)-(2*d-3)*r*f)
    (hk : 4*m=d*k) :
    (d=8 ∧ e=1 ∧ r=3 ∧ f=1 ∧ m=16) ∨
    (d=8 ∧ e=2 ∧ r=3 ∧ f=2 ∧ m=24) ∨
    (d=9 ∧ e=1 ∧ r=3 ∧ f=1 ∧ m=18) ∨
    (d=9 ∧ e=2 ∧ r=3 ∧ f=2 ∧ m=27) ∨
    (d=9 ∧ e=2 ∧ r=4 ∧ f=1 ∧ m=45) := by
  have hrs : r=3 ∨ r=4 ∨ r=5 ∨ r=6 ∨ r=7 ∨ r=8 := by omega
  rcases hd with hd|hd <;> rcases hrs with h3|h4|h5|h6|h7|h8 <;>
    rcases he with he|he <;> rcases hf with hf|⟨hf,hr3⟩ <;>
    subst d <;> subst r <;> subst e <;> subst f <;> simp_all <;> omega

-- Cross-multiplied comparisons of the exact Green eigenvalue with the
-- required reciprocal upper bound for the five matching cases.
theorem matching_spectral_gaps :
    (11: Int)*76 < 13*96 ∧ 1*76 < 13*6 ∧
    17*29 < 5*162 ∧ 37*29 < 5*243 ∧ 71*27 < 5*405 := by decide

theorem single_matching_gap : (11:Int)*50 < 13*48 ∧ 17*19 < 5*81 := by decide

theorem independent_caps : (15:Int)*7 < 27*4 ∧ 201*5 < 18*56 := by decide

theorem eight_cycle_jensen_gaps :
    (661:Int)*24 > 11*1428 ∧ 2905*24 > 11*6324 ∧ 1699*16 > 7*3740 := by decide

-- The one-step elimination cap at a degree-four hidden vertex, compared
-- to 44/25. Formula c-c^2*(2/3-1/s)/s for s=3,...,7, cleared denominators.
theorem four_hidden_incidence_cap (s : Int) (hs : 3<=s ∧ s<=7) :
    25*(4*s*(3*s-4)*3 - 16*(2*s-3)) <= 44*3*(3*s-4)*(3*s-4) := by
  have h : s=3 ∨ s=4 ∨ s=5 ∨ s=6 ∨ s=7 := by omega
  rcases h with h|h|h|h|h <;> subst s <;> decide

-- Exact Fourier-Motzkin elimination is sound: a positive row combination
-- eliminates the selected coordinate and preserves nonnegativity/strictness.
theorem elimination_nonnegative (a b x y : Int) (ha : 0<a) (hb : b<0)
    (hx : 0<=x) (hy : 0<=y) : 0<=a*y-b*x := by
  have h1 := Int.mul_nonneg (show 0<=a by omega) hy
  have h2 := Int.mul_nonpos_of_nonpos_of_nonneg (show b<=0 by omega) hx
  omega

theorem elimination_strict (a b x y : Int) (ha : 0<a) (hb : b<0)
    (hx : 0<=x) (hy : 0<=y) (hs : 0<x ∨ 0<y) : 0<a*y-b*x := by
  rcases hs with hs|hs
  · have h1 := Int.mul_nonneg (show 0<=a by omega) hy
    have h2 := Int.mul_neg_of_neg_of_pos hb hs
    omega
  · have h1 := Int.mul_pos ha hs
    have h2 := Int.mul_nonpos_of_nonpos_of_nonneg (show b<=0 by omega) hx
    omega

end FourSpoke32
#print axioms FourSpoke32.four_spoke_degree_bound
#print axioms FourSpoke32.saturated_star8
#print axioms FourSpoke32.saturated_star9
#print axioms FourSpoke32.matching_m_candidates
#print axioms FourSpoke32.matching_spectral_gaps
#print axioms FourSpoke32.single_matching_gap
#print axioms FourSpoke32.independent_caps
#print axioms FourSpoke32.eight_cycle_jensen_gaps
#print axioms FourSpoke32.four_hidden_incidence_cap
#print axioms FourSpoke32.elimination_nonnegative
#print axioms FourSpoke32.elimination_strict
