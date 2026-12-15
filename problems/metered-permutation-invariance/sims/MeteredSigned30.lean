import Std
set_option warningAsError true
set_option maxHeartbeats 1000000

namespace MeteredSigned30

-- A max-normalized positive weight and min-normalized negative weight
-- both preserve an existing signed lower potential.
theorem lift_pos (f w : Rat) (hf : 0<=f) (hw : w<=1) : f*w<=f := by
  have h := Rat.mul_le_mul_of_nonneg_left hw hf
  simpa using h

theorem lift_neg (f w : Rat) (hf : f<=0) (hw : 1<=w) : f*w<=f := by
  have h := Rat.mul_le_mul_of_nonneg_left hw (show 0<=-f by grind)
  grind

-- Transport between two different product gauges after a phase-equal
-- checkpoint: choose a ratio in the indicated direction.
theorem regauge_pos (f ratio oldW newW : Rat) (hf : 0<=f)
    (hr : ratio*newW<=oldW) : (f*ratio)*newW<=f*oldW := by
  have h := Rat.mul_le_mul_of_nonneg_left hr hf
  grind

theorem regauge_neg (f ratio oldW newW : Rat) (hf : f<=0)
    (hr : oldW<=ratio*newW) : (f*ratio)*newW<=f*oldW := by
  have h := Rat.mul_le_mul_of_nonneg_left hr (show 0<=-f by grind)
  grind

-- Directed prefix mass rounding: the magnitude of the multiplier must
-- be rounded DOWN for a positive coefficient and UP for a negative one.
theorem mass_pos (v V a A : Rat) (hv : 0<=v) (hV : v<=V)
    (ha : 0<=a) (hA : a<=A) : a*v<=A*V := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hV ha
  have h2 := Rat.mul_le_mul_of_nonneg_right hA (show 0<=V by grind)
  grind

theorem mass_neg (v V a A : Rat) (hv : v<=0) (hV : v<=V)
    (hA : 0<=A) (ha : A<=a) : a*v<=A*V := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hV hA
  have h2 := Rat.mul_le_mul_of_nonneg_right ha (show 0<=-v by grind)
  grind

-- Affine row code: exactly floor((x-a)/step). This does not depend on
-- the sign of x, only on the integer row bounds.
def code (a x step : Int) : Int := (x-a)/step
def decode (a x step : Int) : Int := a+code a x step*step

theorem affine_code_bound (a b x step cap : Int)
    (ha : a<=x) (hb : x<=b) (hs : 0<step) (hc : b-a<=cap*step) :
    0<=code a x step ∧ code a x step<=cap := by
  unfold code
  exact ⟨Int.ediv_nonneg (by omega) (by omega),Int.ediv_le_of_le_mul hs (by omega)⟩

theorem affine_floor (a x step : Int) (hs : 0<step) :
    decode a x step<=x := by
  unfold decode code
  have h:=Int.ediv_mul_le (x-a) (show step≠0 by omega)
  omega

theorem affine_error (a x step : Int) (hs : 0<step) :
    x-decode a x step<step := by
  unfold decode code
  have h := Int.emod_lt_of_pos (x-a) hs
  have e := Int.emod_add_ediv_mul (x-a) step
  omega

-- The exact endpoint comparison on one residue class propagates for
-- any number of full common periods, independently of other residues.
theorem residue_step (l u A B : Rat) (hu : 0<=u) (hB : 0<B)
    (hlu : u<l) (hr : B<=A) : u*B<l*A := by
  have h1 := Rat.mul_lt_mul_of_pos_right hlu hB
  have h2 := Rat.mul_le_mul_of_nonneg_left hr (show 0<=l by grind)
  grind

#print axioms lift_pos
#print axioms lift_neg
#print axioms regauge_pos
#print axioms regauge_neg
#print axioms mass_pos
#print axioms mass_neg
#print axioms affine_code_bound
#print axioms affine_floor
#print axioms affine_error
#print axioms residue_step
end MeteredSigned30
