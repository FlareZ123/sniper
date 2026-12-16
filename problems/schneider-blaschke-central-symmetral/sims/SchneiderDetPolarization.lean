import Std

namespace SchneiderDetPolarization

def det (a b c d : Int) : Int := a*d - b*c

theorem det_add_sub (a b c d x y z w : Int) :
    det (a+x) (b+y) (c+z) (d+w) + det (a-x) (b-y) (c-z) (d-w) =
      2 * det a b c d + 2 * det x y z w := by
  simp [det, Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub, mul_comm, mul_left_comm, mul_assoc]
  omega

#print axioms det_add_sub
end SchneiderDetPolarization
