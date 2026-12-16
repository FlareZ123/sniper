import Std
set_option autoImplicit false
namespace RationalGreedy107

universe u v w
variable {A : Type u} {S : Type v} {B : Type w}
structure Machine (A : Type u) (S : Type v) (B : Type w) where
  initial : List (S × List B)
  trans : S → A → List (S × List B)
  final : S → List (List B)

-- Literal acceptance relation, without a determinism or totality assumption.
def Run (M : Machine A S B) : S → List A → List B → Prop
  | q, [], o => o ∈ M.final q
  | q, a::w, o => ∃ t ∈ M.trans q a, ∃ tail, Run M t.1 w tail ∧ o = t.2 ++ tail

def Accept (M : Machine A S B) (w : List A) (o : List B) : Prop :=
  ∃ t ∈ M.initial, ∃ tail, Run M t.1 w tail ∧ o = t.2 ++ tail

def step (M : Machine A S B) (a : A) (X : S → Bool) (q : S) : Bool :=
  (M.trans q a).any (fun t => X t.1)

def feasible (M : Machine A S B) : List A → S → Bool
  | [], q => !(M.final q).isEmpty
  | a::w, q => step M a (feasible M w) q

theorem feasible_iff (M : Machine A S B) (w : List A) (q : S) :
    feasible M w q = true ↔ ∃ o, Run M q w o := by
  induction w generalizing q with
  | nil =>
    cases h : M.final q with
    | nil => simp [feasible, Run, h]
    | cons o os => simp [feasible, Run, h]
  | cons a w ih =>
    simp only [feasible, step, List.any_eq_true, Run]
    constructor
    · rintro ⟨t,ht,he⟩
      obtain ⟨tail,hr⟩ := (ih t.1).mp he
      exact ⟨t.2 ++ tail,t,ht,tail,hr,rfl⟩
    · rintro ⟨o,t,ht,tail,hr,ho⟩
      exact ⟨t,ht,(ih t.1).mpr ⟨tail,hr⟩⟩

-- Right-to-left first pass. Return the final feasibility table, together
-- with annotations in original order (the physical first buffer reverses it).
abbrev Ann (A : Type u) (S : Type v) := A × (S → Bool)

def annotate (M : Machine A S B) : List A → (S → Bool) × List (Ann A S)
  | [] => (feasible M [], [])
  | a::w => let r := annotate M w; (step M a r.1, (a,r.1)::r.2)

theorem annotate_state (M : Machine A S B) (w : List A) :
    (annotate M w).1 = feasible M w := by
  induction w with
  | nil => rfl
  | cons a w ih => simp [annotate, feasible, ih]

def backwardPass (M : Machine A S B) (w : List A) : (S → Bool) × List (Ann A S) :=
  let r := w.reverse.foldl (fun (r : (S → Bool) × List (Ann A S)) a =>
    (step M a r.1, r.2 ++ [(a,r.1)])) (feasible M [], [])
  (r.1, r.2)

theorem backwardPass_exact (M : Machine A S B) (w : List A) :
    backwardPass M w = ((annotate M w).1, (annotate M w).2.reverse) := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    unfold backwardPass at *
    simp only [List.reverse_cons, List.foldl_append, List.foldl_cons, List.foldl_nil]
    have he := congrArg Prod.fst ih
    have hl := congrArg Prod.snd ih
    simp only at he hl
    simp only [annotate, List.reverse_cons]
    rw [he, hl]

-- Finite greedy choice, using only the annotation on the current letter.
def choose (ts : List (S × List B)) (X : S → Bool) : Option (S × List B) :=
  ts.find? (fun t => X t.1)

theorem choose_some (ts : List (S × List B)) (X : S → Bool) (t : S × List B)
    (h : choose ts X = some t) : t ∈ ts ∧ X t.1 = true := by
  exact ⟨List.mem_of_find?_eq_some h, List.find?_some (p := fun t : S × List B => X t.1) h⟩

theorem choose_none (ts : List (S × List B)) (X : S → Bool)
    (h : choose ts X = none) : ¬∃ t ∈ ts, X t.1 = true := by
  intro h0
  obtain ⟨t,ht,hx⟩ := h0
  have hn := List.find?_eq_none.mp h t ht
  simp [hx] at hn

