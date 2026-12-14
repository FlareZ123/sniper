import Std
namespace K6Profile124

-- Algebraic consequences of the two graphon flag inequalities.
-- The analytic sampling proof and finite certificate enumeration are separate.
theorem lowerRatio (k t : Rat) (hk : 3 ≤ k) (ht : 0 ≤ t) (ht' : t ≤ 1) :
    81*k*t*(1-t)*(1-t) ≤ 4*(k+t*t)*(k+t*t) := by
  have h1 : 0 ≤ (1-3*t)*(1-3*t)*(4-3*t) := by
    have hs : 0 ≤ (1-3*t)*(1-3*t) := by
      by_cases h : 0 ≤ 1-3*t
      · exact Rat.mul_nonneg h h
      · have hn : 0 ≤ -(1-3*t) := by grind
        have hp := Rat.mul_nonneg hn hn
        grind
    exact Rat.mul_nonneg hs (by grind)
  have h2 : 27*t*(1-t)*(1-t) ≤ 4 := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_left h2 (c := 3*k) (by grind)
  have h4 : 0 ≤ 4*k*(k-3) := Rat.mul_nonneg (by grind) (by grind)
  have ht2 : 0 ≤ t*t := Rat.mul_nonneg ht ht
  have h5 : 0 ≤ 4*t*t*(2*k+t*t) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem lowTransfer (d h F : Rat) (hh : 0 ≤ h) (hd : h ≤ d)
    (hf : (211/200 : Rat)*d*d ≤ F) : (85/81 : Rat)*h*h ≤ F := by
  have e1 : 0 ≤ (d-h)*(d+h) := Rat.mul_nonneg (by grind) (by grind)
  have e2 : 0 ≤ h*h := Rat.mul_nonneg hh hh
  grind

theorem tangentIdentity (x : Rat) :
    (27/32 : Rat)*((1+2*x*x)/3)-683/4096-(1+6*x*x-2*x*x*x)/9
      = (x-5/16)*(x-5/16)*(2*x+5/16)/9 := by grind

theorem tangentUpper (x : Rat) (hx : 0 ≤ x) :
    (1+6*x*x-2*x*x*x)/9 ≤ (27/32 : Rat)*((1+2*x*x)/3)-683/4096 := by
  have h1 : 0 ≤ (x-5/16)*(x-5/16) := by
    by_cases h : 0 ≤ x-5/16
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -(x-5/16) := by grind
      have hp := Rat.mul_nonneg h' h'
      grind
  have h2 : 0 ≤ (x-5/16)*(x-5/16)*(2*x+5/16) := Rat.mul_nonneg h1 (by grind)
  have h3 := tangentIdentity x
  grind

theorem middleTransfer (d h F : Rat) (hd : h ≤ d)
    (hf : (27/32 : Rat)*d-683/4096 ≤ F) : (27/32 : Rat)*h-683/4096 ≤ F := by grind

theorem topTransfer (d h F : Rat) (hd : h ≤ d)
    (hf : 0 ≤ 2*F-3*d+1) : (3*h-1)/2 ≤ F := by grind

#print axioms lowerRatio
#print axioms lowTransfer
#print axioms tangentIdentity
#print axioms tangentUpper
#print axioms middleTransfer
#print axioms topTransfer
end K6Profile124
