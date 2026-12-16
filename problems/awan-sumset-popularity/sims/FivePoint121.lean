import Std
namespace FivePoint121

-- Uniform indices -1,...,N have variance ((N+2)^2-1)/12.
-- Any indices in an interval of length N/2 have variance at most N^2/16.
theorem variance_gap (N : Rat) (hN : 0 ≤ N) :
    ((N+2)*(N+2)-1)/12 > N*N/16 := by
  have hsq : 0 ≤ N*N := Rat.mul_nonneg hN hN
  grind

-- For real or rational scalars, the second moment bound behind Popoviciu.
-- E[(X-a)(b-X)] >= 0 implies E[X^2]-E[X]^2 <= (b-a)^2/4.
theorem variance_bound (a b mean second : Rat)
    (h : second ≤ (a+b)*mean-a*b) :
    second-mean*mean ≤ (b-a)*(b-a)/4 := by
  have hsq : 0 ≤ (2*mean-a-b)*(2*mean-a-b) := by
    by_cases hz : 0 ≤ 2*mean-a-b
    · exact Rat.mul_nonneg hz hz
    · have hneg : 2*mean-a-b ≤ 0 := by grind
      have hpos : 0 ≤ -(2*mean-a-b) := by grind
      have hp := Rat.mul_nonneg hpos hpos
      grind
  grind

-- Adjacent retained rays are unimodular: a+b=g>0 and
-- r0 +/- s0 = +/- g*s' imply the nonnegative root coordinates of s' sum to 1.
theorem root_endpoint (a b c d g : Int) (hg : 0 < g)
    (hc : 0 ≤ c) (hd : 0 ≤ d) (hs : a+b=g)
    (ht : a+b=g*(c+d)) : (c=1 ∧ d=0) ∨ (c=0 ∧ d=1) := by
  have hh : g*(c+d-1)=0 := by grind
  have hz : c+d-1=0 := by
    rcases Int.mul_eq_zero.mp hh with h | h
    · omega
    · exact h
  omega

-- h-centered quartic falls in a pair of opposing affine arguments precisely
-- at their reflected midpoint; this is the cubic coefficient identity.
theorem center_shift (f j H s : Rat) (_hs : s=1 ∨ s= -1)
    (he : (f-H)-s*(j-H)=0) : f-s*j=(1-s)*H := by
  grind

-- Changes in the stable offsets across the unique crossing row.  The
-- opposite slope is |u_i| minus the initial signed slope.
theorem offset_leave (P N U sp sm absu : Int)
    (hs : sp=P-N) (hu : absu=sp+sm) :
    (P-absu=N-sm) ∧ (U-N=(U-P)+sp) ∧
    (P-absu+U-N) - (N+U-P) = sp-sm := by omega

theorem offset_enter (P N U sp sm absu : Int)
    (hs : sp=P-N) (hu : absu=sp+sm) :
    P=N+sp ∧ (U-N-absu=(U-P)-sm) ∧
    (P+U-N-absu) - (N+U-P) = sp-sm := by omega

#print axioms variance_gap
#print axioms variance_bound
#print axioms root_endpoint
#print axioms center_shift
#print axioms offset_leave
#print axioms offset_enter
end FivePoint121
