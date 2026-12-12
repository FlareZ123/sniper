import Std

/-! Combinatorial support core of the multiplier-sequence classification.
The manuscript proves that nonzero same-residue indices forbid a zero in
any different residue, via a split trinomial and its nonsplit image. -/
namespace MultiplierSupport95

theorem residue_gap {i j p : Nat} (hij : i < j) (h : i % p = j % p) : i + p ≤ j := by
  have hz : (j-i) % p = 0 := Nat.sub_mod_eq_zero_of_mod_eq h.symm
  apply Classical.byContradiction
  intro hn
  have hl : j-i < p := by omega
  rw [Nat.mod_eq_of_lt hl] at hz
  omega

theorem three_residue_indices {i j k p n : Nat}
    (hi : i ≤ n) (hj : j ≤ n) (hk : k ≤ n)
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k)
    (h1 : i % p = j % p) (h2 : i % p = k % p) : 2*p ≤ n := by
  have h3 : j % p = k % p := h1.symm.trans h2
  by_cases a : i < j
  · by_cases b : j < k
    · have h4 := residue_gap a h1
      have h5 := residue_gap b h3
      omega
    · by_cases c : i < k
      · have h4 := residue_gap c h2
        have h5 := residue_gap (show k < j by omega) h3.symm
        omega
      · have h4 := residue_gap (show k < i by omega) h2.symm
        have h5 := residue_gap a h1
        omega
  · have a' : j < i := by omega
    by_cases b : i < k
    · have h4 := residue_gap a' h1.symm
      have h5 := residue_gap b h2
      omega
    · by_cases c : j < k
      · have h4 := residue_gap c h3
        have h5 := residue_gap (show k < i by omega) h2.symm
        omega
      · have h4 := residue_gap (show k < j by omega) h3.symm
        have h5 := residue_gap a' h1.symm
        omega

theorem all_nonzero_or_distinct_residues (s : Nat → Bool) (p n : Nat) (hp : 2 ≤ p)
    (obstruction : ∀ i j k, i ≤ n → j ≤ n → k ≤ n → i ≠ j →
       i % p = j % p → s i = true → s j = true → s k = false → k % p = i % p) :
    (∀ i, i ≤ n → s i = true) ∨
    (∀ i j, i ≤ n → j ≤ n → s i = true → s j = true → i % p = j % p → i = j) := by
  by_cases ha : ∀ i, i ≤ n → s i = true
  · exact Or.inl ha
  · right
    obtain ⟨k, hsk0⟩ := Classical.not_forall.mp ha
    have hk : k ≤ n := by
      apply Classical.byContradiction
      intro hn
      exact hsk0 (fun h => False.elim (hn h))
    have hsk : s k ≠ true := fun h => hsk0 (fun _ => h)
    have hsk' : s k = false := by cases h : s k <;> simp_all
    intro i j hi hj hsi hsj hijmod
    apply Classical.byContradiction
    intro hij
    have hik : i ≠ k := by intro h; rw [h] at hsi; simp_all
    have hjk : j ≠ k := by intro h; rw [h] at hsj; simp_all
    have hki := obstruction i j k hi hj hk hij hijmod hsi hsj hsk'
    have hn := three_residue_indices hi hj hk hij hik hjk hijmod hki.symm
    let r : Nat := if i % p = 0 then 1 else 0
    have hr : r < p := by dsimp [r]; split <;> omega
    have hrr : r ≠ i % p := by dsimp [r]; split <;> omega
    have hrn : r ≤ n := by omega
    have hrpn : r+p ≤ n := by omega
    have hrmod : r % p = r := Nat.mod_eq_of_lt hr
    have hrpmod : (r+p) % p = r := by rw [Nat.add_mod]; simp [hrmod]
    have hsr : s r = true := by
      cases h : s r
      · have he := obstruction i j r hi hj hrn hij hijmod hsi hsj h
        rw [hrmod] at he
        exact False.elim (hrr he)
      · rfl
    have hsrp : s (r+p) = true := by
      cases h : s (r+p)
      · have he := obstruction i j (r+p) hi hj hrpn hij hijmod hsi hsj h
        rw [hrpmod] at he
        exact False.elim (hrr he)
      · rfl
    have hcontra := obstruction r (r+p) k hrn hrpn hk (by omega) (by rw [hrmod,hrpmod]) hsr hsrp hsk'
    rw [hrmod, hki] at hcontra
    exact hrr hcontra.symm

#print axioms residue_gap
#print axioms three_residue_indices
#print axioms all_nonzero_or_distinct_residues
end MultiplierSupport95
