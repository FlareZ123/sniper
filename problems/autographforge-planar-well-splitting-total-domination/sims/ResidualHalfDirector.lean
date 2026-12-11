import Std

namespace ResidualHalf

/-- Opposite heavy sides across bags differing by one vertex are impossible. -/
theorem no_double_heavy (m l r : Nat) (hs : l + r = m)
    (hr : (m + 1) / 2 < r) (hl : m / 2 < l) : False := by
  omega

/-- In a bounded-depth rooted tree, an orientation with no opposite arcs has a sink. -/
theorem sink_of_parent {V : Type} (root : V) (parent : V → V)
    (depth : V → Nat) (H : Nat) (arc : V → V → Prop)
    (bound : ∀ v, depth v ≤ H)
    (parentdepth : ∀ v, v ≠ root → depth (parent v) + 1 = depth v)
    (shape : ∀ {u v}, arc u v →
      (u ≠ root ∧ parent u = v) ∨ (v ≠ root ∧ parent v = u))
    (asym : ∀ {u v}, arc u v → ¬ arc v u) : ∃ v, ∀ w, ¬arc v w := by
  classical
  apply Classical.byContradiction
  intro h
  have out : ∀ v, ∃ w, arc v w := by
    intro v
    apply Classical.byContradiction
    intro hn
    exact h ⟨v, fun w hw => hn ⟨w, hw⟩⟩
  have desc : ∀ (k : Nat) (v : V), H - depth v = k →
      (v = root ∨ arc (parent v) v) → False := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro v hk good
      obtain ⟨w, ha⟩ := out v
      rcases shape ha with ⟨hn, heq⟩ | ⟨hn, heq⟩
      · rcases good with hroot | hin
        · exact hn hroot
        · rw [heq] at hin
          exact asym ha hin
      · have hd := parentdepth w hn
        rw [heq] at hd
        have smaller : H - depth w < k := by
          have := bound w
          omega
        apply ih (H - depth w) smaller w rfl
        right
        rw [heq]
        exact ha
  exact desc (H - depth root) root rfl (Or.inl rfl)

/-- Counting appearances in the three incident middle sets. -/
theorem ternary_bag (q x y z b : Nat) (h : 2*q ≤ x+y+z)
    (hx : x ≤ b) (hy : y ≤ b) (hz : z ≤ b) : q ≤ 3*b/2 := by
  omega

/-- Integer rounding of the planar branchwidth bound. -/
theorem cutoff (d b : Nat) (hd : 82 ≤ d)
    (hb : 2*(b*b) ≤ 81*d) : 3*b/2 ≤ d+3 := by
  apply Classical.byContradiction
  intro h
  have hl : 2*d+8 ≤ 3*b := by omega
  have hb58 : 58 ≤ b := by omega
  by_cases h61 : 61 ≤ b
  · have hp : 61*b ≤ b*b := Nat.mul_le_mul_right b h61
    omega
  · have hcases : b=58 ∨ b=59 ∨ b=60 := by omega
    rcases hcases with h | h | h <;> subst b <;> omega

#print axioms no_double_heavy
#print axioms sink_of_parent
#print axioms ternary_bag
#print axioms cutoff
end ResidualHalf
