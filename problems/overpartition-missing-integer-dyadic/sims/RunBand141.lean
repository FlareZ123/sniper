import Std
set_option autoImplicit false
namespace RunBand141

theorem shear (a b z y : Int) :
    a*z + (a+b)*y = a*(z+y) + b*y := by
  simp only [Int.add_mul, Int.mul_add]
  omega

theorem hadamard (a b z y : Int) :
    (a+b)*(z+y) + (a-b)*(z-y) = 2*(a*z+b*y) := by
  simp only [Int.add_mul, Int.sub_mul, Int.mul_add, Int.mul_sub]
  omega

theorem hadamard_inverse (a b : Int) (h : a > b) (hb : b > 0) :
    a+b > a-b ∧ a-b > 0 ∧ ((a+b)+(a-b))/2 = a ∧
      ((a+b)-(a-b))/2 = b := by omega

theorem even_band (x c z y : Int) :
    (2*x)*z + c*(2*y) = 2*(x*z+c*y) := by
  simp only [Int.mul_assoc, Int.mul_add, Int.mul_left_comm]

theorem odd_dot (a b z y : Int)
    (h : (a*z+b*y)%2 = 0) (ha : a%2=1) (hb : b%2=1)
    (hn : z%2=1 ∨ y%2=1) : z%2=1 ∧ y%2=1 := by
  have h1 := Int.mul_emod a z 2
  have h2 := Int.mul_emod b y 2
  rw [ha, Int.one_mul] at h1
  rw [hb, Int.one_mul] at h2
  have h3 := Int.add_emod (a*z) (b*y) 2
  omega

theorem chart (a b c z M H : Int) (h : a*z+b*c=M) (hb : 0 < b) :
    (H*a < c ∧ c < 2*H*a) ↔
      (a*(z+H*b) < M ∧ M < a*(z+2*H*b)) := by
  have h1 : a*(z+H*b) = a*z+b*(H*a) := by
    simp only [Int.mul_add]
    congr 1
    ac_rfl
  have h2 : a*(z+2*H*b) = a*z+b*(2*H*a) := by
    simp only [Int.mul_add]
    congr 1
    ac_rfl
  rw [h1,h2,←h]
  constructor
  · intro ⟨hl,hu⟩
    have hl' := Int.mul_lt_mul_of_pos_left hl hb
    have hu' := Int.mul_lt_mul_of_pos_left hu hb
    omega
  · intro ⟨hl,hu⟩
    constructor
    · by_cases ht : H*a < c
      · exact ht
      · have hh := Int.mul_le_mul_of_nonneg_left (Int.le_of_not_gt ht) (Int.le_of_lt hb)
        omega
    · by_cases ht : c < 2*H*a
      · exact ht
      · have hh := Int.mul_le_mul_of_nonneg_left (Int.le_of_not_gt ht) (Int.le_of_lt hb)
        omega

#print axioms shear
#print axioms hadamard
#print axioms hadamard_inverse
#print axioms even_band
#print axioms odd_dot
#print axioms chart

end RunBand141
