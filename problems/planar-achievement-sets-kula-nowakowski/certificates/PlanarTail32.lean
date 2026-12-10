import Std

/- The exact topological core of the regular-closedness proof. No Mathlib,
   custom axioms, or unproved lemmas. Sets are predicates, interior/closure
   are defined by open neighborhoods. Only finite-intersection and whole-space
   openness are needed for the argument. -/
namespace PlanarTail32
universe u
abbrev Set (X : Type u) := X → Prop

def Sub {X : Type u} (s t : Set X) : Prop := ∀ x, s x → t x

def inter {X : Type u} (s t : Set X) : Set X := fun x => s x ∧ t x

def compl {X : Type u} (s : Set X) : Set X := fun x => ¬ s x

def unionList {X : Type u} (l : List (Set X)) : Set X :=
  fun x => ∃ s ∈ l, s x

structure Opens (X : Type u) where
  isOpen : Set X → Prop
  univ : isOpen (fun _ => True)
  intersect : ∀ s t, isOpen s → isOpen t → isOpen (inter s t)

variable {X : Type u} (T : Opens X)

def interior (s : Set X) : Set X :=
  fun x => ∃ U, T.isOpen U ∧ U x ∧ Sub U s

def closure (s : Set X) : Set X :=
  fun x => ∀ U, T.isOpen U → U x → ∃ y, U y ∧ s y

def closed (s : Set X) : Prop := T.isOpen (compl s)

def hasInterior (s : Set X) : Prop := ∃ x, interior T s x

def regularClosed (s : Set X) : Prop := ∀ x, s x ↔ closure T (interior T s) x

def nowhereDense (s : Set X) : Prop := ¬ hasInterior T (closure T s)

theorem interior_sub {s : Set X} : Sub (interior T s) s := by
  intro x hx
  obtain ⟨U, _, hUx, hUs⟩ := hx
  exact hUs x hUx

theorem interior_mono {s t : Set X} (h : Sub s t) :
    Sub (interior T s) (interior T t) := by
  intro x hx
  obtain ⟨U, hU, hUx, hUs⟩ := hx
  exact ⟨U, hU, hUx, fun y hy => h y (hUs y hy)⟩

theorem closure_closed {s : Set X} (hc : closed T s) :
    ∀ x, closure T s x ↔ s x := by
  intro x
  constructor
  · intro hx
    classical
    apply Classical.byContradiction
    intro hn
    obtain ⟨y, hy, hys⟩ := hx (compl s) hc hn
    exact hy hys
  · intro hx U _ hUx
    exact ⟨x, hUx, hx⟩

theorem closure_mono {s t : Set X} (h : Sub s t) :
    Sub (closure T s) (closure T t) := by
  intro x hx U hU hUx
  obtain ⟨y, hy, hys⟩ := hx U hU hUx
  exact ⟨y, hy, h y hys⟩

/- Constructively in the list length, find an open point outside every piece.
   Classical reasoning only for selecting a point outside one empty-interior
   piece. The list is arbitrary; no bound on its length is assumed. -/
theorem finite_avoid (l : List (Set X))
    (hc : ∀ s ∈ l, closed T s)
    (hn : ∀ s ∈ l, ¬ hasInterior T s)
    (U : Set X) (hU : T.isOpen U) (hne : ∃ x, U x) :
    ∃ y, U y ∧ ¬ unionList l y := by
  induction l generalizing U with
  | nil =>
    obtain ⟨y, hy⟩ := hne
    exact ⟨y, hy, by simp [unionList]⟩
  | cons s l ih =>
    have hs : closed T s := hc s (by simp)
    have hn' : ¬ hasInterior T s := hn s (by simp)
    have hne' : ∃ x, inter U (compl s) x := by
      classical
      apply Classical.byContradiction
      intro h
      apply hn'
      obtain ⟨x, hx⟩ := hne
      refine ⟨x, U, hU, hx, ?_⟩
      intro y hy
      apply Classical.byContradiction
      intro hys
      exact h ⟨y, hy, hys⟩
    obtain ⟨y, hy, hyl⟩ := ih (fun t ht => hc t (by simp [ht]))
      (fun t ht => hn t (by simp [ht])) (inter U (compl s))
      (T.intersect U (compl s) hU hs) hne'
    refine ⟨y, hy.1, ?_⟩
    intro h
    obtain ⟨t, ht, hty⟩ := h
    rcases List.mem_cons.mp ht with hts | htl
    · subst t
      exact hy.2 hty
    · exact hyl ⟨t, htl, hty⟩

theorem finite_union_interior (l : List (Set X))
    (hc : ∀ s ∈ l, closed T s)
    (hi : hasInterior T (unionList l)) :
    ∃ s ∈ l, hasInterior T s := by
  classical
  apply Classical.byContradiction
  intro h
  have hn : ∀ s ∈ l, ¬ hasInterior T s := by
    intro s hs hi'
    exact h ⟨s, hs, hi'⟩
  obtain ⟨x, U, hU, hUx, hSub⟩ := hi
  obtain ⟨y, hy, hny⟩ := finite_avoid T l hc hn U hU ⟨x, hUx⟩
  exact hny (hSub y hy)

/- Explicit homeomorphism rather than assuming interior equality. -/
structure OpenIso where
  forward : X → X
  inverse : X → X
  left_inv : ∀ x, inverse (forward x) = x
  right_inv : ∀ x, forward (inverse x) = x
  pre_forward : ∀ U, T.isOpen U → T.isOpen (fun x => U (forward x))
  pre_inverse : ∀ U, T.isOpen U → T.isOpen (fun x => U (inverse x))

def image (f : OpenIso T) (s : Set X) : Set X := fun x => s (f.inverse x)

