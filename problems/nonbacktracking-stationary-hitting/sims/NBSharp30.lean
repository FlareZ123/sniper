import Lean

/- Scalar inequalities for Agent 30's spanning-tree variance bound.
   No axioms beyond Lean's ordinary logical foundations. The graph-to-scalar
   reduction is established in the accompanying manuscript, not in this file. -/
namespace NBSharp30

private theorem nonneg_prod {a b : Rat} (ha : 0 ≤ a) (hb : 0 ≤ b) : 0 ≤ a*b :=
  Rat.mul_nonneg ha hb

/-- The two reciprocal parameters increase in the same order. -/
theorem parameter_order (a b A B : Rat)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (ha1 : a ≤ 1/3) (hb1 : b ≤ 1/3)
    (hA : A*(1-a)=a) (hB : B*(1-b)=b) (hab : a ≤ b) : A ≤ B := by
  have hpos : 0 < (1-a)*(1-b) := Rat.mul_pos (by grind) (by grind)
  have heq : (A-B)*((1-a)*(1-b))=a-b := by
    calc
      (A-B)*((1-a)*(1-b)) = (A*(1-a))*(1-b)-(B*(1-b))*(1-a) := by grind
      _ = a*(1-b)-b*(1-a) := by rw [hA,hB]
      _ = a-b := by grind
  by_cases h : A ≤ B
  · exact h
  · have hp : 0 < A-B := by grind
    have hh := Rat.mul_pos hp hpos
    grind

/-- If the larger transformed reciprocal is at most twice the smaller,
    the original reciprocal is at most twice the smaller as well. -/
theorem parameter_double (a b A B : Rat)
    (hA0 : 0 ≤ A) (hB0 : 0 ≤ B)
    (hA : A*(1-a)=a) (hB : B*(1-b)=b) (hBA : B ≤ 2*A) : b ≤ 2*a := by
  have ha : a*(1+A)=A := by grind
  have hb : b*(1+B)=B := by grind
  have hpos : 0 < (1+A)*(1+B) := Rat.mul_pos (by grind) (by grind)
  have hAB : 0 ≤ A*B := nonneg_prod hA0 hB0
  have heq : (2*a-b)*((1+A)*(1+B))=2*A-B+A*B := by
    calc
      (2*a-b)*((1+A)*(1+B)) = 2*(a*(1+A))*(1+B)-(b*(1+B))*(1+A) := by grind
      _ = 2*A*(1+B)-B*(1+A) := by rw [ha,hb]
      _ = 2*A-B+A*B := by grind
  by_cases h : b ≤ 2*a
  · exact h
  · have hn : 0 < b-2*a := by grind
    have hp := Rat.mul_pos hn hpos
    have heq2 : (b-2*a)*((1+A)*(1+B)) = -(2*A-B+A*B) := by grind
    grind

/-- w(a) = a-A/3 lies in [0,1/6], with A=a/(1-a). -/
theorem weight_bounds (a A : Rat) (ha : 0 ≤ a) (ha1 : a ≤ 1/3)
    (hA0 : 0 ≤ A) (hA : A*(1-a)=a) :
    0 ≤ a-A/3 ∧ a-A/3 ≤ 1/6 ∧ A ≥ a := by
  have hAa : 0 ≤ A*a := nonneg_prod hA0 ha
  have hA1 : A*(2/3) ≤ A*(1-a) := Rat.mul_le_mul_of_nonneg_left (by grind) hA0
  have hAlo : A ≥ a := by grind
  have hprod : 0 ≤ (1-2*a)*(1-3*a) := nonneg_prod (by grind) (by grind)
  have hid : (1-2*a)*(1-3*a)=6*(1-a)*(1/6-(a-A/3)) := by
    calc
      (1-2*a)*(1-3*a) = 6*(1-a)*(1/6-a)+2*a := by grind
      _ = 6*(1-a)*(1/6-a)+2*(A*(1-a)) := by rw [hA]
      _ = 6*(1-a)*(1/6-(a-A/3)) := by grind
  have hpos : 0 < 6*(1-a) := Rat.mul_pos (by grind) (by grind)
  constructor
  · grind
  constructor
  · by_cases h : a-A/3 ≤ 1/6
    · exact h
    · have hn : 0 < (a-A/3)-1/6 := by grind
      have hp := Rat.mul_pos hpos hn
      grind
  · exact hAlo

