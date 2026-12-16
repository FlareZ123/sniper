import Std

set_option linter.unusedVariables false

def Q (p a K s u z : Rat) : Rat :=
  p*(z*z+a)*(z*z+a)+2*K*(s-u*z)*(z*z+a)-K*K*(z+u)*(z+u)

def Psi (p a K s u z y : Rat) : Rat :=
  (z*z+a)*(y*y+p)+2*K*(s-u*z+(z+u)*y)

theorem sq_nonneg (x : Rat) : 0 <= x*x := by
  by_cases h : 0 <= x
  · exact Rat.mul_nonneg h h
  · have hh : 0 <= -x := by grind
    have := Rat.mul_nonneg hh hh
    grind

theorem completion28 (p a K s u z y : Rat) :
  (z*z+a)*Psi p a K s u z y = Q p a K s u z + ((z*z+a)*y+K*(z+u))*((z*z+a)*y+K*(z+u)) := by
  unfold Psi Q
  grind

theorem swap28 (p a K s u z y : Rat) :
  Psi a p K s u (-y) (-z) = Psi p a K s u z y := by
  unfold Psi
  grind

theorem q_to_psi28 (p a K s u : Rat) (ha : 0 < a)
    (h : forall z : Rat, 0 <= Q p a K s u z) :
    forall z y : Rat, 0 <= Psi p a K s u z y := by
  intro z y
  have hz : 0 < z*z+a := by have := sq_nonneg z; grind
  have hq := h z
  have hs := sq_nonneg ((z*z+a)*y+K*(z+u))
  have he := completion28 p a K s u z y
  apply Rat.le_of_mul_le_mul_left (c := z*z+a) _ hz
  grind

theorem psi_to_q28 (p a K s u : Rat) (ha : 0 < a)
    (h : forall z y : Rat, 0 <= Psi p a K s u z y) :
    forall z : Rat, 0 <= Q p a K s u z := by
  intro z
  have hz : 0 < z*z+a := by have := sq_nonneg z; grind
  let y := -(K*(z+u))/(z*z+a)
  have hy : (z*z+a)*y+K*(z+u) = 0 := by
    dsimp [y]
    grind
  have hb := h z y
  have hp := Rat.mul_nonneg (Rat.le_of_lt hz) hb
  have he := completion28 p a K s u z y
  grind

-- A rational, explicit witness avoids a density/continuity assumption.
theorem small_rat28 (A h : Rat) (hA : 0 < A) (hh : 0 < h) :
    exists z : Rat, z ≠ 0 /\ A*z*z < h := by
  let d := A+h+1
  have hd : 0 < d := by dsimp [d]; grind
  have hdh : h < d := by dsimp [d]; grind
  have hdA : A < d := by dsimp [d]; grind
  have hz : 0 < h/d := by
    apply (Rat.lt_div_iff hd).2
    grind
  have hz1 : h/d < 1 := by
    apply (Rat.div_lt_iff hd).2
    grind
  have hAz := Rat.mul_lt_mul_of_pos_right hdA hz
  have hc : d*(h/d) = h := by grind
  rw [hc] at hAz
  have hz2 := Rat.mul_lt_mul_of_pos_left hz1 (Rat.mul_pos hA hz)
  exact ⟨h/d, by grind, by grind⟩

