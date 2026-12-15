import Std
namespace DeficientShellLift120

-- A common nonzero residue avoiding two excluded nonzero residues.
theorem bridge_five (p h h' : Nat) (hp : 5 ≤ p) :
    ∃ x : Nat, 0 < x ∧ x < p ∧ x ≠ h ∧ x ≠ h' := by
  by_cases a : h = 1 ∨ h' = 1
  · by_cases b : h = 2 ∨ h' = 2
    · exact ⟨3, by omega, by omega, by omega, by omega⟩
    · exact ⟨2, by omega, by omega, by omega, by omega⟩
  · exact ⟨1, by omega, by omega, by omega, by omega⟩

theorem bridge_three (h : Nat) :
    ∃ x : Nat, 0 < x ∧ x < 3 ∧ x ≠ h := by
  by_cases a : h = 1
  · exact ⟨2, by omega, by omega, by omega⟩
  · exact ⟨1, by omega, by omega, by omega⟩

-- Unique maximal order survives in an odd-primary sum/difference.
-- This isolates the required use of that elementary rank fact.
theorem equal_high_ranks (a c t b : Nat)
    (low : t < b) (high : b ≤ a ∨ b ≤ c)
    (left : c < a → t = a) (right : a < c → t = c) : a = c := by
  omega

theorem lower_witness_rank (a c t b : Nat)
    (outside : a < b ∧ c < b) (target : t ≤ max a c) :
    (t ≤ a ∧ a < b) ∨ (t ≤ c ∧ c < b) := by
  omega

-- Difference of two equations through a common phase anchor.
-- Integer representatives; the same coefficient identity is valid in
-- every abelian phase group.
theorem comparison (x y u h h' : Int)
    (hx : x - u = h) (hy : y - u = h') :
    x - y = h - h' := by omega

theorem comparison_conjugates (b b' nb nb' : Int)
    (h : nb = -b) (h' : nb' = -b') :
    nb' - nb = b - b' := by omega

theorem telescope (a b c u v : Int)
    (h : a - b = u) (h' : b - c = v) :
    a - c = u + v := by omega

theorem cancel_mod_right (d a c b : Int)
    (h : (a + b) % d = (c + b) % d) : a % d = c % d := by
  apply Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr
  have hh := Int.emod_eq_emod_iff_emod_sub_eq_zero.mp h
  have he : a + b - (c + b) = a - c := by omega
  rw [he] at hh
  exact hh

-- The boundary Ramanujan change from a trivial to a primitive
-- character is p^(r+1), not just p^r.
theorem ramanujan_boundary (p : Int) (r : Nat) :
    (p - 1) * p ^ r - (-(p ^ r)) = p ^ (r+1) := by
  simp [Int.sub_mul, Int.pow_succ]
  rw [Int.mul_comm (p ^ r) p]

theorem high_power_divides (p : Nat) (r s : Nat) (h : r ≤ s) :
    p ^ r ∣ p ^ s := Nat.pow_dvd_pow p h

inductive Shape where
  | s2 | m2 | s3 | m3
deriving DecidableEq, Repr

def tr (eta xi la4 : Int) : Shape → Int
  | .s2 => eta + eta
  | .m2 => eta + xi
  | .s3 => xi + xi
  | .m3 => la4 + xi

-- Reduction of a trace equality to residues.
theorem add_mod_replace_right (d a b c : Int) (h : b % d = c % d) :
    (a + b) % d = (a + c) % d := by
  rw [Int.add_emod a b d, Int.add_emod a c d, h]

theorem add_mod_replace_left (d a b c : Int) (h : a % d = b % d) :
    (a + c) % d = (b + c) % d := by
  rw [Int.add_emod a c d, Int.add_emod b c d, h]

theorem separated_grade (d th eta xi la4 : Int) (s : Shape)
    (merge : xi % d = eta % d)
    (sep : th % d ≠ eta % d)
    (htr : (th + eta) % d = tr eta xi la4 s % d) :
    s = .m3 ∧ th % d = la4 % d := by
  cases s with
  | s2 =>
    simp [tr] at htr
    exact False.elim (sep (cancel_mod_right d th eta eta htr))
  | m2 =>
    simp [tr] at htr
    rw [add_mod_replace_right d eta xi eta merge] at htr
    exact False.elim (sep (cancel_mod_right d th eta eta htr))
  | s3 =>
    simp [tr] at htr
    rw [add_mod_replace_left d xi eta xi merge,
        add_mod_replace_right d eta xi eta merge] at htr
    exact False.elim (sep (cancel_mod_right d th eta eta htr))
  | m3 =>
    simp [tr] at htr
    rw [add_mod_replace_right d la4 xi eta merge] at htr
    exact ⟨rfl, cancel_mod_right d th la4 eta htr⟩

theorem lower_fibre_exclusion (d th eta xi : Int) (s : Shape)
    (merge : xi % d = eta % d)
    (sep : th % d ≠ eta % d)
    (htr : (th + eta) % d = tr eta xi eta s % d) : False := by
  exact sep (separated_grade d th eta xi eta s merge sep htr).2

-- Integer-scaled spectral energy identity and exact Cauchy certificate.
theorem energy_expansion (x s t : Int) :
    2*(2*t-x-s)^2 + 3*(x+s)^2 + (s-x)^2 =
    6*x^2 + 8*x*(s-t) + 4*s^2 + 2*(2*t-s)^2 := by grind

theorem cauchy_st (s t : Int) :
    2*(s-t)^2 ≤ 3*(s^2+2*t^2) := by
  have h : 0 ≤ (s+2*t)^2 := Int.pow_nonneg_of_even (by decide)
  grind

theorem prime_threshold (p : Int) (hp : 29 ≤ p) :
    24*(p-1) < (p-3)^2 := by
  have h₁ : 0 ≤ (p-29)^2 := Int.pow_nonneg_of_even (by decide)
  have h₂ : 0 ≤ 28*(p-29) := Int.mul_nonneg (by omega) (by omega)
  have e : (p-3)^2 - 24*(p-1) = (p-29)^2 + 28*(p-29)+4 := by grind
  omega

theorem low_only_coefficient (p Q : Nat) (hp : 3 ≤ p) (hQ : 3 ≤ Q) :
    Q < (Q-1)*(p-1) := by
  have h : (Q-1)*2 ≤ (Q-1)*(p-1) := Nat.mul_le_mul_left _ (by omega)
  omega

theorem low_only_cauchy_identity (s z Q : Int) :
    Q*(s^2+(Q-1)*z^2)-(Q-1)*(s-z)^2 = (s+(Q-1)*z)^2 := by grind

#print axioms bridge_five
#print axioms bridge_three
#print axioms equal_high_ranks
#print axioms lower_witness_rank
#print axioms comparison
#print axioms comparison_conjugates
#print axioms telescope
#print axioms cancel_mod_right
#print axioms ramanujan_boundary
#print axioms high_power_divides
#print axioms separated_grade
#print axioms lower_fibre_exclusion
#print axioms energy_expansion
#print axioms cauchy_st
#print axioms prime_threshold
#print axioms low_only_coefficient
#print axioms low_only_cauchy_identity
end DeficientShellLift120
