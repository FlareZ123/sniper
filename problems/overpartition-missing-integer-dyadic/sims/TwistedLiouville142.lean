import Std

namespace TwistedLiouville142

-- The real quadratic character, including its value on even arguments.
def chi (a : Int) : Int :=
  if a % 2 = 0 then 0 else if a % 8 = 1 ∨ a % 8 = 7 then 1 else -1

theorem chi_neg (a : Int) : chi (-a) = chi a := by
  unfold chi
  omega

theorem chi_equal_of_product (a b : Int) (h : a*b % 8 = 7) : chi a = chi b := by
  have h' : (a % 8) * (b % 8) % 8 = 7 := by rw [← Int.mul_emod]; exact h
  have ha : a % 8 = 0 ∨ a % 8 = 1 ∨ a % 8 = 2 ∨ a % 8 = 3 ∨ a % 8 = 4 ∨ a % 8 = 5 ∨ a % 8 = 6 ∨ a % 8 = 7 := by omega
  have hb : b % 8 = 0 ∨ b % 8 = 1 ∨ b % 8 = 2 ∨ b % 8 = 3 ∨ b % 8 = 4 ∨ b % 8 = 5 ∨ b % 8 = 6 ∨ b % 8 = 7 := by omega
  have ra : a % 2 = (a % 8) % 2 := by omega
  have rb : b % 2 = (b % 8) % 2 := by omega
  unfold chi
  rw [ra, rb]
  rcases ha with ha|ha|ha|ha|ha|ha|ha|ha <;> rcases hb with hb|hb|hb|hb|hb|hb|hb|hb <;> simp_all

theorem twisted_transform (u a b : Int) :
  a * (b - 2*u - a) + (u+a)*(u+a) = u*u+a*b := by grind

theorem real_norm_transform (u a b R : Int)
    (h : u*u+a*a-2*b*b=2*R*R) :
    (u+a)*(u+a)+(a-u)*(a-u)=4*(b*b+R*R) := by grind

theorem real_norm_wedge (u a b N : Int)
    (h : u*u+a*a-2*b*b=N) (hu : 0 < u) (hb : 0 < b) (ha : 2*b < a) : 2*b*b < N := by
  have hn : 0 < (a-2*b)*(a+2*b) := Int.mul_pos (by omega) (by omega)
  have hu2 : 0 < u*u := Int.mul_pos hu hu
  grind

theorem doubled_difference (D Dneg J Jneg K Kneg ell : Int) :
  (2*D+2*J+4*K+ell)-(2*(D-2*Dneg)+2*(J-2*Jneg)+4*(K-2*Kneg)) =
  4*Dneg+4*Jneg+8*Kneg+ell := by omega

#print axioms chi_neg
#print axioms chi_equal_of_product
#print axioms twisted_transform
#print axioms real_norm_transform
#print axioms real_norm_wedge
#print axioms doubled_difference

end TwistedLiouville142
