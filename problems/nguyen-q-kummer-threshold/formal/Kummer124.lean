import Std.Tactic

namespace Kummer124
set_option maxHeartbeats 0
set_option maxRecDepth 20000

/-- The literal Taylor coefficients from Nguyen's q-Kummer function. -/
def coeff (a : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => coeff a n / (a^(n+1)+1)

/-- The nth Taylor section (inclusive). -/
def sectionValue (a z : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => sectionValue a z n + coeff a (n+1)*z^(n+1)

theorem denomPositive (a : Rat) (ha : 0 < a) (n : Nat) : 0 < a^n+1 := by
  have h := Rat.pow_pos (n := n) ha
  grind

theorem coefficientRecurrence (a : Rat) (ha : 0 < a) (n : Nat) :
  coeff a (n+1) * (a^(n+1)+1) = coeff a n := by
  have hp := denomPositive a ha (n+1)
  have hn : a^(n+1)+1 ≠ 0 := by grind
  simp only [coeff]
  exact Rat.div_mul_cancel hn

theorem productPower (a b : Rat) (n : Nat) : (a*b)^n = a^n*b^n := by
  induction n with
  | zero => simp [Rat.pow_zero]
  | succ n ih =>
    rw [Rat.pow_succ, ih, Rat.pow_succ, Rat.pow_succ]
    grind

/-- Exact finite-section version of F(az)+(1-z)F(z)=2.
The residual is the last Taylor term multiplied by -z. -/
theorem finiteDilation (a z : Rat) (ha : 0 < a) (n : Nat) :
    sectionValue a (a*z) n + (1-z)*sectionValue a z n =
      2 - coeff a n*z^(n+1) := by
  induction n with
  | zero => simp [sectionValue, coeff, Rat.pow_succ, Rat.pow_zero]; grind
  | succ n ih =>
    simp only [sectionValue]
    rw [productPower a z (n+1)]
    have hc := coefficientRecurrence a ha n
    rw [Rat.pow_succ z (n+1)]
    grind

/-- Dilation of a negative-axis zero forces a positive, then a negative value. -/
theorem twoStepSigns (x a f0 f1 f2 : Rat) (hx : 0 < x) (ha : 0 < a)
    (hz : f0 = 0) (h1 : f1 = 2-(1+x)*f0) (h2 : f2 = 2-(1+a*x)*f1) :
    f1 = 2 ∧ f2 = -2*a*x ∧ f2 < 0 := by
  have h := Rat.mul_pos ha hx
  grind

/-- At each dilation, the region below zero maps above two;
    the region at least two maps strictly below zero. -/
theorem signTransfer (x v : Rat) (hx : 0 < x) :
    (v < 0 → 2 < 2-(1+x)*v) ∧ (2 ≤ v → 2-(1+x)*v < 0) := by
  constructor
  · intro h
    have hp : 0 < 1+x := by grind
    have hn : 0 < -v := by grind
    have hp2 := Rat.mul_pos hp hn
    grind
  · intro h
    have hv : 0 < v := by grind
    have hp := Rat.mul_pos hx hv
    grind

/-- The exact rational Taylor-section coefficient and derivative, without dividing by t. -/
def scaledCoeff (a : Rat) (j : Nat) : Rat := coeff a j * (a^2+1)^j

def trunc (a t : Rat) : Nat → Rat
  | 0 => 1
  | j+1 => trunc a t j + scaledCoeff a (j+1)*(-t)^(j+1)

def slope (a t : Rat) : Nat → Rat
  | 0 => 0
  | j+1 => slope a t j - (j+1 : Nat) * scaledCoeff a (j+1)*(-t)^j

def publishedA : Rat := 391719/100000

def lowA : Rat := 3964228020707802795955864863312 / 10^30

def highA : Rat := 3964228020707802795955864863313 / 10^30

def centerT : Rat := 664701939006832196531427218343808 / 10^33

/-- Odd Taylor section is positive even after subtracting the worst tangent correction. -/
theorem publishedIntervalFalse :
    0 < trunc publishedA (2/3) 15 - 2 * (slope publishedA (2/3) 15)^2 ∧
    0 < trunc publishedA (2/3) 15 - 2 * (slope publishedA (2/3) 16)^2 := by decide +kernel

theorem thresholdLow :
    0 < trunc lowA centerT 15 - 2 * (slope lowA centerT 15)^2 ∧
    0 < trunc lowA centerT 15 - 2 * (slope lowA centerT 16)^2 := by decide +kernel

theorem thresholdHigh : trunc highA centerT 16 < 0 := by decide +kernel

/-- The stronger uniform first-root location uses G_t(a,9/10)>0. -/
theorem firstRootMargin :
    (4:Rat)/5*(241/76) - 3*(9/10)^2 - 5/456 > 0 ∧
    (9:Rat)/10*((15/4)^2+1) < (15/4)^2 := by decide +kernel

#print axioms coefficientRecurrence
#print axioms finiteDilation
#print axioms twoStepSigns
#print axioms signTransfer
#print axioms publishedIntervalFalse
#print axioms thresholdLow
#print axioms thresholdHigh
#print axioms firstRootMargin
end Kummer124
