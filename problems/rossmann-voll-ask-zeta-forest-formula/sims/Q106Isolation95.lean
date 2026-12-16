import Std

/-! Core arithmetic used in the real-point Borel isolation argument of
Rossmann--Voll Q10.6. Rational quantities are cleared by positive denominators.
No analytic or number-theoretic black-box is formalized here. -/
namespace Q106Isolation95

/-- If a reduced positive rational p/q multiplied by a prime ell yields
an integer, and ell is larger than q, then q=1. Here primality is given
by the exact divisor characterization (no Mathlib dependency). -/
theorem multiplier_integral
    (p q ell m : Nat) (hsmall : q < ell)
    (hcop : Nat.Coprime q p)
    (hprime : ∀ t : Nat, t ∣ ell → t = 1 ∨ t = ell)
    (hm : m * q = p * ell) : q = 1 := by
  have hd : q ∣ p * ell := ⟨m, by rw [← hm, Nat.mul_comm]⟩
  have he : q ∣ ell := hcop.dvd_of_dvd_mul_left hd
  rcases hprime q he with h | h
  · exact h
  · omega

/-- Tie case at the least phase-gap product. G and Gstar are the positive
integer-scaled gaps, a/b the real zeta zero or pole in (0,1], k the
positive integer multiplier. G/Gstar=(a/b)/k, and minimality gives Gstar≤G.
All inequalities must be equalities. -/
theorem unique_minimal_gap
    (G Gstar a b k : Nat) (hGstar : 0 < Gstar) (hb : 0 < b)
    (hmin : Gstar ≤ G) (hrho : a ≤ b) (hk : 0 < k)
    (heq : G * k * b = Gstar * a) : G = Gstar ∧ a = b ∧ k = 1 := by
  have hG : 0 < G := by omega
  have hGb : G * b ≤ G * k * b := by
    apply Nat.mul_le_mul_right
    exact Nat.le_mul_of_pos_right G hk
  have hfirst : Gstar * b ≤ G * b := Nat.mul_le_mul_right b hmin
  have hlast : Gstar * a ≤ Gstar * b := Nat.mul_le_mul_left Gstar hrho
  have hrev : G * b ≤ Gstar * b := by omega
  have hgg : G = Gstar := Nat.le_antisymm (Nat.le_of_mul_le_mul_right hrev hb) hmin
  have hab : Gstar * b = Gstar * a := by omega
  have haa : a = b := (Nat.mul_left_cancel hGstar hab).symm
  have hkk : G * k * b = G * b := by rw [heq, haa, hgg]
  have hkk2 : G * k = G := Nat.mul_right_cancel hb hkk
  have hkk3 : G * k = G * 1 := by simpa using hkk2
  exact ⟨hgg, haa, Nat.mul_left_cancel hG hkk3⟩

/-- Algebraic degree lower bound used in the half-gap argument.
If f is a residue degree ≤D, the reduced denominator of f/(2b) is
(2b)/gcd(f,2b), and 2b>d*N*D implies it is larger than d*N. -/
theorem half_gap_denominator
    (b f D d N : Nat) (hf : 0 < f) (hfD : f ≤ D)
    (hbig : d * N * D < 2 * b) : d * N < (2 * b) / Nat.gcd f (2 * b) := by
  have hg : Nat.gcd f (2*b) ≤ f := Nat.le_of_dvd hf (Nat.gcd_dvd_left f (2*b))
  have hgd : Nat.gcd f (2*b) ∣ 2*b := Nat.gcd_dvd_right f (2*b)
  have hm := Nat.div_mul_cancel hgd
  by_cases h : d * N < (2*b) / Nat.gcd f (2*b)
  · exact h
  · have hle : (2*b) / Nat.gcd f (2*b) ≤ d*N := by omega
    have h1 := Nat.mul_le_mul_right (Nat.gcd f (2*b)) hle
    have h2 := Nat.mul_le_mul_left (d*N) (Nat.le_trans hg hfD)
    rw [hm] at h1
    omega

#print axioms multiplier_integral
#print axioms unique_minimal_gap
#print axioms half_gap_denominator
end Q106Isolation95