theorem endpoint28 (A K s u : Rat) (hA : 0 < A)
    (h : forall z : Rat, 0 <= Q A 0 K s u z) :
    forall z : Rat, 0 <= Q 0 A K s u z := by
  have h0 := h 0
  unfold Q at h0
  have hs := sq_nonneg (K*u)
  have hku : K*u = 0 := by
    have hsq : (K*u)*(K*u) = 0 := by grind
    by_cases hn : K*u = 0
    · exact hn
    have hm : 0 < (K*u)*(K*u) := by
      by_cases hp : 0 < K*u
      · exact Rat.mul_pos hp hp
      · have hneg : 0 < -(K*u) := by grind
        have := Rat.mul_pos hneg hneg
        grind
    grind
  have hconstant : 0 <= 2*K*s-K*K := by
    by_cases hn : 0 <= 2*K*s-K*K
    · exact hn
    have hh : 0 < K*K-2*K*s := by grind
    obtain ⟨z,hz,hsmall⟩ := small_rat28 A (K*K-2*K*s) hA hh
    have hq := h z
    have hsz : 0 < z*z := by
      by_cases hp : 0 < z
      · exact Rat.mul_pos hp hp
      · have hneg : 0 < -z := by grind
        have := Rat.mul_pos hneg hneg
        grind
    have he : Q A 0 K s u z = (z*z)*(A*z*z+2*K*s-K*K) := by
      unfold Q
      grind
    rw [he] at hq
    have hneg : A*z*z+2*K*s-K*K < 0 := by grind
    have hmul := Rat.mul_lt_mul_of_pos_left hneg hsz
    grind
  intro z
  have he : Q 0 A K s u z = (2*K*s-K*K)*z*z + (2*K*s)*A := by
    unfold Q
    grind
  have hks : 0 <= 2*K*s := by have := sq_nonneg K; grind
  have hz := Rat.mul_nonneg hconstant (sq_nonneg z)
  have ha := Rat.mul_nonneg hks (Rat.le_of_lt hA)
  grind

theorem quartic_swap_closed28 (p A K s u : Rat) (hp : 0 <= p) (hA : 0 < A)
    (h : forall z : Rat, 0 <= Q A p K s u z) : forall z : Rat, 0 <= Q p A K s u z := by
  by_cases he : p = 0
  · subst p
    exact endpoint28 A K s u hA h
  · have hpp : 0 < p := by grind
    apply psi_to_q28 p A K s u hA
    intro z y
    have hh := q_to_psi28 A p K s u hpp h (-y) (-z)
    rw [swap28] at hh
    exact hh

-- Algebraic deletion bound, including the case with repeated zeros.
theorem deletion28 (b u : Rat) (hb : 0 < b) :
    b+u*u-u^6/(b+u*u)^2 <= 3*b := by
  have hs := sq_nonneg u
  have hd : 0 < b+u*u := by grind
  have hds := Rat.mul_pos hd hd
  have hden : 0 < (b+u*u)^2 := by grind
  have hne : (b+u*u)^2 ≠ 0 := Rat.ne_of_gt hden
  have hq : (b+u*u-u^6/(b+u*u)^2)*(b+u*u)^2 = b*(b*b+3*b*u*u+3*u^4) := by grind
  have hp := Rat.mul_nonneg (Rat.le_of_lt hb) (Rat.mul_nonneg (Rat.le_of_lt hb) hs)
  have hb3 := Rat.mul_nonneg (Rat.le_of_lt hb) (sq_nonneg b)
  have hgoal : (b+u*u-u^6/(b+u*u)^2)*(b+u*u)^2 <= 3*b*(b+u*u)^2 := by grind
  exact Rat.le_of_mul_le_mul_right hgoal hden

def H28 (u r : Rat) : Rat := 1-2*u*r+r*r
def C28 (u r ell : Rat) : Rat := H28 u r-ell*r*r

theorem normalized28 (u r z ell d K : Rat) (h : r*(z+u)=1) :
  (H28 u r-d)*(C28 u r ell)*(C28 u r ell)-((r-u)*C28 u r ell-K*r)*((r-u)*C28 u r ell-K*r)
  = (r*r)*(r*r)*Q (1-u*u-d) (1-u*u-ell) K (1-u*u) u z := by
  have hz : (r*r)*(z+u)*(z+u)=1 := by grind
  have hC : (r*r)*(z*z+(1-u*u-ell))=C28 u r ell := by
    unfold C28 H28
    grind
  have hcross : (r*r)*(1-u*u-u*z)=r*(r-u) := by grind
  have h1 : H28 u r-(r-u)*(r-u)=1-u*u := by unfold H28; grind
  unfold Q
  grind

