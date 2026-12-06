import Std

/- Exact scalar checks for the two-facet simplex power-chord construction.
   Continuous integration and the real-exponent monotonicity remain analytic. -/
namespace SimplexTwoFacetAgent18

theorem powerStep (u k : Rat) (hu1 : u ≤ 1) (hk : 0 ≤ k) :
    u * (1 + (k+1)*(1-u)) ≤ 1+k*(1-u) := by
  have h : 0 ≤ (k+1)*(1-u)*(1-u) := by
    exact Rat.mul_nonneg (Rat.mul_nonneg (by grind) (by grind)) (by grind)
  grind

theorem ratioCross (u r v : Rat) (h : v*(r-(r-1)*u) ≤ u) :
    r*(1-u) ≤ (r-(r-1)*u)*(1-v) := by grind

-- The substitution h >= u used in the smaller-intercept density.
theorem substitutionBound (u c h Q : Rat) (hc : 0 < c)
    (hdef : Q=1-c*h) (hQ : Q ≤ 1-c*u) : u ≤ h := by
  by_cases hn : u ≤ h
  · exact hn
  · have hh : h < u := by grind
    have hm := Rat.mul_lt_mul_of_pos_left hh hc
    grind

theorem factorOrder (h t c : Rat) (hh1 : h ≤ 1)
    (ht : 0 ≤ t) (hc : 0 ≤ c) :
    h-t ≤ h*(1-t) ∧ h-c*t ≤ h*(1-c*t) := by
  have h1 : 0 ≤ t*(1-h) := Rat.mul_nonneg ht (by grind)
  have h2 : 0 ≤ c*(t*(1-h)) := Rat.mul_nonneg hc h1
  constructor <;> grind

theorem chordMoment (u v z w : Rat) (hw : w=z*(1-u)+(1-z)*(1-v)) :
    z*u+(1-z)*v+w=1 := by grind

theorem derivativeSign (U V I J R A B : Rat)
    (hA : U*A=I) (hB : V*R*B=J) :
    U*J-V*R*I=U*V*R*(B-A) := by grind

#print axioms powerStep
#print axioms ratioCross
#print axioms substitutionBound
#print axioms factorOrder
#print axioms chordMoment
#print axioms derivativeSign
end SimplexTwoFacetAgent18
