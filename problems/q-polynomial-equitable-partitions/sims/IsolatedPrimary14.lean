import Std

namespace IsolatedPrimary14

-- All equalities are in an arbitrary residue ring, modeled here as equality
-- of representatives in Int. The argument does not depend on primality.
theorem adjacentPrefix (f : Nat → Int) (D : Nat)
    (h : ∀ i, 1 ≤ i → i ≤ D → f i = f (i+1)) :
    ∀ k, 1 ≤ k → k ≤ D+1 → f k = f 1 := by
  intro k
  induction k with
  | zero => omega
  | succ k ih =>
    intro hk hD
    by_cases hz : k = 0
    · subst k
      rfl
    · exact (h k (by omega) (by omega)).symm.trans (ih (by omega) (by omega))

theorem alternatingTrace (f : Nat → Int) (M : Nat)
    (h : ∀ i, 1 ≤ i → i ≤ M → f i = f (i+2)) :
    ∀ k, 1 ≤ k → k ≤ M+1 → f k + f (k+1) = f 1 + f 2 := by
  intro k
  induction k with
  | zero => omega
  | succ k ih =>
    intro hk hM
    by_cases hz : k = 0
    · subst k
      rfl
    · have hstep := h k (by omega) (by omega)
      have hprev := ih (by omega) (by omega)
      change f (k+1) + f (k+2) = f 1 + f 2
      omega

theorem bridgeCollapse (f : Nat → Int) (D M L : Nat)
    (hD : 1 ≤ D) (_hDM : D ≤ M) (hML : M ≤ L)
    (delay : ∀ i, 1 ≤ i → i ≤ D → f i = f (i+1))
    (bridge : f D = f (D+2))
    (immediate : ∀ i, D < i → i ≤ M → f i = f (i+2))
    (tail : ∀ i, M < i → i ≤ L → f i = f (i+1)) :
    ∀ k, 1 ≤ k → k ≤ max (M+2) (L+1) → f k = f 1 := by
  have hbase := adjacentPrefix f D delay
  intro k
  induction k using Nat.strongRecOn with
  | ind k ih =>
    intro hk htop
    by_cases hkD : k ≤ D+1
    · exact hbase k hk hkD
    by_cases hkD2 : k = D+2
    · rw [hkD2, ← bridge]
      exact hbase D hD (by omega)
    by_cases hkM : k ≤ M+2
    · have hprev : 1 ≤ k-2 := by omega
      have hnext := immediate (k-2) (by omega) (by omega)
      have heq : k-2+2 = k := by omega
      rw [heq] at hnext
      exact hnext.symm.trans (ih (k-2) (by omega) hprev (by omega))
    · have ht := tail (k-1) (by omega) (by omega)
      have heq : k-1+1 = k := by omega
      rw [heq] at ht
      exact ht.symm.trans (ih (k-1) (by omega) (by omega) (by omega))

theorem digitZero (p : Nat) (d : Int) (hp : 3 ≤ p)
    (hd0 : -2 ≤ d) (hd1 : d ≤ 2) (hdiv : (p : Int) ∣ d) : d = 0 := by
  by_cases hn : d = 0
  · exact hn
  · exfalso
    have hdpos : 0 < d.natAbs := Int.natAbs_pos.mpr hn
    have hdiv' := Int.natAbs_dvd_natAbs.mpr hdiv
    have hle := Nat.le_of_dvd hdpos hdiv'
    simp at hle
    omega

theorem diagonalDigitZero (p : Nat) (d : Int) (_hp : 1 ≤ p)
    (hd0 : -((p : Int)-1) ≤ d) (hd1 : d ≤ (p : Int)-1)
    (hdiv : (p : Int) ∣ d) : d = 0 := by
  by_cases hn : d = 0
  · exact hn
  · exfalso
    have hdpos : 0 < d.natAbs := Int.natAbs_pos.mpr hn
    have hdiv' := Int.natAbs_dvd_natAbs.mpr hdiv
    have hle := Nat.le_of_dvd hdpos hdiv'
    simp at hle
    omega

#print axioms adjacentPrefix
#print axioms alternatingTrace
#print axioms bridgeCollapse
#print axioms digitZero
#print axioms diagonalDigitZero
end IsolatedPrimary14
