import Std

namespace PointedParser5

open List

def Sep (l r : List Nat) : Prop := ∀ a ∈ l, ∀ b ∈ r, a < b

def HasInv (l : List Nat) : Prop := ∃ a b, [a,b] <+ l ∧ b < a

def Has231 (l : List Nat) : Prop := ∃ a b c, [a,b,c] <+ l ∧ c < a ∧ a < b

def Has213 (l : List Nat) : Prop := ∃ a b c, [a,b,c] <+ l ∧ b < a ∧ a < c

def Pointed231 (l : List Nat) : Prop := ¬ Has231 l.dropLast

def Pointed213 (l : List Nat) : Prop := ¬ Has213 l.dropLast

theorem triple_split {a b c : Nat} {l r : List Nat} (h : [a,b,c] <+ l ++ r) :
    ([a,b,c] <+ l) ∨ ([a,b] <+ l ∧ c ∈ r) ∨ (a ∈ l ∧ [b,c] <+ r) ∨ ([a,b,c] <+ r) := by
  obtain ⟨u,v,he,hu,hv⟩ := List.sublist_append_iff.mp h
  cases u with
  | nil => simp at he; subst v; exact Or.inr (Or.inr (Or.inr hv))
  | cons u us =>
    cases us with
    | nil =>
      simp at he
      obtain ⟨rfl,rfl⟩ := he
      exact Or.inr (Or.inr (Or.inl ⟨hu.subset (by simp),hv⟩))
    | cons w ws =>
      cases ws with
      | nil =>
        simp at he
        obtain ⟨rfl,rfl,rfl⟩ := he
        exact Or.inr (Or.inl ⟨hu,hv.subset (by simp)⟩)
      | cons q qs =>
        simp at he
        obtain ⟨rfl,rfl,rfl,hq⟩ := he
        have hvnil : qs = [] ∧ v = [] := by simpa using hq
        obtain ⟨rfl,rfl⟩ := hvnil
        exact Or.inl hu

theorem has231_append {l r : List Nat} (h : Sep l r) :
    Has231 (l ++ r) ↔ Has231 l ∨ Has231 r := by
  constructor
  · rintro ⟨a,b,c,hs,hca,hab⟩
    rcases triple_split hs with h₁ | ⟨h₂,hc⟩ | ⟨ha,h₃⟩ | h₄
    · exact Or.inl ⟨a,b,c,h₁,hca,hab⟩
    · have hac := h a (h₂.subset (by simp)) c hc; omega
    · have hac := h a ha c (h₃.subset (by simp)); omega
    · exact Or.inr ⟨a,b,c,h₄,hca,hab⟩
  · rintro (⟨a,b,c,hs,hca,hab⟩ | ⟨a,b,c,hs,hca,hab⟩)
    · exact ⟨a,b,c,hs.trans (List.sublist_append_left l r),hca,hab⟩
    · exact ⟨a,b,c,hs.trans (List.sublist_append_right l r),hca,hab⟩

theorem has213_append {l r : List Nat} (h : Sep l r) :
    Has213 (l ++ r) ↔ Has213 l ∨ Has213 r ∨ (HasInv l ∧ r ≠ []) := by
  constructor
  · rintro ⟨a,b,c,hs,hba,hac⟩
    rcases triple_split hs with h₁ | ⟨h₂,hc⟩ | ⟨ha,h₃⟩ | h₄
    · exact Or.inl ⟨a,b,c,h₁,hba,hac⟩
    · exact Or.inr (Or.inr ⟨⟨a,b,h₂,hba⟩,by intro hr; simp [hr] at hc⟩)
    · have hab := h a ha b (h₃.subset (by simp)); omega
    · exact Or.inr (Or.inl ⟨a,b,c,h₄,hba,hac⟩)
  · rintro (⟨a,b,c,hs,hba,hac⟩ | ⟨a,b,c,hs,hba,hac⟩ | ⟨⟨a,b,hs,hba⟩,hr⟩)
    · exact ⟨a,b,c,hs.trans (List.sublist_append_left l r),hba,hac⟩
    · exact ⟨a,b,c,hs.trans (List.sublist_append_right l r),hba,hac⟩
    · cases r with
      | nil => contradiction
      | cons c cs =>
        have hc : [c] <+ c :: cs := (List.nil_sublist cs).cons_cons c
        exact ⟨a,b,c,hs.append hc,hba,h a (hs.subset (by simp)) c (by simp)⟩