/-- w(a) increases in a on the interval [0,1/3]. -/
theorem weight_order (a b A B : Rat) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (ha1 : a ≤ 1/3) (hb1 : b ≤ 1/3)
    (hA : A*(1-a)=a) (hB : B*(1-b)=b) (hab : a ≤ b) :
    a-A/3 ≤ b-B/3 := by
  have hpos : 0 < (1-a)*(1-b) := Rat.mul_pos (by grind) (by grind)
  have hmin1 : (2/3 : Rat)*(1-b) ≤ (1-a)*(1-b) := Rat.mul_le_mul_of_nonneg_right (by grind) (by grind)
  have hmin2 : (2/3 : Rat)*(2/3) ≤ (2/3)*(1-b) := Rat.mul_le_mul_of_nonneg_left (by grind) (by grind)
  have hmin : 0 ≤ (1-a)*(1-b)-1/3 := by grind
  have hprod : 0 ≤ (b-a)*((1-a)*(1-b)-1/3) := nonneg_prod (by grind) hmin
  have hdiff : (B-A)*((1-a)*(1-b))=b-a := by
    calc
      (B-A)*((1-a)*(1-b)) = (B*(1-b))*(1-a)-(A*(1-a))*(1-b) := by grind
      _ = b*(1-a)-a*(1-b) := by rw [hA,hB]
      _ = b-a := by grind
  have hid : ((b-B/3)-(a-A/3))*((1-a)*(1-b))=(b-a)*((1-a)*(1-b)-1/3) := by grind
  by_cases h : a-A/3 ≤ b-B/3
  · exact h
  · have hn : 0 < (a-A/3)-(b-B/3) := by grind
    have hp := Rat.mul_pos hn hpos
    grind

/-- One of the two one-coordinate corner inequalities. -/
theorem corner_one (a b A B W : Rat)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hA0 : 0 ≤ A) (hB0 : 0 ≤ B)
    (ha1 : a ≤ 1/3) (hb1 : b ≤ 1/3)
    (hA : A*(1-a)=a) (hB : B*(1-b)=b)
    (hW0 : 0 ≤ W) (hW : W ≤ 2*(a+b)/3) :
    W*(A+B)/3 + A*(a-W) ≥ 0 := by
  have hAa : 0 ≤ A*a := nonneg_prod hA0 ha
  by_cases h : 2*A ≤ B
  · have hp : 0 ≤ W*(B-2*A) := nonneg_prod hW0 (by grind)
    grind
  · have hpos : 0 ≤ 2*A-B := by grind
    by_cases hab : b ≤ a
    · have hW1 : W ≤ 4*a/3 := by grind
      have hp1 := Rat.mul_le_mul_of_nonneg_right hW1 hpos
      have hp2 := Rat.mul_le_mul_of_nonneg_left (show 2*A-B ≤ 2*A by grind) (show 0 ≤ 4*a/3 by grind)
      grind
    · have hAB := parameter_order a b A B ha hb ha1 hb1 hA hB (by grind)
      have hb2 := parameter_double a b A B hA0 hB0 hA hB (by grind)
      have hW1 : W ≤ 2*a := by grind
      have hp1 := Rat.mul_le_mul_of_nonneg_right hW1 hpos
      have hp2 := Rat.mul_le_mul_of_nonneg_left (show 2*A-B ≤ A by grind) (show 0 ≤ 2*a by grind)
      grind

/-- Both-coordinate corner inequality. -/
theorem corner_both (a b A B W : Rat)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hA0 : 0 ≤ A) (hB0 : 0 ≤ B)
    (ha1 : a ≤ 1/3) (hb1 : b ≤ 1/3)
    (hA : A*(1-a)=a) (hB : B*(1-b)=b)
    (hW : W ≤ 2*(a+b)/3) :
    W*(A+B)/3 + A*(a-W) + B*(b-W) ≥ 0 := by
  have hcov : 0 ≤ (A-B)*(a-b) := by
    by_cases hab : a ≤ b
    · have hAB := parameter_order a b A B ha hb ha1 hb1 hA hB hab
      have hp : 0 ≤ (B-A)*(b-a) := nonneg_prod (by grind) (by grind)
      grind
    · have hAB := parameter_order b a B A hb ha hb1 ha1 hB hA (by grind)
      exact nonneg_prod (by grind) (by grind)
  have hW1 : 2*W/3 ≤ (a+b)/2 := by grind
  have hp := Rat.mul_le_mul_of_nonneg_right hW1 (show 0 ≤ A+B by grind)
  grind

/-- Central direct, non-parallel path inequality. Here a=1/k, b=1/l,
    A=1/(k-1), B=1/(l-1), x,y are the excess endpoint rho values. -/
