import Std
namespace NBTemplateVariational36
set_option maxHeartbeats 1500000
set_option linter.unusedVariables false

-- Pairwise upper bounds are exactly compatibility of leaf and branching duals.
theorem paired_dual (r ep el qp ql k : Rat)
    (h : ep+(k-2)*el <= r*(qp+(k-2)*ql)) :
    ep-r*qp <= (k-2)*(r*ql-el) := by grind

-- An excess in one branching component survives pairing with a tight cap.
theorem branching_witness (r l ep el qp ql k : Rat)
    (hp : r*qp+l*(k-2) < ep) (hl : el=r*ql-l) :
    r*(qp+(k-2)*ql) < ep+(k-2)*el := by
  rw [hl]
  grind

-- A leaf excess survives pairing with a tight hub of any degree >2.
theorem leaf_witness (r l ep el qp ql k : Rat)
    (hk : 2 < k) (hp : ep=r*qp+l*(k-2)) (hl : r*ql-l < el) :
    r*(qp+(k-2)*ql) < ep+(k-2)*el := by
  have h := Rat.mul_lt_mul_of_pos_left hl (by grind : 0 < k-2)
  grind

-- A neutral component can dominate the density by subdividing each tree edge.
-- Exact cancellation isolates a term independent of subdivision multiplicity.
theorem neutral_density (a b e q K r : Rat) (h : r*q=e) :
    (a+K*e)-r*(b+K*q)=a-r*b := by grind

-- Scalar endpoint of the uniform source-stub perturbation bound.
theorem perturbation_coeff (c d x y : Rat)
    (hc : 0 <= c) (hc3 : c <= 3) (hd : 3 <= d)
    (hxy : 0 <= x) (h1 : x*d=1) (hy : y=4*c+c*c*x) : y <= 15 := by
  have h2 := Rat.mul_le_mul_of_nonneg_right hc3 hc
  have h3 := Rat.mul_le_mul_of_nonneg_left hc3 (by grind : 0 <= (3:Rat))
  have h4 : c*c <= 9 := by grind
  have h5 := Rat.mul_le_mul_of_nonneg_left hd hxy
  have h6 : 3*x <= 1 := by grind
  have h7 := Rat.mul_le_mul_of_nonneg_right h4 hxy
  grind

theorem final_error (s delta : Rat) (hs : 1 <= s) (hdelta : 0 <= delta)
    (hd : delta <= 1/12) : 15*s/4+delta <= 4*s := by grind

-- Augmentation changes the dual by one bridge and costs a source-root error.
theorem source_augmentation (E Ep r q l k err : Rat)
    (hE : E <= Ep+err) (hp : Ep <= r*q+l*(k+1-2)) :
    E <= r*q+l*(k-2)+l+err := by grind

-- Summing local duals over a component tree, then dropping the nonnegative
-- bridge-distance penalty, gives the finite-order O(sqrt(n)) upper bound.
theorem global_upper (E r n l L err W N delta : Rat)
    (hl1 : l <= L) (hl2 : -l <= L) (hE : E <= r*n-2*l+L+err)
    (hW : 0 <= W) (hN : N <= 1) (hdelta : delta=E-1-W+N) :
    delta <= r*n+3*L+err := by grind

#print axioms paired_dual
#print axioms branching_witness
#print axioms leaf_witness
#print axioms neutral_density
#print axioms perturbation_coeff
#print axioms final_error
#print axioms source_augmentation
#print axioms global_upper
end NBTemplateVariational36
