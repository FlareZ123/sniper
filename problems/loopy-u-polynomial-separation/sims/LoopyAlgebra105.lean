import Std

set_option maxHeartbeats 0

theorem loopy_root_dependence_int (S V z : Int) :
  (S^2+V+2*S*z+(z+2)*z^2) - (S+z)^3 - (2-3*S)*(S^2+V+S*z+z^2)
  = (3*S-1)*(S^2+V)-S^3 := by grind

theorem broom_top_cancel (m S : Int) :
  (m-1)*S - 3*S^2 - (m-1-3*S)*S = 0 := by grind

theorem ordinary_cycle_next_coefficient (m b S : Int) :
  (m-1)*S - (m+b-1)*S = -b*S := by grind

def det3 (a b c d e f g h i : Int) : Int :=
  a*(e*i-f*h) - b*(d*i-f*g) + c*(d*h-e*g)

theorem det3_dependent (a c d f g i k : Int) :
  det3 a (c+k*a) c d (f+k*d) f g (i+k*g) i = 0 := by
  unfold det3
  grind

theorem original_tutte_certificate :
  (1873470 : Int) = 1*336*270 + 2*407*323 + 3*482*368 + 4*581*425 := by decide

theorem original_tutte_difference :
  (24 : Int) * 240 * (1916490*1897220*1938000 - 1905320*1940940*1905450)
  = 40256536550400000 := by decide

theorem original_tutte_nonzero :
  (24 : Int) * 240 * (1916490*1897220*1938000 - 1905320*1940940*1905450) ≠ 0 := by decide

#print axioms loopy_root_dependence_int
#print axioms broom_top_cancel
#print axioms ordinary_cycle_next_coefficient
#print axioms det3_dependent
#print axioms original_tutte_certificate
#print axioms original_tutte_difference
#print axioms original_tutte_nonzero
