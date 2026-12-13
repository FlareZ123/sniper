import Lean
import Std

namespace SparseSaddle28

-- A threshold atom at score exactly one is covered, not penalized.
def penalty (s : Rat) : Rat := if s < 1 then 1 else 0

theorem penalty_eq_zero_iff (s : Rat) : penalty s = 0 ↔ 1 ≤ s := by
  unfold penalty
  split <;> grind

theorem penalty_preserved (s t : Rat) (h : 1 ≤ s → 1 ≤ t) :
    penalty t ≤ penalty s := by
  unfold penalty
  split <;> split <;> grind

-- A weighted finite Poisson count-pattern table, before and after a size move.
structure Pattern where
  oldScore : Rat
  newScore : Rat
  weight : Rat

def oldFailure (xs : List Pattern) : Rat :=
  (xs.map (fun x => x.weight * penalty x.oldScore)).sum

def newFailure (xs : List Pattern) : Rat :=
  (xs.map (fun x => x.weight * penalty x.newScore)).sum

theorem weighted_penalty_preserved (xs : List Pattern)
    (h : ∀ x ∈ xs, 0 ≤ x.weight ∧ (1 ≤ x.oldScore → 1 ≤ x.newScore)) :
    newFailure xs ≤ oldFailure xs := by
  induction xs with
  | nil => simp [oldFailure, newFailure]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, 0 ≤ y.weight ∧ (1 ≤ y.oldScore → 1 ≤ y.newScore) :=
      fun y hy => h y (by simp [hy])
    have hh := ih ht
    have hp := Rat.mul_le_mul_of_nonneg_left (penalty_preserved x.oldScore x.newScore hx.2) hx.1
    simp only [oldFailure, newFailure, List.map_cons, List.sum_cons] at hh ⊢
    grind

-- Counts are represented by a list with one occurrence for each jump.
theorem sum_ge_count_times_cutoff (xs : List Rat) (e : Rat)
    (h : ∀ x ∈ xs, e ≤ x) : e * (xs.length : Rat) ≤ xs.sum := by
  induction xs with
  | nil => simp [Rat.mul_zero]
  | cons x xs ih =>
    have hx : e ≤ x := h x (by simp)
    have hh := ih (fun y hy => h y (by simp [hy]))
    simp only [List.length_cons, Rat.natCast_add, Rat.natCast_ofNat,
      Rat.mul_add, Rat.mul_one, List.sum_cons]
    grind

theorem large_count_covers (xs : List Rat) (e lambda p : Rat)
    (h : ∀ x ∈ xs, e ≤ x) (hcount : 1 ≤ e * (xs.length : Rat))
    (hl : 0 ≤ lambda) (hp : 0 ≤ p) :
    1 ≤ lambda * p + xs.sum := by
  have hs := sum_ge_count_times_cutoff xs e h
  have hlp := Rat.mul_nonneg hl hp
  grind

-- The contact inequality for two pure-drift responses forces concentration
-- of the dual mass on the lower cutoff.  The following is its finite-measure
-- version (no probability or analytic compactness axioms are introduced).
def mass (xs : List (Rat × Rat)) : Rat := (xs.map Prod.snd).sum

def moment (xs : List (Rat × Rat)) : Rat :=
  (xs.map (fun x => x.1 * x.2)).sum

theorem time_moment_ge (xs : List (Rat × Rat)) (p : Rat)
    (h : ∀ x ∈ xs, p ≤ x.1 ∧ 0 ≤ x.2) : p * mass xs ≤ moment xs := by
  induction xs with
  | nil => simp [mass, moment, Rat.mul_zero]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, p ≤ y.1 ∧ 0 ≤ y.2 := fun y hy => h y (by simp [hy])
    have hh := ih ht
    have hm := Rat.mul_le_mul_of_nonneg_right hx.1 hx.2
    simp only [mass, moment, List.map_cons, List.sum_cons, Rat.mul_add] at hh ⊢
    grind

theorem contact_forces_concentration (xs : List (Rat × Rat)) (p : Rat)
    (h : ∀ x ∈ xs, p ≤ x.1 ∧ 0 ≤ x.2)
    (hc : moment xs ≤ p * mass xs) :
    ∀ x ∈ xs, 0 < x.2 → x.1 = p := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, p ≤ y.1 ∧ 0 ≤ y.2 := fun y hy => h y (by simp [hy])
    have hh := time_moment_ge xs p ht
    have hm := Rat.mul_le_mul_of_nonneg_right hx.1 hx.2
    have hc' : x.1 * x.2 + moment xs ≤ p * x.2 + p * mass xs := by
      simpa only [moment, mass, List.map_cons, List.sum_cons, Rat.mul_add] using hc
    have ht' : moment xs ≤ p * mass xs := by grind
    have heq : x.1 * x.2 = p * x.2 := by grind
    intro y hy hw
    simp only [List.mem_cons] at hy
    rcases hy with he | he
    · subst y
      by_cases hn : x.1 = p
      · exact hn
      · have hl : p < x.1 := by grind
        have hlt := Rat.mul_lt_mul_of_pos_right hl hw
        grind
    · exact ih ht ht' y he hw

theorem pure_drift_cost_identity (p lambda1 lambda2 W beta : Rat)
    (hp : lambda1 * p = 1) (hW : W = lambda1 - lambda2)
    (hb : beta = 1 - lambda2 * p) : p * W = beta := by
  rw [hW, Rat.sub_eq_add_neg, Rat.mul_add, Rat.mul_neg, Rat.mul_comm p lambda1, Rat.mul_comm p lambda2, hp, hb, Rat.sub_eq_add_neg]

theorem mass_zero (xs : List (Rat × Rat)) (h : ∀ x ∈ xs, x.2 = 0) : mass xs = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, y.2 = 0 := fun y hy => h y (by simp [hy])
    have hh := ih ht
    simp only [mass, List.map_cons, List.sum_cons, hx] at hh ⊢
    grind

theorem two_pure_drifts_impossible_on_uncharged_cutoff
    (xs : List (Rat × Rat)) (p lambda1 lambda2 beta : Rat)
    (hp : lambda1 * p = 1) (hW : mass xs = lambda1 - lambda2)
    (hb : beta = 1 - lambda2 * p) (hpos : 0 < mass xs)
    (h : ∀ x ∈ xs, p ≤ x.1 ∧ 0 ≤ x.2)
    (hnoatom : ∀ x ∈ xs, x.1 = p → x.2 = 0)
    (hcontact : moment xs ≤ beta) : False := by
  have he := pure_drift_cost_identity p lambda1 lambda2 (mass xs) beta hp hW hb
  have hc : moment xs ≤ p * mass xs := by rw [he]; exact hcontact
  have hn := contact_forces_concentration xs p h hc
  have hz : ∀ x ∈ xs, x.2 = 0 := by
    intro x hx
    have hh := (h x hx).2
    by_cases hne : x.2 = 0
    · exact hne
    · have hgt : 0 < x.2 := by grind
      exact hnoatom x hx (hn x hx hgt)
  have hzsum := mass_zero xs hz
  grind

#print axioms penalty_eq_zero_iff
#print axioms penalty_preserved
#print axioms weighted_penalty_preserved
#print axioms sum_ge_count_times_cutoff
#print axioms large_count_covers
#print axioms time_moment_ge
#print axioms contact_forces_concentration
#print axioms pure_drift_cost_identity
#print axioms two_pure_drifts_impossible_on_uncharged_cutoff

end SparseSaddle28
