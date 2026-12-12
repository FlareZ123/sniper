import Std
namespace PairedFinite112

/-- The nonzero defect budget forces a weight-four orbit for m >= 14. -/
theorem weight_four (m v : Int) (hm : 14 <= m) (hv : 0 <= v)
    (hv2 : v*v <= 2*m-7) : 3*v < m := by
  by_cases h : 3*v < m
  · exact h
  · exfalso
    have h1 : m <= 3*v := by omega
    have h2 := Int.mul_nonneg (show 0 <= 3*v-m by omega) (show 0 <= 3*v+m by omega)
    have he : (3*v-m)*(3*v+m) = 9*(v*v)-m*m := by grind
    have h3 := Int.mul_nonneg (show 0 <= m-14 by omega) (show 0 <= m-4 by omega)
    have he3 : (m-14)*(m-4) = m*m-18*m+56 := by grind
    omega

/-- Outside a lifted subgroup, delete one representative per weight >= 3
    sign orbit and possibly a whole pair from a weight-four orbit. -/
theorem residual_counts (r j s b e v : Int)
    (hr : 0 <= r) (hj : 0 <= j) (hs : 0 <= s) (hb : 0 <= b)
    (he : 0 <= e) (he1 : e <= 1) (hev : j <= v) (her : e <= r) :
    let x := 4*r+3*j+2*s+b
    let c := 3*r+2*j+2*s+b-2*e
    let c1 := 2*r+2*j+s+b-e
    let c2 := r+s-e
    c = c1+c2 ∧ 0 <= c2 ∧ c2 <= c1 ∧
      3*x-v <= 4*(c+2) ∧ 2*x <= 3*(c+2) ∧ x <= 2*(c1+1) := by
  dsimp
  omega

/-- For nonnegative residual occupancy, the two-layer lower bound
    exceeds the required lower bound on the number of first-layer terms. -/
theorem residual_positive (r j s b e : Int)
    (hr : 0 <= r) (hj : 0 <= j) (hs : 0 <= s) (hb : 0 <= b)
    (he : 0 <= e) (he1 : e <= 1) (her : e <= r)
    (hx : 0 < 4*r+3*j+2*s+b) :
    0 < 3*r+2*j+2*s+b-2*e := by omega

/-- Exact first differences of F over integer cardinalities. -/
def F (n : Int) : Int := 1 + (n+1)*(n+1)/4

theorem F_diff (n : Int) : F (n+1) - F n = (n+2)/2 := by
  unfold F
  let k := n/2
  have hk : n=2*k ∨ n=2*k+1 := by omega
  rcases hk with h|h
  · have a : (n+1)*(n+1)=4*(k*k+k)+1 := by rw [h]; grind
    have b : (n+1+1)*(n+1+1)=4*(k*k+2*k+1) := by rw [h]; grind
    omega
  · have a : (n+1)*(n+1)=4*(k*k+2*k+1) := by rw [h]; grind
    have b : (n+1+1)*(n+1+1)=4*(k*k+3*k+2)+1 := by rw [h]; grind
    omega

/-- A one-step balancing move cannot increase the sum of F values. -/
theorem F_balance (x y : Int) (h : x+2 <= y) :
    F (x+1) + F (y-1) <= F x + F y := by
  have a := F_diff x
  have b := F_diff (y-1)
  have e : y-1+1=y := by omega
  rw [e] at b
  omega

#print axioms weight_four
#print axioms residual_counts
#print axioms residual_positive
#print axioms F_diff
#print axioms F_balance
end PairedFinite112
