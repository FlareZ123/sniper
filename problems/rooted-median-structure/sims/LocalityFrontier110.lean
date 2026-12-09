import Std

/-! Agent 110: the exact arithmetic reduction of the upper-grid bound at
distance eight. The graph-theoretic hypotheses are stated explicitly. -/
namespace LocalityFrontier110

-- All natural-number parameters of a non-tight potential competitor of order <=44.
theorem distanceEightCases (p q e l n : Nat)
    (hp : 1 ≤ p) (hpq : p ≤ q) (ht : p+q=8)
    (he : 1 ≤ e) (hl : 1 ≤ l)
    (grid : 32+3*e+l-3+(p-1)*(q-1) ≤ n)
    (bonus : p+1 < q → 32+3*e+l-3+p*(q-1) ≤ n)
    (shallow : p=1 → e=1 → 40+l ≤ n)
    (hn : n ≤ 44) :
    (p=1 ∧ e=1 ∧ l≤4) ∨ (p=1 ∧ e=2 ∧ l≤3) ∨
    (p=2 ∧ e=1 ∧ l≤2) ∨ (p=4 ∧ e=1 ∧ l≤3) := by
  have hcases : p=1 ∨ p=2 ∨ p=3 ∨ p=4 := by omega
  rcases hcases with h|h|h|h
  · subst p
    have hq : q=7 := by omega
    subst q
    have hb := bonus (by omega)
    simp at hb
    have hecases : e=1 ∨ e=2 := by omega
    rcases hecases with h|h
    · subst e
      exact Or.inl ⟨rfl,rfl,by have := shallow rfl rfl; omega⟩
    · subst e
      exact Or.inr (Or.inl ⟨rfl,rfl,by omega⟩)
  · subst p
    have hq : q=6 := by omega
    subst q
    have hb := bonus (by omega)
    simp at hb
    exact Or.inr (Or.inr (Or.inl ⟨rfl,by omega,by omega⟩))
  · subst p
    have hq : q=5 := by omega
    subst q
    have hb := bonus (by omega)
    simp at hb
    omega
  · subst p
    have hq : q=4 := by omega
    subst q
    simp at grid
    exact Or.inr (Or.inr (Or.inr ⟨rfl,by omega,by omega⟩))

-- If balanced at order <=44, neither axis can receive its distance-increasing bonus.
theorem distanceEightNoAxisBonus (e l n : Nat)
    (he : 1≤e) (hl : 1≤l) (hn : n≤44)
    (hbonus : 32+3*e+l-3+4*(4-1) ≤ n) : False := by omega

-- Exact-order 45 case frontier (used in rigidity searches, not a proof of exclusion).
theorem distanceEightEqualityCases (p q e l n : Nat)
    (hp : 1≤p) (hpq : p≤q) (ht : p+q=8)
    (he : 1≤e) (hl : 1≤l)
    (grid : 32+3*e+l-3+(p-1)*(q-1) ≤ n)
    (bonus : p+1 < q → 32+3*e+l-3+p*(q-1) ≤ n)
    (shallow : p=1 → e=1 → 40+l≤n)
    (hn : n≤45) :
    (p=1 ∧ e=1 ∧ l≤5) ∨ (p=1 ∧ e=2 ∧ l≤4) ∨
    (p=1 ∧ e=3 ∧ l=1) ∨ (p=2 ∧ e=1 ∧ l≤3) ∨
    (p=3 ∧ e=1 ∧ l=1) ∨ (p=4 ∧ e=1 ∧ l≤4) ∨
    (p=4 ∧ e=2 ∧ l=1) := by
  have hcases : p=1 ∨ p=2 ∨ p=3 ∨ p=4 := by omega
  rcases hcases with h|h|h|h
  · subst p
    have hq : q=7 := by omega
    subst q
    have hb := bonus (by omega)
    simp at hb
    have hecases : e=1 ∨ e=2 ∨ e=3 := by omega
    rcases hecases with h|h|h
    · subst e
      exact Or.inl ⟨rfl,rfl,by have := shallow rfl rfl; omega⟩
    · subst e
      exact Or.inr (Or.inl ⟨rfl,rfl,by omega⟩)
    · subst e
      exact Or.inr (Or.inr (Or.inl ⟨rfl,rfl,by omega⟩))
  · subst p
    have hq : q=6 := by omega
    subst q
    have hb := bonus (by omega)
    simp at hb
    exact Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl,by omega,by omega⟩)))
  · subst p
    have hq : q=5 := by omega
    subst q
    have hb := bonus (by omega)
    simp at hb
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl,by omega,by omega⟩))))
  · subst p
    have hq : q=4 := by omega
    subst q
    simp at grid
    have hecases : e=1 ∨ e=2 := by omega
    rcases hecases with h|h
    · subst e
      exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl,rfl,by omega⟩)))))
    · subst e
      exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨rfl,rfl,by omega⟩)))))

-- A cover of k disjoint adjacent rank pairs uses at least k extra vertices.
def sumN (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => sumN f n + f n

theorem rankCover (f : Nat → Nat) (k : Nat)
    (h : ∀ i, i<k → 1≤f (2*i)+f (2*i+1)) :
    k≤sumN f (2*k) := by
  induction k with
  | zero => simp [sumN]
  | succ k ih =>
    have hb := ih (fun i hi => h i (by omega))
    have hc := h k (by omega)
    have he : 2*(k+1) = 2*k+1+1 := by omega
    rw [he]
    simp only [sumN]
    omega

#print axioms distanceEightCases
#print axioms distanceEightNoAxisBonus
#print axioms distanceEightEqualityCases
#print axioms rankCover
end LocalityFrontier110
