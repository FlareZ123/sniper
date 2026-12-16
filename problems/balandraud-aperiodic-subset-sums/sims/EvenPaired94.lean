import Lean

/- Scalar certificates for paired binary fibers.  The group-theoretic
   reductions and hypotheses are in even-paired-midpoints-agent94.md. -/
namespace EvenPaired94

theorem ternary_midpoint (x y : Int) (hx : -1 <= x) (hx' : x <= 1)
    (hy : -1 <= y) (hy' : y <= 1) (hp : x % 2 = y % 2) :
    ∃ z : Int, -1 <= z ∧ z <= 1 ∧ x+y=2*z := by
  refine ⟨(x+y)/2, ?_, ?_, ?_⟩ <;> omega

theorem binary_midpoint (x y : Int) (hx : 0 <= x) (hx' : x <= 1)
    (hy : 0 <= y) (hy' : y <= 1) (hp : x % 2 = y % 2) : x=y := by omega

theorem actual_missing_variance (m v delta support full : Int)
    (h1 : m*m+4+v*v <= 4*full)
    (h2 : full+delta <= support)
    (h3 : 4*support <= m*m+2*m+1) :
    v*v+4*delta <= 2*m-3 := by omega

theorem actual_missing_variance_four (m v delta support full : Int)
    (h1 : m*m+v*v <= 4*full)
    (h2 : full+3*delta <= support)
    (h3 : 4*support <= m*m+2*m+1)
    (hd : delta >= 1) :
    v*v+4*delta <= 2*m-3 := by omega

theorem no_loss_five (a : Int) (ha : a >= 1) : 2+a <= 4*a := by omega

theorem no_loss_seven (a : Int) (ha : a >= 1) : 6+a <= 8*a := by omega

theorem missing_fiber_obstruction (m v delta cap : Int)
    (h1 : 2*m+v*v+15 <= 8*cap+4*delta)
    (h2 : v*v+4*delta <= 2*m-3) :
    v*v+9 <= 4*cap := by omega

theorem symmetric_minimum_five (s : Nat)
    (h : 4*s*s+9 <= 4*2^s) : s >= 5 := by
  by_cases hn : s >= 5
  · exact hn
  · have hs : s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3 ∨ s = 4 := by omega
    rcases hs with h0 | h1 | h2 | h3 | h4 <;> subst s <;> simp at h

theorem endpoint_positive (v : Int) (hv : v >= 3) :
    v*v*v-4*v*v+15*v-24 > 0 := by
  by_cases hv3 : v=3
  · subst v; decide
  · have hv4 : v >= 4 := by omega
    have hs : v*v >= 0 := Int.mul_nonneg (by omega) (by omega)
    have hp : (v*v)*(v-4) >= 0 := Int.mul_nonneg hs (by omega)
    have he : v*v*v-4*v*v+15*v-24 = (v*v)*(v-4)+15*v-24 := by grind
    omega

/- A is 2^v, but the implication needs only the two fiber inequalities and
   the actual-defect variance.  No finite cutoff on m or v is used. -/
theorem conditional_missing_logarithmic (m v delta A : Int)
    (hv : v >= 3) (hd : delta >= 1)
    (h1 : 2*m+v*v+15 <= 8*A+4*delta)
    (h2 : delta*(8*A-4) <= 2*m*(v-1)-v*v+4*v+9)
    (h3 : v*v+4*delta <= 2*m-3) : delta <= v-2 := by
  by_cases hn : delta <= v-2
  · exact hn
  · have hvd : delta-v+1 >= 0 := by omega
    have h4 : 2*m+v*v+11-4*delta <= 8*A-4 := by omega
    have h5 := Int.mul_le_mul_of_nonneg_left h4 (show 0 <= delta by omega)
    have he : delta*(2*m+v*v+11-4*delta) - (2*m*(v-1)-v*v+4*v+9) <= 0 := by omega
    have hsq : 3*v <= v*v := Int.mul_le_mul_of_nonneg_right hv (by omega)
    have hcoef : 2*m+v*v+11-4*(delta+v-1) >= 0 := by
      have heq : 2*v*v = 2*(v*v) := by grind
      omega
    have hp := Int.mul_nonneg hvd hcoef
    have hpos := endpoint_positive v hv
    have hid : delta*(2*m+v*v+11-4*delta) - (2*m*(v-1)-v*v+4*v+9) =
        (v*v*v-4*v*v+15*v-24) + (delta-v+1)*(2*m+v*v+11-4*(delta+v-1)) := by grind
    omega

#print axioms ternary_midpoint
#print axioms binary_midpoint
#print axioms actual_missing_variance
#print axioms actual_missing_variance_four
#print axioms no_loss_five
#print axioms no_loss_seven
#print axioms missing_fiber_obstruction
#print axioms symmetric_minimum_five
#print axioms endpoint_positive
#print axioms conditional_missing_logarithmic
end EvenPaired94
