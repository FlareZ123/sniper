import Std
import Lean

namespace MedialBoxMoment80

def l : Rat := 9/20
def s0 : Rat := 54/25
def h : Rat := 19/100
def a0 : Rat := 57/100
def H : Rat := 9
def p (a : Rat) : Rat := 3*a-3*a^2+2*a^3
def dp : Rat := 3-6*a0+6*a0^2
def b : Rat := p a0-dp*a0
def C : Rat := 1/4+4*h^3-2*(1/2-h)^3
def W (D t : Rat) : Rat := l*(2*s0+2*D*t)+(1-l)*(3*D*t^2+12*t)
def B (D : Rat) : Rat := D^2+l*s0^2-2*(1-l)*D*b+(1-l)*C*D^3
def K (D : Rat) : Rat := 2*(1-l)*D*dp

def recW (D x y : Rat) (i : Nat) : Rat := 1/W D (x+(y-x)*(i:Rat)/16)
def trap (D x y : Rat) : Rat := (y-x)/16 *
  ((recW D x y 0+recW D x y 16)/2 +
   ((List.range 15).map fun i=>recW D x y (i+1)).foldl (· + ·) 0)
def left (i : Nat) : Rat := (2537+(i:Rat))/1000
def margin (i : Nat) : Rat := 2*H-B (left (i+1)) -
  (H-K (left i)/2)^2*trap (left i) 0 h - H^2*trap (left i) h (1/2)

theorem exact_parameters : dp = 7647/5000 ∧ b = 29241/125000 ∧ C = 108927/500000 := by decide +kernel
-- The entire interval [2537/1000,2567/1000] is covered by thirty cells.
theorem exact_cells : (List.range 30).all (fun i => decide (0 < margin i)) = true := by decide +kernel

theorem lower_cube : (1369/1000 : Rat)^3 < 2567/1000 := by decide +kernel

theorem tangent_identity (x a : Rat) :
  p x-p a-(3-6*a+6*a^2)*(x-a)=(x-a)^2*(2*x+4*a-3) := by simp [p]; grind

theorem sq_nonneg (x : Rat) : 0 ≤ x^2 := by
  by_cases hx : 0 ≤ x
  · exact Rat.pow_nonneg hx
  · have hh : 0 ≤ -x := by grind
    have hs : 0 ≤ (-x)^2 := Rat.pow_nonneg hh
    grind

theorem tangent_lower (x : Rat) (hx : 2*h ≤ x) : b+dp*x ≤ p x := by
  have hlin : 0 ≤ 2*x+4*a0-3 := by dsimp [h,a0] at *; grind
  have hh := Rat.mul_nonneg (sq_nonneg (x-a0)) hlin
  have hi := tangent_identity x a0
  dsimp [b,dp]
  grind

theorem gram_tangent (u : Rat) : 2*s0*u-s0^2 ≤ u^2 := by
  have hh := sq_nonneg (u-s0)
  grind

-- Integer incidence affine lower bounds for the three chosen slopes.
theorem slope_one (d : Nat) : 2*d ≤ d*(d-1)+2 := by
  by_cases hd : d ≤ 2
  · have hs : d = 0 ∨ d = 1 ∨ d = 2 := by omega
    rcases hs with h | h | h <;> subst d <;> decide
  · have ht : 2 ≤ d-1 := by omega
    have hh := Nat.mul_le_mul_left d ht
    rw [Nat.mul_comm 2]
    exact Nat.le_trans hh (Nat.le_add_right _ _)

theorem slope_two (d : Nat) : 4*d ≤ d*(d-1)+6 := by
  by_cases hd : d ≤ 4
  · have hs : d = 0 ∨ d = 1 ∨ d = 2 ∨ d = 3 ∨ d = 4 := by omega
    rcases hs with h | h | h | h | h <;> subst d <;> decide
  · have ht : 4 ≤ d-1 := by omega
    have hh := Nat.mul_le_mul_left d ht
    rw [Nat.mul_comm 4]
    exact Nat.le_trans hh (Nat.le_add_right _ _)

theorem polynomial_expansion (x : Rat) :
  2*x^3+3*x^2*(1-x)+3*x*(1-x)^2=p x := by simp [p]; grind

theorem tangent_complete_square (w y k z : Rat) :
  w*(w*z^2+2*k*z-2*y*z)+(y-k)^2=(w*z-y+k)^2 := by grind

#print axioms exact_parameters
#print axioms exact_cells
#print axioms lower_cube
#print axioms tangent_identity
#print axioms tangent_lower
#print axioms gram_tangent
#print axioms slope_one
#print axioms slope_two
#print axioms polynomial_expansion
#print axioms tangent_complete_square
end MedialBoxMoment80
