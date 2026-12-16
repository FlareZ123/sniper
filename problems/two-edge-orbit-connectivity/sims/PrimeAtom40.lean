import Std
import Init.Data.Nat.Gcd

/-!
# Coprime incidence counts for prime-valency atoms

Agent 40 author-team formal support for the prime-valency atom-module argument.
This is new work, separate from the independent review of Agent 124's earlier
shape-(L) equality argument.

This standalone file formalizes the arithmetic used in the ordinary external
arc and half-arc cases. Primality is explicitly the standard positive-divisor
definition. Coprimality is the actual kernel definition `Nat.gcd r e = 1`,
not an assumed cancellation rule or a new axiom. In fact, the incidence
dichotomy only requires the bound on lambda; the stated graph-theoretic bound
on z follows automatically.

What is NOT formalized here: atom theory, orbit structure, the uniformity of
the incidence counts, double counting in a graph, the independent-slice
bound, or propagation of equal external neighborhoods along an atom.
Those graph-theoretic facts must be proved separately. The arithmetic
theorems do not assert that a graph is a module or that a connectivity
minimum has been determined.
-/

namespace PrimeAtom40

/-- Standard natural-number primality, stated without a Mathlib dependency. -/
def PrimeByDivisors (p : Nat) : Prop :=
  2 ≤ p ∧ ∀ c : Nat, c ∣ p → c = 1 ∨ c = p

theorem coprime_of_prime_sum (p r e : Nat)
    (hp : PrimeByDivisors p) (hr : 0 < r) (he : 0 < e)
    (hsum : p = r + e) : Nat.gcd r e = 1 := by
  apply Nat.gcd_eq_one_iff.mpr
  intro c hcr hce
  have hcp : c ∣ p := by
    rw [hsum]
    exact Nat.dvd_add hcr hce
  rcases hp.2 c hcp with hc | hc
  · exact hc
  · have hle : c ≤ r := Nat.le_of_dvd hr hcr
    omega

theorem coprime_of_right_divisor (r e q : Nat)
    (hcoprime : Nat.gcd r e = 1) (hq : q ∣ e) :
    Nat.gcd r q = 1 := by
  apply Nat.gcd_eq_one_iff.mpr
  intro c hcr hcq
  exact Nat.gcd_eq_one_iff.mp hcoprime c hcr (Nat.dvd_trans hcq hq)

theorem coprime_half_external (p r q : Nat)
    (hp : PrimeByDivisors p) (hr : 0 < r) (hq : 0 < q)
    (hsum : p = r + 2 * q) : Nat.gcd r q = 1 := by
  have hfull : Nat.gcd r (2 * q) = 1 :=
    coprime_of_prime_sum p r (2 * q) hp hr (by omega) hsum
  exact coprime_of_right_divisor r (2 * q) q hfull (Nat.dvd_mul_left q 2)

theorem odd_prime (p : Nat) (hp : PrimeByDivisors p) (hlarge : 2 < p) :
    p % 2 = 1 := by
  have hnot : p % 2 ≠ 0 := by
    intro hzero
    have htwo : 2 ∣ p := Nat.dvd_of_mod_eq_zero hzero
    rcases hp.2 2 htwo with h | h <;> omega
  omega

theorem half_external_internal_odd (p r q : Nat)
    (hp : PrimeByDivisors p) (hlarge : 2 < p)
    (hsum : p = r + 2 * q) : r % 2 = 1 := by
  have hodd := odd_prime p hp hlarge
  omega

/-- Euclid cancellation for the actual Nat gcd, followed by the interval
    bound. No primality or positivity assumption is needed for this lemma. -/