-- These are literal pointed-avoidance equivalences for separated value blocks.
theorem pointed231_append {l r : List Nat} (hs : Sep l r) (hr : r ≠ []) :
    Pointed231 (l ++ r) ↔ ¬ Has231 l ∧ Pointed231 r := by
  unfold Pointed231
  rw [List.dropLast_append_of_ne_nil hr]
  have hs' : Sep l r.dropLast := fun a ha b hb => hs a ha b ((List.dropLast_prefix r).sublist.subset hb)
  rw [has231_append hs']
  exact not_or

theorem pointed213_append {l r : List Nat} (hs : Sep l r) (hr : r ≠ []) :
    Pointed213 (l ++ r) ↔ ¬ Has213 l ∧ Pointed213 r ∧ (¬ HasInv l ∨ r.dropLast = []) := by
  unfold Pointed213
  rw [List.dropLast_append_of_ne_nil hr]
  have hs' : Sep l r.dropLast := fun a ha b hb => hs a ha b ((List.dropLast_prefix r).sublist.subset hb)
  rw [has213_append hs']
  classical
  grind

-- Every prospective cut k before the appended point is a true sum cut iff
-- the original prefix has that cut and the new final rank lies above it.
def liftRank (r x : Nat) : Nat := if r ≤ x then x+1 else x

def SumCut (p : Nat → Nat) (k : Nat) : Prop :=
  ∀ v, 1 ≤ v → v ≤ k → ∃ i, i < k ∧ p i = v

theorem lift_ne_rank {r x : Nat} : liftRank r x ≠ r := by
  unfold liftRank
  split <;> omega

theorem lift_below {r x v : Nat} (h : v < r) : liftRank r x = v ↔ x = v := by
  unfold liftRank
  split <;> omega

theorem cut_lift {p : Nat → Nat} {k r : Nat} (hr : 1 ≤ r) :
    SumCut (fun i => liftRank r (p i)) k ↔ SumCut p k ∧ k < r := by
  constructor
  · intro h
    have hk : k < r := by
      by_cases hk : k < r
      · exact hk
      · have hkr : r ≤ k := by omega
        obtain ⟨i,hi,he⟩ := h r hr hkr
        exact False.elim (lift_ne_rank he)
    refine ⟨?_,hk⟩
    intro v hv hkv
    obtain ⟨i,hi,he⟩ := h v hv hkv
    exact ⟨i,hi,(lift_below (by omega : v < r)).mp he⟩
  · rintro ⟨h,hk⟩ v hv hkv
    obtain ⟨i,hi,he⟩ := h v hv hkv
    exact ⟨i,hi,(lift_below (by omega : v < r)).mpr he⟩

-- If a prefix has an increasing pair above a threshold and a decreasing
-- pair below it, a 231 or 213 witness already exists inside the prefix.
def Contains231Idx (p : Nat → Nat) (n : Nat) : Prop :=
  ∃ i j k, i < j ∧ j < k ∧ k < n ∧ p k < p i ∧ p i < p j

def Contains213Idx (p : Nat → Nat) (n : Nat) : Prop :=
  ∃ i j k, i < j ∧ j < k ∧ k < n ∧ p j < p i ∧ p i < p k

theorem no_double_new {p : Nat → Nat} {n i j k l r : Nat}
    (hij : i < j) (hjn : j < n) (hkl : k < l) (hln : l < n)
    (hri : r < p i) (hijv : p i < p j) (hklv : p l < p k) (hkr : p k < r) :
    Contains231Idx p n ∨ Contains213Idx p n := by
  have hil : i ≠ l := by intro h; subst l; omega
  have hjk : j ≠ k := by intro h; subst k; omega
  -- A high first entry seeing both another high and a low gives one pattern.
  by_cases h : i < l
  · by_cases h' : j < l
    · exact Or.inl ⟨i,j,l,hij,h',hln,by omega,hijv⟩
    · have hlj : l < j := by
        by_cases he : l = j
        · subst l; omega
        · omega
      exact Or.inr ⟨i,l,j,h,hlj,hjn,by omega,hijv⟩
  · have hkj : k < j := by omega
    by_cases h' : l < j
    · exact Or.inr ⟨k,l,j,hkl,h',hjn,hklv,by omega⟩
    · have hjl : j < l := by
        by_cases he : j = l
        · subst l; omega
        · omega
      exact Or.inl ⟨k,j,l,hkj,hjl,hln,hklv,by omega⟩

#print axioms cut_lift
#print axioms no_double_new
#print axioms triple_split
#print axioms has231_append
#print axioms has213_append
#print axioms pointed231_append
#print axioms pointed213_append

end PointedParser5
