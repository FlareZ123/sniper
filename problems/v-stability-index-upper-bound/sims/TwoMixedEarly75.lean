import Lean

/-!
For I=(x^4,y^4,xy^3,x^3y), the x-degrees of the four generators are
{0,1,3,4}. sums75 k enumerates the x-degrees of products of k generators.
member75 models monomial membership in I^k, and defect75 models a socle
monomial with defect E = totalDegree - 4*k + 1. The accompanying manuscript
gives the algebraic interpretation and the exact reduction-number proof.
-/

def digits75 : List Nat := [0, 1, 3, 4]

def add75 (s t : List Nat) : List Nat :=
  s.flatMap (fun x => t.map (fun y => x + y))

def sums75 : Nat → List Nat
  | 0 => [0]
  | k + 1 => add75 (sums75 k) digits75

theorem sums75_two_cover : ∀ m : Nat, m ≤ 8 → m ∈ sums75 2 := by
  intro m hm
  have hc : m = 0 ∨ m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4 ∨ m = 5 ∨ m = 6 ∨ m = 7 ∨ m = 8 := by omega
  rcases hc with h|h|h|h|h|h|h|h|h <;> subst m <;> decide

theorem sums75_upper : ∀ k m : Nat, m ∈ sums75 k → m ≤ 4*k := by
  intro k
  induction k with
  | zero =>
      intro m hm
      simp [sums75] at hm
      subst m
      omega
  | succ k ih =>
      intro m hm
      rw [sums75, add75, List.mem_flatMap] at hm
      rcases hm with ⟨x, hx, hmem⟩
      rw [List.mem_map] at hmem
      rcases hmem with ⟨y, hy, hxy⟩
      simp [digits75] at hy
      subst m
      have hx' := ih x hx
      omega

theorem add75_mem {k x y : Nat} (hx : x ∈ sums75 k) (hy : y ∈ digits75) :
    x + y ∈ sums75 (k+1) := by
  rw [sums75, add75, List.mem_flatMap]
  refine ⟨x, hx, ?_⟩
  rw [List.mem_map]
  exact ⟨y, hy, rfl⟩

theorem sums75_interval_aux : ∀ k m : Nat, m ≤ 4*(k+2) → m ∈ sums75 (k+2) := by
  intro k
  induction k with
  | zero =>
      intro m hm
      exact sums75_two_cover m (by omega)
  | succ k ih =>
      intro m hm
      by_cases hlow : m ≤ 4*(k+2)
      · exact add75_mem (ih m hlow) (y := 0) (by simp [digits75])
      · have hc : m = 4*(k+2)+1 ∨ m = 4*(k+2)+2 ∨ m = 4*(k+2)+3 ∨ m = 4*(k+2)+4 := by omega
        rcases hc with h|h|h|h
        · subst m
          have hx : 4*(k+2) ∈ sums75 (k+2) := ih (4*(k+2)) (by omega)
          exact add75_mem hx (y := 1) (by simp [digits75])
        · subst m
          have hx : 4*(k+2)-1 ∈ sums75 (k+2) := ih (4*(k+2)-1) (by omega)
          exact add75_mem hx (y := 3) (by simp [digits75])
        · subst m
          have hx : 4*(k+2) ∈ sums75 (k+2) := ih (4*(k+2)) (by omega)
          exact add75_mem hx (y := 3) (by simp [digits75])
        · subst m
          have hx : 4*(k+2) ∈ sums75 (k+2) := ih (4*(k+2)) (by omega)
          exact add75_mem hx (y := 4) (by simp [digits75])

