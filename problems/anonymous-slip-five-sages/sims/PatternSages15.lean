import Std

/-! Model bridge and exact local transition semantics for the five-sage pattern CSP.
The generic theorems use only the incidence map. No native_decide or sorry. -/
namespace PatternSages15

abbrev Color := Fin 3
abbrev Word := Fin 5 → Color
abbrev Hist := Color → Nat

def hist (w : Word) : Hist := fun c => (List.ofFn w).count c
variable {S V : Type}

def Shares (inc : S → Fin 5 → V) (s t : S) : Prop :=
  ∃ i j, inc s i = inc t j

def Decodable (inc : S → Fin 5 → V) (f : V → Color) : Prop :=
  ∀ s t i j, inc s i = inc t j →
    hist (fun a => f (inc s a)) = hist (fun a => f (inc t a)) → s = t

def Consistent (inc : S → Fin 5 → V) (w : S → Word) : Prop :=
  ∀ s t i j, inc s i = inc t j → w s i = w t j

def Separated (inc : S → Fin 5 → V) (w : S → Word) : Prop :=
  ∀ s t, s ≠ t → Shares inc s t → hist (w s) ≠ hist (w t)

-- A consistent seating-word assignment glues to a single local-view rule.
-- No coverage assumption is needed: unused views receive a default color.
theorem glue_words (inc : S → Fin 5 → V) (w : S → Word)
    (hc : Consistent inc w) : ∃ f : V → Color, ∀ s i, f (inc s i) = w s i := by
  classical
  let f : V → Color := fun v =>
    if h : ∃ a : S × Fin 5, inc a.1 a.2 = v then
      w (Classical.choose h).1 (Classical.choose h).2
    else 0
  refine ⟨f, ?_⟩
  intro s i
  have h : ∃ a : S × Fin 5, inc a.1 a.2 = inc s i := ⟨(s,i),rfl⟩
  simp only [f, dite_eq_left h]
  exact hc _ _ _ _ (Classical.choose_spec h)

-- Exact equivalence between literal decoding and the binary word CSP.
theorem word_csp_iff (inc : S → Fin 5 → V) :
    (∃ f : V → Color, Decodable inc f) ↔
    (∃ w : S → Word, Consistent inc w ∧ Separated inc w) := by
  constructor
  · rintro ⟨f,hf⟩
    refine ⟨fun s i => f (inc s i), ?_, ?_⟩
    · intro s t i j he
      exact congrArg f he
    · intro s t hn ⟨i,j,hij⟩ he
      exact hn (hf s t i j hij he)
  · rintro ⟨w,hc,hs⟩
    obtain ⟨f,hf⟩ := glue_words inc w hc
    refine ⟨f, ?_⟩
    intro s t i j hij he
    by_cases hn : s = t
    · exact hn
    · have h1 : (fun a => f (inc s a)) = w s := funext (hf s)
      have h2 : (fun a => f (inc t a)) = w t := funext (hf t)
      rw [h1,h2] at he
      exact False.elim (hs s t hn ⟨i,j,hij⟩ he)

-- Only distinct seats need cross-view constraints when each seat has
-- five distinct views. This is what the C++ pattern solver uses.
theorem cross_consistent (inc : S → Fin 5 → V) (w : S → Word)
    (hi : ∀ s i j, inc s i = inc s j → i = j)
    (hc : ∀ s t i j, s ≠ t → inc s i = inc t j → w s i = w t j) :
    Consistent inc w := by
  intro s t i j h
  by_cases e : s = t
  · subst t
    have e' := hi s i j h
    subst j
    rfl
  · exact hc s t i j e h

-- Pair-arc rule: a real solution in the old domains survives retaining
-- only patterns supported by a different histogram and equal shared colors.
def PairSupported (inc : S → Fin 5 → V) (D : S → Word → Prop)
    (s t : S) (x : Word) : Prop :=
  D s x ∧ ∃ y, D t y ∧ hist x ≠ hist y ∧
    ∀ i j, inc s i = inc t j → x i = y j

theorem pair_filter_sound (inc : S → Fin 5 → V) (D : S → Word → Prop)
    (w : S → Word) (hd : ∀ s, D s (w s)) (hc : Consistent inc w)
    (hs : Separated inc w) (s t : S) (hne : s ≠ t) (hsh : Shares inc s t) :
    PairSupported inc D s t (w s) := by
  exact ⟨hd s, w t, hd t, hs s t hne hsh, hc s t⟩

-- An allowed local tuple gives histogram type and the two shared edge
-- colors; in endpoint stars the gaps have all three colors allowed.
structure Step where
  kind : Nat
  left : Color
  right : Color
  deriving DecidableEq, Repr

def route : List (List Step) → List Nat → Color → Color → List Nat → Bool
  | [], used, prev, first, must =>
      (prev == first) && must.all (fun j => used.contains j)
  | D::R, used, prev, first, must => D.any fun z =>
      !(used.contains z.kind) && (z.left == prev) &&
      route R (z.kind::used) z.right first must

def RouteWitness : List (List Step) → List Nat → Color → Color → List Nat → Prop
  | [], used, prev, first, must => prev = first ∧ ∀ j ∈ must, j ∈ used
  | D::R, used, prev, first, must => ∃ z ∈ D,
      z.kind ∉ used ∧ z.left = prev ∧
      RouteWitness R (z.kind::used) z.right first must

-- The exact recursive transition test accepts exactly the paths that use
-- distinct types, match shared edges, close the cycle, and cover the required
-- types. Memoization by remaining row index, used set and entering color
-- does not alter this semantics.
theorem route_correct (D : List (List Step)) (used : List Nat)
    (prev first : Color) (must : List Nat) :
    route D used prev first must = true ↔ RouteWitness D used prev first must := by
  induction D generalizing used prev with
  | nil => simp [route, RouteWitness, List.all_eq_true]
  | cons A R ih => simp [route, RouteWitness, List.any_eq_true, ih, and_assoc]

-- Every actual sequence of selected local tuples gives a witness. This
-- directly justifies discarding a tuple only if it is absent from every
-- successful path in the transition graph.
def pathOK : List (List Step) → List Step → List Nat → Color → Color → List Nat → Prop
  | [], [], used, prev, first, must => prev = first ∧ ∀ j ∈ must, j ∈ used
  | A::R, z::zs, used, prev, first, must => z ∈ A ∧ z.kind ∉ used ∧
      z.left = prev ∧ pathOK R zs (z.kind::used) z.right first must
  | _, _, _, _, _, _ => False

theorem path_witness (D : List (List Step)) (zs : List Step) (used : List Nat)
    (prev first : Color) (must : List Nat)
    (h : pathOK D zs used prev first must) : RouteWitness D used prev first must := by
  induction D generalizing zs used prev with
  | nil =>
    cases zs with
    | nil => exact h
    | cons z zs => simp [pathOK] at h
  | cons A R ih =>
    cases zs with
    | nil => simp [pathOK] at h
    | cons z zs =>
      simp only [pathOK] at h
      exact ⟨z,h.1,h.2.1,h.2.2.1,ih zs _ _ h.2.2.2⟩

theorem path_test_sound (D : List (List Step)) (zs : List Step) (used : List Nat)
    (prev first : Color) (must : List Nat)
    (h : pathOK D zs used prev first must) : route D used prev first must = true :=
  (route_correct D used prev first must).2 (path_witness D zs used prev first must h)

#print axioms glue_words
#print axioms word_csp_iff
#print axioms cross_consistent
#print axioms pair_filter_sound
#print axioms route_correct
#print axioms path_witness
#print axioms path_test_sound
end PatternSages15
