import Std

namespace RationalDyckAgent17

-- A bridge of integer increments with total -1.  The values h(0),...,h(n-1)
-- are its partial heights; n is the full length.  For rotation at j, the
-- suffix heights are h(k)-h(j), the wrapped heights are h(k)-h(j)-1.
def goodCut (h : Nat → Int) (n j : Nat) : Prop :=
  j < n ∧ (∀ k, j < k → k < n → 0 ≤ h k - h j) ∧
  (∀ k, k < j → 0 ≤ h k - h j - 1)

-- Existence by scanning the heights: keep the old index on equality.
theorem earliestMinimum (h : Nat → Int) (n : Nat) (hn : 0 < n) :
    ∃ j, j < n ∧ (∀ k, k < n → h j ≤ h k) ∧
      (∀ k, k < j → h j < h k) := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases hz : n = 0
    · subst n
      refine ⟨0, by omega, ?_, ?_⟩
      · intro k hk
        have hk0 : k = 0 := by omega
        simp [hk0]
      · intro k hk; omega
    · obtain ⟨j, hj, hmin, hfirst⟩ := ih (by omega)
      by_cases hlt : h n < h j
      · refine ⟨n, by omega, ?_, ?_⟩
        · intro k hk
          by_cases he : k = n
          · subst k; omega
          · have hh := hmin k (by omega); omega
        · intro k hk
          have hh := hmin k hk; omega
      · refine ⟨j, by omega, ?_, hfirst⟩
        intro k hk
        by_cases he : k = n
        · subst k; omega
        · exact hmin k (by omega)

theorem goodCut_exists (h : Nat → Int) (n : Nat) (hn : 0 < n) :
    ∃ j, goodCut h n j := by
  obtain ⟨j,hj,hmin,hfirst⟩ := earliestMinimum h n hn
  refine ⟨j,hj,?_,?_⟩
  · intro k _ hk; have hh := hmin k hk; omega
  · intro k hk; have hh := hfirst k hk; omega

theorem goodCut_unique {h : Nat → Int} {n i j : Nat}
    (hi : goodCut h n i) (hj : goodCut h n j) : i = j := by
  obtain ⟨hi,his,hiw⟩ := hi
  obtain ⟨hj,hjs,hjw⟩ := hj
  by_cases heq : i = j
  · exact heq
  · have hcase : i < j ∨ j < i := by omega
    rcases hcase with hij | hji
    · have hs := his j hij hj; have hw := hjw i hij; omega
    · have hs := hjs i hji hi; have hw := hiw j hji; omega

-- At a positive cut the wrapped prefix including the old endpoint has
-- nonnegative height; h(0)=0 and total=-1 make this automatic.
theorem cut_endpoint_nonnegative {h : Nat → Int} {n j : Nat}
    (hzero : h 0 = 0) (hj : 0 < j) (hg : goodCut h n j) :
    0 ≤ -1 - h j := by
  have hh := hg.2.2 0 hj; omega

-- Integer-slope facets have min(d,e)=1.  A last gap of a nonnegative
-- bridge has slope height q*e-d <= 0, hence e=1.  Adding one horizontal
-- unit preserves the facet alphabet and makes the last gap non-diagonal.
theorem final_gap_horizontal {q d e : Nat} (hq : 1 ≤ q)
    (hd : 1 ≤ d) (he : 1 ≤ e) (hmin : min d e = 1)
    (hh : q*e ≤ d) : e = 1 := by
  have hle : e ≤ q*e := by
    have H := Nat.mul_le_mul_right e hq
    simpa using H
  have hed : e ≤ d := Nat.le_trans hle hh
  rw [Nat.min_eq_right hed] at hmin
  exact hmin

theorem append_horizontal_unit {q d e : Nat} (hq : 1 ≤ q)
    (hd : 1 ≤ d) (he : 1 ≤ e) (hmin : min d e = 1)
    (hh : q*e ≤ d) :
    min (d+1) e = 1 ∧ (d+1,e) ≠ (1,1) ∧ q*e < d+1 := by
  have he1 := final_gap_horizontal hq hd he hmin hh
  subst e
  refine ⟨?_,?_,by omega⟩
  · omega
  · intro H; have H1 := congrArg Prod.fst H; simp at H1; omega

theorem remove_horizontal_unit {q d e : Nat} (hq : 1 ≤ q)
    (hd : 1 ≤ d) (he : 1 ≤ e) (hmin : min d e = 1)
    (hh : q*e < d) :
    min (d-1) e = 1 ∧ (d-1)+1 = d ∧ q*e ≤ d-1 := by
  have he1 := final_gap_horizontal hq hd he hmin (Nat.le_of_lt hh)
  subst e
  simp at hh ⊢
  omega

-- Diagonal gap insertion: every intermediate point lies above the line
-- for B>=A; prefix coordinates stay between endpoints by gap lengths.
theorem diagonal_above {A B x y t : Nat} (hs : A ≤ B)
    (h : A*x ≤ B*y) : A*(x+t) ≤ B*(y+t) := by
  have hh := Nat.mul_le_mul_right t hs
  simp only [Nat.mul_add]
  omega

theorem gap_extension_bound {d e k : Nat} (hd : k+1 ≤ d) (he : k+1 ≤ e) :
    k ≤ min d e - 1 := by omega

#print axioms earliestMinimum
#print axioms goodCut_exists
#print axioms goodCut_unique
#print axioms cut_endpoint_nonnegative
#print axioms final_gap_horizontal
#print axioms append_horizontal_unit
#print axioms remove_horizontal_unit
#print axioms diagonal_above
#print axioms gap_extension_bound

end RationalDyckAgent17
