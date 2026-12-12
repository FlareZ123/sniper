import Std

/-! Rational, denominator-cleared algebra for the directional cocoercivity
    partial results. The Euclidean/Hilbert-space proof is in the manuscript. -/
namespace FermatWeber60

private theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  rcases Rat.le_total (a := 0) (b := x) with hx | hx
  · exact Rat.mul_nonneg hx hx
  · have hn : 0 ≤ -x := by grind
    have hh := Rat.mul_nonneg hn hn
    grind

-- A convex representation of zero by unit vectors has no weight > 1/2.
-- Here the vector triangle inequality provides alpha <= 1-alpha.
theorem complement_weight (alpha : Rat) (h0 : 0 ≤ alpha) (h1 : alpha ≤ 1-alpha) :
    0 ≤ 1/2-alpha ∧ 1/2-alpha ≤ 1/2 := by grind

theorem chord_numerator (r d : Rat) :
    (3-d)*(1+d)-(4-r*r)=r*r-(d-1)*(d-1) := by grind

theorem chord_gap_nonneg (r d : Rat) (_hr : 0 ≤ r)
    (hl : 1-r ≤ d) (hu : d ≤ 1+r) :
    0 ≤ (3-d)*(1+d)-(4-r*r) := by
  rw [chord_numerator]
  have h1 : 0 ≤ r-(d-1) := by grind
  have h2 : 0 ≤ r+(d-1) := by grind
  have hh := Rat.mul_nonneg h1 h2
  grind

theorem distance_lower_square (r c : Rat) (hc1 : -1 ≤ c) (hc2 : c ≤ 1) :
    (1-r*c)*(1-r*c) ≤ 1+r*r-2*r*c := by
  have hh := Rat.mul_nonneg (show 0 ≤ 1-c by grind) (show 0 ≤ 1+c by grind)
  have hr := sq_nonneg r
  have hprod := Rat.mul_nonneg hr (show 0 ≤ 1-c*c by grind)
  grind

-- Projection b=c-(c-r)/d has the factorized numerator below.
theorem b_numerator (r c d : Rat) (hd : d*d=1+r*r-2*r*c) :
    2*r*(d*c-c+r)=(d+1)*(r*r-(d-1)*(d-1)) := by grind

-- The auxiliary weight W=d((d+1)^2-r^2)/(2r(d+1)) satisfies W b=1-c^2.
-- This is the identity with all denominators cleared.
theorem wb_numerator (r c d : Rat) (hd : d*d=1+r*r-2*r*c) :
    ((d+1)*(d+1)-r*r)*(r*r-(d-1)*(d-1)) =
      4*r*r*(1-c*c) := by grind

-- Shift-induced change of a unit vector has squared norm 2rb/(1+d).
-- This is the scalar version in the span of the shift and the original vector.
theorem delta_square_numerator (r c d : Rat) (hd : d*d=1+r*r-2*r*c) :
    (d+1)*((d*c-c+r)*(d*c-c+r)+(1-d)*(1-d)*(1-c*c)) =
      2*r*d*(d*c-c+r) := by grind

theorem wh_numerator (r c d : Rat) (hd : d*d=1+r*r-2*r*c) :
    (1-d)*((d+1)*(d+1)-r*r)=2*r*(d+1)*c-2*r*r := by grind

theorem w_numerator (r c d : Rat) (hd : d*d=1+r*r-2*r*c) :
    d*((d+1)*(d+1)-r*r)=(d+1)*(1-2*r*c+d)+r*r := by grind

-- Expansion of the sufficient scalar criterion after minimizing the weighted
-- perpendicular Cauchy-Schwarz bound. No numerical square roots are used.
theorem criterion_numerator (r mu A D : Rat) :
    (2*A-1)*(1-2*r*mu+D+r*r*A)-2*(mu-r*A)*(mu-r*A) =
      (2*A-1)*(1+D)-2*mu*(mu-r)-r*r*A := by grind

theorem chord_criterion_numerator (r D : Rat) :
    (3-D)*(2*(1+D)-r*r)-(4-r*r)*(1+D)=
      2*(1-D)*(D+1-r*r) := by grind

