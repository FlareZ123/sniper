import Std
namespace AndCompression47

/-- An abstract least closure under all the already fixed rules. -/
abbrev SetOf (V : Type) := V → Prop
def Subset {V : Type} (a b : SetOf V) : Prop := ∀ x, a x → b x
structure Closure (V : Type) where
  C : SetOf V → SetOf V
  ext : ∀ s, Subset s (C s)
  mono : ∀ s t, Subset s t → Subset (C s) (C t)
  idem : ∀ s, Subset (C (C s)) (C s)

variable {V : Type}
def AugmentedClosed (cl : Closure V) (base : SetOf V) (a : V)
    (trigger : SetOf V → Prop) (s : SetOf V) : Prop :=
  Subset base s ∧ Subset (cl.C s) s ∧ (trigger s → s a)
def LeastAugmented (cl : Closure V) (base : SetOf V) (a : V)
    (trigger : SetOf V → Prop) (s : SetOf V) : Prop :=
  AugmentedClosed cl base a trigger s ∧
  ∀ t, AugmentedClosed cl base a trigger t → Subset s t

def addTarget (base : SetOf V) (a : V) : SetOf V := fun x => base x ∨ x=a

theorem base_closure_subset (cl : Closure V) (base t : SetOf V)
    (hbase : Subset base t) (hclosed : Subset (cl.C t) t) :
    Subset (cl.C base) t := by
  intro x hx
  exact hclosed x (cl.mono base t hbase x hx)

theorem inactive_closure (cl : Closure V) (base : SetOf V) (a : V)
    (trigger : SetOf V → Prop) (h : ¬trigger (cl.C base)) :
    LeastAugmented cl base a trigger (cl.C base) := by
  refine ⟨⟨cl.ext base,cl.idem base,?_⟩,?_⟩
  · intro ht; exact False.elim (h ht)
  · intro t ht; exact base_closure_subset cl base t ht.1 ht.2.1

theorem active_closure (cl : Closure V) (base : SetOf V) (a : V)
    (trigger : SetOf V → Prop)
    (mon : ∀ s t, Subset s t → trigger s → trigger t)
    (h : trigger (cl.C base)) :
    LeastAugmented cl base a trigger (cl.C (addTarget base a)) := by
  refine ⟨⟨?_,cl.idem _,?_⟩,?_⟩
  · intro x hx; exact cl.ext _ x (Or.inl hx)
  · intro _; exact cl.ext _ a (Or.inr rfl)
  · intro t ht
    have hb := base_closure_subset cl base t ht.1 ht.2.1
    have ha : t a := ht.2.2 (mon _ _ hb h)
    apply base_closure_subset cl _ t _ ht.2.1
    intro x hx
    rcases hx with hx | hx
    · exact ht.1 x hx
    · simpa [hx] using ha

theorem least_augmented_unique (cl : Closure V) (base : SetOf V) (a : V)
    (trigger : SetOf V → Prop) (s t : SetOf V)
    (hs : LeastAugmented cl base a trigger s) (ht : LeastAugmented cl base a trigger t) :
    ∀ x, s x ↔ t x := by
  intro x; exact ⟨hs.2 t ht.1 x,ht.2 s hs.1 x⟩

-- A group of selected reverse edges into a has an OR trigger;
-- replacing the whole group with one selected conjunction uses AND.
def ORTrigger (src : List V) (s : SetOf V) : Prop := ∃ x, x ∈ src ∧ s x
def ANDTrigger (src : List V) (s : SetOf V) : Prop := ∀ x, x ∈ src → s x

theorem or_mon (src : List V) : ∀ s t, Subset s t → ORTrigger src s → ORTrigger src t := by
  intro s t h hs
  obtain ⟨x,hx,hxs⟩ := hs
  exact ⟨x,hx,h x hxs⟩

theorem and_mon (src : List V) : ∀ s t, Subset s t → ANDTrigger src s → ANDTrigger src t := by
  intro s t h hs x hx
  exact h x (hs x hx)

def ie {α : Type} : List α → (List α → Int) → Int
  | [], f => f []
  | a::as, f => ie as f - ie as (fun s => f (a::s))

theorem ie_const {α : Type} (l : List α) (c : Int) :
    ie l (fun _ => c) = if l.isEmpty then c else 0 := by
  cases l with
  | nil => rfl
  | cons a as => simp [ie]

/-- Exact OR-to-AND signed compression of arbitrary nonempty source groups.
    c0 and c1 can be any integer-valued observable of the two closures. -/
theorem ie_any {α : Type} (l : List α) (p : α → Bool) (c0 c1 : Int) :
    ie l (fun s => if s.any p then c1 else c0) =
      if l.isEmpty then c0 else if l.all p then c0-c1 else 0 := by
  induction l with
  | nil => rfl
  | cons a as ih =>
    cases ha : p a with
    | false => simp [ie,List.any_cons,List.all_cons,ha]
    | true =>
      simp only [ie,List.any_cons,List.all_cons,ha,Bool.true_or,Bool.true_and,
        List.isEmpty_cons, Bool.false_eq_true, ite_false, ite_true]
      rw [ih,ie_const]
      cases as <;> simp

theorem group_compression {α : Type} (l : List α) (hne : l.isEmpty=false)
    (p : α → Bool) (c0 c1 : Int) :
    ie l (fun s => if s.any p then c1 else c0) =
      c0 - (if l.all p then c1 else c0) := by
  rw [ie_any,hne]
  cases h : l.all p <;> simp

#print axioms base_closure_subset
#print axioms inactive_closure
#print axioms active_closure
#print axioms least_augmented_unique
#print axioms or_mon
#print axioms and_mon
#print axioms ie_const
#print axioms ie_any
#print axioms group_compression
end AndCompression47
