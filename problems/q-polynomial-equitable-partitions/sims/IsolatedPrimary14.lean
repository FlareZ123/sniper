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

-- A pure/scalar sheet minimum D+1 gives the alternative adjacent bridge.
theorem bridgeCollapseAlternative (f : Nat → Int) (D M L : Nat)
    (hD : 1 ≤ D) (hDM : D ≤ M) (hML : M ≤ L)
    (delay : ∀ i, 1 ≤ i → i ≤ D → f i = f (i+1))
    (bridge : f D = f (D+2) ∨ f (D+1) = f (D+2))
    (immediate : ∀ i, D < i → i ≤ M → f i = f (i+2))
    (tail : ∀ i, M < i → i ≤ L → f i = f (i+1)) :
    ∀ k, 1 ≤ k → k ≤ max (M+2) (L+1) → f k = f 1 := by
  apply bridgeCollapse f D M L hD hDM hML delay ?_ immediate tail
  rcases bridge with h | h
  · exact h
  · exact (delay D hD (by omega)).trans h

-- The endpoint is reached by D+1 factors. At a D+1 endpoint,
-- deletion of its final delayed factor forces both prefix minima to D.
theorem shiftedPrefixMinima (D m0 m1 t0 t1 : Nat)
    (endpoint0 : m0 = D+1) (endpoint1 : m1 = D+1)
    (prefix0 : t0 ≤ D) (prefix1 : t1 ≤ D)
    (extend0 : m0 ≤ t0+1) (extend1 : m1 ≤ t1+1) :
    t0 = D ∧ t1 = D := by omega

-- Abstract top-delay case split. The geometric premises are supplied by
-- the word product argument, not assumed as a formal graph model.
theorem unitShiftBridge (D m : Nat) (Immediate Scalar : Nat → Prop)
    (lower : D ≤ m) (upper : m ≤ D+1)
    (atD : m = D → Immediate D)
    (atNext : m = D+1 → Immediate D ∨ Scalar (D+1)) :
    Immediate D ∨ Scalar (D+1) := by
  by_cases hm : m = D
  · exact Or.inl (atD hm)
  · exact atNext (by omega)

#print axioms adjacentPrefix
#print axioms alternatingTrace
#print axioms bridgeCollapse
#print axioms digitZero
#print axioms diagonalDigitZero
#print axioms bridgeCollapseAlternative
#print axioms shiftedPrefixMinima
#print axioms unitShiftBridge
end IsolatedPrimary14
