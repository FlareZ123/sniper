import Std

namespace DownsetRefinement90

variable {V : Type}

/-- A rank key for a label-compatible rooted refinement of a coarse fiber.
Keys themselves are the labels of the roots, so sorting keys determines the
fine-block order. Monotonicity is required only inside each coarse block. -/
def Rooted (R : V → V → Prop) (b l g : V → Nat) : Prop :=
  (∀ x y, R x y → b x = b y → g x ≤ g y) ∧
  (∀ x, l x ≤ g x) ∧
  (∀ x, ∃ r, b r = b x ∧ R r x ∧ g r = g x ∧ l r = g x)

def Maximum (R : V → V → Prop) (b l g : V → Nat) : Prop :=
  ∀ x, (∀ y, b y = b x → R y x → l y ≤ g x) ∧
    ∃ r, b r = b x ∧ R r x ∧ l r = g x

/-- The entire compatible-root refinement condition is equivalent to taking
maximum label on each restricted principal downset. -/
theorem rooted_iff_maximum (R : V → V → Prop) (b l g : V → Nat)
    (hrefl : ∀ x, R x x) (htrans : ∀ x y z, R x y → R y z → R x z) :
    Rooted R b l g ↔ Maximum R b l g := by
  constructor
  · rintro ⟨hm,hu,hr⟩ x
    constructor
    · intro y hb hy
      exact Nat.le_trans (hu y) (hm y x hy hb)
    · obtain ⟨r,hb,hrx,_,hl⟩ := hr x
      exact ⟨r,hb,hrx,hl⟩
  · intro h
    have hm : ∀ x y, R x y → b x = b y → g x ≤ g y := by
      intro x y hxy hby
      obtain ⟨r,hbr,hrx,hl⟩ := (h x).2
      rw [← hl]
      exact (h y).1 r (hbr.trans hby) (htrans r x y hrx hxy)
    refine ⟨hm,fun x => (h x).1 x rfl (hrefl x),?_⟩
    intro x
    obtain ⟨r,hbr,hrx,hl⟩ := (h x).2
    have h1 := hm r x hrx hbr
    have h2 := (h r).1 r rfl (hrefl r)
    exact ⟨r,hbr,hrx,by omega,hl⟩

