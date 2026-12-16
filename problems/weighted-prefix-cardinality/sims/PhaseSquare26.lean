import Std
namespace PhaseSquare26

inductive Walk {S L E : Type} (step : S → L → E → S → Prop) :
    S → List L → List E → S → Prop where
  | nil (s) : Walk step s [] [] s
  | cons {s t u l e ls es} : step s l e t → Walk step t ls es u →
      Walk step s (l :: ls) (e :: es) u

inductive Square {S L E : Type} (step : S → L → E → S → Prop) :
    S → S → List L → List E → List E → S → S → Prop where
  | nil (s t) : Square step s t [] [] [] s t
  | cons {s t s' t' u v l e f ls es fs} :
      step s l e s' → step t l f t' → Square step s' t' ls es fs u v →
      Square step s t (l::ls) (e::es) (f::fs) u v

theorem synchronize {S L E : Type} {step : S → L → E → S → Prop}
    {s t u v : S} {ls : List L} {es fs : List E}
    (h : Walk step s ls es u) (k : Walk step t ls fs v) :
    Square step s t ls es fs u v := by
  induction h generalizing t v fs with
  | nil s => cases k; exact Square.nil s t
  | cons a b ih =>
    cases k with
    | cons c d => exact Square.cons a c (ih d)

theorem project {S L E : Type} {step : S → L → E → S → Prop}
    {s t u v : S} {ls : List L} {es fs : List E}
    (h : Square step s t ls es fs u v) :
    Walk step s ls es u ∧ Walk step t ls fs v := by
  induction h with
  | nil s t => exact ⟨Walk.nil s,Walk.nil t⟩
  | cons a b _ ih => exact ⟨Walk.cons a ih.1,Walk.cons b ih.2⟩

theorem walkLength {S L E : Type} {step : S → L → E → S → Prop}
    {s t : S} {ls : List L} {es : List E} (h : Walk step s ls es t) :
    es.length = ls.length := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp [ih]

theorem appendWalk {S L E : Type} {step : S → L → E → S → Prop}
    {s t u : S} {ls ms : List L} {es fs : List E}
    (h : Walk step s ls es t) (k : Walk step t ms fs u) :
    Walk step s (ls++ms) (es++fs) u := by
  induction h with
  | nil => simpa using k
  | cons a _ ih => exact Walk.cons a (ih k)

theorem mergeWitness {S L E : Type} {step : S → L → E → S → Prop}
    {s t u : S} {ls ms : List L} {es fs gs : List E}
    (h : Walk step s ls es t) (k : Walk step s ls fs t)
    (suffix : Walk step t ms gs u) (different : es ≠ fs) :
    Walk step s (ls++ms) (es++gs) u ∧
    Walk step s (ls++ms) (fs++gs) u ∧ es++gs ≠ fs++gs := by
  refine ⟨appendWalk h suffix,appendWalk k suffix,?_⟩
  intro heq
  exact different (List.append_cancel_right heq)

theorem firstDifference {E : Type} {es fs : List E}
    (hlen : es.length = fs.length) (h : es ≠ fs) :
    ∃ pre e f a b, e ≠ f ∧ es = pre ++ e::a ∧ fs = pre ++ f::b := by
  induction es generalizing fs with
  | nil =>
    cases fs with
    | nil => contradiction
    | cons f b => simp at hlen
  | cons e a ih =>
    cases fs with
    | nil => simp at hlen
    | cons f b =>
      by_cases he : e = f
      · subst f
        have hab : a ≠ b := by intro ha; exact h (by simp [ha])
        have hl : a.length = b.length := by simpa using hlen
        obtain ⟨pre,e',f',a',b',hd,ha,hb⟩ := ih hl hab
        exact ⟨e::pre,e',f',a',b',hd,by simp [ha],by simp [hb]⟩
      · exact ⟨[],e,f,a,b,he,by simp,by simp⟩

#print axioms synchronize
#print axioms project
#print axioms walkLength
#print axioms appendWalk
#print axioms mergeWitness
#print axioms firstDifference
end PhaseSquare26
