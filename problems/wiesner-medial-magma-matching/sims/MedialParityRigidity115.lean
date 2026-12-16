import Std
open Lean.Grind

namespace MedialParityRigidity115

-- On complementary parity bits the unique solvable branch is described
-- by the signed Fourier indicator (1+C_i-C_j-C_k)/4.
def sign (b : Bool) : Int := if b then -1 else 1

theorem forced_indicator (a b : Bool) :
    1+sign a-sign b-sign (Bool.xor a b) = 4*(if !a && b then 1 else 0) := by
  cases a <;> cases b <;> decide

theorem shift_sign (a b : Bool) : sign (Bool.xor a b)=sign a*sign b := by
  cases a <;> cases b <;> decide

theorem forced_toggle (a b : Bool) (ha : a=false) :
    (!a && b) != (!a && Bool.xor b true) := by
  cases a <;> cases b <;> simp_all

-- Near-regular weighted graph vertex-cover arithmetic. For exact counts,
-- a cover with exactly half of total degree has no internal edges.
theorem cover_internal (inside outside cross total degree err : Rat)
    (h0 : total=inside+outside+cross)
    (h1 : degree=2*inside+cross)
    (h2 : outside≤err) (h3 : degree≤total+err) : inside≤2*err := by
  grind

theorem cut_size (size q n err total degree : Rat)
    (hn : n>0) (hq : q>0)
    (h0 : total≥n/4-err) (h1 : degree≥total-err)
    (h2 : degree≤size*n/(2*q)+err) :
    (q/2-size)*n≤6*q*err := by
  have hd : 2*q>0 := by grind
  have hb : (n/4-3*err)≤size*n/(2*q) := by grind
  have hh := Rat.mul_le_mul_of_nonneg_right hb (show 0≤2*q by grind)
  have he : size*n/(2*q)*(2*q)=size*n := by grind
  rw [he] at hh
  grind

-- For a fixed graph, enough good twins violate a subcubic row-overlap bound.
theorem repeated_fiber_gap (t n r : Rat) (ht : t≥150) (hn : n≥0)
    (hr : r*t*(t-1)≥(t*t/75-t)*n) :
    r*t*(t-1)≥t*t*n/150 := by
  have h1 : t*(t-150)≥0 := Rat.mul_nonneg (by grind) (by grind)
  have h2 : (t*t/150-t)*n≥0 := Rat.mul_nonneg (by grind) hn
  grind

-- Product of shifted signs gives a count of the toggling solvable pairs.
theorem toggle_count (c s : Bool) :
    1+sign c-sign s-sign c*sign s=4*(if !c && s then 1 else 0) := by
  cases c <;> cases s <;> decide

#print axioms forced_indicator
#print axioms shift_sign
#print axioms forced_toggle
#print axioms cover_internal
#print axioms cut_size
#print axioms repeated_fiber_gap
#print axioms toggle_count
end MedialParityRigidity115
