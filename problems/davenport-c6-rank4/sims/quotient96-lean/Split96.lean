import Witness96

namespace Split96
open Quotient96 Mask96 Checker96 Cover96 Linear96 Ordered96 Witness96

-- A witness vector is valid uniformly for all candidates remaining in each row.
def universalValid : List (List Mask) → List V → Bool
  | [], [] => true
  | row::rows, v::vs => (decide (v=zero) || row.all (fun m => m.testBit (code v))) && universalValid rows vs
  | _,_ => false

theorem universal_select {rows : List (List Mask)} {l vs : List V} (hf : RowFilled rows l)
    (hv : universalValid rows vs=true) : ∃ ms, Selected ms l ∧ witnessValid ms vs=true := by
  induction hf generalizing vs with
  | nil =>
    cases vs with
    | nil => exact ⟨[],.nil,rfl⟩
    | cons v vs => simp [universalValid] at hv
  | @cons row rows m xs ys hm ha ht ih =>
    cases vs with
    | nil => simp [universalValid] at hv
    | cons v vs =>
      obtain ⟨h,h'⟩ := Bool.and_eq_true_iff.mp hv
      obtain ⟨ms,hs,hw⟩ := ih h'
      refine ⟨m::ms,.cons ha hs,?_⟩
      simp only [witnessValid,hw,Bool.and_true]
      rcases Bool.or_eq_true_iff.mp h with hz | hrow
      · exact Bool.or_eq_true_iff.mpr (Or.inl hz)
      · exact Bool.or_eq_true_iff.mpr (Or.inr (List.all_eq_true.mp hrow m hm))

def universalHit (B : Mask) (rows : List (List Mask)) (vs : List V) : Bool :=
  universalValid rows vs && vs.any (fun v => decide (v≠zero)) && B.testBit (code (total vs))

theorem universalHit_sound {B : Mask} {bad : V → Prop} {rows : List (List Mask)} {l vs : List V}
    (hB : ∀ v, memMask v B → bad v) (hf : RowFilled rows l) (hs : Safe bad l)
    (hh : universalHit B rows vs=true) : False := by
  obtain ⟨hh',hb⟩ := Bool.and_eq_true_iff.mp hh
  obtain ⟨hv,hn⟩ := Bool.and_eq_true_iff.mp hh'
  obtain ⟨ms,hm,hw⟩ := universal_select hf hv
  exact hit_sound (vs:=vs) hB hm hs (by simp only [hit,hw,hn,hb,Bool.true_and])

def restrictRows : List (List Mask) → Nat → Nat → Bool → List (List Mask)
  | [],_,_,_ => []
  | row::rows,0,k,b => row.filter (fun m => m.testBit k == b)::rows
  | row::rows,i+1,k,b => row::restrictRows rows i k b

theorem restrict_sound {rows : List (List Mask)} {l : List V} (hf : RowFilled rows l) (i k : Nat) :
    RowFilled (restrictRows rows i k true) l ∨ RowFilled (restrictRows rows i k false) l := by
  induction hf generalizing i with
  | nil => exact Or.inl .nil
  | @cons row rows m xs ys hm ha ht ih =>
    cases i with
    | zero =>
      cases h : m.testBit k with
      | true => exact Or.inl (.cons (List.mem_filter.mpr ⟨hm,by simp [h]⟩) ha ht)
      | false => exact Or.inr (.cons (List.mem_filter.mpr ⟨hm,by simp [h]⟩) ha ht)
    | succ i =>
      rcases ih i with h | h
      · exact Or.inl (.cons hm ha h)
      · exact Or.inr (.cons hm ha h)

theorem emptyRow_false {rows : List (List Mask)} {l : List V} (hf : RowFilled rows l) :
    rows.any List.isEmpty=false := by
  induction hf with
  | nil => rfl
  | @cons row rows m xs ys hm ha ht ih =>
    cases row with
    | nil => simp at hm
    | cons a r => simp [ih]

inductive Tree where
  | empty : Tree
  | hit : List Nat → Tree
  | split : Nat → Nat → Tree → Tree → Tree

def check (B : Mask) (rows : List (List Mask)) : Tree → Bool
  | .empty => rows.any List.isEmpty
  | .hit vs => universalHit B rows (vs.map decode)
  | .split i k a b => check B (restrictRows rows i k true) a && check B (restrictRows rows i k false) b

theorem check_sound {B : Mask} {bad : V → Prop} {rows : List (List Mask)} {l : List V} {t : Tree}
    (hB : ∀ v, memMask v B → bad v) (hf : RowFilled rows l) (hs : Safe bad l) (hc : check B rows t=true) : False := by
  induction t generalizing rows with
  | empty => exact Bool.noConfusion ((emptyRow_false hf).symm.trans hc)
  | hit vs => exact universalHit_sound hB hf hs hc
  | split i k a b iha ihb =>
    obtain ⟨hca,hcb⟩ := Bool.and_eq_true_iff.mp hc
    rcases restrict_sound hf i k with hf' | hf'
    · exact iha hf' hca
    · exact ihb hf' hcb

def checkSplitBlock (B : Mask) (Ts : List Table) (b : List Nat) (t : Tree) : Bool :=
  decide (b.sum≤12) && match selectRows Ts b with
    | none => false
    | some rows => check B rows t

theorem split_sound {B : Mask} {bad : V → Prop} {gs : List Fiber} {Ts : List Table} {b : List Nat} {t : Tree}
    (hB : ∀ v, memMask v B → bad v) (hT : TablesValid B gs Ts) (hc : checkSplitBlock B Ts b t=true) :
    b.sum≤12 ∧ ∀ l, Filled gs b l → ¬ Safe bad l := by
  refine ⟨of_decide_eq_true (Bool.and_eq_true_iff.mp hc).1,?_⟩
  intro l hf hs
  have hcheck := (Bool.and_eq_true_iff.mp hc).2
  cases hsel : selectRows Ts b with
  | none => simp [hsel] at hcheck
  | some rows =>
    simp [hsel] at hcheck
    exact check_sound hB (selectRows_sound hB hT hf hs hsel) hs hcheck

theorem zip_mem_left {α β : Type} {as : List α} {bs : List β} {a : α}
    (h : as.length=bs.length) (ha : a∈as) : ∃ b, (a,b)∈as.zip bs := by
  induction as generalizing bs with
  | nil => simp at ha
  | cons x xs ih =>
    cases bs with
    | nil => simp at h
    | cons y ys =>
      rcases List.mem_cons.mp ha with rfl | ha'
      · exact ⟨y,by simp⟩
      · obtain ⟨b,hb⟩ := ih (by simpa using h) ha'
        exact ⟨b,by simp [hb]⟩

#print axioms split_sound
end Split96
