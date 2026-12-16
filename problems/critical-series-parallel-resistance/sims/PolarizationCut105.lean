import Std

namespace PolarizationCut105

inductive Tree where
  | leaf (b : Bool)
  | and (l r : Tree)
  | or (l r : Tree)
  deriving Repr, DecidableEq

def eval : Tree → Bool
  | .leaf b => b
  | .and l r => eval l && eval r
  | .or l r => eval l || eval r

-- Minimum number of winning leaves to delete to turn the root off.
-- The value is zero for a tree already evaluating to false.
def cut : Tree → Nat
  | .leaf b => if b then 1 else 0
  | .and l r => if eval l && eval r then min (cut l) (cut r) else 0
  | .or l r => cut l + cut r

-- A deletion certificate has the same tree shape and can only replace
-- true leaves by false leaves. The natural number counts actual deletions.
inductive Deletes : Tree → Tree → Nat → Prop where
  | keep (b : Bool) : Deletes (.leaf b) (.leaf b) 0
  | erase : Deletes (.leaf true) (.leaf false) 1
  | and {l r l' r' : Tree} {a b : Nat} :
      Deletes l l' a → Deletes r r' b → Deletes (.and l r) (.and l' r') (a+b)
  | or {l r l' r' : Tree} {a b : Nat} :
      Deletes l l' a → Deletes r r' b → Deletes (.or l r) (.or l' r') (a+b)

theorem deletes_refl (t : Tree) : Deletes t t 0 := by
  induction t with
  | leaf b => exact .keep b
  | and l r ihl ihr => simpa using Deletes.and ihl ihr
  | or l r ihl ihr => simpa using Deletes.or ihl ihr

theorem cut_zero_iff (t : Tree) : cut t = 0 ↔ eval t = false := by
  induction t with
  | leaf b => cases b <;> decide
  | and l r ihl ihr =>
      simp only [cut, eval]
      cases hl : eval l <;> cases hr : eval r <;> simp_all [Nat.min_eq_zero_iff]
  | or l r ihl ihr =>
      simp only [cut, eval, Nat.add_eq_zero_iff, Bool.or_eq_false_iff, ihl, ihr]

theorem cut_lower {t u : Tree} {c : Nat} (h : Deletes t u c)
    (hu : eval u = false) : cut t ≤ c := by
  induction h with
  | keep b => cases b <;> simp_all [cut, eval]
  | erase => decide
  | @and l r l' r' a b hl hr ihl ihr =>
      simp only [eval, Bool.and_eq_false_iff] at hu
      simp only [cut]
      split
      · rcases hu with h | h
        · have := ihl h
          omega
        · have := ihr h
          omega
      · omega
  | @or l r l' r' a b hl hr ihl ihr =>
      simp only [eval, Bool.or_eq_false_iff] at hu
      simp only [cut]
      have := ihl hu.1
      have := ihr hu.2
      omega

theorem cut_attained (t : Tree) : ∃ u, Deletes t u (cut t) ∧ eval u = false := by
  induction t with
  | leaf b =>
      cases b
      · exact ⟨.leaf false, .keep false, rfl⟩
      · exact ⟨.leaf false, .erase, rfl⟩
  | and l r ihl ihr =>
      by_cases h : eval (.and l r) = false
      · have hz := (cut_zero_iff (.and l r)).2 h
        rw [hz]
        exact ⟨.and l r, deletes_refl _, h⟩
      · have he : eval l && eval r = true := by
          cases hh : eval (.and l r) <;> simp_all [eval]
        have he' : eval l = true ∧ eval r = true := by simpa using he
        simp only [cut, Bool.and_eq_true, he']
        by_cases hc : cut l ≤ cut r
        · obtain ⟨u, hdu, heu⟩ := ihl
          rw [Nat.min_eq_left hc]
          exact ⟨.and u r, by simpa using Deletes.and hdu (deletes_refl r), by simp [eval, heu]⟩
        · obtain ⟨u, hdu, heu⟩ := ihr
          rw [Nat.min_eq_right (by omega)]
          exact ⟨.and l u, by simpa using Deletes.and (deletes_refl l) hdu, by simp [eval, heu]⟩
  | or l r ihl ihr =>
      obtain ⟨u, hdu, heu⟩ := ihl
      obtain ⟨v, hdv, hev⟩ := ihr
      exact ⟨.or u v, .or hdu hdv, by simp [eval, heu, hev]⟩

-- Leaf expansion preserving the actual winning/losing bits models deeper
-- truncations of the same infinite gate tree.
inductive Refines : Tree → Tree → Prop where
  | leaf (b : Bool) (t : Tree) (h : eval t = b) : Refines (.leaf b) t
  | and {l r l' r' : Tree} : Refines l l' → Refines r r' → Refines (.and l r) (.and l' r')
  | or {l r l' r' : Tree} : Refines l l' → Refines r r' → Refines (.or l r) (.or l' r')

theorem refine_eval {t u : Tree} (h : Refines t u) : eval t = eval u := by
  induction h with
  | leaf b t h => exact h.symm
  | and h1 h2 ih1 ih2 => simp [eval, ih1, ih2]
  | or h1 h2 ih1 ih2 => simp [eval, ih1, ih2]

theorem refine_cut {t u : Tree} (h : Refines t u) : cut t ≤ cut u := by
  induction h with
  | leaf b t hb =>
      cases b
      · simp [cut]
      · have hn : cut t ≠ 0 := by
          intro hz
          have hf := (cut_zero_iff t).1 hz
          simp_all
        simp [cut]
        omega
  | @and l r l' r' hl hr ihl ihr =>
      have h1 := refine_eval hl
      have h2 := refine_eval hr
      simp only [cut, ← h1, ← h2]
      split <;> omega
  | or h1 h2 ih1 ih2 =>
      simp only [cut]
      omega

#print axioms cut_zero_iff
#print axioms cut_lower
#print axioms cut_attained
#print axioms refine_eval
#print axioms refine_cut
end PolarizationCut105