-- If D>=1 and r<1, the chord upper bound makes the criterion nonpositive
-- for mean zero; the factorization is also useful for the small-step case.
theorem mean_zero_chord_bound (r D : Rat) (hr0 : 0 ≤ r) (hr1 : r ≤ 1)
    (hD : 1 ≤ D) : 2*(1-D)*(D+1-r*r) ≤ 0 := by
  have hs := Rat.mul_nonneg hr0 (show 0 ≤ 1-r by grind)
  have hprod := Rat.mul_nonneg (show 0 ≤ D-1 by grind) (show 0 ≤ D+1-r*r by grind)
  grind

-- For 0<r<1, D<1, D>=1-r*mu, the chord upper bound is <=r*mu.
theorem small_step_chord_bound (r mu D : Rat) (hr0 : 0 ≤ r) (hr1 : r ≤ 1)
    (hm : 0 ≤ mu) (hD : D ≤ 1) (hl : 1-r*mu ≤ D) :
    2*(1-D)*(D+1-r*r) ≤ (4-r*r)*r*mu := by
  have hrr := Rat.mul_nonneg hr0 (show 0 ≤ 1-r by grind)
  have hp := Rat.mul_nonneg (show 0 ≤ 1-D by grind) (show 0 ≤ 1-D by grind)
  have hq := Rat.mul_nonneg (show 0 ≤ r*mu-(1-D) by grind) (show 0 ≤ 2-r*r by grind)
  have hs := Rat.mul_nonneg (sq_nonneg r) (Rat.mul_nonneg hr0 hm)
  grind

theorem small_step_budget (r mu : Rat) (hm : 0 ≤ mu) (h : 3*r ≤ 2*mu) :
    r*mu ≤ 2*mu*(mu-r) := by
  have hprod := Rat.mul_nonneg hm (show 0 ≤ 2*mu-3*r by grind)
  grind

-- For the pair x1+x2=2a e and r<=a, D^2=1-2ar+r^2:
-- 0<=2(a-r)(1/D-1)<=2r, after multiplying through by D.
theorem pair_upper_square (a r D : Rat) (ha0 : 0 ≤ a) (ha1 : a ≤ 1)
    (hr0 : 0 ≤ r) (hr1 : r ≤ a) (hd : D*D=1-2*a*r+r*r) :
    (a-r)*(a-r) ≤ a*a*D*D := by
  have h1 := Rat.mul_nonneg (show 0 ≤ 1-a by grind) (show 0 ≤ 1+a by grind)
  have h2 := Rat.mul_nonneg hr0 (show 0 ≤ 2*a-r by grind)
  have h3 := Rat.mul_nonneg (show 0 ≤ 1-a*a by grind) (show 0 ≤ 2*a*r-r*r by grind)
  calc
    (a-r)*(a-r) ≤ a*a*(1-2*a*r+r*r) := by grind
    _ = a*a*D*D := by grind

theorem pair_upper (a r D : Rat) (ha0 : 0 ≤ a) (ha1 : a ≤ 1)
    (hr0 : 0 ≤ r) (hr1 : r ≤ a) (hD : 0 < D) (hd : D*D=1-2*a*r+r*r) :
    (a-r)*(1-D) ≤ r*D := by
  have hs := pair_upper_square a r D ha0 ha1 hr0 hr1 hd
  have hp := Rat.mul_nonneg ha0 (show 0 ≤ D by grind)
  by_cases hn : (a-r)*(1-D) ≤ r*D
  · exact hn
  exfalso
  have hp2 := Rat.mul_pos (show 0 < (a-r)-a*D by grind) (show 0 < (a-r)+a*D by grind)
  grind

-- Antipodal normalized sum g has squared norm 2+2(r^2-1)/(d+ d-).
-- Since the product <=1+r^2, this is <=4r^2/(1+r^2) <=4r^2.
theorem antipodal_bound (r P G : Rat) (hr0 : 0 ≤ r) (hr1 : r ≤ 1)
    (hP : 0 < P) (hP2 : P ≤ 1+r*r) (hG : P*G=2*P+2*(r*r-1)) :
    (1+r*r)*G ≤ 4*r*r := by
  have hrr := Rat.mul_nonneg hr0 (show 0 ≤ 1-r by grind)
  have hp := Rat.mul_nonneg (show 0 ≤ 1+r*r-P by grind) (show 0 ≤ 1-r*r by grind)
  by_cases hn : (1+r*r)*G ≤ 4*r*r
  · exact hn
  exfalso
  have hprod := Rat.mul_pos hP (show 0 < (1+r*r)*G-4*r*r by grind)
  have he : (1+r*r)*(P*G) = (1+r*r)*(2*P+2*(r*r-1)) := congrArg (fun z => (1+r*r)*z) hG
  have hf : P*((1+r*r)*G-4*r*r) = -2*((1+r*r-P)*(1-r*r)) := by grind
  grind

