import Std
open Lean.Grind Std

namespace CompleteMarcinkiewiczDirector
set_option maxHeartbeats 300000
set_option linter.unusedSectionVars false

-- Tensor weight is additive in the homogeneous lengths of the Lie factors.
theorem weight_bound (xs : List Nat) (m : Nat)
    (h : ∀ x ∈ xs, x ≤ m) : xs.sum ≤ xs.length * m := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha : a ≤ m := h a (by simp)
    have ht : ∀ x ∈ xs, x ≤ m := by
      intro x hx
      exact h x (by simp [hx])
    have hs := ih ht
    simp [List.sum_cons, Nat.succ_mul, Nat.add_comm] at *
    omega

-- Equality can occur only in the pure highest-grade multiset.
theorem weight_equality_pure (xs : List Nat) (m : Nat)
    (h : ∀ x ∈ xs, x ≤ m) (he : xs.sum = xs.length * m) :
    xs = List.replicate xs.length m := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha : a ≤ m := h a (by simp)
    have ht : ∀ x ∈ xs, x ≤ m := by
      intro x hx
      exact h x (by simp [hx])
    have hs := weight_bound xs m ht
    have hh : a + xs.sum = xs.length * m + m := by
      simpa [List.sum_cons, Nat.succ_mul, Nat.add_comm] using he
    have ha' : a = m := by omega
    have hs' : xs.sum = xs.length * m := by omega
    rw [ha', ih ht hs']
    simp [List.replicate_succ]

theorem pure_weight (r m : Nat) :
    (List.replicate r m).sum = r*m := by
  induction r with
  | zero => simp
  | succ r ih => simp [List.replicate_succ, ih, Nat.succ_mul, Nat.add_comm]

-- A highest-grade pure monomial, if nonzero, pins the top tensor weight,
-- regardless of the lower-PBW layers.
theorem top_weight_from_pure (grades : List (List Nat)) (r m D : Nat)
    (hlen : ∀ g ∈ grades, g.length = r)
    (hbound : ∀ g ∈ grades, ∀ j ∈ g, j ≤ m)
    (hpure : List.replicate r m ∈ grades)
    (hupper : ∀ g ∈ grades, g.sum ≤ D)
    (hattain : ∃ g ∈ grades, g.sum = D) :
    D = m*r ∧ ∀ g ∈ grades, g.sum = D → g = List.replicate r m := by
  have hlo := hupper _ hpure
  rw [pure_weight] at hlo
  obtain ⟨g,hg,hgd⟩ := hattain
  have hhi := weight_bound g m (hbound g hg)
  rw [hlen g hg, hgd] at hhi
  have hD : D = r*m := by omega
  constructor
  · rw [hD, Nat.mul_comm]
  · intro l hl hld
    have he : l.sum = l.length*m := by rw [hld,hD,hlen l hl]
    have hh := weight_equality_pure l m (hbound l hl) he
    simpa [hlen l hl] using hh

-- For even PBW degree greater than two, the only phase cases.
theorem even_cases (r : Nat) (hr : 3 ≤ r) (hev : r % 2 = 0) :
    r % 4 = 0 ∨ (r % 4 = 2 ∧ 6 ≤ r) := by omega

section Algebra
variable {R : Type} [CommRing R]

-- Exact coefficient of the selected highest-degree term under the phase shift.
theorem leading_phase_flip (sigma c z : R) (d : Nat) (hz : z^d = -1) :
    sigma * c * z^d = -(sigma*c) := by rw [hz]; grind

-- Uniform phase on a pure multiset factors out as a single power.
theorem uniform_phase (z : R) (r m : Nat) :
    (z^m)^r = z^(m*r) := by
  induction r with
  | zero => simp [Semiring.pow_zero]
  | succ r ih =>
    rw [Semiring.pow_succ, ih, Nat.mul_succ, Semiring.pow_add]

end Algebra

section Order
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R] [DecidableLE R]

-- The Perron inequality at theta = pi/(mr), case r = 0 mod 4.
-- M is max(-q)>0, and the trace upper bound is nonpositive.
theorem negative_symbol_gap (M U : R)
    (hM : 0 < M) (hU : U ≤ 0) (hnecessary : 2*M ≤ U) : False := by grind

-- Case r = 2 mod 4, r>=6: the sine multiplier is in [0,1].
theorem positive_symbol_gap (M a : R)
    (hM : 0 < M) (ha : a ≤ 1) (hnecessary : 2*M ≤ a*M) : False := by
  have hM0 : 0 ≤ M := by grind
  have hh := OrderedRing.mul_le_mul_of_nonneg_right ha hM0
  grind

theorem unit_interval_power (x : R) (r : Nat)
    (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 ≤ x^r ∧ x^r ≤ 1 := by
  induction r with
  | zero => rw [Semiring.pow_zero]; grind
  | succ r ih =>
    rw [Semiring.pow_succ]
    constructor
    · exact OrderedRing.mul_nonneg ih.1 h0
    · have h := OrderedRing.mul_le_mul_of_nonneg_right ih.2 h0
      grind

-- Kernel-check the closing phase dichotomy, conditional on the explicit
-- analytic spectral upper/lower bounds and sin(pi/r)<=1/2.
theorem close_even_top (r : Nat) (M U a : R) (hr : 3 ≤ r)
    (hev : r % 2 = 0) (hM : 0 < M)
    (hneg : r % 4 = 0 → U ≤ 0 ∧ 2*M ≤ U)
    (hpos : r % 4 = 2 → 6 ≤ r → 0 ≤ a ∧ a ≤ 1 ∧ 2*M ≤ a^r*M) :
    False := by
  rcases even_cases r hr hev with h | ⟨h,hh⟩
  · exact negative_symbol_gap M U hM (hneg h).1 (hneg h).2
  · obtain ⟨h0,h1,h2⟩ := hpos h hh
    exact positive_symbol_gap M (a^r) hM (unit_interval_power a r h0 h1).2 h2
end Order

#print axioms weight_bound
#print axioms weight_equality_pure
#print axioms pure_weight
#print axioms top_weight_from_pure
#print axioms even_cases
#print axioms leading_phase_flip
#print axioms uniform_phase
#print axioms negative_symbol_gap
#print axioms positive_symbol_gap
#print axioms unit_interval_power
#print axioms close_even_top
end CompleteMarcinkiewiczDirector
