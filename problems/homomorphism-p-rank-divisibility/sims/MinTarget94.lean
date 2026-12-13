import Std
namespace MinTarget94

theorem exact_odd_factor (n k : Nat) (h : n % 2 = 1) :
    2^k ∣ 2^k*n ∧ ¬ 2^(k+1) ∣ 2^k*n := by
  constructor
  · exact Nat.dvd_mul_right _ _
  · intro hdiv
    rw [Nat.pow_succ] at hdiv
    have h2 := (Nat.mul_dvd_mul_iff_left (Nat.two_pow_pos k)).mp hdiv
    rw [Nat.dvd_iff_mod_eq_zero] at h2
    omega

theorem odd_perturbation (c t : Int) (h : c % 2 = 1) :
    (c + 2*t) % 2 = 1 := by omega

theorem coefficient_split (a b k : Int) (h : a = 2*k) :
    (a+b)%2=b%2 := by omega

theorem three_block_excludes (d j : Nat) (hj : j < d) :
    2*d+j < 3*d := by omega

theorem first_block_order (d j m : Nat) (_hj : j < d)
    (h : 2*d+(m-2)=2*d+j) (hm : 2 ≤ m) : m+1=j+3 := by omega

theorem gaussian_two_terms (x : Int) :
    x^4 + (x-1)*x^4 = x*x^4 := by
  rw [Int.sub_mul, Int.one_mul]
  omega

theorem gaussian64_odd (u : Int) : (4*(u*u+u)-1)%2=1 := by omega

#print axioms exact_odd_factor
#print axioms odd_perturbation
#print axioms coefficient_split
#print axioms three_block_excludes
#print axioms first_block_order
#print axioms gaussian_two_terms
#print axioms gaussian64_odd
end MinTarget94
