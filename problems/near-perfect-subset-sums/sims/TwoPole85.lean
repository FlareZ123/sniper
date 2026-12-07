import Std
namespace Agent85TwoPole
theorem even_pair (j k a b : Int) (hj : j % 2 = 1) (hk : k % 2 = 0) :
  ¬ ((a % 2 = b % 2 ∧ a+b=j+k) ∨ (a % 2 ≠ b % 2 ∧ a=b)) := by omega
theorem odd_pair (j k a b : Int) (hj : j % 2 = 1) (hk : k % 2 = 1)
    (hpar : a % 2 ≠ b % 2) (h : a=b ∨ a+b=j+k) : False := by omega
#print axioms even_pair
#print axioms odd_pair
end Agent85TwoPole
