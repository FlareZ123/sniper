import Std

namespace OffRayOddA2
set_option maxRecDepth 4096
set_option maxHeartbeats 0

-- The cubic correction at p=3 is the negative polarization of chi^2*lambda.
theorem cubic_difference (a b c d : Int) :
    (a+c)*(a+c)*(b+d)-a*a*b-c*c*d-(a-c)*(a*d-c*b)=3*a*c*(b+d) := by
  grind

def q (u v a b : Nat) : Nat := (u*a+v*b+3-(a*a*b)%3)%3
def lines : List (Nat × Nat) := [(1,0),(0,1),(1,1),(1,2)]
def goodLines (u v : Nat) : Nat := (lines.filter (fun ab => q u v ab.1 ab.2 == 0)).length

theorem dependent_cubic_at_most_three :
    (List.range 3).all (fun u => (List.range 3).all (fun v => goodLines u v <= 3)) = true := by
  decide

theorem odd_chart_residue (p x : Int) (hp : 2 < p) (hx : x % (p*p) = 0) :
    ((p+1)*x-p) % (p*p) = p*p-p := by
  have h : ((p+1)*x) % (p*p) = 0 := by
    rw [Int.mul_emod, hx]
    simp
  rw [show (p+1)*x-p = (p+1)*x+(-p) by omega, Int.add_emod, h, Int.zero_add, Int.emod_emod]
  have hp2 : 0 < p*p := Int.mul_pos (by omega) (by omega)
  have hlt : p < p*p := by
    have hpos : 0 < p*(p-1) := Int.mul_pos (by omega) (by omega)
    rw [Int.mul_sub, Int.mul_one] at hpos
    omega
  calc
    (-p) % (p*p) = (p*p-p) % (p*p) := by
      rw [show p*p-p = -p+p*p by omega, Int.add_emod]
      simp
    _ = p*p-p := Int.emod_eq_of_lt (by omega) (by omega)

theorem no_order243_offset_two (k x : Int) (hk0 : 0 <= k) (hk9 : k <= 9)
    (hk1 : k ≠ 1) (hx : x % 9 = 0) : (k*x+1-k) % 9 ≠ 0 := by
  have h : (k*x) % 9 = 0 := by
    rw [Int.mul_emod, hx]
    simp
  rw [show k*x+1-k = k*x+(1-k) by omega, Int.add_emod, h, Int.zero_add, Int.emod_emod]
  omega

theorem odd_chart_polynomial (p x : Int) :
    1+(p+1)*(x-1)=(p+1)*x-p := by grind

#print axioms cubic_difference
#print axioms dependent_cubic_at_most_three
#print axioms odd_chart_residue
#print axioms no_order243_offset_two
#print axioms odd_chart_polynomial
end OffRayOddA2
