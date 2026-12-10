import Std

/-! Sardinas–Patterson residual certificates, for literal codewords over any
alphabet. The graph need not be finite for the logical theorem. In finite
binary dictionaries the nonempty residuals are proper suffixes of words. -/
namespace SPCertificate26

abbrev Word (α : Type) := List α
abbrev Factors (α : Type) := List (Word α)

def Legal (C : List (Word α)) (A : Factors α) : Prop := ∀ w ∈ A, w ∈ C

def UD (C : List (Word α)) : Prop :=
  ∀ A B : Factors α, Legal C A → Legal C B → A.flatten = B.flatten → A = B

-- Cancellation of the shorter of two aligned initial blocks.
theorem align {u v x y : List α} (h : u ++ x = v ++ y) :
    (∃ s, v = u ++ s ∧ x = s ++ y) ∨ (∃ s, u = v ++ s ∧ y = s ++ x) := by
  induction u generalizing v with
  | nil => exact Or.inl ⟨v, by simp, by simpa using h⟩
  | cons a u ih =>
    cases v with
    | nil => exact Or.inr ⟨a :: u, by simp, by simpa using h.symm⟩
    | cons b v =>
      have hh : a = b ∧ u ++ x = v ++ y := List.cons.inj h
      rcases ih hh.2 with ⟨s, hs, hx⟩ | ⟨s, hs, hy⟩
      · exact Or.inl ⟨s, by simp [hh.1, hs], hx⟩
      · exact Or.inr ⟨s, by simp [hh.1, hs], hy⟩

def Closed (C : List (Word α)) (R : Word α → Prop) : Prop :=
  (∀ u v s, u ∈ C → v ∈ C → s ≠ [] → u ++ s = v → R s) ∧
  (∀ s w t, R s → w ∈ C → t ≠ [] → (s ++ t = w ∨ w ++ t = s) → R t) ∧
  (∀ w, w ∈ C → ¬ R w)

-- A reachable residual cannot be cancelled by any legal concatenation.
theorem residual_impossible (C : List (Word α)) (R : Word α → Prop)
    (hc : Closed C R) (s : Word α) (hs : R s) (hne : s ≠ [])
    (A B : Factors α) (hA : Legal C A) (hB : Legal C B)
    (eq : s ++ A.flatten = B.flatten) : False := by
  cases B with
  | nil =>
    have he : s = [] := (List.append_eq_nil_iff.mp eq).1
    exact hne he
  | cons w B =>
    have hw : w ∈ C := hB w (by simp)
    have hB' : Legal C B := fun z hz => hB z (by simp [hz])
    change s ++ A.flatten = w ++ B.flatten at eq
    rcases align eq with ⟨t, hwt, ha⟩ | ⟨t, hst, hb⟩
    · by_cases ht : t = []
      · have he : w = s := by simpa [ht] using hwt
        exact hc.2.2 w hw (he ▸ hs)
      · have hr : R t := hc.2.1 s w t hs hw ht (Or.inl hwt.symm)
        exact residual_impossible C R hc t hr ht B A hB' hA ha.symm
    · by_cases ht : t = []
      · have he : s = w := by simpa [ht] using hst
        exact hc.2.2 w hw (he ▸ hs)
      · have hr : R t := hc.2.1 s w t hs hw ht (Or.inr hst.symm)
        exact residual_impossible C R hc t hr ht A B hA hB' hb.symm
termination_by A.length + B.length

-- No nonempty legal factorization can concatenate to the empty word.
theorem flatten_eq_nil {C : List (Word α)} (hn : [] ∉ C)
    {A : Factors α} (hA : Legal C A) (h : A.flatten = []) : A = [] := by
  cases A with
  | nil => rfl
  | cons w A =>
    have he : w = [] := (List.append_eq_nil_iff.mp h).1
    exact False.elim (hn (he ▸ hA w (by simp)))

-- Every closed residual certificate proves genuine unique decipherability.
theorem closed_sound (C : List (Word α)) (hn : [] ∉ C)
    (R : Word α → Prop) (hc : Closed C R) : UD C := by
  intro A
  induction A with
  | nil =>
    intro B hA hB eq
    exact (flatten_eq_nil hn hB eq.symm).symm
  | cons u A ih =>
    intro B hA hB eq
    cases B with
    | nil => exact flatten_eq_nil hn hA eq
    | cons v B =>
      have hu : u ∈ C := hA u (by simp)
      have hv : v ∈ C := hB v (by simp)
      have hA' : Legal C A := fun w hw => hA w (by simp [hw])
      have hB' : Legal C B := fun w hw => hB w (by simp [hw])
      change u ++ A.flatten = v ++ B.flatten at eq
      by_cases huv : u = v
      · subst v
        have he : A.flatten = B.flatten := List.append_cancel_left eq
        rw [ih B hA' hB' he]
      · rcases align eq with ⟨s, hvs, ha⟩ | ⟨s, hus, hb⟩
        · have hs : s ≠ [] := by intro h; exact huv (by simpa [h] using hvs.symm)
          have hr : R s := hc.1 u v s hu hv hs hvs.symm
          exact False.elim (residual_impossible C R hc s hr hs B A hB' hA' ha.symm)
        · have hs : s ≠ [] := by intro h; exact huv (by simpa [h] using hus)
          have hr : R s := hc.1 v u s hv hu hs hus.symm
          exact False.elim (residual_impossible C R hc s hr hs A B hA' hB' hb.symm)

