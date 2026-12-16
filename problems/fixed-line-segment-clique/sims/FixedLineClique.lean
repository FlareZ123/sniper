import Lean

/- Scalar crossing and state-compression lemmas for the fixed-line segment-clique DP.
   Geometry, finite state counting, and weighted optimization are proved in the manuscript. -/
namespace FixedLineClique

theorem root_sign (d c y : Rat) (hd : 0 < d) :
    (0 ≤ d * (c-y) ↔ y ≤ c) ∧ (d*(c-y) ≤ 0 ↔ c ≤ y) := by
  constructor
  · constructor
    · intro h
      apply (Rat.le_iff_sub_nonneg y c).mpr
      apply Rat.le_of_mul_le_mul_left (c := d) _ hd
      simpa using h
    · intro h
      exact Rat.mul_nonneg (Rat.le_of_lt hd) ((Rat.le_iff_sub_nonneg y c).mp h)
  · constructor
    · intro h
      have hh : c-y ≤ 0 := Rat.le_of_mul_le_mul_left (c := d) (by simpa using h) hd
      exact Rat.sub_right_le_iff_le_add.mp hh |> fun h' => by simpa [Rat.zero_add] using h'
    · intro h
      have hh : c-y ≤ 0 := Rat.sub_right_le_iff_le_add.mpr (by simpa [Rat.zero_add] using h)
      have := Rat.mul_le_mul_of_nonneg_left hh (Rat.le_of_lt hd)
      simpa using this

theorem crossing_intervals (d c l1 u1 l2 u2 : Rat) (hd : 0 < d) :
    (l1 ≤ c ∧ c ≤ u1 ∧ l2 ≤ c ∧ c ≤ u2) ↔
    (0 ≤ d*(c-l1) ∧ d*(c-u1) ≤ 0 ∧ 0 ≤ d*(c-l2) ∧ d*(c-u2) ≤ 0) := by
  rw [(root_sign d c l1 hd).1, (root_sign d c u1 hd).2,
      (root_sign d c l2 hd).1, (root_sign d c u2 hd).2]

theorem affine_nonnegative (a b l t u : Rat) (hlt : l ≤ t) (htu : t ≤ u)
    (hl : 0 ≤ a*l+b) (hu : 0 ≤ a*u+b) : 0 ≤ a*t+b := by
  rcases Rat.le_total (a := 0) (b := a) with ha | ha
  · exact Rat.le_trans hl (Rat.add_le_add_right.mpr (Rat.mul_le_mul_of_nonneg_left hlt ha))
  · have hh : 0 ≤ -a := by simpa using (Rat.neg_le_neg_iff.mpr ha : -a ≥ -0)
    have hp := Rat.mul_le_mul_of_nonneg_left htu hh
    have hp' : a*u ≤ a*t := by
      rw [Rat.neg_mul, Rat.neg_mul] at hp
      exact Rat.neg_le_neg_iff.mp hp
    exact Rat.le_trans hu (Rat.add_le_add_right.mpr hp')

theorem affine_nonpositive (a b l t u : Rat) (hlt : l ≤ t) (htu : t ≤ u)
    (hl : a*l+b ≤ 0) (hu : a*u+b ≤ 0) : a*t+b ≤ 0 := by
  have hh : 0 ≤ (-a)*l+(-b) := by
    rw [Rat.neg_mul, ← Rat.neg_add]
    simpa using (Rat.neg_le_neg_iff.mpr hl : -0 ≤ -(a*l+b))
  have hh' : 0 ≤ (-a)*u+(-b) := by
    rw [Rat.neg_mul, ← Rat.neg_add]
    simpa using (Rat.neg_le_neg_iff.mpr hu : -0 ≤ -(a*u+b))
  have h := affine_nonnegative (-a) (-b) l t u hlt htu hh hh'
  rw [Rat.neg_mul, ← Rat.neg_add] at h
  exact Rat.neg_le_neg_iff.mp (by simpa using h)

theorem extreme_suffices (P : Nat → Prop) (xs : List Nat) (l u : Nat)
    (hl : l ∈ xs) (hu : u ∈ xs)
    (hb : ∀ x ∈ xs, l ≤ x ∧ x ≤ u)
    (hc : ∀ a b t, a ≤ t → t ≤ b → P a → P b → P t) :
    (∀ x ∈ xs, P x) ↔ P l ∧ P u := by
  constructor
  · intro h; exact ⟨h l hl, h u hu⟩
  · intro h x hx; exact hc l u x (hb x hx).1 (hb x hx).2 h.1 h.2

theorem meet_range (l1 u1 l2 u2 x : Nat) :
    (max l1 l2 ≤ x ∧ x ≤ min u1 u2) ↔
    ((l1 ≤ x ∧ x ≤ u1) ∧ (l2 ≤ x ∧ x ≤ u2)) := by omega

theorem collinear_helly (L U : Rat) (xs : List (Rat × Rat))
    (hl : ∃ p ∈ xs, p.1 = L) (hu : ∃ p ∈ xs, p.2 = U)
    (hp : ∀ p ∈ xs, ∀ q ∈ xs, p.1 ≤ q.2) : L ≤ U := by
  obtain ⟨p,hp',he⟩ := hl
  obtain ⟨q,hq',hf⟩ := hu
  rw [← he, ← hf]
  exact hp p hp' q hq'

#print axioms crossing_intervals
#print axioms affine_nonnegative
#print axioms affine_nonpositive
#print axioms extreme_suffices
#print axioms meet_range
#print axioms collinear_helly
end FixedLineClique
