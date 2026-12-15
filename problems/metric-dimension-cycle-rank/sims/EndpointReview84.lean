import Std

namespace EndpointReview84

inductive Vertex (n m : Nat) where
  | root
  | branch : Fin n → Vertex n m
  | sink : Fin m → Vertex n m
  deriving DecidableEq

open Vertex

def bcode {n m : Nat} (b : Fin n) : Vertex n m → Int
  | root => 1
  | branch x => if x = b then -1 else 1
  | sink _ => -1

def scode {n m : Nat} (s : Fin m) : Vertex n m → Int
  | root => 2
  | branch _ => 0
  | sink x => if x = s then -2 else 0

def Sep {n m : Nat} (B : Fin n → Prop) (S : Fin m → Prop)
    (x y : Vertex n m) : Prop :=
  (∃ b, B b ∧ bcode b x ≠ bcode b y) ∨
  (∃ s, S s ∧ scode s x ≠ scode s y)

def DRS {n m : Nat} (B : Fin n → Prop) (S : Fin m → Prop) : Prop :=
  ∀ x y : Vertex n m, x ≠ y → Sep B S x y

def AtMostOneOmitted {k : Nat} (M : Fin k → Prop) : Prop :=
  ∀ x y, ¬ M x → ¬ M y → x = y

def TwoMarks {k : Nat} (M : Fin k → Prop) : Prop :=
  ∃ x y, M x ∧ M y ∧ x ≠ y

theorem sep_symm {n m : Nat} {B : Fin n → Prop} {S : Fin m → Prop}
    {x y : Vertex n m} (h : Sep B S x y) : Sep B S y x := by
  rcases h with ⟨b,hb,hne⟩ | ⟨s,hs,hne⟩
  · exact Or.inl ⟨b,hb,Ne.symm hne⟩
  · exact Or.inr ⟨s,hs,Ne.symm hne⟩

theorem branches_necessary {n m : Nat} {B : Fin n → Prop} {S : Fin m → Prop}
    (h : DRS B S) : AtMostOneOmitted B := by
  intro x y hx hy
  apply Classical.byContradiction
  intro hxy
  have hsep := h (branch x) (branch y) (by simp [hxy])
  rcases hsep with ⟨b,hb,hn⟩ | ⟨s,hs,hn⟩
  · have hxb : x ≠ b := by intro e; exact hx (e ▸ hb)
    have hyb : y ≠ b := by intro e; exact hy (e ▸ hb)
    simp [bcode,hxb,hyb] at hn
  · simp [scode] at hn

theorem sinks_necessary {n m : Nat} {B : Fin n → Prop} {S : Fin m → Prop}
    (h : DRS B S) : AtMostOneOmitted S := by
  intro x y hx hy
  apply Classical.byContradiction
  intro hxy
  have hsep := h (sink x) (sink y) (by simp [hxy])
  rcases hsep with ⟨b,hb,hn⟩ | ⟨s,hs,hn⟩
  · simp [bcode] at hn
  · have hxs : x ≠ s := by intro e; exact hx (e ▸ hs)
    have hys : y ≠ s := by intro e; exact hy (e ▸ hs)
    simp [scode,hxs,hys] at hn

theorem root_branch_necessary {n m : Nat} {B : Fin n → Prop} {S : Fin m → Prop}
    (h : DRS B S) : (∀ b, B b) ∨ (∃ s, S s) := by
  classical
  by_cases hall : ∀ b, B b
  · exact Or.inl hall
  · obtain ⟨b,hb⟩ := Classical.not_forall.mp hall
    have hsep := h root (branch b) (by simp)
    rcases hsep with ⟨x,hx,hn⟩ | ⟨s,hs,hn⟩
    · have hbx : b ≠ x := by intro e; exact hb (e ▸ hx)
      simp [bcode,hbx] at hn
    · exact Or.inr ⟨s,hs⟩

theorem one_branch_mark {n : Nat} {B : Fin n → Prop} (hn : 2 ≤ n)
    (h : AtMostOneOmitted B) : ∃ b, B b := by
  classical
  let x : Fin n := ⟨0, by omega⟩
  let y : Fin n := ⟨1, by omega⟩
  by_cases hx : B x
  · exact ⟨x,hx⟩
  · by_cases hy : B y
    · exact ⟨y,hy⟩
    · have hxy := h x y hx hy
      have he := congrArg Fin.val hxy
      simp [x,y] at he

