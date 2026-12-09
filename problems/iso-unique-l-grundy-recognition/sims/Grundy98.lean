import Std
namespace Grundy98

inductive Vertex (n : Nat) (ell : Fin n → Nat) where
  | port (v : Fin n) (b : Bool)
  | tail (v : Fin n) (i : Fin (ell v + 1))
  deriving DecidableEq

variable {n : Nat} {ell : Fin n → Nat}
open Vertex
abbrev V := Vertex n ell

def adj (H : Fin n → Fin n → Prop) : V (n:=n) (ell:=ell) → V (n:=n) (ell:=ell) → Prop
  | port u a, port v b => (u = v ∧ a ≠ b) ∨ H u v
  | port u _, tail v i => u = v ∧ i.val = 0
  | tail u i, port v _ => u = v ∧ i.val = 0
  | tail u i, tail v j => u = v ∧ (i.val + 1 = j.val ∨ j.val + 1 = i.val)

-- A reverse L-step is the literal closed-neighborhood witness, with
-- no open-neighborhood hit by any of the earlier (remaining) targets.
def Move {α : Type} (A : α → α → Prop) (W : List α) (v : α) :=
  v ∈ W ∧ ∃ x, (x = v ∨ A x v) ∧ ∀ u ∈ W, u ≠ v → ¬ A x u

inductive Peel {α : Type} [DecidableEq α] (A : α → α → Prop) : List α → Prop where
  | nil : Peel A []
  | step {W v} : Move A W v → Peel A (W.erase v) → Peel A W

def Doubled (W : List (V (n:=n) (ell:=ell))) (v : Fin n) := ∀ b : Bool, port v b ∈ W

def Good (H : Fin n → Fin n → Prop) (W : List (V (n:=n) (ell:=ell))) :=
  ∀ u v, H u v → ¬ (Doubled W u ∧ Doubled W v)

theorem bounded_max (p : Nat → Prop) (B : Nat) (h : ∃ i, i ≤ B ∧ p i) :
    ∃ i, i ≤ B ∧ p i ∧ ∀ j, j ≤ B → p j → j ≤ i := by
  classical
  induction B with
  | zero =>
    obtain ⟨i, hi, hp⟩ := h
    have e : i = 0 := by omega
    subst i
    exact ⟨0, Nat.le_refl _, hp, fun j hj _ => hj⟩
  | succ B ih =>
    by_cases htop : p (B+1)
    · exact ⟨B+1, Nat.le_refl _, htop, fun j hj _ => hj⟩
    · have hsmall : ∃ i, i ≤ B ∧ p i := by
        obtain ⟨i, hi, hp⟩ := h
        have hn : i ≠ B+1 := by intro e; exact htop (e ▸ hp)
        exact ⟨i, by omega, hp⟩
      obtain ⟨i, hi, hp, hm⟩ := ih hsmall
      refine ⟨i, by omega, hp, ?_⟩
      intro j hj hjp
      have hn : j ≠ B+1 := by intro e; exact htop (e ▸ hjp)
      exact hm j (by omega) hjp

theorem tail_max {W : List (V (n:=n) (ell:=ell))} {v : Fin n}
    (h : ∃ i, tail v i ∈ W) :
    ∃ i, tail v i ∈ W ∧ ∀ j, tail v j ∈ W → j.val ≤ i.val := by
  obtain ⟨i, hi, ⟨k, hk, hkw⟩, hm⟩ := bounded_max
    (fun t => ∃ j : Fin (ell v+1), j.val = t ∧ tail v j ∈ W) (ell v)
    (by obtain ⟨j,hj⟩ := h; exact ⟨j.val, by omega, j, rfl, hj⟩)
  refine ⟨k, hkw, ?_⟩
  intro j hj
  have h := hm j.val (by omega) ⟨j,rfl,hj⟩
  omega