theorem image_closed (f : OpenIso T) {s : Set X} (hc : closed T s) :
    closed T (image T f s) := by
  exact f.pre_inverse (compl s) hc

theorem image_interior_iff (f : OpenIso T) (s : Set X) :
    hasInterior T (image T f s) ↔ hasInterior T s := by
  constructor
  · intro h
    obtain ⟨x, U, hU, hUx, hSub⟩ := h
    refine ⟨f.inverse x, (fun y => U (f.forward y)), f.pre_forward U hU, ?_, ?_⟩
    · simpa only [f.right_inv] using hUx
    · intro y hy
      have h := hSub (f.forward y) hy
      change s (f.inverse (f.forward y)) at h
      simpa only [f.left_inv] using h
  · intro h
    obtain ⟨x, U, hU, hUx, hSub⟩ := h
    refine ⟨f.forward x, (fun y => U (f.inverse y)), f.pre_inverse U hU, ?_, ?_⟩
    · simpa only [f.left_inv] using hUx
    · intro y hy
      exact hSub (f.inverse y) hy

/- The principal result: exact finite covers by homeomorphic closed tail
   pieces, one arbitrarily small piece at every point. It is not assumed that
   the ambient space is metrizable or Baire, nor that any piece has interior. -/
theorem shrinking_cover_regular_or_nowhere_dense
    (A : Set X) (hA : closed T A)
    (tail : Nat → Set X) (maps : Nat → List (OpenIso T))
    (hc : ∀ n, closed T (tail n))
    (cover : ∀ n x, A x ↔ unionList ((maps n).map (fun f => image T f (tail n))) x)
    (shrink : ∀ x U, A x → T.isOpen U → U x →
      ∃ n, ∃ f ∈ maps n, image T f (tail n) x ∧ Sub (image T f (tail n)) U) :
    regularClosed T A ∨ nowhereDense T A := by
  classical
  by_cases hi : hasInterior T A
  · left
    have allTails : ∀ n, hasInterior T (tail n) := by
      intro n
      let pieces := (maps n).map (fun f => image T f (tail n))
      have hp : hasInterior T (unionList pieces) := by
        obtain ⟨x, U, hU, hUx, hSub⟩ := hi
        exact ⟨x, U, hU, hUx, fun y hy => (cover n y).mp (hSub y hy)⟩
      have hcp : ∀ p ∈ pieces, closed T p := by
        intro p hp'
        obtain ⟨f, _, rfl⟩ := List.mem_map.mp hp'
        exact image_closed T f (hc n)
      obtain ⟨p, hp', hpi⟩ := finite_union_interior T pieces hcp hp
      obtain ⟨f, _, rfl⟩ := List.mem_map.mp hp'
      exact (image_interior_iff T f (tail n)).mp hpi
    intro x
    constructor
    · intro hx U hU hUx
      obtain ⟨n, f, hf, _, hSub⟩ := shrink x U hx hU hUx
      obtain ⟨y, hy⟩ := (image_interior_iff T f (tail n)).mpr (allTails n)
      have hyA : interior T A y := interior_mono T
        (fun z hz => (cover n z).mpr ⟨image T f (tail n), List.mem_map.mpr ⟨f, hf, rfl⟩, hz⟩) y hy
      exact ⟨y, hSub y (interior_sub T y hy), hyA⟩
    · intro hx
      exact (closure_closed T hA x).mp (closure_mono T (interior_sub T) x hx)
  · right
    intro h
    obtain ⟨x, U, hU, hUx, hSub⟩ := h
    exact hi ⟨x, U, hU, hUx, fun y hy => (closure_closed T hA y).mp (hSub y hy)⟩

/- The product-topology core of the P-sum obstruction. The input digit
   type is arbitrary. Continuity means finite-prefix stability; every
   single-coordinate change gives a different output. In the source the
   latter follows exactly from a_n != 0 and distinct real digits. -/
def imageDigits {D : Type u} (f : (Nat → D) → X) : Set X := fun x => ∃ a, f a = x

def isolatedIn (s : Set X) (x : X) : Prop :=
  s x ∧ ∃ U, T.isOpen U ∧ U x ∧ ∀ y, U y → s y → y = x

theorem digit_image_no_isolated {D : Type u} (f : (Nat → D) → X)
    (different : ∀ d : D, ∃ d', d' ≠ d)
    (continuous : ∀ a U, T.isOpen U → U (f a) →
      ∃ n : Nat, ∀ b : Nat → D, (∀ j, j < n → b j = a j) → U (f b))
    (separate : ∀ a b : Nat → D, ∀ n : Nat,
      b n ≠ a n → (∀ j, j ≠ n → b j = a j) → f b ≠ f a) :
    ∀ x, ¬ isolatedIn T (imageDigits f) x := by
  intro x hx
  obtain ⟨⟨a, ha⟩, U, hU, hUx, hiso⟩ := hx
  subst x
  obtain ⟨n, hn⟩ := continuous a U hU hUx
  obtain ⟨d, hd⟩ := different (a n)
  let b : Nat → D := fun j => if j = n then d else a j
  have hn' : b n ≠ a n := by simpa [b] using hd
  have hother : ∀ j, j ≠ n → b j = a j := by
    intro j hj
    simp [b, hj]
  have hUb : U (f b) := hn b (fun j hj => hother j (Nat.ne_of_lt hj))
  exact (separate a b n hn' hother) (hiso (f b) hUb ⟨b, rfl⟩)

#print axioms PlanarTail32.finite_avoid
#print axioms PlanarTail32.finite_union_interior
#print axioms PlanarTail32.image_closed
#print axioms PlanarTail32.image_interior_iff
#print axioms PlanarTail32.shrinking_cover_regular_or_nowhere_dense
#print axioms PlanarTail32.digit_image_no_isolated
end PlanarTail32
