import Std
set_option maxHeartbeats 2000000
namespace RankThreeCapacity10

-- The three rational edge-capacity inequalities for one cyclic orientation.
-- This is the algebraic gate; the proof in the manuscript is over the reals.
theorem orientation (a b c u v w : Rat)
    (hu : 0 < u) (hv : 0 < v) (hw : 0 < w)
    (hu1 : u < 1) (hv1 : v < 1) (hw1 : w < 1)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (h1 : a <= u*(1-v)) (h2 : b <= v*(1-w))
    (h3 : c <= w*(1-u)) :
    let p := u*v*w
    0 < p ∧ (1-a-b-c)*p >= p*p+a*b*c := by
  dsimp
  have hp : 0 < u*v*w := Rat.mul_pos (Rat.mul_pos hu hv) hw
  have hA : 0 <= u*(1-v) := Rat.mul_nonneg (by grind) (by grind)
  have hB : 0 <= v*(1-w) := Rat.mul_nonneg (by grind) (by grind)
  have hC : 0 <= w*(1-u) := Rat.mul_nonneg (by grind) (by grind)
  have hAB : a*b <= (u*(1-v))*(v*(1-w)) := by
    exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt hb)) (Rat.mul_le_mul_of_nonneg_left h2 hA)
  have hABC : a*b*c <= ((u*(1-v))*(v*(1-w)))*(w*(1-u)) := by
    exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hAB (Rat.le_of_lt hc)) (Rat.mul_le_mul_of_nonneg_left h3 (Rat.mul_nonneg hA hB))
  have hsum : u*v*w+(1-u)*(1-v)*(1-w) <= 1-a-b-c := by grind
  have hmul := Rat.mul_le_mul_of_nonneg_right hsum (Rat.le_of_lt hp)
  constructor
  · exact hp
  · grind

-- No division is needed: pick the smaller of the two cycle products.
theorem min_product (a b c d e p q : Rat)
    (hp : 0 < p) (hq : 0 < q)
    (hpE : p <= e) (hqD : q <= d)
    (hprod : d*e = a*b*c)
    (hP : (1-a-b-c)*p >= p*p+a*b*c)
    (hQ : (1-a-b-c)*q >= q*q+a*b*c) :
    a+b+c+d+e <= 1 := by
  by_cases hpq : p <= q
  · have hnon := Rat.mul_nonneg (show 0 <= d-p by grind) (show 0 <= e-p by grind)
    have hmul : 0 <= (1-a-b-c-d-e)*p := by grind
    by_cases hn : a+b+c+d+e <= 1
    · exact hn
    · have hm : (1-a-b-c-d-e)*p < 0 := (Rat.mul_neg_iff_of_pos_right hp).2 (by grind)
      grind
  · have hnon := Rat.mul_nonneg (show 0 <= d-q by grind) (show 0 <= e-q by grind)
    have hmul : 0 <= (1-a-b-c-d-e)*q := by grind
    by_cases hn : a+b+c+d+e <= 1
    · exact hn
    · have hm : (1-a-b-c-d-e)*q < 0 := (Rat.mul_neg_iff_of_pos_right hq).2 (by grind)
      grind

-- Both orientations of the same three edge-pair products.
theorem determinant_gate (a b c d e u v w U V W : Rat)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hu : 0 < u) (hv : 0 < v) (hw : 0 < w)
    (hu1 : u < 1) (hv1 : v < 1) (hw1 : w < 1)
    (hU : 0 < U) (hV : 0 < V) (hW : 0 < W)
    (hU1 : U < 1) (hV1 : V < 1) (hW1 : W < 1)
    (h1 : a <= u*(1-v)) (h2 : b <= v*(1-w)) (h3 : c <= w*(1-u))
    (h4 : a <= U*(1-W)) (h5 : b <= V*(1-U)) (h6 : c <= W*(1-V))
    (hE : u*v*w <= e) (hD : U*V*W <= d)
    (hprod : d*e = a*b*c) : a+b+c+d+e <= 1 := by
  have h := orientation a b c u v w hu hv hw hu1 hv1 hw1 ha hb hc h1 h2 h3
  have h' := orientation a c b U W V hU hW hV hU1 hW1 hV1 ha hc hb h4 h6 h5
  dsimp at h h'
  have hq : 0 < U*V*W := by grind
  have hQ : (1-a-b-c)*(U*V*W) >= (U*V*W)*(U*V*W)+a*b*c := by grind
  exact min_product a b c d e (u*v*w) (U*V*W) h.1 hq hE hD hprod h.2 hQ

-- Explicit first adjugate column gives a positive feasible center.
theorem adjugate_gate (x12 x13 x21 x23 x31 x32 : Rat)
    (h12 : 0 < x12) (h13 : 0 < x13) (h21 : 0 < x21)
    (h23 : 0 < x23) (h31 : 0 < x31) (h32 : 0 < x32)
    (hc : x23*x32 < 1)
    (hdet : x12*x21+x13*x31+x23*x32+x12*x23*x31+x13*x32*x21 <= 1) :
    ∃ z1 z2 z3 : Rat, 0 < z1 ∧ 0 < z2 ∧ 0 < z3 ∧
      x12*z2+x13*z3 <= z1 ∧ x21*z1+x23*z3 <= z2 ∧ x31*z1+x32*z2 <= z3 := by
  refine ⟨1-x23*x32, x21+x23*x31, x31+x32*x21, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · grind
  · have := Rat.mul_pos h23 h31; grind
  · have := Rat.mul_pos h32 h21; grind
  · grind
  · grind
  · grind

-- The explicit center contradicts any positive combination whose three
-- folded coordinates are all negative.
theorem negative_combination_impossible (x12 x13 x21 x23 x31 x32 d1 d2 d3 : Rat)
    (hd1 : 0 < d1) (hd2 : 0 < d2) (hd3 : 0 < d3)
    (hz : ∃ z1 z2 z3 : Rat, 0 < z1 ∧ 0 < z2 ∧ 0 < z3 ∧
      x12*z2+x13*z3 <= z1 ∧ x21*z1+x23*z3 <= z2 ∧ x31*z1+x32*z2 <= z3) :
    ¬ (d1-d2*x21-d3*x31 < 0 ∧ d2-d1*x12-d3*x32 < 0 ∧ d3-d1*x13-d2*x23 < 0) := by
  obtain ⟨z1,z2,z3,hz1,hz2,hz3,h1,h2,h3⟩ := hz
  intro h
  have p1 := Rat.mul_nonneg (show 0 <= z1-x12*z2-x13*z3 by grind) (Rat.le_of_lt hd1)
  have p2 := Rat.mul_nonneg (show 0 <= z2-x21*z1-x23*z3 by grind) (Rat.le_of_lt hd2)
  have p3 := Rat.mul_nonneg (show 0 <= z3-x31*z1-x32*z2 by grind) (Rat.le_of_lt hd3)
  have n1 := (Rat.mul_neg_iff_of_pos_right hz1).2 h.1
  have n2 := (Rat.mul_neg_iff_of_pos_right hz2).2 h.2.1
  have n3 := (Rat.mul_neg_iff_of_pos_right hz3).2 h.2.2
  grind

#print axioms orientation
#print axioms min_product
#print axioms determinant_gate
#print axioms adjugate_gate
#print axioms negative_combination_impossible
end RankThreeCapacity10
