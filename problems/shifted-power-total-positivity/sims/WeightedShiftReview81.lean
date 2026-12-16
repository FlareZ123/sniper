import Std

namespace WeightedShiftReview81

-- Definition 1.4 of arXiv:2608.03723v1: a quadratic expanded in
-- 1, x/a, x*(x-1)/(a*(a+1)) is sent to its coefficient polynomial.
def basisInput (a p0 p1 p2 x : Rat) : Rat :=
  p0 + p1*x/a + p2*(x*(x-1))/(a*(a+1))

def basisOutput (p0 p1 p2 z : Rat) : Rat := p0 + p1*z + p2*z^2

def a : Rat := 1/35
def c : Rat := 1/14
def p0 : Rat := 1/196
def p1 : Rat := 6/245
def p2 : Rat := 36/1225

-- The exact input is the shifted power, not a surrogate transform.
theorem literal_source_input (x : Rat) :
    basisInput a p0 p1 p2 x = (x-c)^2 := by
  simp [basisInput, a, c, p0, p1, p2]
  grind

-- The exact output splits over Q, so no numerical discriminant/IVT
-- certificate is needed to certify the sole double root algebraically.
theorem literal_source_output (z : Rat) :
    basisOutput p0 p1 p2 z = (6/35*z + 1/14)^2 := by
  simp [basisOutput, p0, p1, p2]
  grind

theorem exact_root_set (z : Rat) :
    basisOutput p0 p1 p2 z = 0 ↔ z = -5/12 := by
  rw [literal_source_output]
  constructor <;> intro h <;> grind

theorem literal_violation : 0 < a ∧ 0 < c ∧ 2*a < c ∧
    (-1 : Rat) < -5/12 ∧ (-5/12 : Rat) < 0 ∧ 0 < p2 := by
  unfold a c p2
  grind

-- Rising-factorial coefficient identity for increasing a by one.
def rise (w : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => (w+(n:Rat))*rise w n

theorem rise_step (w : Rat) (n : Nat) :
    w*rise (w+1) n = (w+(n:Rat))*rise w n := by
  induction n with
  | zero => simp [rise]; grind
  | succ n ih =>
    change w*((w+1+(n:Rat))*rise (w+1) n) = (w+((n+1:Nat):Rat))*((w+(n:Rat))*rise w n)
    grind

-- First two terms of the large-weight scaling, without division:
-- prod_(k=0)^(n-1)(1+k*x) = 1 + x*n*(n-1)/2 + O(x^2).
def scaledRise (x : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => (1+(n:Rat)*x)*scaledRise x n

def slope : Nat → Rat
  | 0 => 0
  | n+1 => slope n + (n:Rat)

def rem (x : Rat) : Nat → Rat
  | 0 => 0
  | n+1 => (1+(n:Rat)*x)*rem x n + (n:Rat)*slope n

theorem scaling_exact (x : Rat) (n : Nat) :
    scaledRise x n = 1+slope n*x+x^2*rem x n := by
  induction n with
  | zero => simp [scaledRise, slope, rem]; grind
  | succ n ih => simp only [scaledRise, slope, rem, ih]; grind

theorem slope_exact (n : Nat) : 2*slope n = (n:Rat)*((n:Rat)-1) := by
  induction n with
  | zero => simp [slope]
  | succ n ih => simp only [slope]; grind

-- The small-weight factor a is exact, with a nonzero limiting value.
def tailRise (w : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => (w+(n:Rat)+1)*tailRise w n

theorem rise_small (w : Rat) (n : Nat) :
    rise w (n+1) = w*tailRise w n := by
  induction n with
  | zero => simp [rise,tailRise]; grind
  | succ n ih =>
    change (w+((n+1:Nat):Rat))*rise w (n+1) = w*((w+(n:Rat)+1)*tailRise w n)
    rw [ih]
    grind

def factRat : Nat → Rat
  | 0 => 1
  | n+1 => ((n:Rat)+1)*factRat n

theorem tailRise_zero (n : Nat) : tailRise 0 n = factRat n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [tailRise, factRat, ih]; grind

-- An independent short replacement for the degree-two eighth-degree
-- expansion in the all-degree monotonicity proof.
theorem degree_two_factor (A : Rat) :
    (A-1)*(2*A+1)^2 = 4*A^3-3*A-1 := by grind

theorem degree_two_margin (A : Rat) (h : 3 < A) :
    (A-1)^2*(2*A+1)^4 < 2*A^8 := by
  have hA : 0 < A := by grind
  have hp : 0 < (A-1)*(2*A+1)^2 := by
    exact Rat.mul_pos (by grind) (Rat.pow_pos (by grind))
  have hf : (A-1)*(2*A+1)^2 < 4*A^3 := by
    rw [degree_two_factor]
    grind
  have hg := Rat.mul_lt_mul_of_pos_left hf hp
  have hh := Rat.mul_lt_mul_of_pos_right hf (show 0 < 4*A^3 from Rat.mul_pos (by decide) (Rat.pow_pos hA))
  have hs : ((A-1)*(2*A+1)^2)^2 < (4*A^3)^2 := by grind
  have hx : 8 < A^2 := by
    have h1 := Rat.mul_lt_mul_of_pos_right h hA
    grind
  have hy : 0 < A^6 := Rat.pow_pos hA
  have hz := Rat.mul_lt_mul_of_pos_right hx (Rat.mul_pos (by decide : (0:Rat)<2) hy)
  grind

-- The degree-four logistic peak and correction constants.
theorem degree_four_peak (z : Rat) :
    z*(1-6*z) = 1/24-6*(z-1/12)^2 := by grind

theorem degree_four_correction_square (u : Rat) (h : u*(1-u)=1/12) :
    (u*(1-u)*(1-2*u))^2 = 1/216 := by grind

#print axioms literal_source_input
#print axioms literal_source_output
#print axioms exact_root_set
#print axioms literal_violation
#print axioms rise_step
#print axioms scaling_exact
#print axioms slope_exact
#print axioms rise_small
#print axioms tailRise_zero
#print axioms degree_two_factor
#print axioms degree_two_margin
#print axioms degree_four_peak
#print axioms degree_four_correction_square
end WeightedShiftReview81