-- The complete scalar implication, with endpoint t and delta=0 included.
-- This is the exact universal quantifier over tilts in the analytic proof,
-- not a finite sample. The missing zero reciprocal is included in the
-- premise by analytic continuity in the real proof (or an algebraic limit).
theorem invariant_scalar28 (u t ell K : Rat) (ht : 0 < t)
    (hdelta : 0 <= 1-u*u-t) (hell : 0 <= ell) (hlim : ell <= t/3)
    (hend : forall z : Rat, 0 <= Q (1-u*u-t/3) (1-u*u-t) K (1-u*u) u z) :
    forall r z : Rat, r*(z+u)=1 ->
    0 < C28 u r ell /\
    ((r-u)*C28 u r ell-K*r)*((r-u)*C28 u r ell-K*r) <=
      (H28 u r-t)*C28 u r ell*C28 u r ell := by
  let p := 1-u*u-t
  let A := 1-u*u-ell
  have hp : 0 <= p := hdelta
  have hA : 0 < A := by dsimp [A]; grind
  have hmono : forall z : Rat, 0 <= Q A p K (1-u*u) u z := by
    intro z
    have hb := hend z
    have hd : 0 <= A-(1-u*u-t/3) := by dsimp [A]; grind
    have hm := Rat.mul_nonneg hd (sq_nonneg (z*z+p))
    unfold Q at hb ⊢
    dsimp [p] at hm
    dsimp [p]
    grind
  have hs := quartic_swap_closed28 p A K (1-u*u) u hp hA hmono
  intro r z hr
  have hrne : r ≠ 0 := by grind
  have hrr : 0 < r*r := by
    by_cases h : 0 < r
    · exact Rat.mul_pos h h
    · have hneg : 0 < -r := by grind
      have := Rat.mul_pos hneg hneg
      grind
  have hC : C28 u r ell = (r*r)*(z*z+A) := by
    dsimp [A]
    unfold C28 H28
    have hz : (r*r)*(z+u)*(z+u)=1 := by grind
    grind
  have hzz : 0 < z*z+A := by have := sq_nonneg z; grind
  constructor
  · rw [hC]; exact Rat.mul_pos hrr hzz
  · have hh := hs z
    have hmul := Rat.mul_nonneg (Rat.le_of_lt (Rat.mul_pos hrr hrr)) hh
    have hn := normalized28 u r z ell t K hr
    dsimp [p,A] at hmul
    grind

-- Completing the square for a logarithmic derivative, no division by a
-- possibly vanishing F or J in the theorem statement.
theorem square_finish28 (b j f v m : Rat) (hj : 0 < j) (hf : f ≠ 0)
    (h : v*v <= 4*j*j*(b-m)) :
    m <= b+v/f+j*j/(f*f) := by
  have hf2 : 0 < f*f := by
    by_cases hp : 0 < f
    · exact Rat.mul_pos hp hp
    · have hneg : 0 < -f := by grind
      have := Rat.mul_pos hneg hneg
      grind
  have hj2 := Rat.mul_pos hj hj
  have h4 : 0 < 4*j*j := by grind
  have hD := Rat.mul_pos h4 hf2
  have hsq := sq_nonneg (2*j*j+v*f)
  have hdiff : 0 <= (4*j*j*(b-m)-v*v)*(f*f) :=
    Rat.mul_nonneg (by grind) (Rat.le_of_lt hf2)
  have hn : f*f ≠ 0 := Rat.ne_of_gt hf2
  have hEq : 4*j*j*(f*f)*(b+v/f+j*j/(f*f)-m) =
       (4*j*j*(b-m)-v*v)*(f*f)+(2*j*j+v*f)*(2*j*j+v*f) := by grind
  have hR : 0 <= 4*j*j*(f*f)*(b+v/f+j*j/(f*f)-m) := by grind
  apply Rat.le_of_mul_le_mul_left (c := 4*j*j*(f*f)) _ hD
  grind

#print axioms endpoint28
#print axioms quartic_swap_closed28
#print axioms deletion28
#print axioms normalized28
#print axioms invariant_scalar28
#print axioms square_finish28
