import Lean

/- The algebraic core of the nonport-witness and suffix-state proof.
   No axioms beyond those printed below. Graph metric assertions are informal. -/

namespace GridBudget35

theorem witness_bounds (d k j : Nat) (hd : 1 ≤ d) (hj : 1 ≤ j) (hjk : j ≤ k) :
    2*d ≤ j*(2*d+1)-1 ∧
      d+1 ≤ d+k*(2*d+1)-(j*(2*d+1)-1) := by
  have h₁ : 1*(2*d+1) ≤ j*(2*d+1) := Nat.mul_le_mul_right _ hj
  have h₂ : j*(2*d+1) ≤ k*(2*d+1) := Nat.mul_le_mul_right _ hjk
  omega

theorem witness_separation (d i j : Nat) (hi : 1 ≤ i) (hij : i < j) :
    2*d+1 ≤ (j*(2*d+1)-1)-(i*(2*d+1)-1) := by
  have h : (i+1)*(2*d+1) ≤ j*(2*d+1) :=
    Nat.mul_le_mul_right _ (by omega)
  rw [Nat.add_mul, Nat.one_mul] at h
  have h₁ : 1*(2*d+1) ≤ i*(2*d+1) := Nat.mul_le_mul_right _ hi
  omega

-- A proper external cycle interval includes its port (one of two excluded
-- residues) and has length at most L-2, so cannot contain all L-2 markers.
theorem external_interval_too_short (d t u : Nat) (hd : 1 ≤ d)
    (ht : 1 ≤ t) (htu : t ≤ d)
    (hu : 2*d-1+1 ≤ u) (hcap : u ≤ 2*(d-t)+1) : False := by omega

-- Consecutive missing-port arc arithmetic, independently checking the
-- ceiling identity from the reviewed proof, in integer form.
theorem arc_bounds (L q delta h : Int) (hL : 3 ≤ L)
    (hδ : -1 ≤ delta ∧ delta ≤ 1) (hh : h = q*L+delta) :
    (q*L-L < h-1) ∧ (h-1 ≤ q*L) := by omega

-- If the centers have the stated local interval constraints, the shift
-- sequence is monotone and is either all zero or a single suffix of ones.
theorem shift_monotone (L r j c c' δ δ' : Int)
    (h : c = j*L-r-δ) (h' : c' = (j+1)*L-r-δ')
    (hgap : c'-c ≤ L) : δ ≤ δ' := by
  rw [Int.add_mul, Int.one_mul] at h'
  omega

theorem shift_bound (r kL c δ : Int) (_hr : 0 ≤ r)
    (hδ : 0 ≤ δ) (h : c = kL-r-δ) (hend : kL-1 ≤ c) :
    r ≤ 1 ∧ δ ≤ 1-r := by omega

theorem binary_suffix {k : Nat} (s : Nat → Nat) (hmono : ∀ i j, i ≤ j → j < k → s i ≤ s j)
    (hbin : ∀ i, i < k → s i ≤ 1) :
    (∀ i, i < k → s i = 0) ∨ ∃ a, a < k ∧
      (∀ i, i < a → s i = 0) ∧ (∀ i, a ≤ i → i < k → s i = 1) := by
  induction k with
  | zero =>
    left
    intro i hi
    omega
  | succ k ih =>
    have hp := ih (fun i j hij hj => hmono i j hij (by omega))
      (fun i hi => hbin i (by omega))
    rcases hp with hz | ⟨a, ha, hpre, hpost⟩
    · by_cases hk : s k = 0
      · left
        intro i hi
        by_cases he : i = k
        · simpa [he] using hk
        · exact hz i (by omega)
      · right
        refine ⟨k, by omega, hz, ?_⟩
        intro i hki hi
        have he : i = k := by omega
        subst i
        have hbound := hbin k hi
        omega
    · right
      refine ⟨a, by omega, hpre, ?_⟩
      intro i hai hi
      have ha1 := hpost a (by omega) ha
      have hge := hmono a i hai hi
      have hbound := hbin i hi
      omega

#print axioms witness_bounds
#print axioms witness_separation
#print axioms external_interval_too_short
#print axioms arc_bounds
#print axioms shift_monotone
#print axioms shift_bound
#print axioms binary_suffix
end GridBudget35