/-- A maximum key is unique without any hypothesis of distinct labels. -/
theorem maximum_unique (R : V → V → Prop) (b l g g' : V → Nat)
    (h : Maximum R b l g) (h' : Maximum R b l g') : g = g' := by
  funext x
  obtain ⟨r,hb,hr,hl⟩ := (h x).2
  obtain ⟨s,hbs,hs,hls⟩ := (h' x).2
  have h1 := (h' x).1 r hb hr
  have h2 := (h x).1 s hbs hs
  omega

/-- Injective labels force the distinguished root of every nonempty
(coarse, key) fiber to be its unique least element. -/
theorem root_is_least (R : V → V → Prop) (b l g : V → Nat)
    (hi : ∀ x y, l x = l y → x = y) (h : Rooted R b l g) (x : V) :
    ∃ r, b r = b x ∧ g r = g x ∧ l r = g x ∧
      (∀ y, b y = b x → g y = g x → R r y) ∧
      (∀ y, b y = b x → g y = g x → l y ≤ l r) := by
  obtain ⟨r,hb,hrx,hg,hl⟩ := h.2.2 x
  refine ⟨r,hb,hg,hl,?_,?_⟩
  · intro y hby hgy
    obtain ⟨s,hbs,hsy,hgs,hls⟩ := h.2.2 y
    have he : l s = l r := hls.trans (hgy.trans hl.symm)
    have he' : s = r := hi s r he
    simpa [he'] using hsy
  · intro y hby hgy
    rw [hl,← hgy]
    exact h.2.1 y

private theorem maxfold_upper (xs : List Nat) (a : Nat) (ha : a ∈ xs) :
    a ≤ xs.foldr max 0 := by
  induction xs with
  | nil => simp at ha
  | cons x xs ih =>
    simp only [List.mem_cons] at ha
    rw [List.foldr_cons]
    rcases ha with h|h
    · subst a; exact Nat.le_max_left _ _
    · exact Nat.le_trans (ih h) (Nat.le_max_right _ _)

private theorem maxfold_mem (xs : List Nat) (hne : xs ≠ []) :
    xs.foldr max 0 ∈ xs := by
  induction xs with
  | nil => contradiction
  | cons a xs ih =>
    simp only [List.foldr_cons,List.mem_cons]
    by_cases h : a ≤ xs.foldr max 0
    · rw [Nat.max_eq_right h]
      by_cases ht : xs = []
      · subst xs; simp at h; simp [h]
      · exact Or.inr (ih ht)
    · rw [Nat.max_eq_left (by omega)]
      exact Or.inl rfl

/-- Explicit finite maximum, using any complete list of vertices. -/
def key (R : V → V → Prop) [DecidableRel R] (U : List V) (b l : V → Nat) (x : V) : Nat :=
  ((U.filter (fun y => decide (b y = b x ∧ R y x))).map l).foldr max 0

theorem key_maximum (R : V → V → Prop) [DecidableRel R] (U : List V)
    (hU : ∀ x, x ∈ U) (b l : V → Nat) (hrefl : ∀ x, R x x) : Maximum R b l (key R U b l) := by
  intro x
  let xs := (U.filter (fun y => decide (b y = b x ∧ R y x))).map l
  have hmem (y : V) (hb : b y = b x) (hr : R y x) : l y ∈ xs := by
    apply List.mem_map.mpr
    exact ⟨y,List.mem_filter.mpr ⟨hU y,by simp [hb,hr]⟩,rfl⟩
  change (∀ y, b y = b x → R y x → l y ≤ xs.foldr max 0) ∧
    ∃ r, b r = b x ∧ R r x ∧ l r = xs.foldr max 0
  constructor
  · intro y hb hr; exact maxfold_upper xs (l y) (hmem y hb hr)
  · have hn : xs ≠ [] := by
      intro he
      have hh := hmem x rfl (hrefl x)
      rw [he] at hh
      simp at hh
    obtain ⟨r,hr,hl⟩ := List.mem_map.mp (maxfold_mem xs hn)
    obtain ⟨_,hbr⟩ := List.mem_filter.mp hr
    have hb : b r = b x ∧ R r x := by simpa using hbr
    exact ⟨r,hb.1,hb.2,hl⟩

/-- Existence and uniqueness of the rooted refinement for every labeling.
This is the actual canonical forward/inverse core, not a finite case test. -/
theorem unique_refinement (R : V → V → Prop) [DecidableRel R] (U : List V)
    (hU : ∀ x, x ∈ U) (b l : V → Nat) (hrefl : ∀ x, R x x)
    (htrans : ∀ x y z, R x y → R y z → R x z) :
    ∃ g, Rooted R b l g ∧ ∀ g', Rooted R b l g' → g' = g := by
  let g := key R U b l
  have h := key_maximum R U hU b l hrefl
  refine ⟨g,(rooted_iff_maximum R b l g hrefl htrans).mpr h,?_⟩
  intro g' hg'
  exact maximum_unique R b l g' g ((rooted_iff_maximum R b l g' hrefl htrans).mp hg') h

/-- Represent a refined labeled object as labels and their root keys.
With injective labels, fibers are rooted by root_is_least; the key order
is exactly the Cons condition after the root is serialized last. -/
structure Refined (R : V → V → Prop) (b : V → Nat) where
  label : V → Nat
  key : V → Nat
  valid : Rooted R b label key

def forward (R : V → V → Prop) [DecidableRel R] (U : List V) (hU : ∀ x, x ∈ U)
    (b : V → Nat) (hrefl : ∀ x, R x x)
    (htrans : ∀ x y z, R x y → R y z → R x z) (l : V → Nat) : Refined R b :=
  ⟨l,key R U b l,(rooted_iff_maximum R b l (key R U b l) hrefl htrans).mpr
    (key_maximum R U hU b l hrefl)⟩

def backward (R : V → V → Prop) (b : V → Nat) (f : Refined R b) : V → Nat := f.label

theorem backward_forward (R : V → V → Prop) [DecidableRel R] (U : List V) (hU : ∀ x, x ∈ U)
    (b : V → Nat) (hrefl : ∀ x, R x x)
    (htrans : ∀ x y z, R x y → R y z → R x z) (l : V → Nat) :
    backward R b (forward R U hU b hrefl htrans l) = l := rfl

theorem forward_backward (R : V → V → Prop) [DecidableRel R] (U : List V) (hU : ∀ x, x ∈ U)
    (b : V → Nat) (hrefl : ∀ x, R x x)
    (htrans : ∀ x y z, R x y → R y z → R x z) (f : Refined R b) :
    forward R U hU b hrefl htrans (backward R b f) = f := by
  cases f with
  | mk l g h =>
    have he := maximum_unique R b l (key R U b l) g (key_maximum R U hU b l hrefl)
      ((rooted_iff_maximum R b l g hrefl htrans).mp h)
    cases he
    rfl

#print axioms rooted_iff_maximum
#print axioms maximum_unique
#print axioms root_is_least
#print axioms key_maximum
#print axioms unique_refinement
#print axioms backward_forward
#print axioms forward_backward
end DownsetRefinement90
