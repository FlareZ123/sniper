import Std
namespace WeightedDownset115

variable {V T : Type}

-- T is the finite set of tickets; owner : T → V is onto. A label
-- assignment on tickets is injective, so each attained maximum specifies
-- one distinguished ticket, whose owner is a least vertex of the fiber.
def Maximum (R : V → V → Prop) (b : V → Nat) (owner : T → V)
    (l : T → Nat) (g : V → Nat) : Prop :=
  ∀ x, (∀ a, b (owner a) = b x → R (owner a) x → l a ≤ g x) ∧
    ∃ a, b (owner a) = b x ∧ R (owner a) x ∧ l a = g x

def Rooted (R : V → V → Prop) (b : V → Nat) (owner : T → V)
    (l : T → Nat) (g : V → Nat) : Prop :=
  (∀ x y, R x y → b x = b y → g x ≤ g y) ∧
  (∀ a, l a ≤ g (owner a)) ∧
  (∀ x, ∃ a, b (owner a) = b x ∧ R (owner a) x ∧
    g (owner a) = g x ∧ l a = g x)

theorem rooted_iff_maximum (R : V → V → Prop) (b : V → Nat)
    (owner : T → V) (l : T → Nat) (g : V → Nat)
    (hrefl : ∀ x, R x x) (htrans : ∀ x y z, R x y → R y z → R x z) :
    Rooted R b owner l g ↔ Maximum R b owner l g := by
  constructor
  · rintro ⟨hm,hu,hr⟩ x
    constructor
    · intro a hb ha
      exact Nat.le_trans (hu a) (hm (owner a) x ha hb)
    · obtain ⟨a,hb,ha,_,hl⟩ := hr x
      exact ⟨a,hb,ha,hl⟩
  · intro h
    have hm : ∀ x y, R x y → b x = b y → g x ≤ g y := by
      intro x y hxy hby
      obtain ⟨a,hba,hax,hl⟩ := (h x).2
      rw [← hl]
      exact (h y).1 a (hba.trans hby) (htrans (owner a) x y hax hxy)
    refine ⟨hm,fun a => (h (owner a)).1 a rfl (hrefl (owner a)),?_⟩
    intro x
    obtain ⟨a,hba,hax,hl⟩ := (h x).2
    have h1 := hm (owner a) x hax hba
    have h2 := (h (owner a)).1 a rfl (hrefl (owner a))
    exact ⟨a,hba,hax,by omega,hl⟩

