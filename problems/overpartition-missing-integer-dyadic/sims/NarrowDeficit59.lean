import Std

namespace NarrowDeficit59

theorem odd_square_mod8 (n : Nat) (hn : n % 2 = 1) : n ^ 2 % 8 = 1 := by
  rw [Nat.pow_mod]
  have he : n % 8 = 1 ∨ n % 8 = 3 ∨ n % 8 = 5 ∨ n % 8 = 7 := by omega
  rcases he with h | h | h | h <;> simp [h]

theorem twice_square_mod8 (y : Nat) (hy : y % 4 = 0) : (2 * y ^ 2) % 8 = 0 := by
  rw [Nat.mul_mod, Nat.pow_mod]
  have he : y % 8 = 0 ∨ y % 8 = 4 := by omega
  rcases he with h | h <;> simp [h]

theorem near_pell_positive (n y d : Nat) (hn : n % 2 = 1) (hy : y % 4 = 0)
    (h : n ^ 2 = 2 * y ^ 2 + d) (hd : d < 7) : d = 1 := by
  have hm := congrArg (fun x : Nat => x % 8) h
  rw [Nat.add_mod, odd_square_mod8 n hn, twice_square_mod8 y hy] at hm
  omega

theorem near_pell_negative_impossible (n y d : Nat) (hn : n % 2 = 1)
    (hy : y % 4 = 0) (h : 2 * y ^ 2 = n ^ 2 + d) (hd : d < 7) : False := by
  have hm := congrArg (fun x : Nat => x % 8) h
  rw [Nat.add_mod, odd_square_mod8 n hn, twice_square_mod8 y hy] at hm
  omega

theorem pell_coprime_numerator (b c p k : Nat) (hb : b.Coprime 2)
    (hc : b.Coprime c)
    (h : (c * p * b + 1)^2 = 2 * (c^2 * 2^k)^2 + 1) : b = 1 := by
  have he : (c * p * b + 1)^2 = b * (c * p * (c * p * b + 2)) + 1 := by
    grind
  have hdiv : b ∣ 2 * (c^2 * 2^k)^2 := by
    refine ⟨c * p * (c * p * b + 2), ?_⟩
    omega
  have hcop : b.Coprime (2 * (c^2 * 2^k)^2) :=
    hb.mul_right (((hc.pow_right 2).mul_right (hb.pow_right k)).pow_right 2)
  exact hcop.eq_one_of_dvd hdiv

theorem odd_cancel_two (c u d : Int) (hc : c = 2*d+1) : c ∣ 2*u ↔ c ∣ u := by
  constructor
  · rintro ⟨k, hk⟩
    refine ⟨u - d*k, ?_⟩
    grind
  · rintro ⟨k, hk⟩
    exact ⟨2*k, by grind⟩

-- The actual signed allocation interval, including zero and even integers.
def member (H z b c a : Int) : Prop :=
  -H < a*(2*z-b) ∧ a*(2*z+b) < H ∧ c ∣ b*a-H

theorem member_double (H z b c a d : Int) (hc : c = 2*d+1) :
    member (2*H) z b c (2*a) ↔ member H z b c a := by
  unfold member
  have h1 : (2*a)*(2*z-b) = 2*(a*(2*z-b)) := by grind
  have h2 : (2*a)*(2*z+b) = 2*(a*(2*z+b)) := by grind
  have h3 : b*(2*a)-2*H = 2*(b*a-H) := by grind
  rw [h1,h2,h3,odd_cancel_two c (b*a-H) d hc]
  omega

theorem dyadic_activation_monotone (rho s : Nat) : rho * 2^s ≤ rho * 2^(s+2) := by
  rw [Nat.pow_add]
  simp only [show (2:Nat)^2=4 by decide]
  grind

-- The integer residual between rational approximants is nonzero and hence >=1.
theorem rational_gap (b c B C : Nat) (h : b*C < B*c) : 1 ≤ B*c-b*C := by omega

#print axioms odd_square_mod8
#print axioms twice_square_mod8
#print axioms near_pell_positive
#print axioms near_pell_negative_impossible
#print axioms pell_coprime_numerator
#print axioms odd_cancel_two
#print axioms member_double
#print axioms dyadic_activation_monotone
#print axioms rational_gap
end NarrowDeficit59
