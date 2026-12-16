import Std

namespace RationalBandGrid5

/-- Integer lattice point written (denominator,numerator). -/
structure Point where
  p : Int
  q : Int
  deriving DecidableEq

/-- Matrix [[a,b],[c,d]] acting on q/p. -/
structure Mobius where
  a : Int
  b : Int
  c : Int
  d : Int

 def det (m : Mobius) : Int := m.a * m.d - m.b * m.c
 def act (m : Mobius) (x : Point) : Point :=
  ⟨m.c * x.q + m.d * x.p, m.a * x.q + m.b * x.p⟩
 def inverse (m : Mobius) : Mobius := ⟨m.d, -m.b, -m.c, m.a⟩

 theorem inv_act (m : Mobius) (x : Point) (h : det m = 1) :
    act (inverse m) (act m x) = x := by
  cases m with
  | mk a b c d =>
    cases x with
    | mk p q =>
      simp [det] at h
      simp [inverse, act]
      constructor <;> grind

 theorem act_inv (m : Mobius) (x : Point) (h : det m = 1) :
    act m (act (inverse m) x) = x := by
  cases m with
  | mk a b c d =>
    cases x with
    | mk p q =>
      simp [det] at h
      simp [inverse, act]
      constructor <;> grind

 theorem act_injective (m : Mobius) (h : det m = 1) :
    Function.Injective (act m) := by
  intro x y heq
  have t := congrArg (act (inverse m)) heq
  simpa only [inv_act m x h, inv_act m y h] using t

 theorem act_surjective (m : Mobius) (h : det m = 1) :
    Function.Surjective (act m) := by
  intro x
  exact ⟨act (inverse m) x, act_inv m x h⟩

/-- Exact cross-multiplied slope displacement from a/c. -/
 theorem cross_difference (m : Mobius) (x : Point) (h : det m = 1) :
    m.c * (act m x).q - m.a * (act m x).p = -x.p := by
  cases m with
  | mk a b c d =>
    cases x with
    | mk p q =>
      simp [det] at h
      simp [act]
      grind

/-- Fixed denominator grid: write both endpoints as n plus bounded offsets. -/
 theorem grid_offsets (v c e B : Nat) (hv : 0 < v) (hce : c < e)
    (hB : e - c ≤ B) :
    ∃ n a b : Nat, a < v ∧ a < b ∧ b < v + B ∧
      c = n * v + a ∧ e = n * v + b := by
  have hdiv := Nat.mod_add_div c v
  have hmod := Nat.mod_lt c hv
  refine ⟨c / v, c % v, c % v + (e-c), hmod, ?_, ?_, ?_, ?_⟩
  · omega
  · omega
  · rw [Nat.mul_comm]; omega
  · rw [Nat.mul_comm]; omega

/-- Exact rational constants in the integer-grid tail estimate. -/
theorem fourth_bernoulli_bound :
    (7 : Nat)*36*37*15*(13+8*4) < 3*5*5*5*2*720*13 := by decide

theorem main_increment_constant :
    (3 : Nat)*3*8*10 = 20*4*9 := by decide

theorem tail_error_constant :
    (2 : Nat)*32*10+3*3*10 < 8*3*32 := by decide

/-- The eight outward-rounded squared-modulus boxes, in certified order. -/
def boxes : List (Nat × Nat) :=
  [(209113,210674),(233584,235277),(299492,301741),(384662,387310),
   (401157,403567),(483387,485886),(592203,595990),(710802,715190)]

def separated : List (Nat × Nat) → Bool
  | [] => true
  | [_] => true
  | x :: y :: xs => (x.2 < y.1) && separated (y :: xs)

theorem finite_box_separation : separated boxes = true := by decide

#print axioms fourth_bernoulli_bound
#print axioms main_increment_constant
#print axioms tail_error_constant
#print axioms finite_box_separation
#print axioms inv_act
#print axioms act_inv
#print axioms act_injective
#print axioms act_surjective
#print axioms cross_difference
#print axioms grid_offsets

end RationalBandGrid5
