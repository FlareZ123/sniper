import Std
namespace BeattyGrid15

/-- If every residue in an interval appears twice, the list has at least twice
    the length of that interval. Multiplicities, not distinct residues. -/
theorem double_count (p : Nat) (xs : List Nat)
    (h : ∀ k < p, 2 ≤ xs.count k) : 2*p ≤ xs.length := by
  induction p generalizing xs with
  | zero => omega
  | succ p ih =>
    let ys := xs.filter (fun k => !(decide (k = p)))
    have hy : ∀ k < p, 2 ≤ ys.count k := by
      intro k hk
      have hn : !(decide (k = p)) := by simp; omega
      have he : ys.count k = xs.count k := List.count_filter hn
      rw [he]
      exact h k (by omega)
    have hlen := ih ys hy
    have hp : 2 ≤ xs.count p := h p (by omega)
    have hs := List.length_eq_countP_add_countP (fun k : Nat => k == p) (l := xs)
    simp only [← List.count_eq_countP] at hs
    have hh : xs.length = xs.count p + ys.length := by
      rw [List.countP_eq_length_filter] at hs
      simpa [ys] using hs
    omega

/-- A row of size strictly below twice the modulus has a coefficient at
    which at most one affected coordinate vanishes. -/
theorem at_most_one (p : Nat) (bad : List Nat)
    (h : bad.length < 2*p) : ∃ k < p, bad.count k ≤ 1 := by
  classical
  apply Classical.byContradiction
  intro hn
  have ha : ∀ k < p, 2 ≤ bad.count k := by
    intro k hk
    apply Classical.byContradiction
    intro ht
    exact hn ⟨k, hk, by omega⟩
  have := double_count p bad ha
  omega

/-- At a residue-count local minimum, no row can touch two zero coordinates. -/
theorem local_minimum_one (p : Nat) (bad : List Nat)
    (hsize : bad.length < 2*p)
    (hmin : ∀ k < p, bad.count 0 ≤ bad.count k) : bad.count 0 ≤ 1 := by
  obtain ⟨k, hk, hc⟩ := at_most_one p bad hsize
  exact Nat.le_trans (hmin k hk) hc

/-- The excluded residue for an affine expression with coefficient ±1. -/
def forbidden (p : Nat) (a b : Int) : Nat :=
  ((if a = 1 then -b else b) % (p : Int)).toNat

theorem forbidden_iff (p k : Nat) (a b : Int) (hp : 0 < p) (hk : k < p)
    (ha : a = 1 ∨ a = -1) :
    (b + (k : Int)*a) % (p : Int) = 0 ↔ k = forbidden p a b := by
  have hn : (p : Int) ≠ 0 := by omega
  have hki : (k : Int) % (p : Int) = (k : Int) := Int.emod_eq_of_lt (by omega) (by omega)
  rcases ha with h | h <;> subst a
  · have hh : (b + (k : Int)*1) % (p : Int) = 0 ↔
        ((k : Int) - (-b)) % (p : Int) = 0 := by simp [Int.add_comm]
    rw [hh, ← Int.emod_eq_emod_iff_emod_sub_eq_zero, hki]
    simp only [forbidden, ite_true]
    have he := Int.emod_nonneg (-b) hn
    omega
  · have hh : (b + (k : Int)*(-1)) % (p : Int) = 0 ↔
        (b - (k : Int)) % (p : Int) = 0 := by simp [Int.sub_eq_add_neg]
    rw [hh, ← Int.emod_eq_emod_iff_emod_sub_eq_zero, hki]
    simp only [forbidden, Int.reduceNeg, Int.reduceEq, ite_false]
    have he := Int.emod_nonneg b hn
    omega

-- A small positive correction stays in the one-sided missed interval.
theorem one_sided_margin (q d p x u : Rat)
    (hq : 0 < q)
    (hg : q+d < p) (hx : p ≤ x ∧ x ≤ 1-p)
    (hu : -d ≤ u ∧ u ≤ d) : 0 < x+u ∧ x+u < 1-q := by grind

#print axioms double_count
#print axioms at_most_one
#print axioms local_minimum_one
#print axioms forbidden_iff
#print axioms one_sided_margin
end BeattyGrid15
