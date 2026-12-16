import Std
set_option warningAsError true

-- All scalars are normalized polynomial values/logarithmic derivatives at z=1.
-- The sole possibly nonzero child contribution to P' is c.
theorem spine_numerator (r d a c S : Rat)
    (hr : 0 ≤ r) (hd0 : 0 ≤ d) (_hd1 : d ≤ 1)
    (_ha : 0 ≤ a) (hc1 : c ≤ a) (hc0 : 0 ≤ r*(1-d)+c)
    (hS : r ≤ S) :
    0 ≤ r*(1-d)+c ∧ r*(1-d)+c ≤ S+a := by
  constructor
  · exact hc0
  · have h : r*(1-d) ≤ r := by
      have h := Rat.mul_le_mul_of_nonneg_left (show 1-d ≤ 1 by grind) hr
      simpa using h
    grind

-- The leaf-extended numerator remains nonnegative; W is the contribution
-- of all children to the derivative of S, E=S-W.
theorem unary_margin (S P W K : Rat)
    (hS : 0 ≤ S) (_hP : 0 ≤ P) (hP1 : P ≤ 1)
    (_hW : 0 ≤ W) (hWS : W ≤ S) (hK : K ≤ P) :
    0 ≤ (S+P)*(1+W) - (S+1)*(W+K) := by
  have h1 := Rat.mul_nonneg (show 0 ≤ 1-P by grind) (show 0 ≤ S-W by grind)
  have h2 := Rat.mul_nonneg (show 0 ≤ S+1 by grind) (show 0 ≤ P-K by grind)
  grind

-- If a forest of children satisfies the leaf extension margin,
-- any one child contribution with an additional product factor in [0,1]
-- remains nonnegative.
theorem weighted_child (w c p : Rat)
    (hw : 0 ≤ w) (hc : 0 ≤ w+c) (hp : 0 ≤ p) (hp1 : p ≤ 1) :
    0 ≤ w+p*c := by
  have h1 := Rat.mul_nonneg hp hc
  have h2 := Rat.mul_nonneg (show 0 ≤ 1-p by grind) hw
  grind

-- Cross-multiplied difference between original and flattened means.
-- E=S-W, N=W+K=D*d and D=S+P.
theorem flatten_gap (S P E N k : Rat)
    (hS : 0 ≤ S) (hP : 0 ≤ P) (hE : 0 ≤ E) (hN : 0 ≤ N)
    (hk : 0 < k) :
    0 ≤ E*(k*(S+P)+1) + k*N*(S+k+1) := by
  have hkD := Rat.mul_nonneg (Rat.le_of_lt hk) (Rat.add_nonneg hS hP)
  have h1 := Rat.mul_nonneg hE (show 0 ≤ k*(S+P)+1 by grind)
  have h2 := Rat.mul_nonneg (Rat.mul_nonneg (Rat.le_of_lt hk) hN) (show 0 ≤ S+k+1 by grind)
  grind

theorem flatten_strict (S P E N k : Rat)
    (hS : 0 ≤ S) (hP : 0 ≤ P) (hE : 0 ≤ E) (hN : 0 ≤ N)
    (hk : 0 < k) (h : 0 < E ∨ 0 < N) :
    0 < E*(k*(S+P)+1) + k*N*(S+k+1) := by
  have hkD0 := Rat.mul_nonneg (Rat.le_of_lt hk) (Rat.add_nonneg hS hP)
  have hD : 0 < k*(S+P)+1 := by grind
  have hL : 0 < S+k+1 := by grind
  have hkD := Rat.mul_nonneg (Rat.le_of_lt hk) (Rat.add_nonneg hS hP)
  have h1 := Rat.mul_nonneg hE (show 0 ≤ k*(S+P)+1 by grind)
  have h2 := Rat.mul_nonneg (Rat.mul_nonneg (Rat.le_of_lt hk) hN) (show 0 ≤ S+k+1 by grind)
  rcases h with h | h
  · have := Rat.mul_pos h hD
    grind
  · have := Rat.mul_pos (Rat.mul_pos hk h) hL
    grind

#print axioms spine_numerator
#print axioms unary_margin
#print axioms weighted_child
#print axioms flatten_gap
#print axioms flatten_strict
