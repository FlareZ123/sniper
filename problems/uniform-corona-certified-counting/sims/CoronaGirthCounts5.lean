import Std

namespace CoronaGirthCounts5

/-- The number of independent sets of a path on n vertices. -/
def pathCount : Nat → Nat
  | 0 => 1
  | 1 => 2
  | n+2 => pathCount n + pathCount (n+1)

theorem pathCount_pos (n : Nat) : 0 < pathCount n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    cases n with
    | zero => decide
    | succ n =>
      cases n with
      | zero => decide
      | succ n =>
        simp only [pathCount]
        exact Nat.add_pos_left (ih n (by omega)) _

theorem pathCount_step (n : Nat) : pathCount n ≤ pathCount (n+1) := by
  cases n with
  | zero => decide
  | succ n =>
    simp only [pathCount]
    omega

theorem pathCount_mono {a b : Nat} (h : a ≤ b) : pathCount a ≤ pathCount b := by
  induction b with
  | zero =>
    have he : a = 0 := by omega
    subst a
    exact Nat.le_refl _
  | succ b ih =>
    by_cases hab : a ≤ b
    · exact Nat.le_trans (ih hab) (pathCount_step b)
    · have : a = b+1 := by omega
      subst a
      exact Nat.le_refl _

theorem pathCount_double (n : Nat) : pathCount (n+1) ≤ 2 * pathCount n := by
  cases n with
  | zero => decide
  | succ n =>
    simp only [pathCount]
    have h := pathCount_step n
    omega

/-- Cutting a path can only add independent subsets. -/
theorem pathCount_cut (a b : Nat) : pathCount (a+b) ≤ pathCount a * pathCount b := by
  induction b using Nat.strongRecOn with
  | ind b ih =>
    cases b with
    | zero => simp [pathCount]
    | succ b =>
      cases b with
      | zero => simpa [pathCount, Nat.mul_comm] using pathCount_double a
      | succ b =>
        have h0 := ih b (by omega)
        have h1 := ih (b+1) (by omega)
        have h : pathCount (a+(b+2)) = pathCount (a+b) + pathCount (a+(b+1)) := by
          rw [show a+(b+2) = (a+b)+2 by omega, pathCount]
          rw [show a+b+1 = a+(b+1) by omega]
        change pathCount (a+(b+2)) ≤ pathCount a * pathCount (b+2)
        rw [h, pathCount, Nat.mul_add]
        exact Nat.add_le_add h0 h1

/-- The product lower bound aggregated over any finite edge collection. -/
theorem pathCount_sum_le_prod (ks : List Nat) :
    pathCount ks.sum ≤ (ks.map pathCount).prod := by
  induction ks with
  | nil => decide
  | cons k ks ih =>
    simp only [List.sum_cons, List.map_cons, List.prod_cons]
    exact Nat.le_trans (pathCount_cut k ks.sum) (Nat.mul_le_mul_left _ ih)

/-- The face-deficit estimate at threshold 16, including all shorter faces. -/
theorem face16 (d k : Nat) (hd : 1 ≤ d) (hk : 16 ≤ 3*d+k) :
    2^(6-d) ≤ pathCount k := by
  by_cases h : d ≥ 6
  · have hs : 6-d = 0 := by omega
    rw [hs, Nat.pow_zero]
    exact pathCount_pos k
  · have hh : d=1 ∨ d=2 ∨ d=3 ∨ d=4 ∨ d=5 := by omega
    rcases hh with h1|h2|h3|h4|h5 <;> subst d
    · exact Nat.le_trans (by decide : 2^(6-1) ≤ pathCount 13) (pathCount_mono (by omega))
    · exact Nat.le_trans (by decide : 2^(6-2) ≤ pathCount 10) (pathCount_mono (by omega))
    · exact Nat.le_trans (by decide : 2^(6-3) ≤ pathCount 7) (pathCount_mono (by omega))
    · exact Nat.le_trans (by decide : 2^(6-4) ≤ pathCount 4) (pathCount_mono (by omega))
    · exact Nat.le_trans (by decide : 2^(6-5) ≤ pathCount 1) (pathCount_mono (by omega))

/-- q is half the number of degree-three vertices; n is the original order.
    Euler and facial girth give g*(q+2) ≤ 2*(n+q).
    The suppressed-chain free budget gives n ≤ 8*q+D. -/
theorem euler_budget (g q n D : Nat) (hg : 18 ≤ g)
    (hface : g*(q+2) ≤ 2*(n+q)) (hbudget : n ≤ 8*q+D) : g ≤ D := by
  have hq : 18*q ≤ g*q := Nat.mul_le_mul_right q hg
  rw [Nat.mul_add] at hface
  omega

/-- With g >= 20 and at least one pair of cubic vertices, the free budget grows. -/
theorem euler_budget_strict (g q n D : Nat) (hg : 20 ≤ g) (hq : 0 < q)
    (hface : g*(q+2) ≤ 2*(n+q)) (hbudget : n ≤ 8*q+D) : g+1 ≤ D := by
  have hq' : 20*q ≤ g*q := Nat.mul_le_mul_right q hg
  rw [Nat.mul_add] at hface
  omega

/-- The independent-set count of a cycle of length g >= 3, by conditioning
    on one vertex, is pathCount(g-1)+pathCount(g-3). -/
def cycleCount (g : Nat) : Nat := pathCount (g-1) + pathCount (g-3)

theorem cycle_less_than_path (g : Nat) (hg : 3 ≤ g) : cycleCount g < pathCount g := by
  obtain ⟨k, rfl⟩ : ∃ k, g = k+3 := ⟨g-3, by omega⟩
  unfold cycleCount
  rw [show k+3-1=k+2 by omega, show k+3-3=k by omega,
      show k+3=(k+1)+2 by omega, pathCount]
  have h := pathCount_step k
  have hp := pathCount_pos (k+1)
  -- pathCount(k+1) > pathCount(k) for every k.
  cases k with
  | zero => decide
  | succ k => simp only [pathCount] at *; have h0 := pathCount_pos k; omega

#print axioms pathCount_pos
#print axioms pathCount_step
#print axioms pathCount_mono
#print axioms pathCount_double
#print axioms pathCount_cut
#print axioms pathCount_sum_le_prod
#print axioms face16
#print axioms euler_budget
#print axioms euler_budget_strict
#print axioms cycle_less_than_path

end CoronaGirthCounts5
