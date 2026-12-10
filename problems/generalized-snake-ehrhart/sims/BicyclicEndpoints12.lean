import Std

/-! Large-order scalar endpoints and concavity bridge. -/
set_option maxHeartbeats 0
set_option grind.warning false

theorem quadratic_bridge (a b c l u x : Int) (ha : 0 ≤ a) (hl : l ≤ x) (hu : x ≤ u) (hlu : l < u)
    (h1 : 0 ≤ -a*l*l+b*l+c) (h2 : 0 ≤ -a*u*u+b*u+c) :
    0 ≤ -a*x*x+b*x+c := by
  have hId : (u-l)*(-a*x*x+b*x+c) = (u-x)*(-a*l*l+b*l+c)+(x-l)*(-a*u*u+b*u+c)+a*(u-l)*(x-l)*(u-x) := by grind
  have hx : 0 ≤ x-l := by omega
  have hy : 0 ≤ u-x := by omega
  have hz : 0 < u-l := by omega
  have hp1 := Int.mul_nonneg hy h1
  have hp2 := Int.mul_nonneg hx h2
  have hp3 := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg ha (Int.le_of_lt hz)) hx) hy
  have ht : 0 ≤ (u-l)*(-a*x*x+b*x+c) := by omega
  apply Int.le_of_mul_le_mul_left (a := u-l) (h := hz)
  simpa using ht

-- x=2t. Q=4 times the quadrupled lower bound on the margin.
def Qplus (M x : Int) : Int := -7*x^2+(8*M^2-32*M+64)*x+4*(-12*M^2+32*M-100)
def Qzero (i M x : Int) : Int := -3*x^2+(8*M^2-16*M)*x+4*(-6*M^2-4*M^2*i-2*M+4*M*i-48-4*i^2)

theorem plus_left (k : Int) : Qplus (k+8) 10 = 32*k^2+320*k+52 := by unfold Qplus; grind

theorem plus_right (k : Int) : Qplus (k+8) (3*(k+8)+12) = 24*k^3+465*k^2+2264*k := by unfold Qplus; grind

theorem zero_left_0 (k : Int) : Qzero 0 (k+6) 10 = 56*k^2+504*k+516 := by unfold Qzero; grind

theorem zero_left_1 (k : Int) : Qzero 1 (k+6) 10 = 40*k^2+328*k+20 := by unfold Qzero; grind

theorem zero_right_0 (k : Int) : Qzero 0 (k+6) (3*(k+6)+14) = 24*k^3+445*k^2+2264*k+1968 := by unfold Qzero; grind

theorem zero_right_1 (k : Int) : Qzero 1 (k+6) (3*(k+6)+14) = 24*k^3+429*k^2+2088*k+1472 := by unfold Qzero; grind

theorem plus_low_margin (n : Int) (h : 22 ≤ n) : 3*n+9 < 5*n-12 := by omega

theorem zero_low_margin (n : Int) (h : 18 ≤ n) : 3*n+9 < n*n-3*n-3 := by
  let k := n-18
  have hk : 0 ≤ k := by omega
  have hk2 : 0 ≤ k^2 := Int.pow_nonneg hk
  have he : n*n-3*n-3-(3*n+9) = k^2+30*k+204 := by dsimp [k]; grind
  omega

#print axioms quadratic_bridge
#print axioms plus_left
#print axioms plus_right
#print axioms zero_left_0
#print axioms zero_left_1
#print axioms zero_right_0
#print axioms zero_right_1
#print axioms plus_low_margin
#print axioms zero_low_margin