theorem maximum_unique (R : V → V → Prop) (b : V → Nat) (owner : T → V)
    (l : T → Nat) (g g' : V → Nat)
    (h : Maximum R b owner l g) (h' : Maximum R b owner l g') : g = g' := by
  funext x
  obtain ⟨a,hba,hax,hl⟩ := (h x).2
  obtain ⟨a',hba',hax',hl'⟩ := (h' x).2
  have h1 := (h' x).1 a hba hax
  have h2 := (h x).1 a' hba' hax'
  omega

theorem unique_max_ticket (R : V → V → Prop) (b : V → Nat) (owner : T → V)
    (l : T → Nat) (g : V → Nat) (hi : ∀ a a', l a = l a' → a = a')
    (h : Rooted R b owner l g) (x : V) :
    ∃ a, b (owner a) = b x ∧ g (owner a) = g x ∧ l a = g x ∧
      (∀ y, b y = b x → g y = g x → R (owner a) y) ∧
      (∀ a', b (owner a') = b x → g (owner a') = g x → l a' ≤ l a) ∧
      (∀ a', l a' = g x → a' = a) := by
  obtain ⟨a,hb,ha,hg,hl⟩ := h.2.2 x
  refine ⟨a,hb,hg,hl,?_,?_,?_⟩
  · intro y hby hgy
    obtain ⟨a',hb',ha',hg',hl'⟩ := h.2.2 y
    have he : a' = a := hi a' a (hl'.trans (hgy.trans hl.symm))
    simpa [he] using ha'
  · intro a' hba' hga'
    rw [hl,← hga']
    exact h.2.1 a'
  · intro a' ha'
    exact hi a' a (ha'.trans hl.symm)

-- The root of a finite poset fiber is unique by antisymmetry, even though
-- the maximum-ticket argument above needs only reflexivity/transitivity.
theorem least_owner_unique (R : V → V → Prop) (b g : V → Nat)
    (anti : ∀ x y, R x y → R y x → x = y) (x r s : V)
    (hrb : b r = b x) (hrg : g r = g x)
    (hsb : b s = b x) (hsg : g s = g x)
    (hr : ∀ y, b y = b x → g y = g x → R r y)
    (hs : ∀ y, b y = b x → g y = g x → R s y) : r = s :=
  anti r s (hr s hsb hsg) (hs r hrb hrg)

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

-- Explicit computation on a complete list of tickets.
def key (R : V → V → Prop) [DecidableRel R] (U : List T) (b : V → Nat)
    (owner : T → V) (l : T → Nat) (x : V) : Nat :=
  ((U.filter (fun a => decide (b (owner a) = b x ∧ R (owner a) x))).map l).foldr max 0

theorem key_maximum (R : V → V → Prop) [DecidableRel R] (U : List T)
    (hU : ∀ a, a ∈ U) (b : V → Nat) (owner : T → V)
    (onto : ∀ x, ∃ a, owner a = x) (l : T → Nat)
    (hrefl : ∀ x, R x x) : Maximum R b owner l (key R U b owner l) := by
  intro x
  let xs := (U.filter (fun a => decide (b (owner a) = b x ∧ R (owner a) x))).map l
  have hmem (a : T) (hb : b (owner a) = b x) (hr : R (owner a) x) : l a ∈ xs := by
    apply List.mem_map.mpr
    exact ⟨a,List.mem_filter.mpr ⟨hU a,by simp [hb,hr]⟩,rfl⟩
  change (∀ a, b (owner a) = b x → R (owner a) x → l a ≤ xs.foldr max 0) ∧
    ∃ a, b (owner a) = b x ∧ R (owner a) x ∧ l a = xs.foldr max 0
  constructor
  · intro a hb hr; exact maxfold_upper xs (l a) (hmem a hb hr)
  · have hn : xs ≠ [] := by
      intro he
      obtain ⟨a,ha⟩ := onto x
      have hh := hmem a (by rw [ha]) (by rw [ha]; exact hrefl x)
      rw [he] at hh
      simp at hh
    obtain ⟨a,ha,hl⟩ := List.mem_map.mp (maxfold_mem xs hn)
    obtain ⟨_,hbr⟩ := List.mem_filter.mp ha
    have hb : b (owner a) = b x ∧ R (owner a) x := by simpa using hbr
    exact ⟨a,hb.1,hb.2,hl⟩

-- Explicit forward and backward maps on a ticket labeling and its
-- compatible rooted key, retaining the ticket identities (the mark).
structure Refined (R : V → V → Prop) (b : V → Nat) (owner : T → V) where
  label : T → Nat
  key : V → Nat
  valid : Rooted R b owner label key

def forward (R : V → V → Prop) [DecidableRel R] (U : List T) (hU : ∀ a, a ∈ U)
    (b : V → Nat) (owner : T → V) (onto : ∀ x, ∃ a, owner a = x)
    (hrefl : ∀ x, R x x) (htrans : ∀ x y z, R x y → R y z → R x z)
    (l : T → Nat) : Refined R b owner :=
  ⟨l,key R U b owner l,(rooted_iff_maximum R b owner l (key R U b owner l) hrefl htrans).mpr
    (key_maximum R U hU b owner onto l hrefl)⟩

def backward (R : V → V → Prop) (b : V → Nat) (owner : T → V)
    (f : Refined R b owner) : T → Nat := f.label

theorem backward_forward (R : V → V → Prop) [DecidableRel R] (U : List T)
    (hU : ∀ a, a ∈ U) (b : V → Nat) (owner : T → V)
    (onto : ∀ x, ∃ a, owner a = x) (hrefl : ∀ x, R x x)
    (htrans : ∀ x y z, R x y → R y z → R x z) (l : T → Nat) :
    backward R b owner (forward R U hU b owner onto hrefl htrans l) = l := rfl

theorem forward_backward (R : V → V → Prop) [DecidableRel R] (U : List T)
    (hU : ∀ a, a ∈ U) (b : V → Nat) (owner : T → V)
    (onto : ∀ x, ∃ a, owner a = x) (hrefl : ∀ x, R x x)
    (htrans : ∀ x y z, R x y → R y z → R x z) (f : Refined R b owner) :
    forward R U hU b owner onto hrefl htrans (backward R b owner f) = f := by
  cases f with
  | mk l g h =>
    have he := maximum_unique R b owner l (key R U b owner l) g
      (key_maximum R U hU b owner onto l hrefl)
      ((rooted_iff_maximum R b owner l g hrefl htrans).mp h)
    cases he
    rfl

#print axioms rooted_iff_maximum
#print axioms maximum_unique
#print axioms unique_max_ticket
#print axioms least_owner_unique
#print axioms key_maximum
#print axioms backward_forward
#print axioms forward_backward
end WeightedDownset115
