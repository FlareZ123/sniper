import Std
namespace SineType15

-- A nonzero Taylor coefficient controls two adjacent input derivatives.
theorem adjacentCoverage {p f : Nat → Rat} (h0 : p 0 ≠ 0)
    (hgap : ∀ n, p n ≠ 0 ∨ p (n+1) ≠ 0)
    (hA : ∀ n, p n * f n = 0)
    (hB : ∀ n, p n * f (n+1) = 0) : ∀ n, f n = 0 := by
  intro n
  cases n with
  | zero => exact (Rat.mul_eq_zero.mp (hA 0)).resolve_left h0
  | succ k =>
    rcases hgap k with hk | hk
    · exact (Rat.mul_eq_zero.mp (hB k)).resolve_left hk
    · exact (Rat.mul_eq_zero.mp (hA (k+1))).resolve_left hk

-- Squared norm of the uncentered canonical factor numerator.
theorem endpointNorm (t L s : Rat) :
    t^2+(s-L)^2 = t^2+L^2-s*(2*L-s) := by grind

-- Canonical exponential centering cancels the real logarithmic derivative.
-- The derivative numerator is t(s-L)+i L^2.
theorem centeredNumerator (t L s : Rat) :
    (t^2+L^2)-t*t=L^2 ∧ t*(s-L)=s*t-L*t := by grind

theorem centeredDerivativeSquare (t L s : Rat) :
    L^2*(t^2+L^2)-(t^2*(s-L)^2+L^4)=t^2*s*(2*L-s) := by grind

-- The endpoint quadratic is nonnegative, at most L^2.
theorem endpointQuadratic (L s : Rat) (_hL : 0<L) (h0 : 0≤s) (h2 : s≤2*L) :
    0≤s*(2*L-s) ∧ s*(2*L-s)≤L^2 := by
  constructor
  · exact Rat.mul_nonneg h0 (by grind)
  · have h : 0≤(s-L)^2 := by
      by_cases hh : 0≤s-L
      · have := Rat.mul_nonneg hh hh
        grind
      · have hh' : 0≤ -(s-L) := by grind
        have := Rat.mul_nonneg hh' hh'
        grind
    grind

-- On the lower endpoint cutoff the product has exponential envelope e^(-tau*s/4).
theorem cutoffDecay (L s : Rat) (_hL : 0<L) (h0 : 0≤s) (h : s≤3*L/2) :
    s*(2*L-s)≥L*s/2 := by
  have hh : 0≤3*L/2-s := by grind
  have hp := Rat.mul_nonneg h0 hh
  grind

-- Excluding one factor in product differentiation costs at most exp(1/2).
theorem excludeOne (t L s : Rat) (hL : 0<L) (hs : 0≤s) (h2 : s≤2*L) :
    s*(2*L-s)≤t^2+L^2 := by
  have h := (endpointQuadratic L s hL hs h2).2
  have ht : 0≤t^2 := by
    by_cases hh : 0≤t
    · have := Rat.mul_nonneg hh hh
      grind
    · have hh' : 0≤ -t := by grind
      have := Rat.mul_nonneg hh' hh'
      grind
  grind

-- The endpoint cosine comparison: sum of all-real counts minus nonreal counts.
theorem finiteDefect (n0 nM r0 rM c1 c2 c3 : Nat)
    (hr0 : r0≤n0) (hn : n0≤nM+c1) (hm : nM≤rM+c2)
    (hr : rM≤r0+c3) : n0-r0≤c1+c2+c3 := by omega

-- The real-variable gauge of a function ∧ its first two derivatives.
theorem gaugeLaguerre (h hp hpp b : Rat) :
    (hp+b*h)^2-h*(hpp+2*b*hp+b^2*h)=hp^2-h*hpp := by grind

#print axioms adjacentCoverage
#print axioms endpointNorm
#print axioms centeredNumerator
#print axioms centeredDerivativeSquare
#print axioms endpointQuadratic
#print axioms cutoffDecay
#print axioms excludeOne
#print axioms finiteDefect
#print axioms gaugeLaguerre
end SineType15