theorem direct_nonparallel (a b A B x y : Rat)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (ha1 : a ≤ 1/3) (hb1 : b ≤ 1/3)
    (hA0 : 0 ≤ A) (hB0 : 0 ≤ B)
    (hA : A*(1-a)=a) (hB : B*(1-b)=b)
    (hx : 0 ≤ x) (hxa : x ≤ a) (hy : 0 ≤ y) (hyb : y ≤ b) :
    let W := a+b-(A+B)/3
    let L := W+A*x+B*y
    let R := 1-a-b+x+y
    0 ≤ (1-W)*L-W*R := by
  dsimp
  let W := a+b-(A+B)/3
  change 0 ≤ (1-W)*(W+A*x+B*y)-W*(1-a-b+x+y)
  have hwa := weight_bounds a A ha ha1 hA0 hA
  have hwb := weight_bounds b B hb hb1 hB0 hB
  have hW0 : 0 ≤ W := by dsimp [W]; grind
  have hW1 : W ≤ 2*(a+b)/3 := by dsimp [W]; grind
  have hW2 : 0 ≤ W*(A+B)/3 := by
    have hp := nonneg_prod hW0 (show 0 ≤ A+B by grind)
    grind
  have hcornerA := corner_one a b A B W ha hb hA0 hB0 ha1 hb1 hA hB hW0 hW1
  have hcornerB := corner_one b a B A W hb ha hB0 hA0 hb1 ha1 hB hA hW0 (by grind)
  have hcornerBoth := corner_both a b A B W ha hb hA0 hB0 ha1 hb1 hA hB hW1
  have hAeq : a*(1+A)=A := by grind
  have hBeq : b*(1+B)=B := by grind
  have hid : (1-W)*(W+A*x+B*y)-W*(1-a-b+x+y) =
      W*(A+B)/3+x*(1+A)*(a-W)+y*(1+B)*(b-W) := by
    have hsum : a+b-W=(A+B)/3 := by dsimp [W]; grind
    calc
      (1-W)*(W+A*x+B*y)-W*(1-a-b+x+y) =
        W*(a+b-W)+x*(A-W*(1+A))+y*(B-W*(1+B)) := by grind
      _ = W*((A+B)/3)+x*(a*(1+A)-W*(1+A))+y*(b*(1+B)-W*(1+B)) := by rw [hsum,hAeq,hBeq]
      _ = W*(A+B)/3+x*(1+A)*(a-W)+y*(1+B)*(b-W) := by grind
  have hxpos : 0 ≤ x*(1+A) := nonneg_prod hx (by grind)
  have hypos : 0 ≤ y*(1+B) := nonneg_prod hy (by grind)
  have hxA : x*(1+A) ≤ A := by
    have hh := Rat.mul_le_mul_of_nonneg_right hxa (show 0 ≤ 1+A by grind)
    grind
  have hyB : y*(1+B) ≤ B := by
    have hh := Rat.mul_le_mul_of_nonneg_right hyb (show 0 ≤ 1+B by grind)
    grind
  by_cases hwa : W ≤ a
  · have hxterm := nonneg_prod hxpos (show 0 ≤ a-W by grind)
    by_cases hwb : W ≤ b
    · have hyterm := nonneg_prod hypos (show 0 ≤ b-W by grind)
      grind
    · have hyterm := Rat.mul_le_mul_of_nonneg_right hyB (show 0 ≤ W-b by grind)
      grind
  · have hxterm := Rat.mul_le_mul_of_nonneg_right hxA (show 0 ≤ W-a by grind)
    by_cases hwb : W ≤ b
    · have hyterm := nonneg_prod hypos (show 0 ≤ b-W by grind)
      grind
    · have hyterm := Rat.mul_le_mul_of_nonneg_right hyB (show 0 ≤ W-b by grind)
      grind

/-- Finite degree checks after monotonicity of the weights. -/
def w (k : Nat) : Rat := (2*(k : Rat)-3)/(3*(k : Rat)*((k : Rat)-1))

theorem parallel_checks :
    4*w 7 ≤ 3/8 ∧
    4*w 6-3/8 ≤ 1/11 ∧
    4*w 5-3/8 ≤ 1/9 ∧
    2*(w 4+w 5)-3/8 ≤ 1/7 ∧
    2*(w 3+w 5)-3/8 ≤ 1/5 ∧
    2*(w 3+w 3)-3/8 < 1/3 ∧
    2*(w 3+w 4)-3/8 < 1/4 ∧
    2*(w 4+w 4)-3/8 < 1/4 := by grind [w]

/-- An edge in a path with at least two edges has normalized weight at
    most 3/4: for an end edge, its numerator is u+z and the denominator
    is at least u+v+2z, where u<=1/2, v>=1/6. -/
theorem path_end_fraction (u v z : Rat) (hu : 0 ≤ u) (hu1 : u ≤ 1/2)
    (hv : 1/6 ≤ v) (hz : 0 ≤ z) : 4*(u+z) ≤ 3*(u+v+2*z) := by grind

/-- If each of two paths has the stated bound, the subdivided one
    compensates for the direct edge's possible deficit. -/
theorem parallel_compensation (q0 q1 W p : Rat)
    (hq0 : 0 ≤ q0) (hq : q0 ≤ q1) (hW : W ≤ 1/3)
    (hp : 2*W-3/8 ≤ p) :
    W*(q0+q1) ≤ p*q0+(3/8)*q1 := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hp hq0
  have h2 := Rat.mul_le_mul_of_nonneg_left hq (show 0 ≤ 3/8-W by grind)
  grind

#print axioms parameter_order
#print axioms parameter_double
#print axioms weight_bounds
#print axioms weight_order
#print axioms corner_one
#print axioms corner_both
#print axioms direct_nonparallel
#print axioms parallel_checks
#print axioms path_end_fraction
#print axioms parallel_compensation
end NBSharp30
