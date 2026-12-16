import Std

/- Kernel-checked rational moment-lift lemma for the spin-3 invariant sextic basis.
   The accompanying mathematical manuscript establishes the tensor identities,
   the real interval bound, and the extension from rational to real coefficients. -/
namespace Spin3Moment
set_option maxHeartbeats 0
set_option linter.unusedVariables false
set_option grind.warning false

def w0 (t : Rat) : Rat := 3*(229-415*t)/440
def w1 (t : Rat) : Rat := 4*(315*t-89)/495
def w2 (t : Rat) : Rat := 25*(9*t+5)/792

theorem weights (t : Rat) (hl : 1/3 ≤ t) (hu : t ≤ 13/25) :
  0 < w0 t ∧ 0 < w1 t ∧ 0 < w2 t := by
  unfold w0 w1 w2
  grind

theorem sumWeights (t : Rat) : w0 t + w1 t + w2 t = 1 := by
  unfold w0 w1 w2
  grind

theorem momentA (t : Rat) : w0 t/3 + w1 t/2 + 11*w2 t/25 = (76/5+30*t)/66 := by
  unfold w0 w1 w2
  grind

theorem momentB (t : Rat) : w0 t/9 + w1 t/4 + 29*w2 t/125 = (2+128*t/5)/66 := by
  unfold w0 w1 w2
  grind

def e0 (p q r : Rat) := p+q/3+r/9
def e1 (p q r : Rat) := p+q/2+r/4
def e2 (p q r : Rat) := p+11*q/25+29*r/125
def lap (t p q r : Rat) := p + q*(76/5+30*t)/66 + r*(2+128*t/5)/66

theorem lift (t p q r : Rat) :
    lap t p q r = w0 t * e0 p q r + w1 t * e1 p q r + w2 t * e2 p q r := by
  unfold lap e0 e1 e2 w0 w1 w2
  grind

theorem lap_nonneg (t p q r : Rat) (hl : 1/3 ≤ t) (hu : t ≤ 13/25)
    (h0 : 0 ≤ e0 p q r) (h1 : 0 ≤ e1 p q r) (h2 : 0 ≤ e2 p q r) :
    0 ≤ lap t p q r := by
  rw [lift]
  obtain ⟨hw0,hw1,hw2⟩ := weights t hl hu
  exact Rat.add_nonneg (Rat.add_nonneg (Rat.mul_nonneg (Rat.le_of_lt hw0) h0) (Rat.mul_nonneg (Rat.le_of_lt hw1) h1)) (Rat.mul_nonneg (Rat.le_of_lt hw2) h2)

theorem lap_positive (t p q r : Rat) (hl : 1/3 ≤ t) (hu : t ≤ 13/25)
    (h0 : 0 < e0 p q r) (h1 : 0 < e1 p q r) (h2 : 0 < e2 p q r) :
    0 < lap t p q r := by
  rw [lift]
  obtain ⟨hw0,hw1,hw2⟩ := weights t hl hu
  have p0 := Rat.mul_pos hw0 h0
  have p1 := Rat.mul_pos hw1 h1
  have p2 := Rat.mul_pos hw2 h2
  grind

-- The contraction bound SOS in ordinary scalar coordinates.
theorem contraction_identity (a b c d e f g : Rat) :
  2*(2*a*a-2*a*f+2*b*b-2*b*d+2*c*c+8*c*e+8*d*d+8*e*e+8*f*f+8*g*g) =
  (2*a-f)*(2*a-f)+15*f*f+(2*b-d)*(2*b-d)+15*d*d+4*(c+2*e)*(c+2*e)+16*g*g := by
  grind

#print axioms weights
#print axioms sumWeights
#print axioms momentA
#print axioms momentB
#print axioms lift
#print axioms lap_nonneg
#print axioms lap_positive
#print axioms contraction_identity
end Spin3Moment
