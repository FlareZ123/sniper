import Std

/- Arithmetic cores only. h,B,k classification, local intersection
   multiplicities, normalization and Segre identities are analytic. -/
theorem cubic_second_band_min (m h b k N : Int)
    (hm : 5 ≤ m)
    (cases : (h=1 ∧ b=0 ∧ k=2) ∨ (h=1 ∧ b=1 ∧ k=1) ∨
             (h=2 ∧ b=0 ∧ k=1) ∨ (h=2 ∧ b=1 ∧ k=0))
    (c1 : h=1 → b=0 → k=2 → 2*m-1+2+(2*m-5) ≤ N)
    (c2 : h=1 → b=1 → k=1 → 2*m-1+(m-1)+(m-2) ≤ N)
    (c3 : h=2 → b=0 → k=1 → 3*m-3+1+(m-2) ≤ N)
    (c4 : h=2 → b=1 → k=0 → 3*m-3+(m-1) ≤ N) : 4*m-4 ≤ N := by
  rcases cases with c|c|c|c
  · have := c1 c.1 c.2.1 c.2.2
    omega
  · have := c2 c.1 c.2.1 c.2.2
    omega
  · have := c3 c.1 c.2.1 c.2.2
    omega
  · have := c4 c.1 c.2.1 c.2.2
    omega

theorem cubic_first_band_exact_ambient (m N e1 e2 : Int)
    (h1 : 0 ≤ e1 ∧ e1 ≤ 1) (h2 : 0 ≤ e2 ∧ e2 ≤ 1)
    (hN : N=3*m-2+e1+e2) :
    N-1=3*(m-1) ∨ N-1=3*(m-1)+1 ∨ N-1=3*(m-1)+2 := by omega

theorem cubic_upper_witness_count (m : Int) :
    m+(m-3)+4+(2*m-5)=4*m-4 := by omega

theorem cubic_upper_band_excludes_four_quadratic_variables (r n : Int)
    (hr : 6 ≤ r) (hn : n=4*r-1) : ¬ (5*r-6 ≤ n) := by omega

theorem cubic_upper_band_dominates_quadratic (r c2 c3 : Int)
    (hr : 0 < r) (hc2 : 0 ≤ c2) :
    1+r+c2+c3 < 1+2*r+2*c2+c3 := by omega

theorem cubic_two_small_quadratic_comparisons : (2:Nat)^4 < 25 ∧ 2^5 < 41 := by decide

theorem cubic_plane_multidegree_subtraction (a b : Nat) (hab : a+b=2) :
    4-(a+b)=2 := by omega

#print axioms cubic_second_band_min
#print axioms cubic_first_band_exact_ambient
#print axioms cubic_upper_witness_count
#print axioms cubic_upper_band_excludes_four_quadratic_variables
#print axioms cubic_upper_band_dominates_quadratic
#print axioms cubic_two_small_quadratic_comparisons
#print axioms cubic_plane_multidegree_subtraction
