import Std

/- Theorems for the marker-filtration extension of the rank-three
   penultimate-overlap lemma. Tensor factorization and rank/image arguments
   are in the accompanying manuscript, not postulated as Lean axioms. -/
set_option linter.unusedVariables false
namespace Overlap82

def tri : Nat → Nat
  | 0 => 0
  | n+1 => tri n + (n+1)

-- Marginal sequences of a tensor, with one marginal duplicated after i.
-- The proof works for arbitrary marginal objects, not just finite examples.
def dupAt {alpha : Type} (a : Nat → alpha) (i t : Nat) : alpha :=
  if t <= i then a t else a (t-1)

theorem two_duplicate_positions {alpha : Type} (a : Nat → alpha)
    {i j m : Nat} (hij : i < j) (hjm : j < m)
    (h : ∀ t, t < m+1 → dupAt a i t = dupAt a j t) :
    a i = a (i+1) := by
  have e := h (i+1) (by omega)
  have hi : Not (i+1 <= i) := by omega
  have hj : i+1 <= j := by omega
  simpa [dupAt, hi, hj] using e

-- A defect means a fixed-line marginal and the same duplicated sequence.
-- Nonzero exterior image prohibits two neighboring equal fixed lines.
theorem duplicate_defect_unique {alpha : Type} (a b : Nat → alpha)
    (line : Nat → Prop) (m : Nat)
    (noRepeat : ∀ i, i+1 < m → line i → a i ≠ a (i+1))
    {i j : Nat} (hi : i < m) (hj : j < m)
    (li : line i) (lj : line j)
    (di : ∀ t, t < m+1 → b t = dupAt a i t)
    (dj : ∀ t, t < m+1 → b t = dupAt a j t) : i = j := by
  by_cases he : i = j
  · exact he
  · exfalso
    have cases : i < j ∨ j < i := by omega
    rcases cases with hlt | hlt
    · apply noRepeat i (by omega) li
      apply two_duplicate_positions a hlt hj
      intro t ht
      exact (di t ht).symm.trans (dj t ht)
    · apply noRepeat j (by omega) lj
      apply two_duplicate_positions a hlt hi
      intro t ht
      exact (dj t ht).symm.trans (di t ht)

-- Per-grade inequality w + defect >= projected support + gain, summed.
theorem sum_grade_budget (gain : Nat) (rows : List (Nat × Nat × Nat))
    (h : ∀ row, row ∈ rows → row.1 + row.2.2 >= row.2.1 + gain) :
    (rows.map (fun r => r.1)).sum + (rows.map (fun r => r.2.2)).sum >=
      (rows.map (fun r => r.2.1)).sum + gain * rows.length := by
  induction rows with
  | nil => simp
  | cons row rest ih =>
    have hr := h row (by simp)
    have ht := ih (by intro r hm; exact h r (by simp [hm]))
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.mul_succ]
    omega

theorem tri_add2 (m : Nat) : tri (m+2) = tri m + 2*m+3 := by
  simp [tri]; omega

theorem tri_add3 (m : Nat) : tri (m+3) = tri m + 3*m+6 := by
  simp [tri]; omega

theorem tri_add4 (m : Nat) : tri (m+4) = tri m + 4*m+10 := by
  simp [tri]; omega

-- Central core, two endpoint markers, tail 3+1.
theorem central_budget (m projected subtotal tail : Nat)
    (hp : projected >= tri m) (hprefix : subtotal >= projected + 2*m)
    (htail : tail >= 4) : subtotal+tail >= tri (m+2)+1 := by
  rw [tri_add2]; omega

-- One displaced core: three markers, at most one duplicated-line defect.
theorem one_displacement_budget (m projected subtotal tail defect : Nat)
    (hp : projected >= tri m) (hprefix : subtotal+defect >= projected+3*m)
    (hd : defect <= 1) (htail : tail >= 7) : subtotal+tail >= tri (m+3) := by
  rw [tri_add3]; omega

-- Two displaced markers: at most two defects. A positive defect implies
-- the next-to-penultimate support has dimension >=4, increasing tail by 1.
theorem two_displacements_budget (m projected subtotal tail defect : Nat)
    (hp : projected >= tri m) (hprefix : subtotal+defect >= projected+4*m)
    (hd : defect <= 2) (htail : tail >= 11)
    (hbonus : defect > 0 → tail >= 12) : subtotal+tail >= tri (m+4) := by
  rw [tri_add4]
  by_cases hz : defect = 0
  · omega
  · have hb := hbonus (by omega)
    omega

-- Fixed next-to-end slot, two independent window directions in grades k>=2.
theorem adjacent_fixed_budget (m projected subtotal tail : Nat)
    (hm : m >= 1) (hp : projected >= tri m)
    (hprefix : subtotal >= projected+1+2*(m-1))
    (htail : tail >= 4) : subtotal+tail >= tri (m+2) := by
  rw [tri_add2]; omega

-- All cutoff-eight bad profiles with both tails >=4 have only two excesses.
theorem eight_excess (a b c d e f g : Nat)
    (ha : a >= 8) (hb : b >= 4) (hc : c >= 4) (hd : d >= 4)
    (he : e >= 4) (hf : f >= 4) (hg : g >= 4)
    (hs : a+b+c+d+e+f+g+1 <= 35) : b+c+d+e+f+g <= 26 := by omega

