import Std
/-! Exact rational polynomial inequalities used in the one-sided
Mittag-Leffler comparison. Gamma, exponential and contour arguments are
proved in the accompanying manuscript, not formalized here. -/
namespace DilationReview106

theorem amplitude_identity (x : Rat) :
    1024*(2+x)-(16-3*x)^2*(8+7*x) = x*x*(600-63*x) := by grind

theorem amplitude_square (x : Rat) (h0 : 0 ≤ x) (h1 : x ≤ 1) :
    (16-3*x)^2*(8+7*x) ≤ 1024*(2+x) := by
  have h : 0 ≤ 600-63*x := by grind
  have p := Rat.mul_nonneg h0 h0
  have q := Rat.mul_nonneg p h
  have r := amplitude_identity x
  grind

theorem exponential_identity (x : Rat) :
    (240+345*x)*(16-3*x)-704*(2+x)^2 =
      1024+245*x+1739*x*(1-x) := by grind

theorem exponential_margin (x : Rat) (h0 : 0 ≤ x) (h1 : x ≤ 1) :
    704*(2+x)^2 < (240+345*x)*(16-3*x) := by
  have h : 0 ≤ 1-x := by grind
  have p := Rat.mul_nonneg h0 h
  have q := exponential_identity x
  grind

theorem comparison_margin (x B A : Rat)
    (hB : 0 ≤ B) (hA : (16-3*x)/32 ≤ A)
    (hs : B*(16+19*x) < 16-3*x) :
    B*(1+x/2) < A*(1+B) := by
  have h : 0 ≤ 1+B := by grind
  have p := Rat.mul_nonneg (show 0 ≤ A-(16-3*x)/32 by grind) h
  grind

theorem transfer_margin (A B r : Rat) (h : B+r < A*(1+B)) :
    (1-A)*(B+r) < A*(1-r) := by
  grind

#print axioms amplitude_identity
#print axioms amplitude_square
#print axioms exponential_identity
#print axioms exponential_margin
#print axioms comparison_margin
#print axioms transfer_margin
end DilationReview106
