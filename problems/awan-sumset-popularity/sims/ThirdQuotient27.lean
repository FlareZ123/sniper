import Lean

/-! Polynomial identities and modular arithmetic used in the third-quotient
allocation theorem. The elliptic descent and component-group facts are not
formalized in this file. -/
namespace AwanThirdQuotient

def S (x y : Int) := x^2+y^2
def T (x y : Int) := x^2-y^2
def P (x y : Int) := x*y
def E (x y : Int) := x^4+y^4-10*(x^2+y^2)
def L (x y : Int) := E x y + 25
def C (x y : Int) := E x y + 5*S x y

theorem norm_real (x y : Int) : (S x y-5)^2-2*(P x y)^2 = L x y := by
  simp [S,P,L,E]
  grind

theorem root_difference_one (x y : Int) :
    (C x y)^2-2*(E x y+50)*(P x y)^2 = L x y*(T x y)^2 := by
  simp [C,S,P,E,L,T]
  grind

theorem root_difference_two (x y : Int) :
    (C x y)^2+2*E x y*(P x y)^2 = L x y*(S x y)^2 := by
  simp [C,S,P,E,L]
  grind

theorem cleared_curve (x y : Int) :
    (L x y*C x y*T x y*S x y)^2 =
      (C x y)^2*((C x y)^2-2*(E x y+50)*(P x y)^2)*
        ((C x y)^2+2*E x y*(P x y)^2) := by
  rw [root_difference_one, root_difference_two]
  grind

theorem root_gap (x y : Int) :
    2*(E x y+50)-(-2*E x y)=4*L x y := by
  simp [L]
  omega

theorem gaussian_parity (e k c j : Int) (he : e % 2 = 0)
    (h : c = 2*k+2*e*j ∨ c = -(2*k)+2*e*j) :
    c % 2 = 0 ∧ (c/2)%2 = k%2 := by
  rcases h with h | h <;> subst c <;> rw [Int.mul_assoc]
  all_goals
    have hj : (e*j)%2=0 := by
      rw [Int.mul_emod,he]
      simp
    omega

theorem real_parity (e k c j : Int) (he : e % 2 = 0)
    (h : c = e-2*k+2*e*j ∨ c = -(e-2*k)+2*e*j) :
    c % 2 = 0 ∧ (c/2)%2 = (e/2+k)%2 := by
  rcases h with h | h <;> subst c <;> rw [Int.mul_assoc]
  all_goals
    have hj : (e*j)%2=0 := by
      rw [Int.mul_emod,he]
      simp
    omega

theorem half_component_parity (e a b h j : Int)
    (he : e % 2=0) (ha : a%2=0) (hb : b%2=0)
    (hh : a-b=2*h+2*e*j) : h%2 = (a/2-b/2)%2 := by
  rw [Int.mul_assoc] at hh
  have hj : (e*j)%2=0 := by
    rw [Int.mul_emod,he]
    simp
  omega

theorem odd_multiplier_divisibility (m k : Int) (s : Nat) (hm : m%2=1) :
    ((2:Int)^s ∣ m*k) ↔ ((2:Int)^s ∣ k) := by
  have hpos : 0 < Int.gcd 2 m := Int.gcd_pos_of_ne_zero_left m (by decide)
  have hle : (Int.gcd 2 m : Int) ≤ 2 := Int.gcd_le_left m (by decide)
  have hone : Int.gcd 2 m = 1 := by
    by_cases hn : Int.gcd 2 m = 1
    · exact hn
    · have ht : Int.gcd 2 m = 2 := by omega
      have hd := Int.gcd_dvd_right 2 m
      rw [ht] at hd
      omega
  have hp : Int.gcd ((2:Int)^s) m = 1 := Int.gcd_pow_left_of_gcd_eq_one hone
  have h := @Int.dvd_gcd_mul_iff_dvd_mul ((2:Int)^s) m k
  rw [hp] at h
  simpa using h.symm

end AwanThirdQuotient
