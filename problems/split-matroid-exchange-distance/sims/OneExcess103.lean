
import Std
namespace OneExcess103

def rowsum (J : List β) (f : α → β → Nat) (i : α) : Nat :=
  (J.map (f i)).sum

def matsum (I : List α) (J : List β) (f : α → β → Nat) : Nat :=
  (I.map (rowsum J f)).sum

theorem sum_zero (L : List α) : (L.map (fun _ => (0 : Nat))).sum = 0 := by
  induction L with
  | nil => rfl
  | cons a L ih => simp [ih]

theorem sum_const (L : List α) (c : Nat) :
    (L.map (fun _ => c)).sum = L.length * c := by
  induction L with
  | nil => simp
  | cons a L ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, ih, Nat.add_mul, Nat.one_mul]
    omega

theorem sum_add (L : List α) (f g : α → Nat) :
    (L.map (fun x => f x + g x)).sum = (L.map f).sum + (L.map g).sum := by
  induction L with
  | nil => rfl
  | cons a L ih =>
    simp only [List.map_cons, List.sum_cons, ih]
    omega

theorem sum_lower (L : List α) (f g : α → Nat)
    (h : ∀ a ∈ L, f a ≤ g a) : (L.map f).sum ≤ (L.map g).sum := by
  induction L with
  | nil => simp
  | cons a L ih =>
    have ha := h a (by simp)
    have hL : ∀ b ∈ L, f b ≤ g b := by
      intro b hb
      exact h b (by simp [hb])
    have hh := ih hL
    simp only [List.map_cons, List.sum_cons]
    omega

theorem sum_congr_mem (L : List α) (f g : α → Nat)
    (h : ∀ a ∈ L, f a = g a) : (L.map f).sum = (L.map g).sum := by
  apply Nat.le_antisymm
  · exact sum_lower L f g (by intro a ha; rw [h a ha]; exact Nat.le_refl _)
  · exact sum_lower L g f (by intro a ha; rw [h a ha]; exact Nat.le_refl _)

theorem double_count (I : List α) (J : List β) (f : α → β → Nat) :
    matsum I J f = matsum J I (fun j i => f i j) := by
  induction I with
  | nil =>
    simp only [matsum, List.map_nil, List.sum_nil]
    change 0 = (J.map (fun _ => (0 : Nat))).sum
    rw [sum_zero]
  | cons i I ih =>
    simp only [matsum, List.map_cons, List.sum_cons, rowsum] at ih ⊢
    rw [ih]
    change (J.map (f i)).sum + (J.map (rowsum I fun j i => f i j)).sum =
      (J.map (fun j => f i j + rowsum I (fun j i => f i j) j)).sum
    rw [sum_add]

-- The count of columns all present on their long child, plus one distinct
-- occurrence at the short row, cannot fit in a square q-uniform matrix.
theorem mixed_column (I : List α) (J : List β) (f : α → β → Nat)
    (s q : Nat) (hi : I.length = s) (hj : J.length = s)
    (hs : 0 < s) (hq : 2*q ≤ s)
    (hr : ∀ i ∈ I, rowsum J f i = q) :
    ∃ j ∈ J, rowsum I (fun j i => f i j) j < s-q+1 := by
  classical
  apply Classical.byContradiction
  intro hn
  have hc : ∀ j ∈ J, s-q+1 ≤ rowsum I (fun j i => f i j) j := by
    intro j hmem
    apply Classical.byContradiction
    intro hbad
    exact hn ⟨j,hmem,by omega⟩
  have lower := sum_lower J (fun _ => s-q+1) (rowsum I (fun j i => f i j)) hc
  rw [sum_const, hj] at lower
  have eq : matsum I J f = s*q := by
    unfold matsum
    rw [sum_congr_mem I (rowsum J f) (fun _ => q) hr, sum_const, hi]
  have upper : matsum J I (fun j i => f i j) = s*q := by
    rw [← double_count, eq]
  change s*(s-q+1) ≤ matsum J I (fun j i => f i j) at lower
  rw [upper] at lower
  have hlt : q < s-q+1 := by omega
  have contra := Nat.mul_lt_mul_of_pos_left hlt hs
  omega

theorem first_missing_budget (q j s : Nat)
    (h : j-1 ≤ q-1) (hj : 3 ≤ j) (hq : 2*q ≤ s) (hs : 6 ≤ s) :
    j ≤ q ∧ j ≤ s-3 ∧ 0 < s-j := by omega

theorem split_cost (s j a b : Nat)
    (hj : j ≤ s) (ha : a ≤ j+1) (hb : b ≤ s-j) :
    a+b ≤ s+1 := by omega

theorem all_present_cut (s c : Nat) (hs : 3 ≤ s) (hc : c ≤ s-1) :
    c+1 ≤ s := by omega

theorem one_charge (h e : Nat) (he : e ≤ 1) (hh : 0 < e → 10 ≤ h) :
    10*e ≤ h := by
  by_cases hz : e = 0
  · simp [hz]
  · have := hh (by omega)
    omega

theorem charge_sum (L : List (Nat × Nat))
    (h : ∀ a ∈ L, a.2 ≤ 1 ∧ (0 < a.2 → 10 ≤ a.1)) :
    10*(L.map Prod.snd).sum ≤ (L.map Prod.fst).sum := by
  induction L with
  | nil => simp
  | cons a L ih =>
    have ha := h a (by simp)
    have h0 := one_charge a.1 a.2 ha.1 ha.2
    have hL : ∀ b ∈ L, b.2 ≤ 1 ∧ (0 < b.2 → 10 ≤ b.1) := by
      intro b hb
      exact h b (by simp [hb])
    have hh := ih hL
    simp only [List.map_cons,List.sum_cons]
    omega

theorem total_budget (W R E d : Nat) (h : 10*E ≤ R)
    (hd : d ≤ W+E) : d ≤ W+R/10 := by omega

#print axioms double_count
#print axioms mixed_column
#print axioms first_missing_budget
#print axioms split_cost
#print axioms all_present_cut
#print axioms one_charge
#print axioms charge_sum
#print axioms total_budget
end OneExcess103
