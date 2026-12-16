import Std

namespace HesseBranch100

def norm (u v : Int) : Int := u*u-u*v+v*v

theorem factorization (a b c : Int) :
    a^3+b^3+c^3-3*a*b*c = (a+b+c)*norm (a-c) (b-c) := by
  unfold norm
  grind

theorem norm_square (a b c : Int) :
    4*norm (a-c) (b-c) = (a+b+c-3*a)^2+3*(b-c)^2 := by
  unfold norm
  grind

theorem norm_bounds (u v : Int) :
    4*norm u v = 3*u^2+(u-2*v)^2 := by
  unfold norm
  grind

theorem mixed_sign_bound (a b c N : Int)
    (ha : a < 0) (hS : 0 < a+b+c)
    (hN : 4*N = (a+b+c)*norm (a-c) (b-c)) :
    (a+b+c)*(a+b+c+3)^2 <= 16*N := by
  have ha' : a <= -1 := by omega
  have h1 : 0 <= (b-c)^2 := Int.sq_nonneg _
  have h2 : (a+b+c+3)^2 <= (a+b+c-3*a)^2 := by
    have h : 0 <= a+b+c+3 := by omega
    have h' : a+b+c+3 <= a+b+c-3*a := by omega
    have hp : 0 <= a+b+c-3*a := by omega
    have hmul := Int.mul_le_mul h' h' h hp
    simpa [Int.pow_succ] using hmul
  have h3 := norm_square a b c
  have h4 : (a+b+c+3)^2 <= 4*norm (a-c) (b-c) := by omega
  have h5 := Int.mul_le_mul_of_nonneg_left h4 (by omega : 0 <= a+b+c)
  grind

-- A concrete exceptional identity in the branch; slopes and intercepts are integers.
theorem witness (x : Int) :
    (5*x-18)^3+(-5*x)^3+(6*x-5)^3+(-6*x+13)^3+
      (9*x-20)^3+(-9*x+22)^3 = -1112 := by grind

end HesseBranch100

#print axioms HesseBranch100.factorization
#print axioms HesseBranch100.norm_square
#print axioms HesseBranch100.norm_bounds
#print axioms HesseBranch100.mixed_sign_bound
#print axioms HesseBranch100.witness