theorem branch_sink_necessary {n m : Nat} {B : Fin n → Prop} {S : Fin m → Prop}
    (hn : 2 ≤ n) (h : DRS B S) : (∀ s, S s) ∨ TwoMarks B := by
  classical
  by_cases hall : ∀ s, S s
  · exact Or.inl hall
  · obtain ⟨s,hs⟩ := Classical.not_forall.mp hall
    obtain ⟨b,hb⟩ := one_branch_mark hn (branches_necessary h)
    have hsep := h (branch b) (sink s) (by simp)
    rcases hsep with ⟨x,hx,hne⟩ | ⟨y,hy,hne⟩
    · have hbx : b ≠ x := by
        intro e
        simp [bcode,e] at hne
      exact Or.inr ⟨b,x,hb,hx,hbx⟩
    · have hsy : s ≠ y := by intro e; exact hs (e ▸ hy)
      simp [scode,hsy] at hne

theorem sep_root_branch {n m : Nat} {B : Fin n → Prop} {S : Fin m → Prop}
    (h : (∀ b, B b) ∨ (∃ s, S s)) (b : Fin n) : Sep B S root (branch b) := by
  rcases h with hall | ⟨s,hs⟩
  · exact Or.inl ⟨b,hall b,by simp [bcode]⟩
  · exact Or.inr ⟨s,hs,by simp [scode]⟩

theorem sep_root_sink {n m : Nat} {B : Fin n → Prop} {S : Fin m → Prop}
    (hn : 2 ≤ n) (h : AtMostOneOmitted B) (s : Fin m) : Sep B S root (sink s) := by
  obtain ⟨b,hb⟩ := one_branch_mark hn h
  exact Or.inl ⟨b,hb,by simp [bcode]⟩

theorem sep_branches {n m : Nat} {B : Fin n → Prop} {S : Fin m → Prop}
    (h : AtMostOneOmitted B) {x y : Fin n} (hxy : x ≠ y) : Sep B S (branch x) (branch y) := by
  classical
  by_cases hx : B x
  · exact Or.inl ⟨x,hx,by simp [bcode,Ne.symm hxy]⟩
  · have hy : B y := by apply Classical.byContradiction; intro hny; exact hxy (h x y hx hny)
    exact Or.inl ⟨y,hy,by simp [bcode,hxy]⟩

theorem sep_sinks {n m : Nat} {B : Fin n → Prop} {S : Fin m → Prop}
    (h : AtMostOneOmitted S) {x y : Fin m} (hxy : x ≠ y) : Sep B S (sink x) (sink y) := by
  classical
  by_cases hx : S x
  · exact Or.inr ⟨x,hx,by simp [scode,Ne.symm hxy]⟩
  · have hy : S y := by apply Classical.byContradiction; intro hny; exact hxy (h x y hx hny)
    exact Or.inr ⟨y,hy,by simp [scode,hxy]⟩

theorem sep_branch_sink {n m : Nat} {B : Fin n → Prop} {S : Fin m → Prop}
    (h : (∀ s, S s) ∨ TwoMarks B) (b : Fin n) (s : Fin m) : Sep B S (branch b) (sink s) := by
  rcases h with hall | ⟨x,y,hx,hy,hxy⟩
  · exact Or.inr ⟨s,hall s,by simp [scode]⟩
  · by_cases hbx : b = x
    · exact Or.inl ⟨y,hy,by simp [bcode,hbx,hxy]⟩
    · exact Or.inl ⟨x,hx,by simp [bcode,hbx]⟩

theorem exact_complete_incidence {n m : Nat} {B : Fin n → Prop} {S : Fin m → Prop}
    (hn : 2 ≤ n) :
    DRS B S ↔ AtMostOneOmitted B ∧ AtMostOneOmitted S ∧
      ((∀ b, B b) ∨ (∃ s, S s)) ∧ ((∀ s, S s) ∨ TwoMarks B) := by
  constructor
  · intro h
    exact ⟨branches_necessary h,sinks_necessary h,root_branch_necessary h,branch_sink_necessary hn h⟩
  · rintro ⟨hb,hs,hr,hbs⟩ x y hxy
    cases x <;> cases y
    · exact False.elim (hxy rfl)
    · exact sep_root_branch hr _
    · exact sep_root_sink hn hb _
    · exact sep_symm (sep_root_branch hr _)
    · apply sep_branches hb; intro e; exact hxy (congrArg branch e)
    · exact sep_branch_sink hbs _ _
    · exact sep_symm (sep_root_sink hn hb _)
    · exact sep_symm (sep_branch_sink hbs _ _)
    · apply sep_sinks hs; intro e; exact hxy (congrArg sink e)

#print axioms branches_necessary
#print axioms sinks_necessary
#print axioms root_branch_necessary
#print axioms one_branch_mark
#print axioms branch_sink_necessary
#print axioms exact_complete_incidence

end EndpointReview84