theorem incidence_zero_or_full (r e ell z : Nat)
    (hcoprime : Nat.gcd r e = 1)
    (hcount : r * ell = e * z) (hbound : ell ≤ e) :
    ell = 0 ∨ ell = e := by
  have hcoprime' : Nat.gcd e r = 1 := by
    rw [Nat.gcd_comm]
    exact hcoprime
  have hproduct : e ∣ r * ell := ⟨z, hcount⟩
  have hgcd : e ∣ Nat.gcd e r * ell :=
    Nat.dvd_gcd_mul_iff_dvd_mul.mpr hproduct
  have hdivides : e ∣ ell := by
    simpa only [hcoprime', Nat.one_mul] using hgcd
  by_cases hzero : ell = 0
  · exact Or.inl hzero
  · have hle : e ≤ ell := Nat.le_of_dvd (by omega) hdivides
    exact Or.inr (Nat.le_antisymm hbound hle)

/-- Exact zero-or-full pair: `(lambda,z)=(0,0)` or `(e,r)`.
    The usual additional hypothesis `z ≤ r` is redundant. -/
theorem primitive_incidence_dichotomy (r e ell z : Nat)
    (he : 0 < e) (hcoprime : Nat.gcd r e = 1)
    (hcount : r * ell = e * z) (hbound : ell ≤ e) :
    (ell = 0 ∧ z = 0) ∨ (ell = e ∧ z = r) := by
  rcases incidence_zero_or_full r e ell z hcoprime hcount hbound with h | h
  · left
    refine ⟨h, ?_⟩
    apply Nat.eq_of_mul_eq_mul_left he
    calc
      e * z = r * ell := hcount.symm
      _ = e * 0 := by rw [h]; simp
  · right
    refine ⟨h, ?_⟩
    apply Nat.eq_of_mul_eq_mul_left he
    calc
      e * z = r * ell := hcount.symm
      _ = r * e := by rw [h]
      _ = e * r := Nat.mul_comm r e

theorem prime_arc_dichotomy (p r e ell z : Nat)
    (hp : PrimeByDivisors p) (hr : 0 < r) (he : 0 < e)
    (hsum : p = r + e) (hcount : r * ell = e * z)
    (hbound : ell ≤ e) :
    (ell = 0 ∧ z = 0) ∨ (ell = e ∧ z = r) := by
  exact primitive_incidence_dichotomy r e ell z he
    (coprime_of_prime_sum p r e hp hr he hsum) hcount hbound

theorem prime_half_arc_dichotomy (p r q ell z : Nat)
    (hp : PrimeByDivisors p) (hr : 0 < r) (hq : 0 < q)
    (hsum : p = r + 2 * q) (hcount : r * ell = q * z)
    (hbound : ell ≤ q) :
    (ell = 0 ∧ z = 0) ∨ (ell = q ∧ z = r) := by
  exact primitive_incidence_dichotomy r q ell z hq
    (coprime_half_external p r q hp hr hq hsum) hcount hbound

/-- The three half-arc intersection counts have exactly the alternatives
    needed by the graph proof: all zero, or at least one full. -/
theorem half_arc_intersection_alternatives
    (r q alpha beta gamma za zb zg : Nat)
    (hcoprime : Nat.gcd r q = 1)
    (ha : r * alpha = q * za) (hb : r * beta = q * zb)
    (hg : r * gamma = q * zg)
    (hba : alpha ≤ q) (hbb : beta ≤ q) (hbg : gamma ≤ q) :
    (alpha = 0 ∧ beta = 0 ∧ gamma = 0) ∨
      alpha = q ∨ beta = q ∨ gamma = q := by
  rcases incidence_zero_or_full r q alpha za hcoprime ha hba with ha0 | haf
  · rcases incidence_zero_or_full r q beta zb hcoprime hb hbb with hb0 | hbf
    · rcases incidence_zero_or_full r q gamma zg hcoprime hg hbg with hg0 | hgf
      · exact Or.inl ⟨ha0, hb0, hg0⟩
      · exact Or.inr (Or.inr (Or.inr hgf))
    · exact Or.inr (Or.inr (Or.inl hbf))
  · exact Or.inr (Or.inl haf)

/-- Independent external-neighbor slices would force p < kappa.
    The graph proof supplies `2*a ≤ c` and `2*e ≤ c`; this theorem
    supplies the exact final arithmetic contradiction to `c < p`. -/
theorem independent_slices_force_large_boundary (p c a r e : Nat)
    (hsize : 2 * a ≤ c) (hslices : 2 * e ≤ c)
    (hinternal : r < a) (hsum : p = r + e) : p + 1 ≤ c := by
  omega

theorem deficient_boundary_excludes_independent_slices (p c a r e : Nat)
    (hdeficient : c < p) (hsize : 2 * a ≤ c) (hslices : 2 * e ≤ c)
    (hinternal : r < a) (hsum : p = r + e) : False := by
  have h := independent_slices_force_large_boundary p c a r e
    hsize hslices hinternal hsum
  omega

end PrimeAtom40
