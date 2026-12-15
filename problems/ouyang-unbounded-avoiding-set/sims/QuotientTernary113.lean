import Std

namespace QuotientTernary113

/-- Integer indicator; negative surpluses are not truncated. -/
def bit (b : Bool) : Int := if b then 1 else 0

def total {α : Type} (xs : List α) (f : α → Int) : Int := (xs.map f).sum

theorem total_add {α : Type} (xs : List α) (f g : α → Int) :
    total xs (fun x => f x + g x) = total xs f + total xs g := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih =>
    simp only [total, List.map_cons, List.sum_cons] at ih ⊢
    omega

theorem total_sub {α : Type} (xs : List α) (f g : α → Int) :
    total xs (fun x => f x - g x) = total xs f - total xs g := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih =>
    simp only [total, List.map_cons, List.sum_cons] at ih ⊢
    omega

theorem total_mono {α : Type} (xs : List α) (f g : α → Int)
    (h : ∀ x ∈ xs, f x ≤ g x) : total xs f ≤ total xs g := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [total, List.map_cons, List.sum_cons] at ht ⊢
    omega

theorem total_one {α : Type} (xs : List α) :
    total xs (fun _ => 1) = (xs.length : Int) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [total, List.map_cons, List.sum_cons, List.length_cons] at ih ⊢
    omega

theorem perm_sum {xs ys : List Int} (hp : xs.Perm ys) : xs.sum = ys.sum := by
  induction hp with
  | nil => rfl
  | cons x _ ih => simp only [List.sum_cons, ih]
  | swap x y l => simp only [List.sum_cons]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem total_zero {α : Type} (xs : List α) : total xs (fun _ => 0) = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [total, List.map_cons, List.sum_cons, Int.zero_add] at ih ⊢; exact ih

theorem total_shift {α : Type} (xs : List α) (T : α → α) (f : α → Int)
    (hp : (xs.map T).Perm xs) : total xs (fun x => f (T x)) = total xs f := by
  have h := perm_sum (hp.map f)
  simpa only [total, List.map_map, Function.comp_def] using h

/-- At most one adjacent positive flag; an isolated zero between two positives
must be paid for by a deficit. -/
theorem local_three (a b c : Bool) (hab : !(a && b)) (hbc : !(b && c)) :
    bit a + bit b + bit c - bit (a && c) ≤ 1 := by
  cases a <;> cases b <;> cases c <;> simp_all [bit]

/-- Orbit-counting lemma. The explicit local hypotheses are obtained from
saturation of the positive chain fibers, not from a quotient matching
assumption. The extra subtraction is useful for equality/defect analysis. -/
theorem quotient_defect {α : Type} (xs : List α) (T : α → α)
    (P : α → Bool) (s : α → Int)
    (hp : (xs.map T).Perm xs)
    (hind : ∀ x, !(P x && P (T x)))
    (hscore : ∀ x, s (T x) ≤ bit (P (T x)) - bit (P x && P (T (T x)))) :
    3 * total xs s + 2 * total xs (fun x => bit (P x && P (T (T x)))) ≤
      (xs.length : Int) := by
  have h₁ := total_shift xs T (fun x => bit (P x)) hp
  have h₂ := total_shift xs T (fun x => bit (P (T x))) hp
  have h₃ := total_shift xs T s hp
  have hl := total_mono xs
    (fun x => bit (P x) + bit (P (T x)) + bit (P (T (T x))) - bit (P x && P (T (T x))))
    (fun _ => 1) (fun x _ => local_three _ _ _ (hind x) (hind (T x)))
  rw [total_sub, total_add, total_add, total_one, h₂, h₁] at hl
  have hs := total_mono xs (fun x => s (T x))
    (fun x => bit (P (T x)) - bit (P x && P (T (T x)))) (fun x _ => hscore x)
  rw [total_sub, h₃, h₁] at hs
  omega

/-- Disjoint flags in a finite fiber have total cardinality at most its size. -/
theorem disjoint_card {α : Type} (xs : List α) (A B : α → Bool)
    (h : ∀ x ∈ xs, !(A x && B x)) :
    total xs (fun x => bit (A x)) + total xs (fun x => bit (B x)) ≤
      (xs.length : Int) := by
  have hlocal : ∀ x ∈ xs, bit (A x) + bit (B x) ≤ 1 := by
    intro x hx
    have hh := h x hx
    cases ha : A x <;> cases hb : B x <;> simp_all [bit]
  have hs := total_mono xs (fun x => bit (A x) + bit (B x)) (fun _ => 1) hlocal
  rw [total_add, total_one] at hs
  exact hs

/-- Capacity model for the actual fiber sizes. A positive fiber contains
(q+1)/2 saturated flags on each side. Its two neighbors therefore satisfy
the indicated one-side capacity constraints. In particular, consecutive
positive fibers are impossible. -/
theorem saturation_quotient {α : Type} (xs : List α) (T : α → α)
    (q h : Int) (a d : α → Int)
    (hq : q = 2*h-1)
    (hperm : (xs.map T).Perm xs)
    (hbound : ∀ x, a x + d x - q ≤ 1)
    (hpositive : ∀ x, 0 < a x + d x - q → a x = h ∧ d x = h)
    (hforward : ∀ x, 0 < a x + d x - q → a (T x) + h ≤ q)
    (hbackward : ∀ x, 0 < a (T x) + d (T x) - q → d x + h ≤ q) :
    3 * total xs (fun x => a x + d x - q) ≤ (xs.length : Int) := by
  let P := fun x => decide (0 < a x + d x - q)
  let s := fun x => a x + d x - q
  have hi : ∀ x, !(P x && P (T x)) := by
    intro x
    dsimp [P]
    simp only [Bool.not_eq_true', Bool.and_eq_false_iff, decide_eq_false_iff_not]
    by_cases h1 : 0 < a x + d x - q
    · right
      intro h2
      have hf := hforward x h1
      have ha := (hpositive (T x) h2).1
      omega
    · exact Or.inl h1
  have hs : ∀ x, s (T x) ≤ bit (P (T x)) - bit (P x && P (T (T x))) := by
    intro x
    dsimp [s, P]
    simp only [bit, Bool.and_eq_true, decide_eq_true_eq]
    split
    · rename_i hmid
      split
      · rename_i hboth
        have hf := hforward x hboth.1
        have ha := (hpositive (T x) hmid).1
        omega
      · have hb := hbound (T x)
        omega
    · rename_i hmid
      split
      · rename_i hboth
        have hf := hforward x hboth.1
        have hb := hbackward (T x) hboth.2
        omega
      · omega
  have hdef := quotient_defect xs T P s hperm hi hs
  have hn := total_mono xs (fun _ => (0 : Int)) (fun x => bit (P x && P (T (T x))))
    (by intro x _; cases P x && P (T (T x)) <;> simp [bit])
  rw [total_zero] at hn
  dsimp [s] at hdef
  omega

#print axioms quotient_defect
#print axioms disjoint_card
#print axioms saturation_quotient

end QuotientTernary113