-- Forward pass through the reversed annotation buffer, after its marker.
def decode (M : Machine A S B) : List (Ann A S) → S → Option (List B)
  | [], q => (M.final q).head?
  | (a,X)::rest, q => match choose (M.trans q a) X with
      | none => none
      | some t => match decode M rest t.1 with
        | none => none
        | some tail => some (t.2 ++ tail)

theorem decode_sound (M : Machine A S B) (w : List A) (q : S) (o : List B)
    (h : decode M (annotate M w).2 q = some o) : Run M q w o := by
  induction w generalizing q o with
  | nil =>
    change (M.final q).head? = some o at h
    obtain ⟨ys,hy⟩ := List.head?_eq_some_iff.mp h
    simp [Run,hy]
  | cons a w ih =>
    simp only [annotate, decode] at h
    cases ht : choose (M.trans q a) (annotate M w).1 with
    | none => simp [ht] at h
    | some t =>
      cases hs : decode M (annotate M w).2 t.1 with
      | none => simp [ht,hs] at h
      | some tail =>
        simp [ht,hs] at h
        exact ⟨t,(choose_some _ _ _ ht).1,tail,ih t.1 tail hs,h.symm⟩

theorem decode_complete (M : Machine A S B) (w : List A) (q : S)
    (h : feasible M w q = true) : ∃ o, decode M (annotate M w).2 q = some o := by
  induction w generalizing q with
  | nil =>
    cases he : M.final q with
    | nil => simp [feasible,he] at h
    | cons o os => exact ⟨o,by simp [annotate,decode,he]⟩
  | cons a w ih =>
    simp only [feasible,step,List.any_eq_true] at h
    rw [← annotate_state M w] at h
    cases ht : choose (M.trans q a) (annotate M w).1 with
    | none => exact False.elim (choose_none _ _ ht h)
    | some t =>
      have hf := (choose_some _ _ _ ht).2
      rw [annotate_state] at hf
      obtain ⟨tail,hs⟩ := ih t.1 hf
      exact ⟨t.2 ++ tail,by simp [annotate,decode,ht,hs]⟩

def greedy (M : Machine A S B) (w : List A) : Option (List B) :=
  let r := annotate M w
  match choose M.initial r.1 with
  | none => none
  | some t => match decode M r.2 t.1 with
    | none => none
    | some tail => some (t.2 ++ tail)

theorem greedy_sound (M : Machine A S B) (w : List A) (o : List B)
    (h : greedy M w = some o) : Accept M w o := by
  unfold greedy at h
  cases ht : choose M.initial (annotate M w).1 with
  | none => simp [ht] at h
  | some t =>
    cases hs : decode M (annotate M w).2 t.1 with
    | none => simp [ht,hs] at h
    | some tail =>
      simp [ht,hs] at h
      exact ⟨t,(choose_some _ _ _ ht).1,tail,decode_sound _ _ _ _ hs,h.symm⟩

theorem greedy_complete (M : Machine A S B) (w : List A) (o : List B)
    (h : Accept M w o) : ∃ o', greedy M w = some o' := by
  obtain ⟨t,ht,tail,hr,ho⟩ := h
  have hf := (feasible_iff M w t.1).mpr ⟨tail,hr⟩
  rw [← annotate_state M w] at hf
  cases hc : choose M.initial (annotate M w).1 with
  | none => exact False.elim (choose_none _ _ hc ⟨t,ht,hf⟩)
  | some s =>
    have hs := (choose_some _ _ _ hc).2
    rw [annotate_state] at hs
    obtain ⟨out,hd⟩ := decode_complete M w s.1 hs
    exact ⟨s.2 ++ out,by simp [greedy,hc,hd]⟩

-- Exact equality to the source rational function, not only acceptance.
theorem greedy_functional (M : Machine A S B)
    (functional : ∀ w x y, Accept M w x → Accept M w y → x = y)
    (w : List A) (o : List B) : greedy M w = some o ↔ Accept M w o := by
  constructor
  · exact greedy_sound M w o
  · intro h
    obtain ⟨out,ho⟩ := greedy_complete M w o h
    have he := functional w out o (greedy_sound M w out ho) h
    simpa [he] using ho

#print axioms feasible_iff
#print axioms annotate_state
#print axioms backwardPass_exact
#print axioms choose_some
#print axioms choose_none
#print axioms decode_sound
#print axioms decode_complete
#print axioms greedy_sound
#print axioms greedy_complete
#print axioms greedy_functional
end RationalGreedy107
