import Std

/- Finite arithmetic used by the two-translation fibre proof.
   The Lebesgue disintegration and rotation arguments remain analytic. -/
namespace TwoTranslation55

theorem down_order {i j u v : Nat} (h : i < j)
    (hu : u = i ∨ u + 1 = i) (hv : v = j ∨ v + 1 = j) : u ≤ v := by
  omega

theorem up_order {i j u v : Nat} (h : i < j)
    (hu : u = i ∨ u = i + 1) (hv : v = j ∨ v = j + 1) : u ≤ v := by
  omega

theorem positive_shift_no_cross {k l t u a b : Int}
    (hk : k < l) (ht : t < b)
    (e : u = k * (a+b) + t + a ∨ u = k * (a+b) + t - b) :
    u = k * (a+b) + (t+a) ∨ u = (k-1) * (a+b) + (t+a) := by
  rw [Int.sub_mul]
  simp only [Int.one_mul]
  omega

theorem wrapped_shift {k t u a b : Int}
    (e : u = k * (a+b) + t + a ∨ u = k * (a+b) + t - b) :
    u = (k+1) * (a+b) + (t-b) ∨ u = k * (a+b) + (t-b) := by
  rw [Int.add_mul]
  simp only [Int.one_mul]
  omega

theorem systematic_no_collision {lo hi s t K : Nat}
    (width : hi ≤ lo+K) (inside : lo ≤ s) (inside' : t < hi)
    (spaced : s+K ≤ t) : False := by omega

theorem selected_rank_count {c s K : Nat}
    (h : s < c) (hK : 0 < K) : s / K ≤ c / K := by
  exact Nat.div_le_div_right (Nat.le_of_lt h)

private theorem pairs_eq_of_projections {u v : List (Nat × Nat)}
    (h₁ : u.map Prod.fst = v.map Prod.fst)
    (h₂ : u.map Prod.snd = v.map Prod.snd) : u = v := by
  induction u generalizing v with
  | nil => cases v <;> simp_all
  | cons a xs ih =>
    cases v with
    | nil => simp at h₁
    | cons b ys =>
      simp only [List.map_cons, List.cons.injEq] at h₁ h₂
      have h : a = b := Prod.ext h₁.1 h₂.1
      rw [h, ih h₁.2 h₂.2]

theorem monotone_pairing_unique (u v : List (Nat × Nat))
    (h₁ : (u.map Prod.fst).Pairwise (· ≤ ·))
    (h₂ : (v.map Prod.fst).Pairwise (· ≤ ·))
    (h₃ : (u.map Prod.snd).Pairwise (· ≤ ·))
    (h₄ : (v.map Prod.snd).Pairwise (· ≤ ·))
    (p₁ : (u.map Prod.fst).Perm (v.map Prod.fst))
    (p₂ : (u.map Prod.snd).Perm (v.map Prod.snd)) : u = v := by
  have antisym : ∀ (a b : Nat), a ≤ b → b ≤ a → a = b := by omega
  apply pairs_eq_of_projections
  · exact p₁.eq_of_pairwise (fun a b _ _ h h' => antisym a b h h') h₁ h₂
  · exact p₂.eq_of_pairwise (fun a b _ _ h h' => antisym a b h h') h₃ h₄

def skip (hole k : Nat) : Nat := if k < hole then k else k+1

theorem skip_bounds {q h k : Nat} (hh : h ≤ q) (hk : k < q) :
    skip h k ≤ q ∧ skip h k ≠ h := by
  unfold skip
  split <;> omega

theorem skip_strict {h k l : Nat} (hl : k < l) :
    skip h k < skip h l := by
  unfold skip
  split <;> split <;> omega

theorem skip_inverse {q h y : Nat} (hh : h ≤ q)
    (hy : y ≤ q) (hne : y ≠ h) :
    ∃ k, k < q ∧ skip h k = y := by
  by_cases hlt : y < h
  · exact ⟨y, by omega, by simp [skip,hlt]⟩
  · refine ⟨y-1, by omega, ?_⟩
    have hg : ¬ y-1 < h := by omega
    simp [skip,hg]
    omega

def upHole (newHole oldHole k : Nat) : Nat :=
  if newHole ≤ k ∧ k < oldHole then k+1 else k

theorem up_hole_step {q i j k : Nat} (hij : i ≤ j) (hj : j ≤ q)
    (hk : k ≤ q) (hne : k ≠ j) :
    upHole i j k ≤ q ∧ upHole i j k ≠ i ∧
      (upHole i j k = k ∨ upHole i j k = k+1) := by
  unfold upHole
  split <;> omega

theorem up_hole_injective {i j k l : Nat} (hij : i ≤ j)
    (hk : k ≠ j) (hl : l ≠ j) (hkl : k < l) :
    upHole i j k < upHole i j l := by
  unfold upHole
  split <;> split <;> omega

theorem up_hole_surjective {q i j y : Nat} (hij : i ≤ j) (hj : j ≤ q)
    (hy : y ≤ q) (hne : y ≠ i) :
    ∃ k, k ≤ q ∧ k ≠ j ∧ upHole i j k = y := by
  by_cases h : i < y ∧ y ≤ j
  · refine ⟨y-1, by omega, by omega, ?_⟩
    have hh : i ≤ y-1 ∧ y-1 < j := by omega
    simp [upHole,hh]
    omega
  · refine ⟨y, hy, by omega, ?_⟩
    have hh : ¬ (i ≤ y ∧ y < j) := by omega
    simp [upHole,hh]

-- A saturated one-sided transition cannot have a positive total shift.
theorem all_zero_of_sum_zero (xs : List Nat) (hs : xs.sum = 0) :
    ∀ x ∈ xs, x = 0 := by
  induction xs with
  | nil => simp
  | cons a as ih =>
    simp only [List.sum_cons] at hs
    have h₁ : a = 0 := by omega
    have h₂ : as.sum = 0 := by omega
    intro x hx
    simp only [List.mem_cons] at hx
    rcases hx with rfl | hx
    · exact h₁
    · exact ih h₂ x hx

end TwoTranslation55

#print axioms TwoTranslation55.down_order
#print axioms TwoTranslation55.up_order
#print axioms TwoTranslation55.positive_shift_no_cross
#print axioms TwoTranslation55.wrapped_shift
#print axioms TwoTranslation55.systematic_no_collision
#print axioms TwoTranslation55.selected_rank_count
#print axioms TwoTranslation55.monotone_pairing_unique
#print axioms TwoTranslation55.skip_bounds
#print axioms TwoTranslation55.skip_strict
#print axioms TwoTranslation55.skip_inverse
#print axioms TwoTranslation55.up_hole_step
#print axioms TwoTranslation55.up_hole_injective
#print axioms TwoTranslation55.up_hole_surjective
#print axioms TwoTranslation55.all_zero_of_sum_zero
