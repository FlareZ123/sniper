import Std
open Lean.Grind

namespace MedialParity115

-- A missing-root trace bit in F2: if the first branch exists, the other
-- two are simultaneously missing exactly when the second bit is one.
def thirdBit (a b : Bool) : Bool := Bool.xor a b

theorem parity_cover (a b : Bool) : ! (a && b && thirdBit a b) = true := by
  cases a <;> cases b <;> decide

theorem forced_zero (b : Bool) :
    (b && thirdBit false b) = b := by
  cases b <;> decide

-- Owner allocation: two distinct roots of the same owner cannot each be
-- assigned to their own distinct twin.
theorem unsplit_forces_loss (o0 o1 : Bool) (x y : Bool)
    (h : o0=o1) : ! ((if x then o1 else o0)==false && (if y then o1 else o0)==true) = true := by
  cases o0 <;> cases o1 <;> cases x <;> cases y <;> simp_all

-- Ratio root criterion, written as the algebraic identity valid when 2=0.
theorem normalized_root_pair {K : Type} [Field K] (x d w : K) (h2 : (2:K)=0) :
    w*d*x+w*x*x = w*d*(x+d)+w*(x+d)*(x+d) := by
  grind

-- Explicit bound on monochromatic edges from a lower Rayleigh bound.
theorem mono_lower (n d e : Rat) (h : 0≤n)
    (he : e≥(-d+n/48)*n) : (n*d+e)/4≥n*n/192 := by grind

-- Cauchy/overlap inequality implies a positive mean per-pair overlap
-- when there are at least fifty good rows in a repeated graph fiber.
theorem repeated_fiber_gap (t q3 r : Rat) (ht : t≥50) (hq : q3≥0)
    (hr : r*t*(t-1) ≥ (t*t/25-t)*q3) :
    r*t*(t-1) ≥ t*t*q3/50 := by
  have h1 : t*(t-50)≥0 := Rat.mul_nonneg (by grind) (by grind)
  have h2 : (t*t/50-t)*q3≥0 := Rat.mul_nonneg (by grind) hq
  grind

#print axioms parity_cover
#print axioms forced_zero
#print axioms unsplit_forces_loss
#print axioms normalized_root_pair
#print axioms mono_lower
#print axioms repeated_fiber_gap
end MedialParity115
