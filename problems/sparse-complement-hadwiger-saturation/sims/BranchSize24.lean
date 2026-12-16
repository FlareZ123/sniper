import Lean

namespace BranchSize24

-- The disjoint external charge groups in the BFS witness forest have size ≥2.
theorem charge_sum (xs : List Nat) (h : ∀ x ∈ xs, 2 ≤ x) :
    2 * xs.length ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : 2 ≤ x := h x (by simp)
    have ht : ∀ y ∈ xs, 2 ≤ y := by
      intro y hy
      exact h y (by simp [hy])
    have hi := ih ht
    simp only [List.length_cons, List.sum_cons]
    omega

-- n = branch size; a = connected core; g = its external boundary in branch;
-- e = internal vertices anticomplete to core; c = external charge vertices.
theorem forest_charge (n a g e c b : Nat)
    (hn : n = a+g+e) (hc : 2*g ≤ c) (hb : e+c < b) :
    n+g < a+b := by omega

theorem one_boundary (n a g b : Nat) (hg : 1 ≤ g)
    (h : n+g < a+b) : n+2 ≤ a+b := by omega

theorem two_boundary (n a g b : Nat) (hg : 2 ≤ g)
    (h : n+g < a+b) : n+3 ≤ a+b := by omega

-- Moving a removable leaf to a singleton preserves total size and decreases
-- the sum of squared branch sizes whenever the original branch has size ≥3.
theorem square_swap (n : Nat) (h : 3 ≤ n) :
    (n-1)*(n-1)+4 < n*n+1 := by
  have hn : n = (n-1)+1 := by omega
  conv => rhs; rw [hn]
  rw [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
  omega

def cap (a b : Nat) : Nat :=
  if a=1 then if b=1 then 1 else max 2 (b-2)
  else if b≤3 then a+b-2 else a+b-3

-- All arithmetic of the cap is checked separately from the graph lemma:
-- for size>max(a,2) there is one boundary vertex, and for size>max(a+1,2)
-- one can choose a core with two boundary vertices. The b=1 case is oriented
-- as a=1,b=1 and handled by completeness of the host graph.
theorem sharp_cap_arith (a b n : Nat) (ha : 1≤a) (hab : a≤b) (hb : 2≤b)
    (h1 : max a 2 < n → n+2 ≤ a+b)
    (h2 : max (a+1) 2 < n → n+3 ≤ a+b) : n ≤ cap a b := by
  unfold cap
  split
  · rename_i h
    subst a
    simp only [show b ≠ 1 by omega, ↓reduceIte]
    by_cases hn : n≤2
    · exact Nat.le_trans hn (Nat.le_max_left _ _)
    · have h := h2 (by omega)
      omega
  · rename_i hne
    have ha2 : 2≤a := by omega
    split
    · have hna : n≤a ∨ a<n := by omega
      cases hna with
      | inl h => omega
      | inr h => have hh := h1 (by omega); omega
    · by_cases hn : n≤a+1
      · omega
      · have hh := h2 (by omega); omega

theorem path_core_lower_small (a b k : Nat) (ha : 2≤a) (_hab : a≤b)
    (hb : b≤3) (hk : k=a+b-2) : k+2=a+b ∧ k-2<a := by omega

theorem path_core_lower_large (a b k : Nat) (ha : 2≤a) (_hab : a≤b)
    (hb : 4≤b) (hk : k=a+b-3) : k+3=a+b := by omega

theorem star_lower (b k : Nat) (hb : 5≤b) (hk : k=b-2) : k+1=b-1 := by omega

#print axioms charge_sum
#print axioms forest_charge
#print axioms one_boundary
#print axioms two_boundary
#print axioms square_swap
#print axioms sharp_cap_arith
#print axioms path_core_lower_small
#print axioms path_core_lower_large
#print axioms star_lower
end BranchSize24
