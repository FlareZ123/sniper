import Std

namespace Agent15CZDQuarticOpt
open Lean.Grind
open Std
attribute [local instance] Semiring.natCast

section Ring
variable {F : Type} [CommRing F]

def B (a b k : F) : F := k^4+a*k^2+b

theorem profile_values (a b : F) :
    B a b 0=b ∧ B a b 1=1+a+b ∧ B a b 2=16+4*a+b ∧
    B a b 3=81+9*a+b := by unfold B; grind

theorem profile_even (a b k : F) : B a b (-k)=B a b k := by unfold B; grind

-- Completing the square gives the global edge-ratio optimum for fixed x.
theorem edge_square (x t : F) :
    9*(t+4*x-3)^2-(15*x-10)*(6*t+9*x-8) = (3*t-3*x+1)^2 := by grind

-- Algebraic change of parameters x=B(1)/B(0), t=12/B(0).
theorem normalized_values (a b x t : F) (hx : x*b=1+a+b) (ht : t*b=12) :
    (t+4*x-3)*b=16+4*a+b ∧ (6*t+9*x-8)*b=81+9*a+b := by grind

-- Optimal x is the positive root of 15x^2-10x-9=0.
theorem optimal_root (r x : F) (hr : r^2=10) (hx : 15*x=5+4*r) :
    225*(15*x^2-10*x-9)=0 := by grind

theorem optimal_difference (x u : F) (hu : 15*u^2-10*u-9=0) :
    u^2*(15*x-10)-9*x=10*u*(x-u) := by grind

end Ring

section Ordered
variable {F : Type} [Field F] [LE F] [LT F] [LawfulOrderLT F]
    [IsLinearOrder F] [OrderedRing F]

-- If the center ratio exceeds the optimum, the edge ratio is at most it.
-- r is the unmultiplied edge ratio, denominator-cleared.
theorem edge_upper (x t u r : F) (hu : 1<u) (hxu : u<=x) (ht : 0<t)
    (hroot : 15*u^2-10*u-9=0)
    (hr : r*(t+4*x-3)^2=x*(6*t+9*x-8)) : r<=u^2 := by
  have hsq : 0 <= (3*t-3*x+1)^2 := OrderedRing.sq_nonneg
  have hs : (15*x-10)*(6*t+9*x-8)<=9*(t+4*x-3)^2 := by
    have h := edge_square x t
    grind
  have h1 := OrderedRing.mul_le_mul_of_nonneg_left hs (show 0<=x by grind)
  have h2 : 9*x<=u^2*(15*x-10) := by
    have h := optimal_difference x u hroot
    have hp := OrderedRing.mul_nonneg (show 0<=10*u by grind) (show 0<=x-u by grind)
    grind
  have h3 := OrderedRing.mul_le_mul_of_nonneg_right h2 (show 0<=(t+4*x-3)^2 by exact OrderedRing.sq_nonneg)
  have hpos : 0<(t+4*x-3)^2 := by
    have h : t+4*x-3 ≠ 0 := by grind
    exact OrderedRing.sq_pos h
  have hz : 0<(15*x-10)*(t+4*x-3)^2 := OrderedRing.mul_pos (by grind) hpos
  have hh1 : r*((15*x-10)*(t+4*x-3)^2) = x*((15*x-10)*(6*t+9*x-8)) := by grind
  have hh2 : x*(9*(t+4*x-3)^2) = 9*x*(t+4*x-3)^2 := by grind
  have hh3 : u^2*(15*x-10)*(t+4*x-3)^2 = u^2*((15*x-10)*(t+4*x-3)^2) := by grind
  rw [← hh1, hh2] at h1
  rw [hh3] at h3
  have h4 : r*((15*x-10)*(t+4*x-3)^2)<=u^2*((15*x-10)*(t+4*x-3)^2) := Std.le_trans h1 h3
  by_cases hn : r<=u^2
  · exact hn
  · have hh := OrderedRing.mul_lt_mul_of_pos_right (show u^2<r by grind) hz
    grind

theorem center_upper (x u : F) (hx : 0<x) (hxu : x<=u) : x^2<=u^2 := by
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right hxu (show 0<=x by grind)
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left hxu (show 0<=u by grind)
  grind

theorem equality_at_optimum (x t : F) (hx : 15*x^2-10*x-9=0) (ht : 3*t=3*x-1) :
    x^2*(t+4*x-3)^2=x*(6*t+9*x-8) := by grind

-- Exact profile threshold checked with a rational approximation to the optimizer.
def fixedProfile (k : Int) : Int := 1000*k^4+1513*k^2+14230

theorem rational_center :
    5537*(fixedProfile 0)^2 < 4000*fixedProfile (-1)*fixedProfile 1 := by decide

theorem rational_left :
    5537*(fixedProfile (-2))^2 < 4000*fixedProfile (-3)*fixedProfile (-1) := by decide

theorem rational_right :
    5537*(fixedProfile 2)^2 < 4000*fixedProfile 1*fixedProfile 3 := by decide

end Ordered
end Agent15CZDQuarticOpt

#print axioms Agent15CZDQuarticOpt.profile_values
#print axioms Agent15CZDQuarticOpt.profile_even
#print axioms Agent15CZDQuarticOpt.edge_square
#print axioms Agent15CZDQuarticOpt.normalized_values
#print axioms Agent15CZDQuarticOpt.optimal_root
#print axioms Agent15CZDQuarticOpt.optimal_difference
#print axioms Agent15CZDQuarticOpt.edge_upper
#print axioms Agent15CZDQuarticOpt.center_upper
#print axioms Agent15CZDQuarticOpt.equality_at_optimum
#print axioms Agent15CZDQuarticOpt.rational_center
#print axioms Agent15CZDQuarticOpt.rational_left
#print axioms Agent15CZDQuarticOpt.rational_right