theorem tail_move (H : Fin n → Fin n → Prop) (positive : ∀ v, 0 < ell v)
    {W : List (V (n:=n) (ell:=ell))} {v : Fin n}
    (h : ∃ i, tail v i ∈ W) : ∃ w, Move (adj H) W w := by
  classical
  obtain ⟨i, hi, hm⟩ := tail_max h
  by_cases hn : i.val < ell v
  · let j : Fin (ell v+1) := ⟨i.val+1, by omega⟩
    refine ⟨tail v i, hi, tail v j, Or.inr ?_, ?_⟩
    · exact ⟨rfl, Or.inr rfl⟩
    · intro u hu hne hadj
      cases u with
      | port t b =>
        have h0 := hadj.2
        change i.val+1 = 0 at h0
        omega
      | tail t k =>
        obtain ⟨e, he⟩ := hadj
        subst t
        have hmax := hm k hu
        change i.val+1+1 = k.val ∨ k.val+1 = i.val+1 at he
        have heq : k.val = i.val := by omega
        exact hne (congrArg (tail v) (Fin.ext heq))
  · have hip : 0 < i.val := by have := positive v; omega
    let j : Fin (ell v+1) := ⟨i.val-1, by omega⟩
    by_cases hj : tail v j ∈ W
    · refine ⟨tail v j, hj, tail v i, Or.inr ?_, ?_⟩
      · exact ⟨rfl, Or.inr (by change i.val-1+1 = i.val; omega)⟩
      · intro u hu hne hadj
        cases u with
        | port t b => exact (Nat.ne_of_gt hip) hadj.2
        | tail t k =>
          obtain ⟨e, he⟩ := hadj
          subst t
          have hmax := hm k hu
          have heq : k.val = j.val := by change k.val = i.val-1; omega
          exact hne (congrArg (tail v) (Fin.ext heq))
    · refine ⟨tail v i, hi, tail v i, Or.inl rfl, ?_⟩
      intro u hu _ hadj
      cases u with
      | port t b => exact (Nat.ne_of_gt hip) hadj.2
      | tail t k =>
        obtain ⟨e, he⟩ := hadj
        subst t
        have hmax := hm k hu
        have heq : k.val = j.val := by change k.val = i.val-1; omega
        exact hj ((congrArg (tail v) (Fin.ext heq)) ▸ hu)

theorem other_bool (b c : Bool) (h : b ≠ c) : c = !b := by
  cases b <;> cases c <;> simp_all

theorem port_move (H : Fin n → Fin n → Prop)
    {W : List (V (n:=n) (ell:=ell))} (hW : W ≠ []) (g : Good H W)
    (noTail : ∀ v i, tail v i ∉ W) : ∃ w, Move (adj H) W w := by
  classical
  by_cases hs : ∃ v b, port v b ∈ W ∧ port v (!b) ∉ W
  · obtain ⟨v,b,hb,hnb⟩ := hs
    let z : Fin (ell v+1) := ⟨0, Nat.zero_lt_succ _⟩
    refine ⟨port v b, hb, tail v z, Or.inr ⟨rfl,rfl⟩, ?_⟩
    intro u hu hne hadj
    cases u with
    | tail t i => exact noTail t i hu
    | port t c =>
      obtain ⟨e,_⟩ := hadj
      subst t
      have hbc : b ≠ c := by intro e; subst c; exact hne rfl
      exact hnb ((congrArg (port v) (other_bool b c hbc)) ▸ hu)
  · have allD : ∀ v b, port v b ∈ W → Doubled W v := by
      intro v b hb c
      by_cases e : b = c
      · exact e ▸ hb
      · have ho : port v (!b) ∈ W := by
          apply Classical.byContradiction
          intro hn
          exact hs ⟨v,b,hb,hn⟩
        exact (congrArg (port v) (other_bool b c e).symm) ▸ ho
    obtain ⟨u,hu⟩ : ∃ u, u ∈ W := by
      cases W with
      | nil => exact False.elim (hW rfl)
      | cons a l => exact ⟨a, by simp⟩
    cases u with
    | tail v i => exact False.elim (noTail v i hu)
    | port v b =>
      have hn : (!b) ≠ b := by cases b <;> decide
      refine ⟨port v b, hu, port v (!b), Or.inr (Or.inl ⟨rfl,hn⟩), ?_⟩
      intro w hw hne hadj
      cases w with
      | tail t i => exact noTail t i hw
      | port t c =>
        rcases hadj with ⟨e,hnc⟩ | he
        · subst t
          have hc : c = b := by cases b <;> cases c <;> simp_all
          subst c
          exact hne rfl
        · exact g v t he ⟨allD v b hu, allD t c hw⟩

theorem good_move (H : Fin n → Fin n → Prop)
    (positive : ∀ v, 0 < ell v) {W : List (V (n:=n) (ell:=ell))}
    (hW : W ≠ []) (g : Good H W) : ∃ w, Move (adj H) W w := by
  classical
  by_cases ht : ∃ v i, tail v i ∈ W
  · obtain ⟨v,i,hi⟩ := ht
    exact tail_move H positive ⟨i,hi⟩
  · exact port_move H hW g (by intro v i hi; exact ht ⟨v,i,hi⟩)