theorem sums75_interval (n m : Nat) (hn : 2 ≤ n) (hm : m ≤ 4*n) :
    m ∈ sums75 n := by
  have hn' : n = (n-2)+2 := by omega
  rw [hn']
  exact sums75_interval_aux (n-2) m (by omega)

theorem sums75_exact (k : Nat) (hk : 2 ≤ k) :
    ∀ m : Nat, m ∈ sums75 k ↔ m ≤ 4*k := by
  intro m
  constructor
  · exact sums75_upper k m
  · intro hm
    exact sums75_interval k m hk hm

def member75 (k a b : Nat) : Prop :=
  ∃ s, s ∈ sums75 k ∧ s ≤ 4*k ∧ s ≤ a ∧ 4*k-s ≤ b

def defect75 (k E : Nat) : Prop :=
  ∃ a b, a+b+1 = 4*k+E ∧
    ¬ member75 k a b ∧ member75 k (a+1) b ∧ member75 k a (b+1)

theorem member75_degree_ge5 (a b : Nat) (h : 5 ≤ a+b) : member75 1 a b := by
  by_cases h4 : 4 ≤ a
  · exact ⟨4, by simp [sums75, add75, digits75], by omega, by omega, by omega⟩
  · by_cases h3 : 3 ≤ a
    · exact ⟨3, by simp [sums75, add75, digits75], by omega, by omega, by omega⟩
    · by_cases h2 : 2 ≤ a
      · exact ⟨1, by simp [sums75, add75, digits75], by omega, by omega, by omega⟩
      · exact ⟨0, by simp [sums75, add75, digits75], by omega, by omega, by omega⟩

theorem defect75_one (E : Nat) : defect75 1 E ↔ E = 0 ∨ E = 1 := by
  constructor
  · rintro ⟨a, b, hab, hnot, hx, hy⟩
    by_cases hE : E ≤ 1
    · omega
    · have hdeg : 5 ≤ a+b := by omega
      exact False.elim (hnot (member75_degree_ge5 a b hdeg))
  · intro hE
    rcases hE with h0 | h1
    · subst E
      refine ⟨3, 0, by omega, ?_, ?_, ?_⟩
      · intro hmem
        rcases hmem with ⟨s, hs, hsdk, hsa, hsb⟩
        simp [sums75, add75, digits75] at hs
        omega
      · exact ⟨4, by simp [sums75, add75, digits75], by omega, by omega, by omega⟩
      · exact ⟨3, by simp [sums75, add75, digits75], by omega, by omega, by omega⟩
    · subst E
      refine ⟨2, 2, by omega, ?_, ?_, ?_⟩
      · intro hmem
        rcases hmem with ⟨s, hs, hsdk, hsa, hsb⟩
        simp [sums75, add75, digits75] at hs
        omega
      · exact ⟨3, by simp [sums75, add75, digits75], by omega, by omega, by omega⟩
      · exact ⟨1, by simp [sums75, add75, digits75], by omega, by omega, by omega⟩

theorem defect75_late (k E : Nat) (hk : 2 ≤ k) : defect75 k E ↔ E = 0 := by
  constructor
  · rintro ⟨a, b, hab, hnot, hx, hy⟩
    by_cases hE : E = 0
    · exact hE
    · have hpos : 1 ≤ E := by omega
      have hdeg : 4*k ≤ a+b := by omega
      by_cases ha : a ≤ 4*k
      · have hs : a ∈ sums75 k := sums75_interval k a hk ha
        exact False.elim (hnot ⟨a, hs, by omega, by omega, by omega⟩)
      · have hs : 4*k ∈ sums75 k := sums75_interval k (4*k) hk (by omega)
        exact False.elim (hnot ⟨4*k, hs, by omega, by omega, by omega⟩)
  · intro hE
    subst E
    refine ⟨0, 4*k-1, by omega, ?_, ?_, ?_⟩
    · intro hmem
      rcases hmem with ⟨s, hs, hsdk, hsa, hsb⟩
      have hs0 : s = 0 := by omega
      subst s
      omega
    · exact ⟨1, sums75_interval k 1 hk (by omega), by omega, by omega, by omega⟩
    · exact ⟨0, sums75_interval k 0 hk (by omega), by omega, by omega, by omega⟩

theorem early_disappearance75 : defect75 1 1 ∧ ¬ defect75 2 1 := by
  constructor
  · exact (defect75_one 1).2 (Or.inr rfl)
  · intro h
    have hzero := (defect75_late 2 1 (by omega)).1 h
    omega

#print axioms sums75_exact
#print axioms defect75_one
#print axioms defect75_late
#print axioms early_disappearance75