-- Four-point normalization of the directional cocoercivity ratio.
-- delta = sum_i Delta_i; B=sum_i <e,Delta_i>, r=||tv/2||.
theorem normalization (Q B r : Rat) :
    Q/16 ≤ r*B/4 ↔ Q ≤ 4*r*B := by grind

-- Exact rational witness that ||v||<=2 alone does not suffice in R^3.
-- The four unit vectors are e1,e1,(-3,4,0)/5,(25,-48,36)/65.
-- Squared distances to v/2 are 29/325, 29/325, 941/325, 301/325.
-- The strict rational intervals imply the bounds on the real square roots.
theorem witness_squares :
    (1 : Rat)^2 + 0^2 + 0^2 = 1 ∧
    (-3/5 : Rat)^2 + (4/5)^2 + 0^2 = 1 ∧
    (25/65 : Rat)^2 + (-48/65)^2 + (36/65)^2 = 1 ∧
    (116/65 : Rat)^2 + (4/65)^2 + (36/65)^2 = 1136/325 ∧
    (7/65 : Rat)^2 + (-2/65)^2 + (-18/65)^2 = 29/325 ∧
    (-97/65 : Rat)^2 + (50/65)^2 + (-18/65)^2 = 941/325 ∧
    (-33/65 : Rat)^2 + (-50/65)^2 + (18/65)^2 = 301/325 := by grind

theorem witness_distance_intervals :
    (298/1000 : Rat)^2 < 29/325 ∧ 29/325 < (300/1000 : Rat)^2 ∧
    (1701/1000 : Rat)^2 < 941/325 ∧ 941/325 < (1702/1000 : Rat)^2 ∧
    (962/1000 : Rat)^2 < 301/325 ∧ 301/325 < (963/1000 : Rat)^2 := by grind

theorem witness_upper_bounds :
    (14/65 : Rat)*(1000/298)-(97/65)*(1000/1702)-(33/65)*(1000/963) < -2/3 ∧
    (-4/65 : Rat)*(1000/300)+(50/65)*(1000/1701)-(50/65)*(1000/963) < -1/2 ∧
    (-36/65 : Rat)*(1000/300)-(18/65)*(1000/1702)+(18/65)*(1000/962) < -17/10 ∧
    (2/3 : Rat)^2+(1/2)^2+(17/10)^2 > 1136/325 ∧ (1136/325 : Rat) < 4 := by grind

theorem witness_separation :
    (1 : Rat) > 0 ∧ (-3/5 : Rat)+4/5 > 0 ∧
    (25/65 : Rat)-48/65+36/65 > 0 := by grind

end FermatWeber60

#print axioms FermatWeber60.complement_weight
#print axioms FermatWeber60.chord_numerator
#print axioms FermatWeber60.chord_gap_nonneg
#print axioms FermatWeber60.distance_lower_square
#print axioms FermatWeber60.b_numerator
#print axioms FermatWeber60.wb_numerator
#print axioms FermatWeber60.delta_square_numerator
#print axioms FermatWeber60.wh_numerator
#print axioms FermatWeber60.w_numerator
#print axioms FermatWeber60.criterion_numerator
#print axioms FermatWeber60.chord_criterion_numerator
#print axioms FermatWeber60.mean_zero_chord_bound
#print axioms FermatWeber60.small_step_chord_bound
#print axioms FermatWeber60.small_step_budget
#print axioms FermatWeber60.pair_upper_square
#print axioms FermatWeber60.pair_upper
#print axioms FermatWeber60.antipodal_bound
#print axioms FermatWeber60.normalization

#print axioms FermatWeber60.witness_squares
#print axioms FermatWeber60.witness_distance_intervals
#print axioms FermatWeber60.witness_upper_bounds
#print axioms FermatWeber60.witness_separation
