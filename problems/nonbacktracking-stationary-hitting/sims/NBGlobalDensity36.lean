import Std
namespace NBGlobalDensity36
set_option maxHeartbeats 1500000
set_option linter.unusedVariables false

-- The grounded Green/forest derivative algebra. gu,gv are diagonal entries,
-- g is the offdiagonal entry; r is the effective resistance.
theorem forest_derivative (gu gv g r : Rat) (hr : r=gu+gv-2*g) :
    4*(gu*(gu-g)+gv*(gv-g)-r*g-(gu-g)*(gv-g)) =
      r*r+3*(gu-gv)*(gu-gv) := by grind

-- Opposite directed port currents on an edge (resistance factors cleared).
theorem rooted_moment (r d p pp : Rat)
    (hp : 2*p=r+d) (hpp : 2*pp=r-d) :
    2*(p*p+pp*pp)=r*r+d*d := by grind

-- Cut packing with missing internal degree charged to external bridge stubs.
theorem cut_budget (D q k N x : Rat)
    (h : (D+1)*(N+1)-q <= 2*x*N+k) :
    (D+1-2*x)*N <= q+k-D-1 := by grind

theorem chain_budget (s D L b : Rat)
    (hD : 0 < D) (hs : D <= 4*s) (hL : 32*L <= D)
    (h : D*s <= 4*L*D+2*b) : D*s <= 4*b := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hL (by grind : 0 <= D)
  have h2 := Rat.mul_le_mul_of_nonneg_left hs (by grind : 0 <= D)
  grind

-- Per-component rooted forest estimate and bridge-budget leverage moment.
theorem combine_forest (A B M W X F J E : Rat)
    (hX : X <= A+4*B+M-1+E) (hF : F <= A-B+(W-1)/2+E)
    (hJ : 3*J=X+2*F) (hB : 2*B+M <= W) :
    J <= A+(2*W-2)/3+E := by grind

-- No small block with total vertex-plus-bridge load below 5D/4.
theorem small_component (D q k : Rat)
    (hq : 3 <= q) (hqd : q <= D) (hk : k >= q*(D+1-q)) :
    2*D <= q+k := by
  have h1 := Rat.mul_nonneg (by grind : 0 <= D-q) (by grind : 0 <= q-2)
  have he : q*(D+2-q)-2*D=(D-q)*(q-2) := by grind
  grind

-- Dense block perturbation: square and cancel the 1/q baseline.
theorem dense_square (q D m z a : Rat)
    (hq : 0 < q) (hD : 0 < D) (hz : z*D=1) (ha : a*q=1)
    (hm : 0 <= m+1) (hqm : 4*q <= 5*D) (hmD : 4*(m+1) <= D) :
    q*(a+20*(m+1)*z*z)*(a+20*(m+1)*z*z)-a <= 165*(m+1)*z*z := by
  have hz0 : 0 <= z := by
    by_cases h : 0 <= z
    · exact h
    · have h' := Rat.mul_nonneg (by grind : 0 <= -z) (by grind : 0 <= D)
      grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hqm (by grind : 0 <= m+1)
  have h2 := Rat.mul_le_mul_of_nonneg_left hmD (by grind : 0 <= 5*D)
  have h3 : 16*q*(m+1) <= 5*D*D := by grind
  have hzsq := Rat.mul_nonneg hz0 hz0
  have h4 := Rat.mul_le_mul_of_nonneg_right h3 hzsq
  have h5 : 16*q*(m+1)*z*z <= 5 := by grind
  have h6 := Rat.mul_le_mul_of_nonneg_right h5 (Rat.mul_nonneg hm hzsq)
  have he : q*(a+20*(m+1)*z*z)*(a+20*(m+1)*z*z)-a =
      40*(m+1)*z*z+400*q*(m+1)*z*z*((m+1)*(z*z)) := by grind
  rw [he]
  grind

-- The dual slope wins for every nonminimal dense component, m>=2.
theorem dense_dual (D z m : Rat)
    (hD : 600 <= D) (hz : z*D=1) (hz0 : 0 <= z) (hz1 : z <= 1/600)
    (hm : 2 <= m) :
    1+167*(m+1)*z*z <= 1-4*z*z+(1-4*z*z)*(m-1)*z := by
  have hs := Rat.mul_nonneg hz0 hz0
  have h1 := Rat.mul_le_mul_of_nonneg_right hz1 hz0
  have h2 := Rat.mul_le_mul_of_nonneg_left hz1 (by grind : 0 <= (1/600 : Rat))
  have h3 : z*z <= 1/360000 := by grind
  have h4 : 0 <= (1-4*z*z)*z := Rat.mul_nonneg (by grind) hz0
  have h5 := Rat.mul_le_mul_of_nonneg_left (by grind : m+1 <= 3*(m-1)) h4
  have h6 := Rat.mul_le_mul_of_nonneg_right (by grind : 3 <= m+1) hs
  have h7 : 505*z <= 1-4*z*z := by grind
  have h8 := Rat.mul_le_mul_of_nonneg_right h7 (Rat.mul_nonneg (by grind : 0 <= m+1) hz0)
  grind

-- For W >= 5D/4 and u=D^(-1/8)<=1/4096, the coarse forest bound
-- has strictly lower slope than the bridge-tree dual.
theorem large_dual (W u : Rat)
    (hW : 5/4 <= W) (hu : 0 <= u) (hu1 : u <= 1/4096) :
    1/3+(2/3+40*u)*W < (59/60)*W := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hu1 (by grind : 0 <= W)
  have h2 : 0 < W := by grind
  grind

#print axioms forest_derivative
#print axioms rooted_moment
#print axioms cut_budget
#print axioms chain_budget
#print axioms combine_forest
#print axioms small_component
#print axioms dense_square
#print axioms dense_dual
#print axioms large_dual
end NBGlobalDensity36
