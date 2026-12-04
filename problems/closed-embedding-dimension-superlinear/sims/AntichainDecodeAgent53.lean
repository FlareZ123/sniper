import Std

/-!
Combinatorial component of Agent 53's independent review of Agent 15's
antichain-compression construction, proof blob
4eb556ba76ee59662ab64f31762bfbfa63a5fac2.

This file proves the generic intersection decoder and checks the exact image
of the concrete 35-word, seven-label code.  It does NOT formalize convex
geometry, embedding dimensions, the published sunflower theorem, or priority.
No `sorry`, custom axiom, or `native_decide` is used.
-/

namespace AntichainDecodeAgent53

def Included {α : Type u} (s t : α → Prop) : Prop := ∀ x, s x → t x

def Antichain {α : Type u} {ι : Type v} (F : ι → α → Prop) : Prop :=
  ∀ i j, Included (F i) (F j) → i = j

def Intersection {α : Type u} {ι : Type v}
    (F : ι → α → Prop) (A : ι → Prop) : α → Prop :=
  fun x => ∀ j, A j → F j x

/-- A petal antecedent is contained in an intersection precisely when every
    member of the intersected subfamily is that same petal.  The empty
    subfamily is allowed, and then both sides are true. -/
theorem included_intersection_iff {α : Type u} {ι : Type v}
    (F : ι → α → Prop) (hF : Antichain F) (A : ι → Prop) (i : ι) :
    Included (F i) (Intersection F A) ↔ ∀ j, A j → j = i := by
  constructor
  · intro h j hj
    exact (hF i j (fun x hx => h x hx j hj)).symm
  · intro h x hx j hj
    rw [h j hj]
    exact hx

/-- A singleton intersection decodes to exactly its one petal. -/
theorem singleton_decode {α : Type u} {ι : Type v}
    (F : ι → α → Prop) (hF : Antichain F) (i j : ι) :
    Included (F i) (Intersection F (fun k => k = j)) ↔ i = j := by
  rw [included_intersection_iff F hF]
  constructor
  · intro h
    exact (h j rfl).symm
  · intro h k hk
    exact hk.trans h.symm

/-- Intersecting two different antichain members erases every petal label. -/
theorem multiple_decode {α : Type u} {ι : Type v}
    (F : ι → α → Prop) (hF : Antichain F) (A : ι → Prop)
    (j k : ι) (hj : A j) (hk : A k) (hjk : j ≠ k) (i : ι) :
    ¬ Included (F i) (Intersection F A) := by
  intro h
  have h' := (included_intersection_iff F hF A i).mp h
  exact hjk ((h' j hj).trans (h' k hk).symm)

/-- With at least two indexed antichain members, every antecedent is nonempty.
    This justifies decoding the original empty word as the empty word. -/
theorem member_nonempty {α : Type u} {ι : Type v}
    (F : ι → α → Prop) (hF : Antichain F)
    (a b : ι) (hab : a ≠ b) (i : ι) : ∃ x, F i x := by
  classical
  apply Classical.byContradiction
  intro h
  have empty : ∀ x, ¬ F i x := by
    intro x hx
    exact h ⟨x, hx⟩
  have hia : i = a := hF i a (fun x hx => False.elim (empty x hx))
  have hib : i = b := hF i b (fun x hx => False.elim (empty x hx))
  exact hab (hia.symm.trans hib)

/-- D-label membership in the coordinate construction is exactly the
    intersection of the active coordinate-index sets.  This theorem is a
    propositional abstraction: the choice of strict/non-strict threshold is
    handled by assigning the appropriate predicate `active`. -/
theorem coordinate_membership {α : Type u} {ι : Type v}
    (F : ι → α → Prop) (active : ι → Prop) (j : α) :
    (∀ i, ¬ F i j → ¬ active i) ↔ Intersection F active j := by
  classical
  constructor
  · intro h i hi
    apply Classical.byContradiction
    intro hF
    exact h i hF hi
  · intro h i hF hi
    exact hF (h i hi)

/- Concrete source: bits 0,...,4 are [5], bit 5 is y, bit 6 is z.
   Concrete target: bits 0,...,9 are barred petals in `pairs` order,
   bits 10,...,19 are the corresponding unbarred petals; bit 20 is star. -/

def pairs : List Nat := [3, 5, 6, 9, 10, 12, 17, 18, 20, 24]

theorem pairs_exact :
    pairs = (List.range 32).filter
      (fun s => ((List.range 5).filter s.testBit).length = 2) := by decide

def smallSubsets : List Nat :=
  (List.range 32).filter (fun s => ((List.range 5).filter s.testBit).length ≤ 2)

def sourceWords : List Nat :=
  [0, 31, 63] ++ smallSubsets.flatMap (fun s => [s + 32, s + 96])

def barMask (w : Nat) : Nat :=
  (List.range 10).foldl (fun b i =>
    if w &&& pairs[i]! = pairs[i]! then b + 2 ^ i else b) 0

def decode (w : Nat) : Nat :=
  barMask w + (if w.testBit 5 then 1024 * barMask w else 0) +
    (if w.testBit 6 then 1048576 else 0)

def targetWords : List Nat :=
  [0, 1048576, 1023, 1048575] ++
    (List.range 10).flatMap (fun i => [1025 * 2 ^ i, 1025 * 2 ^ i + 1048576])

theorem source_length : sourceWords.length = 35 := by decide
theorem source_nodup : sourceWords.Nodup := by decide
theorem source_seven_labels : sourceWords.all (fun w => w < 128) = true := by decide
theorem target_length : targetWords.length = 24 := by decide
theorem target_nodup : targetWords.Nodup := by decide

/-- These two complete membership checks establish both absence of spurious
    decoded words and surjectivity onto all 24 words of H_10.  Duplicate
    preimages are intentionally permitted. -/
theorem concrete_image :
    ((sourceWords.map decode).all targetWords.contains = true) ∧
      (targetWords.all (sourceWords.map decode).contains = true) := by decide

#print axioms included_intersection_iff
#print axioms singleton_decode
#print axioms multiple_decode
#print axioms member_nonempty
#print axioms coordinate_membership
#print axioms pairs_exact
#print axioms source_length
#print axioms source_nodup
#print axioms source_seven_labels
#print axioms target_length
#print axioms target_nodup
#print axioms concrete_image

end AntichainDecodeAgent53