-- Least residual closure. The initial proper-prefix comparison and every
-- nonempty successor are exactly the clauses of the Boolean encoding.
inductive Reach (C : List (Word α)) : Word α → Prop where
  | initial (u v s) : u ∈ C → v ∈ C → s ≠ [] → u ++ s = v → Reach C s
  | step (s w t) : Reach C s → w ∈ C → t ≠ [] →
      (s ++ t = w ∨ w ++ t = s) → Reach C t

-- A residual has two legal histories with different first factors.
def Witness (C : List (Word α)) (s : Word α) : Prop :=
  ∃ (u v : Word α) (A B : Factors α),
    u ≠ v ∧ Legal C (u :: A) ∧ Legal C (v :: B) ∧
      (u :: A).flatten ++ s = (v :: B).flatten

theorem legal_append {C : List (Word α)} {A B : Factors α}
    (ha : Legal C A) (hb : Legal C B) : Legal C (A ++ B) := by
  intro w hw
  rcases List.mem_append.mp hw with h | h
  · exact ha w h
  · exact hb w h

theorem reach_witness {C : List (Word α)} {s : Word α} (h : Reach C s) : Witness C s := by
  induction h with
  | initial u v s hu hv hne he =>
    refine ⟨u,v,[],[],?_,?_,?_,?_⟩
    · intro heq
      have he' : u ++ s = u := he.trans heq.symm
      have hs : s = [] := List.append_cancel_left (he'.trans (List.append_nil u).symm)
      exact hne hs
    · intro w hw
      have h : w = u := by simpa using hw
      exact h.symm ▸ hu
    · intro w hw
      have h : w = v := by simpa using hw
      exact h.symm ▸ hv
    · simpa using he
  | step s w t hr hw hne hcmp ih =>
    rcases ih with ⟨u,v,A,B,hd,ha,hb,he⟩
    have hwa : Legal C ([w] : Factors α) := by
      intro x hx
      have h : x = w := by simpa using hx
      exact h.symm ▸ hw
    have haa : Legal C (u :: (A ++ [w])) := legal_append ha hwa
    rcases hcmp with h | h
    · refine ⟨v,u,B,A ++ [w],Ne.symm hd,hb,haa,?_⟩
      calc
        (v :: B).flatten ++ t = ((u :: A).flatten ++ s) ++ t := by rw [he]
        _ = (u :: A).flatten ++ w := by rw [List.append_assoc,h]
        _ = (u :: (A ++ [w])).flatten := by simp [List.flatten_append,List.append_assoc]
    · refine ⟨u,v,A ++ [w],B,hd,haa,hb,?_⟩
      calc
        (u :: (A ++ [w])).flatten ++ t = ((u :: A).flatten ++ w) ++ t := by simp [List.flatten_append,List.append_assoc]
        _ = (u :: A).flatten ++ s := by rw [List.append_assoc,h]
        _ = (v :: B).flatten := he

theorem ud_no_reach {C : List (Word α)} (hud : UD C) {w : Word α}
    (hw : w ∈ C) (hr : Reach C w) : False := by
  rcases reach_witness hr with ⟨u,v,A,B,hd,ha,hb,he⟩
  have hwa : Legal C ([w] : Factors α) := by
      intro x hx
      have h : x = w := by simpa using hx
      exact h.symm ▸ hw
  have haa : Legal C (u :: (A ++ [w])) := legal_append ha hwa
  have he' : (u :: (A ++ [w])).flatten = (v :: B).flatten := by
    simpa [List.flatten_append,List.append_assoc] using he
  have h := hud _ _ haa hb he'
  exact hd (List.cons.inj h).1

theorem closed_complete {C : List (Word α)} (hud : UD C) : Closed C (Reach C) := by
  exact ⟨fun u v s hu hv hs he => Reach.initial u v s hu hv hs he,
    fun s w t hs hw ht he => Reach.step s w t hs hw ht he,
    fun w hw hr => ud_no_reach hud hw hr⟩

theorem ud_iff_closed (C : List (Word α)) (hn : [] ∉ C) :
    UD C ↔ ∃ R : Word α → Prop, Closed C R := by
  constructor
  · intro hud; exact ⟨Reach C,closed_complete hud⟩
  · intro h; rcases h with ⟨R,hR⟩; exact closed_sound C hn R hR

-- Residuals stay among proper suffixes of selected codewords.
theorem reach_suffix {C : List (Word α)} (hn : [] ∉ C) {s : Word α}
    (hr : Reach C s) : ∃ w ∈ C, ∃ p : Word α, p ≠ [] ∧ s ≠ [] ∧ p ++ s = w := by
  induction hr with
  | initial u v s hu hv hs he => exact ⟨v,hv,u,fun h => hn (h ▸ hu),hs,he⟩
  | step s w t hr hw ht hcmp ih =>
    rcases ih with ⟨v,hv,p,hp,hs,hpv⟩
    rcases hcmp with h | h
    · exact ⟨w,hw,s,hs,ht,h⟩
    · refine ⟨v,hv,p ++ w,?_,ht,?_⟩
      · intro he; exact hp (List.append_eq_nil_iff.mp he).1
      · rw [List.append_assoc,h,hpv]

#print axioms align
#print axioms residual_impossible
#print axioms flatten_eq_nil
#print axioms closed_sound
#print axioms legal_append
#print axioms reach_witness
#print axioms ud_no_reach
#print axioms closed_complete
#print axioms ud_iff_closed
#print axioms reach_suffix
end SPCertificate26