theorem good_peels (H : Fin n → Fin n → Prop)
    (positive : ∀ v, 0 < ell v) (W : List (V (n:=n) (ell:=ell)))
    (g : Good H W) : Peel (adj H) W := by
  classical
  by_cases h : W = []
  · subst W; exact Peel.nil
  · obtain ⟨w,hw⟩ := good_move H positive h g
    apply Peel.step hw
    apply good_peels H positive (W.erase w)
    intro u v he hd
    exact g u v he ⟨fun b => List.mem_of_mem_erase (hd.1 b), fun b => List.mem_of_mem_erase (hd.2 b)⟩
termination_by W.length
decreasing_by have := List.length_erase_of_mem hw.1; have := List.length_pos_iff.mpr h; omega

-- Explicit reversed sequence version of the original definition.
-- The head is the last chosen vertex in the forward sequence.
inductive LReverse {α : Type} (A : α → α → Prop) : List α → Prop where
  | nil : LReverse A []
  | cons {v : α} {rest : List α} (x : α) :
      (x = v ∨ A x v) → (∀ u ∈ rest, ¬ A x u) →
      v ∉ rest → LReverse A rest → LReverse A (v::rest)

theorem peel_perm {α : Type} [DecidableEq α] {A : α → α → Prop}
    {W : List α} (p : Peel A W) {T : List α} (h : W.Perm T) : Peel A T := by
  induction p generalizing T with
  | nil =>
    have he := h.length_eq
    have ht : T = [] := List.length_eq_zero_iff.mp he.symm
    subst T; exact Peel.nil
  | @step W v move rest ih =>
    have hm : Move A T v := by
      refine ⟨h.mem_iff.mp move.1, ?_⟩
      obtain ⟨x,hx,hn⟩ := move.2
      exact ⟨x,hx,fun u hu => hn u (h.mem_iff.mpr hu)⟩
    exact Peel.step hm (ih (h.erase v))

theorem peel_to_sequence {α : Type} [DecidableEq α] {A : α → α → Prop}
    {W : List α} (p : Peel A W) (nd : W.Nodup) :
    ∃ T, T.Perm W ∧ LReverse A T := by
  induction p with
  | nil => exact ⟨[], List.Perm.refl _, LReverse.nil⟩
  | @step W v move rest ih =>
    obtain ⟨T, hp, hr⟩ := ih (nd.erase v)
    obtain ⟨x,hx,hn⟩ := move.2
    have hnv : v ∉ T := fun hv => nd.not_mem_erase (hp.mem_iff.mp hv)
    refine ⟨v::T, (hp.cons v).trans (List.perm_cons_erase move.1).symm,
      LReverse.cons x hx ?_ hnv hr⟩
    intro u hu
    have hmem := hp.mem_iff.mp hu
    exact hn u (List.mem_of_mem_erase hmem) (by intro e; subst u; exact hnv hu)

theorem sequence_peels {α : Type} [DecidableEq α] {A : α → α → Prop}
    {T : List α} (p : LReverse A T) : Peel A T := by
  induction p with
  | nil => exact Peel.nil
  | @cons v rest x hx hn hnv hr ih =>
    have hm : Move A (v::rest) v := by
      refine ⟨by simp, x,hx,?_⟩
      intro u hu hne
      rcases List.mem_cons.mp hu with e | e
      · exact False.elim (hne e)
      · exact hn u e
    apply Peel.step hm
    simpa using ih

theorem literal_sequence_iff {α : Type} [DecidableEq α] {A : α → α → Prop}
    {W : List α} (nd : W.Nodup) : Peel A W ↔ ∃ T, T.Perm W ∧ LReverse A T := by
  constructor
  · intro p; exact peel_to_sequence p nd
  · rintro ⟨T,hp,hr⟩; exact peel_perm (sequence_peels hr) hp

-- A stopping set is nonempty and every possible witness for one
-- of its targets has another adjacent target in the set.
def Stopping {α : Type} (A : α → α → Prop) (F : α → Prop) :=
  (∃ v, F v) ∧ ∀ v, F v → ∀ x, (x = v ∨ A x v) →
    ∃ u, F u ∧ u ≠ v ∧ A x u

