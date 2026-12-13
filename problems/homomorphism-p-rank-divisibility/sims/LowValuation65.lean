import Std

namespace LowValuation65

/-- The arithmetic core of the two projection strata. -/
theorem exact_of_two_strata (p d e b : Nat) (hp : 1 < p)
    (hd : 0 < d) (hb : e < b) :
    p ^ e ∣ p ^ b + (p ^ d - 1) * p ^ e ∧
      ¬ p ^ (e + 1) ∣ p ^ b + (p ^ d - 1) * p ^ e := by
  have hbe : e + (b - e) = b := Nat.add_sub_of_le (Nat.le_of_lt hb)
  have hpow : p ^ b = p ^ e * p ^ (b - e) := by
    calc
      p ^ b = p ^ (e + (b-e)) := congrArg (fun x : Nat => p^x) hbe.symm
      _ = p ^ e * p ^ (b-e) := Nat.pow_add p e (b-e)
  have hp0 : 0 < p := by omega
  have he0 : 0 < p ^ e := Nat.pow_pos hp0
  have hcoeff : p ^ b + (p ^ d - 1) * p ^ e =
      p ^ e * (p ^ (b-e) + (p ^ d - 1)) := by
    rw [hpow, Nat.mul_add, Nat.mul_comm (p ^ e) (p ^ d - 1)]
  rw [hcoeff]
  refine ⟨Nat.dvd_mul_right _ _, ?_⟩
  rw [Nat.pow_succ, Nat.mul_dvd_mul_iff_left he0]
  have h1 : p ∣ p ^ (b-e) := by
    simpa using Nat.pow_dvd_pow p (show 1 ≤ b-e by omega)
  have h2 : p ∣ p ^ d := by
    simpa using Nat.pow_dvd_pow p (show 1 ≤ d by omega)
  intro h
  have h3 := (Nat.dvd_add_iff_right h1).mpr h
  have h4 : p ∣ 1 := by
    have hpos : 1 ≤ p ^ d := Nat.pow_pos hp0
    have hsub : p ^ d - (p ^ d - 1) = 1 := by omega
    simpa [hsub] using Nat.dvd_sub h2 h3
  exact (by omega : p ≠ 1) (Nat.dvd_one.mp h4)

/-- A direct-product cyclic factor shifts the exact valuation by d. -/
theorem shift (p e d n : Nat) (hp : 0 < p)
    (h : p^e ∣ n) (hn : ¬ p^(e+1) ∣ n) :
    p^(e+d) ∣ n*p^d ∧ ¬ p^(e+d+1) ∣ n*p^d := by
  rw [Nat.pow_add]
  constructor
  · exact (Nat.mul_dvd_mul_iff_right (Nat.pow_pos hp)).mpr h
  · have hsum : e+d+1 = (e+1)+d := by omega
    rw [hsum, Nat.pow_add, Nat.mul_dvd_mul_iff_right (Nat.pow_pos hp)]
    exact hn

/-- A single interval of d consecutive valuations generates the whole ray. -/
theorem interval_to_ray (d n : Nat) (hd : 0 < d) (hn : d ≤ n) :
    ∃ j q : Nat, j < d ∧ n = d + j + q*d := by
  refine ⟨(n-d)%d, (n-d)/d, Nat.mod_lt _ hd, ?_⟩
  have h := Nat.mod_add_div (n-d) d
  rw [Nat.mul_comm ((n-d)/d) d]
  omega

/-- The cyclic fixed subgroup of the binary mixed-exponent witness contributes
    min(2,h); the first-lift norm contributes one fewer bit. -/
theorem binary_norm_exponent (a h : Nat) (ha : 2 ≤ a) (hh : 1 ≤ h) :
    a + min 1 (h-1) = a-1 + min 2 h := by
  by_cases h1 : h = 1
  · subst h; simp; omega
  · have h2 : 2 ≤ h := by omega
    rw [Nat.min_eq_left (show 1 ≤ h-1 by omega), Nat.min_eq_left h2]
    omega

/-- Exponent for the mixed binary witness when j exceeds the number k of
    source cyclic factors of order at least four. -/
theorem mixed_binary_exponents (d j k S : Nat) (hj : j < d)
    (hk : k < j) (hS : d ≤ S) :
    2 ≤ j-k+1 ∧ (j-k+1)+(d+k)-1 = d+j ∧ d+j < S+d := by
  omega

/-- In the other binary branch, each of the k higher cyclic factors contributes
    at least one extra root bit to the cyclic/dihedral count. -/
theorem binary_trichotomy (d j k S : Nat) (hk : j ≤ k) (hS : d+k ≤ S) :
    S = d+j ∨ d+j < S := by omega

/-- The mixed-exponent action is an involution over the integral covering
    module; reducing x mod 2^a and y mod 2 gives the actual finite action. -/
def action (k : Int) (z : Int × Int) : Int × Int := (-z.1+k*z.2, z.2)

theorem action_involutive (k : Int) (z : Int × Int) :
    action k (action k z) = z := by
  rcases z with ⟨x,y⟩
  simp [action]
  omega

theorem action_norm (k : Int) (z : Int × Int) :
    (z.1+(action k z).1, z.2+(action k z).2) = (k*z.2, 2*z.2) := by
  rcases z with ⟨x,y⟩
  simp [action]
  omega

/-- Difference by a lattice multiple is preserved: a twofold y shift changes
    the first coordinate by exactly a multiple of 2k. -/
theorem action_y_shift (k x y t : Int) :
    (action k (x,y+2*t)).1 = (action k (x,y)).1 + (2*k)*t := by
  simp only [action, Int.mul_add]
  rw [← Int.mul_assoc k 2 t, Int.mul_comm k 2]
  omega

end LowValuation65

#print axioms LowValuation65.exact_of_two_strata
#print axioms LowValuation65.shift
#print axioms LowValuation65.interval_to_ray
#print axioms LowValuation65.binary_norm_exponent
#print axioms LowValuation65.mixed_binary_exponents
#print axioms LowValuation65.binary_trichotomy
#print axioms LowValuation65.action_involutive
#print axioms LowValuation65.action_norm
#print axioms LowValuation65.action_y_shift
