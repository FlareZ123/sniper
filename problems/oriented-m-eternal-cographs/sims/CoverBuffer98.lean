import Std

/- A simultaneous-move strategy on the subdivision of an arbitrary directed
   graph. The original graph may contain extra edges, which are never used. -/
namespace CoverBuffer98

universe u v
variable {C : Type u} {E : Type v}
variable (tail head : E → C)

structure Buffer where
  pick : C → E
  atHead : ∀ c, head (pick c) = c

def placement (b : Buffer head) : Sum C C → Sum C E
  | .inl c => .inl c
  | .inr c => .inr (b.pick c)

def Legal (x y : Sum C E) : Prop :=
  x = y ∨ match x, y with
  | .inl c, .inr e => tail e = c
  | .inr e, .inl c => head e = c
  | _, _ => False

theorem pick_injective (b : Buffer head) : Function.Injective b.pick := by
  intro a c h
  have h' := congrArg head h
  simpa only [b.atHead] using h'

theorem placement_injective (b : Buffer head) : Function.Injective (placement head b) := by
  intro a c h
  cases a <;> cases c <;> simp [placement] at h ⊢
  · exact h
  · exact pick_injective head b h

/- A directed cycle is represented by its permutation of the vertices used.
   Outside the cycle the permutation can be arbitrary, but preserves S. -/
structure Cycle where
  on : C → Prop
  next : C → C
  prev : C → C
  leftInv : ∀ c, prev (next c) = c
  rightInv : ∀ c, next (prev c) = c
  nextOn : ∀ c, on c → on (next c)
  prevOn : ∀ c, on c → on (prev c)
  arc : C → E
  arcTail : ∀ c, on c → tail (arc c) = c
  arcHead : ∀ c, on c → head (arc c) = next c

noncomputable def after (b : Buffer head) (z : Cycle tail head) : Buffer head := by
  classical
  refine ⟨fun c => if z.on c then z.arc (z.prev c) else b.pick c, ?_⟩
  intro c
  by_cases hc : z.on c
  · simp only [if_pos hc]
    rw [z.arcHead _ (z.prevOn c hc), z.rightInv]
  · simp only [if_neg hc, b.atHead]

noncomputable def relabel (z : Cycle tail head) : Sum C C → Sum C C := by
  classical
  exact fun g => match g with
    | .inl c => if z.on c then .inr (z.next c) else .inl c
    | .inr c => if z.on c then .inl c else .inr c

noncomputable def unlabel (z : Cycle tail head) : Sum C C → Sum C C := by
  classical
  exact fun g => match g with
    | .inl c => if z.on c then .inr c else .inl c
    | .inr c => if z.on c then .inl (z.prev c) else .inr c

theorem unlabel_relabel (z : Cycle tail head) (g : Sum C C) :
    unlabel tail head z (relabel tail head z g) = g := by
  classical
  cases g with
  | inl c =>
    by_cases hc : z.on c
    · have hnc := z.nextOn c hc
      simp [relabel, unlabel, hc, hnc, z.leftInv]
    · simp [relabel, unlabel, hc]
  | inr c =>
    by_cases hc : z.on c <;> simp [relabel, unlabel, hc]

theorem relabel_unlabel (z : Cycle tail head) (g : Sum C C) :
    relabel tail head z (unlabel tail head z g) = g := by
  classical
  cases g with
  | inl c => by_cases hc : z.on c <;> simp [relabel, unlabel, hc]
  | inr c =>
    by_cases hc : z.on c
    · have hpc := z.prevOn c hc
      simp [relabel, unlabel, hc, hpc, z.rightInv]
    · simp [relabel, unlabel, hc]

theorem relabel_bijective (z : Cycle tail head) :
    Function.Injective (relabel tail head z) ∧ Function.Surjective (relabel tail head z) := by
  constructor
  · intro a b h
    have h' := congrArg (unlabel tail head z) h
    simpa only [unlabel_relabel] using h'
  · intro b
    exact ⟨unlabel tail head z b, relabel_unlabel tail head z b⟩

theorem step_legal (b : Buffer head) (z : Cycle tail head) (g : Sum C C) :
    Legal tail head (placement head b g)
      (placement head (after tail head b z) (relabel tail head z g)) := by
  classical
  cases g with
  | inl c =>
    by_cases hc : z.on c
    · have hnc := z.nextOn c hc
      simp [Legal, placement, relabel, after, hc, hnc, z.leftInv, z.arcTail c hc]
    · simp [Legal, placement, relabel, hc]
  | inr c =>
    by_cases hc : z.on c
    · simp [Legal, placement, relabel, hc, b.atHead]
    · simp [Legal, placement, relabel, after, hc]

theorem step_hits (b : Buffer head) (z : Cycle tail head) (c : C) (hc : z.on c) :
    placement head (after tail head b z) (relabel tail head z (.inl c)) =
      Sum.inr (z.arc c) := by
  classical
  have hnc := z.nextOn c hc
  simp [placement, relabel, after, hc, hnc, z.leftInv]

def Closed (W : (Sum C C → Sum C E) → Prop) : Prop :=
  (∃ p, W p) ∧
  (∀ p, W p → Function.Injective p) ∧
  ∀ p, W p → ∀ a, (∀ g, p g ≠ a) →
    ∃ q, W q ∧ ∃ f : Sum C C → Sum C C,
      (Function.Injective f ∧ Function.Surjective f) ∧
      (∀ g, Legal tail head (p g) (q (f g))) ∧
      (∃ g, q (f g) = a)

/-- One guard on each cover vertex and one on an incoming subdivided arc.
    If every attackable edge lies on a cycle and each cover vertex has an
    incoming edge, there is a nonempty closed family of injective placements.
    The destination relabeling is a bijection: no two guards collide. -/
theorem shared_cycle_buffers
    (initial : Buffer head)
    (cycles : ∀ e : E, ∃ z : Cycle tail head, ∃ c, z.on c ∧ z.arc c = e) :
    ∃ W, Closed tail head W := by
  let W : (Sum C C → Sum C E) → Prop := fun p => ∃ b : Buffer head, p = placement head b
  refine ⟨W, ?_, ?_, ?_⟩
  · exact ⟨placement head initial, initial, rfl⟩
  · intro p hp
    obtain ⟨b, rfl⟩ := hp
    exact placement_injective head b
  · intro p hp a ha
    obtain ⟨b, rfl⟩ := hp
    cases a with
    | inl c => exact False.elim (ha (.inl c) rfl)
    | inr e =>
      obtain ⟨z, c, hc, he⟩ := cycles e
      refine ⟨placement head (after tail head b z), ⟨after tail head b z, rfl⟩,
        relabel tail head z, relabel_bijective tail head z, step_legal tail head b z, ?_⟩
      exact ⟨.inl c, (step_hits tail head b z c hc).trans (congrArg Sum.inr he)⟩

end CoverBuffer98

#print axioms CoverBuffer98.pick_injective
#print axioms CoverBuffer98.placement_injective
#print axioms CoverBuffer98.relabel_bijective
#print axioms CoverBuffer98.step_legal
#print axioms CoverBuffer98.step_hits
#print axioms CoverBuffer98.shared_cycle_buffers
