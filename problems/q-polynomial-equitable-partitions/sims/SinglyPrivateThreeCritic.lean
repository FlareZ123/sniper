import Std.Tactic

set_option autoImplicit false

namespace SinglyPrivateThreeCritic

def profiles : List (Int × Nat) :=
  [(-34, 23), (-31, 11), (-22, 19), (-16, 17), (-4, 13), (2, 11)]

-- Arithmetic of A14's already-established necessary-condition table.
-- This is NOT a certification that that table is exhaustive.
theorem profile_arithmetic :
    profiles.all (fun (t, k) => decide
      (t % 3 = 2 ∧ t % 5 ≠ 0 ∧ t % 7 ≠ 0 ∧
       11 ≤ k ∧ (105 : Nat) < k*k ∧
       (35-t) % (Int.ofNat k) = 0 ∧
       (105 : Nat) % k ≠ 0 ∧ (3*t).natAbs < k*k)) = true := by
  decide

-- A penultimate-only spectral shell has the spatial-order-nine digit -T/3.
-- Integrality of the partial diagonal transform rules it out.
theorem shell_digit_nonintegral (t z : Int) (h : t % 3 = 2) :
    9*z ≠ -3*t := by omega

theorem large_prime_square (p : Nat) (h : 11 ≤ p) : 105 < p*p := by
  have hp : 121 ≤ p*p := Nat.mul_le_mul h h
  omega

-- The rank of a two-factor sum is at most the maximum, and that maximum
-- can be attained by independent odd-primary unit choices. The analytic
-- argument supplies that attainment, not this arithmetic gate.
theorem forced_penultimate (pen rV rW : Nat)
    (hV : rV < pen) (hW : rW ≤ pen) (h : max rV rW = pen) : rW = pen := by
  omega

-- Once every N-supported five-unit first space has penultimate 3-rank,
-- and O-support is forbidden there, no such first space can be mixed.
theorem pure_five_unit (pen r : Nat) (n o : Bool)
    (hN : n = true → r = pen) (hO : r = pen → o = false) :
    ¬ (n = true ∧ o = true) := by
  intro h
  have ho := hO (hN h.1)
  rw [h.2] at ho
  contradiction

-- In the CC branch a C-residue pair cannot contain A or B.
theorem cc_early_residue (a b c x : Nat) (ha : a ≠ c) (hb : b ≠ c)
    (hx : x = c) : x ≠ a ∧ x ≠ b := by
  exact ⟨by omega, by omega⟩

#print axioms profile_arithmetic
#print axioms shell_digit_nonintegral
#print axioms large_prime_square
#print axioms forced_penultimate
#print axioms pure_five_unit
#print axioms cc_early_residue

end SinglyPrivateThreeCritic
