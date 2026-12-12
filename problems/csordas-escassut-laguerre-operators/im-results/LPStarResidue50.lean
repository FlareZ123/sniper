import Std
set_option linter.unusedVariables false

theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Rat.mul_nonneg hx hx
  · have hn : 0 ≤ -x := by grind
    have hh := Rat.mul_nonneg hn hn
    grind

-- Rational algebra underlying the LP* no-escape proof.
-- The analytic facts (canonical products, Pick functions, Rouché) are
-- proved or invoked with hypotheses in the companion manuscript.

theorem transport_den (a l : Rat) (h : 0 < a) (hl : -a/2 ≤ l)
    : a/2 ≤ a+l := by grind

theorem transport_inv (a l Y dR dI : Rat)
    (ha : 0 < a) (hl : -a/2 ≤ l) (hy : 0 ≤ Y)
    (hR : dR*((a+l)^2+Y^2)=a+l)
    (hI : dI*((a+l)^2+Y^2)=Y)
    : 0 ≤ dI ∧ dI*a^2 ≤ 4*Y ∧
      (dR^2+dI^2)*a^2 ≤ 4 := by
  let q := (a+l)^2+Y^2
  have ha2 : 0 < a/2 := by grind
  have hw : a/2 ≤ a+l := transport_den a l ha hl
  have hs : 0 ≤ (a+l-a/2)*(a+l+a/2) := Rat.mul_nonneg (by grind) (by grind)
  have hy2 : 0 ≤ Y*Y := Rat.mul_nonneg hy hy
  have hq : a*a/4 ≤ q := by dsimp [q]; grind
  have hq0 : 0 < q := by
    have := Rat.mul_pos ha ha
    grind
  have hr' : dR*q=a+l := hR
  have hi' : dI*q=Y := hI
  have hdI : 0 ≤ dI := by
    by_cases hn : 0 ≤ dI
    · exact hn
    · have hh := Rat.mul_pos (show 0 < -dI by grind) hq0
      grind
  have hmul : 0 ≤ dI*(q-a*a/4) := Rat.mul_nonneg hdI (by grind)
  have hnorm : (dR*dR+dI*dI)*q*q=q := by
    dsimp [q] at hr' hi' ⊢
    grind
  have hunit : (dR*dR+dI*dI)*q=1 := by
    have h := hnorm
    grind
  have hnon : 0 ≤ dR*dR+dI*dI := by
    have hdR := sq_nonneg dR
    have hdI' := sq_nonneg dI
    grind
  have hmul2 : 0 ≤ (dR*dR+dI*dI)*(q-a*a/4) := Rat.mul_nonneg hnon (by grind)
  grind

theorem normalized_shift (a r x : Rat) (ha : a=x-r) (har : a ≠ 0)
    (hr : r ≠ 0) : (1/a+1/r)*a*r=x := by
  have h1 : (1/a)*a=1 := by grind
  have h2 : (1/r)*r=1 := by grind
  grind

theorem shift_square_comparison (r x a : Rat)
    (hr : 0 ≤ r) (hx : -r/16 ≤ x) (hxx : x ≤ r/16) (ha : a=r-x)
    : 15*r/16 ≤ a ∧ 0 ≤ a := by grind

theorem transport_error (Y a E d2 : Rat)
    (ha : 0 < a) (hy : 0 ≤ Y) (hd : 0 ≤ d2)
    (h : d2*a*a ≤ 4) (he : E ≤ (5/2)*Y*d2) :
    E*a*a ≤ 10*Y := by
  have h1 : 0 ≤ a*a := Rat.mul_nonneg (Rat.le_of_lt ha) (Rat.le_of_lt ha)
  have h2 := Rat.mul_le_mul_of_nonneg_right he h1
  have h3 := Rat.mul_le_mul_of_nonneg_left h (show 0 ≤ (5/2)*Y by grind)
  grind

theorem nonannihilation_obstruction (b B m C : Rat)
    (hb : 0 < b) (hB : 0 ≤ B) (hC : 0 ≤ C)
    (hm : 0 ≤ m) (hbig : 2*B < b)
    (hsmall : 4*C*m < b*b)
    (h : (b-B)^2 ≤ C*m) : False := by
  have hp : 0 < (b-B-b/2)*(b-B+b/2) :=
    Rat.mul_pos (by grind) (by grind)
  grind

theorem ratio_margin (A S n : Rat)
    (hA : 0 ≤ A) (hS : 0 ≤ S) (hn : 0 ≤ n)
    (h : 2*(1+n*A)*S ≤ 1) :
    n*A*S ≤ 1/2 := by
  grind

theorem residue_kernel (x X y R C : Rat)
    (hR : 0 ≤ R) (hx : -R ≤ x) (hxx : x ≤ R)
    (hC : 0 ≤ C) (hX : R+1 < X)
    (hGap : 2*C < (X-R)^2) :
    2*C < (X-x)^2+y^2 := by
  have h1 : 0 ≤ (X-x-(X-R))*(X-x+(X-R)) :=
    Rat.mul_nonneg (by grind) (by grind)
  have h2 := sq_nonneg y
  grind

theorem mass_margin (alpha mass invBound : Rat)
    (ha : 1 ≤ alpha) (hm : 0 ≤ mass) (hi : 0 ≤ invBound)
    (h : mass*invBound ≤ 1/2) :
    1/2 ≤ alpha-mass*invBound := by grind

theorem degree_ratio (n ell : Nat) (h : ell < n+1) :
    0 < n+1-ell ∧ n+1-ell ≤ n+1 := by omega

theorem finite_gap_count (d r realDistinct : Nat)
    (h : d ≤ realDistinct+2*r) (hr : realDistinct ≤ d) :
    d-realDistinct ≤ 2*r := by omega

#print axioms transport_den
#print axioms transport_inv
#print axioms normalized_shift
#print axioms shift_square_comparison
#print axioms transport_error
#print axioms nonannihilation_obstruction
#print axioms ratio_margin
#print axioms residue_kernel
#print axioms mass_margin
#print axioms degree_ratio
#print axioms finite_gap_count
