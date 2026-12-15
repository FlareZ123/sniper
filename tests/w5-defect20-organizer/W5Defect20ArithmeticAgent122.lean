import Std

namespace W5Defect20ArithmeticAgent122

theorem weighted_excess_ge_158 (x y z : Int)
    (hFace : 2*y + z >= 180 - 4*x)
    (hBase : 2*y + z >= 90) :
    3*x + 2*y + z >= 158 := by
  omega

theorem nonprivate_rights_ge_606 (x y z e5 : Int)
    (h : 4*x + 3*y + 2*z >= 270)
    (he : e5 >= 0) :
    336 + 4*x + 3*y + 2*z + e5 >= 606 := by
  omega

theorem six_support_excess_ge_361 (n p z : Int)
    (hnp : n - p >= 0)
    (hz : z >= 158) :
    203 + (n-p) + z >= 361 := by
  omega

end W5Defect20ArithmeticAgent122
