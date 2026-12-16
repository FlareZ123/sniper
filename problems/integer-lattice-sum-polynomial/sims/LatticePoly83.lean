import Std

namespace LatticePoly83

/-- Integer-coefficient Chebyshev recurrence, evaluated over rationals. -/
def chebPair (x : Rat) : Nat → Rat × Rat
  | 0 => (1,x)
  | n+1 => let (a,b) := chebPair x n; (b,2*x*b-a)

def cheb (x : Rat) (n : Nat) : Rat := (chebPair x n).1

/-- Algebraic Laurent identity, for the exponential and its inverse. -/
theorem cheb_laurent_pair (q r : Rat) (h : q*r=1) (n : Nat) :
    let x := (q+r)/2
    2*(chebPair x n).1=q^n+r^n ∧
    2*(chebPair x n).2=q^(n+1)+r^(n+1) := by
  dsimp
  induction n with
  | zero => simp [chebPair]; grind
  | succ n ih =>
    obtain ⟨ha,hb⟩ := ih
    change 2*(chebPair ((q+r)/2) n).2=q^(n+1)+r^(n+1) ∧
      2*(2*((q+r)/2)*(chebPair ((q+r)/2) n).2-(chebPair ((q+r)/2) n).1)=q^(n+1+1)+r^(n+1+1)
    constructor
    · exact hb
    · simp only [Rat.pow_succ] at hb ⊢
      grind

/-- Each signed exponent of a product of coshes has a common parity. -/
theorem parity_step (a d s : Int) (h : s=1 ∨ s= -1) :
    (s*(d-2*a)) % 2 = d % 2 := by
  rcases h with rfl|rfl <;> omega

/-- Flipping one sign changes the exponent by 4a modulo d. -/
theorem flip_frequency (d a : Int) :
    -(d-2*a)-(d-2*a)=4*a-2*d := by omega

/-- A rational-only smaller argument is genuinely needed in the cyclic four
    coordinate example: Q(x)=x^4+(x+1)^2/2+1. -/
theorem four_coordinate_identity (y : Rat) :
    cheb y 4^4+2*(cheb y 2)^4+1 =
      (cheb y 4)^4+(cheb y 4+1)^2/2+1 := by
  simp [cheb,chebPair]
  grind

#print axioms cheb_laurent_pair
#print axioms parity_step
#print axioms flip_frequency
#print axioms four_coordinate_identity
end LatticePoly83
