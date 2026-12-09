import Std

namespace OrderedMarkers9

def tags (xs : List (Option Nat)) : List Nat := xs.filterMap id

-- A proper pattern of a marker has no marker tags; retaining it keeps
-- its singleton tag.  Base atoms never generate markers.
def admissible (p : Option Nat × List (Option Nat)) : Prop :=
  (tags p.2).Sublist (tags [p.1])

theorem replacement_sublist (ps : List (Option Nat × List (Option Nat)))
    (h : ∀ p ∈ ps, admissible p) :
    (tags (ps.flatMap Prod.snd)).Sublist (tags (ps.map Prod.fst)) := by
  induction ps with
  | nil => simp [tags]
  | cons p ps ih =>
    have hp : admissible p := h p (by simp)
    have ht : ∀ q ∈ ps, admissible q := fun q hq => h q (by simp [hq])
    have hh := List.Sublist.append hp (ih ht)
    cases ht0 : p.1 <;> simpa [admissible, tags, List.filterMap_append, ht0] using hh

theorem ordered_replacement (ps : List (Option Nat × List (Option Nat)))
    (h : ∀ p ∈ ps, admissible p)
    (ho : (tags (ps.map Prod.fst)).Pairwise (· < ·)) :
    (tags (ps.flatMap Prod.snd)).Pairwise (· < ·) :=
  List.Pairwise.sublist (replacement_sublist ps h) ho

-- Nondecreasing tags with individual multiplicity caps remain valid.
theorem capped_replacement (ps : List (Option Nat × List (Option Nat)))
    (h : ∀ p ∈ ps, admissible p) (cap : Nat → Nat)
    (ho : (tags (ps.map Prod.fst)).Pairwise (· ≤ ·))
    (hc : ∀ j, (tags (ps.map Prod.fst)).count j ≤ cap j) :
    (tags (ps.flatMap Prod.snd)).Pairwise (· ≤ ·) ∧
      (∀ j, (tags (ps.flatMap Prod.snd)).count j ≤ cap j) := by
  have hs := replacement_sublist ps h
  exact ⟨List.Pairwise.sublist hs ho, fun j => Nat.le_trans (hs.count_le j) (hc j)⟩

abbrev Groups (α : Type) := List (List α × Nat)
abbrev Word (α : Type) := List (Sum α Nat)

def encode {α : Type} : Groups α → List α → Word α
  | [], t => t.map Sum.inl
  | (s,j)::gs, t => s.map Sum.inl ++ Sum.inr j :: encode gs t

def prependBase {α : Type} (a : α) : Groups α × List α → Groups α × List α
  | ([], t) => ([], a::t)
  | ((s,j)::gs, t) => ((a::s,j)::gs, t)

def decode {α : Type} : Word α → Groups α × List α
  | [] => ([], [])
  | Sum.inl a :: xs => prependBase a (decode xs)
  | Sum.inr j :: xs => let (gs,t) := decode xs; (([],j)::gs, t)

theorem encode_prepend {α : Type} (a : α) (p : Groups α × List α) :
    encode (prependBase a p).1 (prependBase a p).2 = Sum.inl a :: encode p.1 p.2 := by
  rcases p with ⟨gs,t⟩
  cases gs with
  | nil => rfl
  | cons g gs => rcases g with ⟨s,j⟩; rfl

theorem encode_decode {α : Type} (w : Word α) :
    encode (decode w).1 (decode w).2 = w := by
  induction w with
  | nil => rfl
  | cons a xs ih =>
    cases a with
    | inl a => simp [decode, encode_prepend, ih]
    | inr j =>
      cases h : decode xs with
      | mk gs t =>
        simp [h] at ih
        simp [decode, h, encode, ih]

theorem decode_base_prefix {α : Type} (s : List α) (gs : Groups α) (t : List α)
    (j : Nat) (w : Word α) (h : decode w = (gs,t)) :
    decode (s.map Sum.inl ++ Sum.inr j :: w) = ((s,j)::gs,t) := by
  induction s with
  | nil => simp [decode, h]
  | cons a s ih => simp [decode, ih, prependBase]

theorem decode_base {α : Type} (s : List α) : decode (s.map Sum.inl) = ([],s) := by
  induction s with
  | nil => rfl
  | cons a s ih => simp [decode, ih, prependBase]

theorem decode_encode {α : Type} (gs : Groups α) (t : List α) :
    decode (encode gs t) = (gs,t) := by
  induction gs with
  | nil => exact decode_base t
  | cons g gs ih =>
    rcases g with ⟨s,j⟩
    exact decode_base_prefix s gs t j (encode gs t) ih

theorem encode_injective {α : Type} {gs gs' : Groups α} {t t' : List α}
    (h : encode gs t = encode gs' t') : gs = gs' ∧ t = t' := by
  have hh := congrArg decode h
  simp only [decode_encode, Prod.mk.injEq] at hh
  exact hh

#print axioms replacement_sublist
#print axioms ordered_replacement
#print axioms capped_replacement
#print axioms encode_decode
#print axioms decode_encode
#print axioms encode_injective

end OrderedMarkers9
