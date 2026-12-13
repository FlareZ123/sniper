import Std

namespace EarCurvature50

-- Product-rule recurrence for derivatives at 0 and 1, n -> n+1.
theorem first_derivative_step (a b c d N : Int)
    (ha : 0 < a) (hc : 2*a < b) (hd : 2*c <= d) (hn : 0 <= N) :
    2*((N+1)*a+c) < (N+2)*b+d := by
  have h1 : N * (2*a) <= N*b := Int.mul_le_mul_of_nonneg_left (by omega) hn
  have heq : N * (2*a) = 2 * (N*a) := by
    rw [← Int.mul_assoc, Int.mul_comm N 2, Int.mul_assoc]
  rw [heq] at h1
  calc
    2*((N+1)*a+c) = 2*(N*a)+2*a+2*c := by simp [Int.add_mul, Int.mul_add]
    _ < N*b+2*b+d := by omega
    _ = (N+2)*b+d := by simp [Int.add_mul]

theorem second_derivative_step (a b c d N : Int)
    (ha : 0 < a) (hb : 2*a < b) (hd : 2*c <= d) (hn : 0 <= N) :
    2*((N+1)*a+2*c) < (N+2)*b+2*d := by
  have h1 : N * (2*a) <= N*b := Int.mul_le_mul_of_nonneg_left (by omega) hn
  have heq : N * (2*a) = 2 * (N*a) := by
    rw [← Int.mul_assoc, Int.mul_comm N 2, Int.mul_assoc]
  rw [heq] at h1
  calc
    2*((N+1)*a+2*c) = 2*(N*a)+2*a+4*c := by simp [Int.add_mul, Int.mul_add]; omega
    _ < N*b+2*b+2*d := by omega
    _ = (N+2)*b+2*d := by simp [Int.add_mul]

def clip (H a : Int) : Int := max 0 (H-2*a)

theorem root_affine_gap (H A D J1 J2 : Int)
    (ha : 2*A < H) (hd : H < 2*D)
    (h1 : A < J1) (h2 : A < J2) (hs : A+D = J1+J2) :
    0 < clip H A - clip H J1 - clip H J2 := by
  unfold clip
  omega

theorem convex_pair_step (ga gb gc gd ga1 gd1 : Int)
    (hstrict : ga - ga1 > gd1 - gd)
    (hind : ga1+gd1 >= gb+gc) : ga+gd > gb+gc := by omega

#print axioms first_derivative_step
#print axioms second_derivative_step
#print axioms root_affine_gap
#print axioms convex_pair_step
end EarCurvature50