theorem stopping_blocks {α : Type} [DecidableEq α] {A : α → α → Prop}
    {F : α → Prop} (stop : Stopping A F) {W : List α}
    (peel : Peel A W) : ¬ (∀ v, F v → v ∈ W) := by
  induction peel with
  | nil =>
    intro h
    obtain ⟨v,hv⟩ := stop.1
    exact List.not_mem_nil (h v hv)
  | @step W v move rest ih =>
    intro h
    by_cases hv : F v
    · obtain ⟨x,hx,hn⟩ := move.2
      obtain ⟨u,hu,hne,ha⟩ := stop.2 v hv x hx
      exact hn u (h u hu) hne ha
    · apply ih
      intro u hu
      have hne : u ≠ v := by intro e; exact hv (e ▸ hu)
      exact (List.mem_erase_of_ne hne).2 (h u hu)

def Four (u v : Fin n) : V (n:=n) (ell:=ell) → Prop
  | port t _ => t = u ∨ t = v
  | tail _ _ => False

theorem four_stopping (H : Fin n → Fin n → Prop)
    (sym : ∀ u v, H u v → H v u) (irrefl : ∀ v, ¬ H v v)
    {u v : Fin n} (he : H u v) : Stopping (adj H) (Four (ell:=ell) u v) := by
  have huv : u ≠ v := by intro e; subst v; exact irrefl u he
  have hvu : v ≠ u := Ne.symm huv
  have hv : H v u := sym u v he
  refine ⟨⟨port u false, Or.inl rfl⟩, ?_⟩
  intro t ht x hx
  cases t with
  | tail a i => exact False.elim ht
  | port a b =>
    have hb : (!b) ≠ b := by cases b <;> decide
    cases x with
    | tail s i =>
      have ha : s = a ∧ i.val = 0 := by
        rcases hx with hx | hx
        · cases hx
        · exact hx
      refine ⟨port a (!b), ht, ?_, ha⟩
      intro eq
      exact hb (by injection eq)
    | port s c =>
      by_cases hsa : s = a
      · subst s
        rcases ht with e | e
        · subst a
          refine ⟨port v false, Or.inr rfl, ?_, Or.inr he⟩
          intro eq
          exact hvu (by injection eq)
        · subst a
          refine ⟨port u false, Or.inl rfl, ?_, Or.inr hv⟩
          intro eq
          exact huv (by injection eq)
      · have hsa' : H s a := by
          rcases hx with hx | hx
          · exact False.elim (hsa (by injection hx))
          · rcases hx with h | h
            · exact False.elim (hsa h.1)
            · exact h
        refine ⟨port a (!b), ht, ?_, Or.inr hsa'⟩
        intro eq
        exact hb (by injection eq)

theorem peel_good (H : Fin n → Fin n → Prop)
    (sym : ∀ u v, H u v → H v u) (irrefl : ∀ v, ¬ H v v)
    {W : List (V (n:=n) (ell:=ell))} (p : Peel (adj H) W) : Good H W := by
  intro u v he hd
  apply stopping_blocks (four_stopping (ell:=ell) H sym irrefl he) p
  intro t ht
  cases t with
  | tail a i => exact False.elim ht
  | port a b =>
    rcases ht with h | h
    · subst a; exact hd.1 b
    · subst a; exact hd.2 b

theorem all_supports_iff (H : Fin n → Fin n → Prop)
    (sym : ∀ u v, H u v → H v u) (irrefl : ∀ v, ¬ H v v)
    (positive : ∀ v, 0 < ell v) (W : List (V (n:=n) (ell:=ell))) :
    Peel (adj H) W ↔ Good H W :=
  ⟨peel_good H sym irrefl, good_peels H positive W⟩

theorem literal_all_supports_iff (H : Fin n → Fin n → Prop)
    (sym : ∀ u v, H u v → H v u) (irrefl : ∀ v, ¬ H v v)
    (positive : ∀ v, 0 < ell v) (W : List (V (n:=n) (ell:=ell)))
    (nd : W.Nodup) :
    (∃ T, T.Perm W ∧ LReverse (adj H) T) ↔ Good H W :=
  (literal_sequence_iff nd).symm.trans (all_supports_iff H sym irrefl positive W)

#print axioms literal_sequence_iff
#print axioms literal_all_supports_iff
#print axioms tail_move
#print axioms good_peels
#print axioms stopping_blocks
#print axioms four_stopping
#print axioms all_supports_iff
end Grundy98
