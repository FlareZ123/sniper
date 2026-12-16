import Std

set_option warningAsError true
set_option maxHeartbeats 2000000

namespace SPDiskProduct105

-- h = r^2 - |c|^2, t = |a|, b = Re(a * conj(c)^2).
-- For the inversion image of a disk containing zero, this is precisely
-- the squared intersection test, equivalent to the square-root test.
theorem product_test_factor (h t C R b : Rat) (hh : h = R - C) :
    h*h*C + t*t*C + 2*h*b - R*(t-h)*(t-h) =
      h*(2*t*C + 2*b - (t-h)*(t-h)) := by
  subst h
  grind

-- a boundary product is a convex combination of two squares, in the
-- coefficients of 1, w, w^2. The complex identity is coordinatewise.
theorem boundary_product_identity (c r w s : Rat) :
    (1+s)/2*(c+r*w)*(c+r*w) + (1-s)/2*(c-r*w)*(c-r*w) =
    c*c + 2*c*r*w*s + r*r*w*w := by grind

-- Explicit rational disk c=(3+13i)/100, radius 37/100.
def Q : Rat := 8209/10000
def deltaSq : Rat := 43108004309/478900000000
def P (m : Rat) : Rat :=
    3931290100000000*m^6 - 3861924050000000*m^4 +
    6593124186180000*m^3 - 3861924050000000*m^2 + 353873607372581

theorem witness_parameters :
    (1-(3:Rat)/100)^2 + (13/100)^2 - (37/100)^2 = Q ∧
    ((1896279:Rat)/2394500)^2 + ((-10351549:Rat)/47890000)^2 = Q^2 ∧
    ((1896279:Rat)/2394500-1)^2 + ((-10351549:Rat)/47890000)^2 = deltaSq := by
  unfold Q deltaSq
  grind

theorem witness_triangle :
    ((3:Rat)/100)^2 + ((13:Rat)/100)^2 < (67/500)^2 ∧
    (((3:Rat)/100)^2 + ((13:Rat)/100)^2)*
      ((1-(3:Rat)/100)^2 + ((13:Rat)/100)^2) < (131/1000)^2 ∧
    (131:Rat)/1000 + 2*(67/500)*(37/100)+(37/100)^2 < 37/100 ∧
    (67:Rat)/500 < 37/100 ∧
    (67:Rat)/500+37/100 < 1 ∧
    ((67:Rat)/500+37/100)^4 < deltaSq ∧
    (5:Rat)/27 * (5/27) < deltaSq := by
  unfold deltaSq
  grind

-- Negative of the radial feasibility numerator, scaled by a positive integer.
theorem radial_identity (m : Rat) :
    P m = (4789000000000000:Rat) *
      (Q*(1+Q+m^3)^2 - ((Q+1)^2-deltaSq)*(Q+(m+m*m)^2/4)) := by
  unfold P Q deltaSq
  grind

-- The coefficients below are the unnormalized Bernstein coefficients.
def H (a b c d e f g t : Rat) : Rat :=
    a*(1-t)^6 + b*t*(1-t)^5 + c*t^2*(1-t)^4 + d*t^3*(1-t)^3 +
    e*t^4*(1-t)^2 + f*t^5*(1-t) + g*t^6

theorem left_certificate (m : Rat) :
    P m = H 353873607372581 2123241644235486 4342623098088715
      4039688620724120 1746269352281215 250998657802986 32589272832581 (2*m) := by
  unfold P H
  grind

theorem right_certificate (m : Rat) :
    P m = H 32589272832581 140072616187986 1191639144206215
      5104803538619120 9756488684073715 8828854332045486 3154439793552581 (2*m-1) := by
  unfold P H
  grind

theorem H_pos (a b c d e f g t : Rat)
    (ha : 0 < a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (he : 0 ≤ e) (hf : 0 ≤ f) (hg : 0 < g) (ht : 0 ≤ t) (ht1 : t ≤ 1) :
    0 < H a b c d e f g t := by
  have h1 : 0 ≤ 1-t := by grind
  have hA := Rat.mul_nonneg (Rat.le_of_lt ha) (Rat.pow_nonneg (n:=6) h1)
  have hB := Rat.mul_nonneg (Rat.mul_nonneg hb ht) (Rat.pow_nonneg (n:=5) h1)
  have hC := Rat.mul_nonneg (Rat.mul_nonneg hc (Rat.pow_nonneg (n:=2) ht)) (Rat.pow_nonneg (n:=4) h1)
  have hD := Rat.mul_nonneg (Rat.mul_nonneg hd (Rat.pow_nonneg (n:=3) ht)) (Rat.pow_nonneg (n:=3) h1)
  have hE := Rat.mul_nonneg (Rat.mul_nonneg he (Rat.pow_nonneg (n:=4) ht)) (Rat.pow_nonneg (n:=2) h1)
  have hF := Rat.mul_nonneg (Rat.mul_nonneg hf (Rat.pow_nonneg (n:=5) ht)) h1
  have hG := Rat.mul_nonneg (Rat.le_of_lt hg) (Rat.pow_nonneg (n:=6) ht)
  unfold H
  by_cases hz : t = 0
  · subst t
    grind
  · have htp : 0 < t := by grind
    have hGp := Rat.mul_pos hg (Rat.pow_pos (n:=6) htp)
    grind

theorem radial_impossible (m : Rat) (hm0 : 0 ≤ m) (hm1 : m ≤ 1) :
    0 < P m := by
  by_cases h : m ≤ 1/2
  · rw [left_certificate]
    apply H_pos <;> first | decide | grind
  · rw [right_certificate]
    apply H_pos <;> first | decide | grind

theorem radial_gap_strict (m : Rat) (hm0 : 0 ≤ m) (hm1 : m ≤ 1) :
    ((Q+1)^2-deltaSq)*(Q+(m+m*m)^2/4) < Q*(1+Q+m^3)^2 := by
  have h := radial_impossible m hm0 hm1
  rw [radial_identity] at h
  grind

#print axioms product_test_factor
#print axioms boundary_product_identity
#print axioms witness_parameters
#print axioms witness_triangle
#print axioms radial_identity
#print axioms left_certificate
#print axioms right_certificate
#print axioms H_pos
#print axioms radial_impossible
#print axioms radial_gap_strict

end SPDiskProduct105
