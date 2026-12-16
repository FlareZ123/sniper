import Std

/-! Exact rational polynomial and norm inequalities in the all-dimensional
rotation extension. The complex analysis, Paley-Wiener-Schwartz theorem,
convex geometry, and distributional Radon identity are proved in prose. -/
namespace BomanRotation17

def T3 (t : Rat) : Rat := 4*t*t*t-3*t

theorem chebMinus (t : Rat) : 1-T3 t = (1-t)*((2*t+1)*(2*t+1)) := by
  unfold T3
  grind

theorem chebPlus (t : Rat) : 1+T3 t = (1+t)*((2*t-1)*(2*t-1)) := by
  unfold T3
  grind

theorem sqNonneg (x : Rat) : 0 <= x*x := by
  by_cases h : 0 <= x
  · exact Rat.mul_nonneg h h
  · have hh : 0 <= -x := by grind
    have h2 := Rat.mul_nonneg hh hh
    grind

theorem chebBounds (t : Rat) (hl : -1 <= t) (hu : t <= 1) :
    -1 <= T3 t ∧ T3 t <= 1 := by
  have h1 := Rat.mul_nonneg (show 0 <= 1-t by grind) (sqNonneg (2*t+1))
  have h2 := Rat.mul_nonneg (show 0 <= 1+t by grind) (sqNonneg (2*t-1))
  have h3 := chebMinus t
  have h4 := chebPlus t
  grind

theorem cubeBounds (t : Rat) (hl : -1 <= t) (hu : t <= 1) :
    -1 <= t*t*t ∧ t*t*t <= 1 := by
  have hs := sqNonneg t
  have h1 : 0 <= t*t+t+1 := by grind
  have h2 : 0 <= t*t-t+1 := by grind
  have h3 := Rat.mul_nonneg (show 0 <= 1-t by grind) h1
  have h4 := Rat.mul_nonneg (show 0 <= 1+t by grind) h2
  grind

theorem meridianRadius (t : Rat) :
    1 - (8:Rat)/32*t*t*t + (24:Rat)/32*t*(1-t*t) = 1-(8:Rat)/32*T3 t := by
  unfold T3
  grind

theorem allRadiusBounds (t : Rat) (hl : -1 <= t) (hu : t <= 1) :
    (3:Rat)/4 <= 1-(8:Rat)/32*t*t*t ∧
    (3:Rat)/4 <= 1-(8:Rat)/32*t*t*t+(24:Rat)/32*t*(1-t*t) := by
  have h := cubeBounds t hl hu
  have hc := chebBounds t hl hu
  rw [meridianRadius]
  grind

theorem supportOdd (t : Rat) : (1+T3 t/32)+(1+T3 (-t)/32)=2 := by
  unfold T3
  grind

-- A,B are the squared norms of the real and imaginary parts; C is their dot product.
theorem complexSquareBound (A B C : Rat) (hc : C*C <= A*B) :
    (A-B)*(A-B)+4*C*C <= (A+B)*(A+B) := by grind

-- U,V are the squared real and imaginary parts of a chosen complex square root.
theorem complexRootBound (A B U V : Rat) (hreal : U-V=A-B)
    (habs : U+V<=A+B) : U<=A ∧ V<=B := by grind

-- Completion of the square in a paraboloid section, each coordinate.
theorem parabolaSquare (x a : Rat) : a*x-x*x=a*a/4-(x-a/2)*(x-a/2) := by grind

-- m+2k=2q for k=0 or -1/2, here doubled exponent k2.
theorem parabolicIntegralPower (m : Nat) :
    m%2=0 ∧ m=2*(m/2) ∨ m%2=1 ∧ m=2*(m/2)+1 := by omega

theorem differentiationOrder (q : Nat) : q < 2*(q+1) := by omega

#print axioms chebMinus
#print axioms chebPlus
#print axioms sqNonneg
#print axioms chebBounds
#print axioms cubeBounds
#print axioms meridianRadius
#print axioms allRadiusBounds
#print axioms supportOdd
#print axioms complexSquareBound
#print axioms complexRootBound
#print axioms parabolaSquare
#print axioms parabolicIntegralPower
#print axioms differentiationOrder
end BomanRotation17
