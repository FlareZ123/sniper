import Std
namespace SparseCluster64

-- The centered second coefficient of U(D) applied to z^d+d(d-1)z^(d-2).
-- Here u is U'(0), q is the retained squared mass, U''(0)=u^2-q.
theorem centered_second_num (d u q : Rat) :
  2*d*(d*(d-1)*(1+(u*u-q)/2)) - (d-1)*(d*u)*(d*u) =
  d*d*(d-1)*(2-q) := by grind

-- Strictly positive centered second coefficient contradicts real-rootedness.
theorem positive_centered_second (d q : Rat) (hd : 1 < d) (hq : q < 2) :
    0 < d*d*(d-1)*(2-q) := by
  have hd0 : 0 < d := by grind
  have hd1 : 0 < d-1 := by grind
  have hq1 : 0 < 2-q := by grind
  exact Rat.mul_pos (Rat.mul_pos (Rat.mul_pos hd0 hd0) hd1) hq1

-- Quadratic initial member at an exactly matched large gap.
theorem gap_discriminant (u q : Rat) :
    u*u - 2*(1+(u*u-q)/2) = q-2 := by grind

theorem gap_discriminant_negative (u q : Rat) (hq : q < 2) :
    u*u - 2*(1+(u*u-q)/2) < 0 := by grind

-- Newton's elementary second-coefficient identity in a finite real list.
def sum : List Rat → Rat
  | [] => 0
  | x :: xs => x + sum xs

def sqsum : List Rat → Rat
  | [] => 0
  | x :: xs => x*x + sqsum xs

def pairSum : List Rat → Rat
  | [] => 0
  | x :: xs => x * sum xs + pairSum xs

theorem second_identity (xs : List Rat) : sum xs * sum xs - sqsum xs = 2*pairSum xs := by
  induction xs with
  | nil => simp only [sum, sqsum, pairSum]; grind
  | cons x xs ih => simp only [sum, sqsum, pairSum]; grind

theorem sqsum_nonneg (xs : List Rat) : 0 <= sqsum xs := by
  induction xs with
  | nil => simp [sqsum]
  | cons x xs ih =>
    have hx : 0 <= x*x := by
      by_cases hp : 0 <= x
      · exact Rat.mul_nonneg hp hp
      · have hn : 0 <= -x := by grind
        have hs := Rat.mul_nonneg hn hn
        grind
    simp only [sqsum]
    grind

theorem centered_real_second_nonpos (xs : List Rat) (hs : sum xs = 0) :
    pairSum xs <= 0 := by
  have hi := second_identity xs
  rw [hs] at hi
  have hq := sqsum_nonneg xs
  grind

#print axioms centered_second_num
#print axioms positive_centered_second
#print axioms gap_discriminant
#print axioms gap_discriminant_negative
#print axioms second_identity
#print axioms sqsum_nonneg
#print axioms centered_real_second_nonpos
end SparseCluster64