theorem eight_fixed_middle (a b c d e f g : Nat)
    (ha : a >= 8) (hb : b >= 5) (hc : c >= 5) (hd : d >= 5)
    (he : e >= 4) (hf : f >= 4) (hg : g >= 4) :
    a+b+c+d+e+f+g+1 >= 36 := by omega

-- A rank-one cut separates the tensor. Every window crossing it with
-- both boundary cuts of rank >=2 has rank >=4, hence w_k>=5 when no
-- window saturates W_k. The following universal finite-index lemma proves
-- that such a cut contradicts the cutoff-eight two-excess budget.
theorem eight_no_rank_one_cut (high : Nat → Prop) (w : Nat → Nat)
    (h1 : high 1) (h7 : high 7)
    (adj : ∀ i, 1 <= i → i < 7 → high i ∨ high (i+1))
    (base : ∀ k, 2 <= k → k <= 7 → w k >= 4)
    (sum : w 2+w 3+w 4+w 5+w 6+w 7 <= 26)
    (i : Nat) (hi : 2 <= i) (hi' : i <= 6) (low : Not (high i))
    (cross : ∀ l r, 1 <= l → l < i → i < r → r <= 7 ->
      high l → high r → w (r-l) >= 5) : False := by
  have b2 := base 2 (by decide) (by decide)
  have b3 := base 3 (by decide) (by decide)
  have b4 := base 4 (by decide) (by decide)
  have b5 := base 5 (by decide) (by decide)
  have b6 := base 6 (by decide) (by decide)
  have b7 := base 7 (by decide) (by decide)
  have cases : i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 := by omega
  rcases cases with h | h | h | h | h <;> subst i
  · have h3 : high 3 := (adj 2 (by decide) (by decide)).resolve_left low
    have c2 := cross 1 3 (by decide) (by decide) (by decide) (by decide) h1 h3
    change w 2 >= 5 at c2
    have c6 := cross 1 7 (by decide) (by decide) (by decide) (by decide) h1 h7
    change w 6 >= 5 at c6
    rcases adj 4 (by decide) (by decide) with h4 | h5
    · have c3 := cross 1 4 (by decide) (by decide) (by decide) (by decide) h1 h4
      change w 3 >= 5 at c3
      omega
    · have c4 := cross 1 5 (by decide) (by decide) (by decide) (by decide) h1 h5
      change w 4 >= 5 at c4
      omega
  · have h2 : high 2 := (adj 2 (by decide) (by decide)).resolve_right low
    have h4 : high 4 := (adj 3 (by decide) (by decide)).resolve_left low
    have c2 := cross 2 4 (by decide) (by decide) (by decide) (by decide) h2 h4
    change w 2 >= 5 at c2
    have c3 := cross 1 4 (by decide) (by decide) (by decide) (by decide) h1 h4
    change w 3 >= 5 at c3
    have c6 := cross 1 7 (by decide) (by decide) (by decide) (by decide) h1 h7
    change w 6 >= 5 at c6
    omega
  · have h3 : high 3 := (adj 3 (by decide) (by decide)).resolve_right low
    have h5 : high 5 := (adj 4 (by decide) (by decide)).resolve_left low
    have c2 := cross 3 5 (by decide) (by decide) (by decide) (by decide) h3 h5
    change w 2 >= 5 at c2
    have c4 := cross 1 5 (by decide) (by decide) (by decide) (by decide) h1 h5
    change w 4 >= 5 at c4
    have c6 := cross 1 7 (by decide) (by decide) (by decide) (by decide) h1 h7
    change w 6 >= 5 at c6
    omega
  · have h4 : high 4 := (adj 4 (by decide) (by decide)).resolve_right low
    have h6 : high 6 := (adj 5 (by decide) (by decide)).resolve_left low
    have c2 := cross 4 6 (by decide) (by decide) (by decide) (by decide) h4 h6
    change w 2 >= 5 at c2
    have c3 := cross 4 7 (by decide) (by decide) (by decide) (by decide) h4 h7
    change w 3 >= 5 at c3
    have c6 := cross 1 7 (by decide) (by decide) (by decide) (by decide) h1 h7
    change w 6 >= 5 at c6
    omega
  · have h5 : high 5 := (adj 5 (by decide) (by decide)).resolve_right low
    have c2 := cross 5 7 (by decide) (by decide) (by decide) (by decide) h5 h7
    change w 2 >= 5 at c2
    have c6 := cross 1 7 (by decide) (by decide) (by decide) (by decide) h1 h7
    change w 6 >= 5 at c6
    rcases adj 3 (by decide) (by decide) with h3 | h4
    · have c4 := cross 3 7 (by decide) (by decide) (by decide) (by decide) h3 h7
      change w 4 >= 5 at c4
      omega
    · have c3 := cross 4 7 (by decide) (by decide) (by decide) (by decide) h4 h7
      change w 3 >= 5 at c3
      omega

#print axioms two_duplicate_positions
#print axioms duplicate_defect_unique
#print axioms sum_grade_budget
#print axioms tri_add2
#print axioms tri_add3
#print axioms tri_add4
#print axioms central_budget
#print axioms one_displacement_budget
#print axioms two_displacements_budget
#print axioms adjacent_fixed_budget
#print axioms eight_excess
#print axioms eight_fixed_middle
#print axioms eight_no_rank_one_cut
end Overlap82
