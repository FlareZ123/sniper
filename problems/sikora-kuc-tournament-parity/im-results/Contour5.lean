import Std

namespace Contour5

/-- The maximum of a phase-dependent two-edge contribution is bounded by
    the two-dimensional Cauchy-Schwarz expression. Rational exact algebra;
    the analytic phase optimization is proved in the manuscript. -/
theorem phase_identity (u v c s : Rat) (h : c*c+s*s=1) :
    ((u+v)*c)*((u+v)*c) + ((u-v)*s)*((u-v)*s) =
      (u+v)*(u+v) - 4*u*v*s*s := by
  grind

/-- The symmetric weighted pair factorization used in the derivative.
    Here `f = h*u`; real scalar identities suffice for each complex component. -/
theorem bridge_pair (a b u v x y : Rat) :
    a*b*(x*v+y*u) = a*x*(b*v)+b*y*(a*u) := by
  grind

/-- Equality of the chosen real radial speed and the numerical-range bound
    cancels the symmetrized derivative coefficient. -/
theorem cancellation (p c alpha : Rat) (h : (2-p)*alpha=p*c) :
    p*c-(2-p)*alpha=0 := by
  grind

/-- Exact linear comparison of the two exponential losses. `a` stands for
    K times epsilon times n, `b` for D times epsilon times n. -/
theorem contour_exponent (a b L H : Rat) (hK : 16*b <= a)
    (hr : L <= -a/4) (he : H <= 2*b) : L+H <= -a/8 := by
  grind

/-- Augmenting XOR profiles by count parity requires exactly one parity
    target for the residual count. -/
theorem odd_target (r l : Nat) (h : (r+l)%2=1) :
    r%2= (1 + l%2)%2 := by omega

/-- A fixed-size sample with a retained lower-tail exclusion has a count
    comparable to the mass of its core. -/
theorem central_count (m l r a : Nat) (h : m=l+r) (ha : a <= 2*r) :
    l<=m ∧ a<=2*(m-l) := by omega

/-- Elementary rare-endpoint weighted split: if a factor is uniformly
    bounded by a nonnegative constant, integration cannot increase it.
    Written as a finite rational weighted sum. -/
def wsum : List (Rat × Rat) → Rat
  | [] => 0
  | (w,v)::xs => w*v + wsum xs

def mass : List (Rat × Rat) → Rat
  | [] => 0
  | (w,_)::xs => w + mass xs

theorem wsum_le (xs : List (Rat × Rat)) (B : Rat)
    (h : ∀ a ∈ xs, 0<=a.1 ∧ a.2<=B) : wsum xs <= B*mass xs := by
  induction xs with
  | nil => simp [wsum,mass]
  | cons a xs ih =>
    obtain ⟨w,v⟩ := a
    have hw := (h (w,v) (by simp)).1
    have hv := (h (w,v) (by simp)).2
    have ht := ih (fun a ha => h a (by simp [ha]))
    have hp : w*v <= w*B := Rat.mul_le_mul_of_nonneg_left hv hw
    simp only [wsum,mass]
    grind [Rat.mul_comm]

#print axioms phase_identity
#print axioms bridge_pair
#print axioms cancellation
#print axioms contour_exponent
#print axioms odd_target
#print axioms central_count
#print axioms wsum_le
end Contour5
