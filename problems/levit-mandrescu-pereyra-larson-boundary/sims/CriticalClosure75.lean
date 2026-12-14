import Std

/-! Logical core of the capacitated critical-set closure theorem. The graph
capacity identity is proved analytically in the accompanying manuscript.
The statements below do not assume finiteness, decidability or choice. -/
namespace CriticalClosure75

variable {V : Type} 

inductive Reach (arc : V → V → Prop) : V → V → Prop where
  | refl (v : V) : Reach arc v v
  | step {u v w : V} : Reach arc u v → arc v w → Reach arc u w

def Closure (arc : V → V → Prop) (seed : V → Prop) (v : V) : Prop :=
  ∃ u, seed u ∧ Reach arc u v

def Closed (arc : V → V → Prop) (s : V → Prop) : Prop :=
  ∀ u v, s u → arc u v → s v

def Independent (edge : V → V → Prop) (s : V → Prop) : Prop :=
  ∀ u v, s u → s v → ¬ edge u v

def Avoids (bad s : V → Prop) : Prop := ∀ v, s v → ¬ bad v

def Contains (s t : V → Prop) : Prop := ∀ v, t v → s v

def Feasible (arc edge : V → V → Prop) (bad seed s : V → Prop) : Prop :=
  Contains s seed ∧ Closed arc s ∧ Independent edge s ∧ Avoids bad s

theorem closure_contains (arc : V → V → Prop) (seed : V → Prop) :
    Contains (Closure arc seed) seed := by
  intro v hv
  exact ⟨v, hv, Reach.refl v⟩

theorem closure_closed (arc : V → V → Prop) (seed : V → Prop) :
    Closed arc (Closure arc seed) := by
  intro u v hu huv
  obtain ⟨w, hw, hr⟩ := hu
  exact ⟨w, hw, Reach.step hr huv⟩

theorem reachable_mem {arc : V → V → Prop} {s : V → Prop} (hc : Closed arc s)
    {u v : V} (hr : Reach arc u v) (hu : s u) : s v := by
  induction hr with
  | refl => exact hu
  | step hreach harc ih => exact hc _ _ ih harc

theorem closure_minimal {arc : V → V → Prop} {seed s : V → Prop}
    (hs : Contains s seed) (hc : Closed arc s) : Contains s (Closure arc seed) := by
  intro v hv
  obtain ⟨u, hu, hr⟩ := hv
  exact reachable_mem hc hr (hs u hu)

theorem closure_feasible {arc edge : V → V → Prop} {bad seed s : V → Prop}
    (h : Feasible arc edge bad seed s) : Feasible arc edge bad seed (Closure arc seed) := by
  obtain ⟨hs, hc, hi, hb⟩ := h
  have hm := closure_minimal hs hc
  refine ⟨closure_contains arc seed, closure_closed arc seed, ?_, ?_⟩
  · intro u v hu hv
    exact hi u v (hm u hu) (hm v hv)
  · intro v hv
    exact hb v (hm v hv)

theorem kernel_iff {arc edge : V → V → Prop} {bad seed : V → Prop}
    (hex : ∃ s, Feasible arc edge bad seed s) (v : V) :
    Closure arc seed v ↔ ∀ s, Feasible arc edge bad seed s → s v := by
  constructor
  · intro hv s h
    exact closure_minimal h.1 h.2.1 v hv
  · intro h
    obtain ⟨s, hs⟩ := hex
    exact h (Closure arc seed) (closure_feasible hs)

def AddSeed (seed : V → Prop) (x : V) (v : V) : Prop := seed v ∨ v = x

theorem diadem_iff {arc edge : V → V → Prop} {bad seed : V → Prop} (x : V) :
    (∃ s, Feasible arc edge bad seed s ∧ s x) ↔
      Independent edge (Closure arc (AddSeed seed x)) ∧
      Avoids bad (Closure arc (AddSeed seed x)) := by
  constructor
  · intro h
    obtain ⟨s, ⟨hs, hc, hi, hb⟩, hx⟩ := h
    have hh : Contains s (AddSeed seed x) := by
      intro v hv
      cases hv with
      | inl h => exact hs v h
      | inr h => subst v; exact hx
    exact (closure_feasible (arc := arc) (edge := edge) (bad := bad) ⟨hh, hc, hi, hb⟩).2.2
  · intro h
    exact ⟨Closure arc (AddSeed seed x),
      ⟨(fun v hv => closure_contains arc (AddSeed seed x) v (Or.inl hv)),
       closure_closed arc (AddSeed seed x), h.1, h.2⟩,
      closure_contains arc (AddSeed seed x) x (Or.inr rfl)⟩

theorem closure_add_seed (arc : V → V → Prop) (seed : V → Prop) (x v : V) :
    Closure arc (AddSeed seed x) v ↔ Closure arc seed v ∨ Reach arc x v := by
  constructor
  · intro h
    obtain ⟨u, hu, hr⟩ := h
    cases hu with
    | inl h => exact Or.inl ⟨u,h,hr⟩
    | inr h => subst u; exact Or.inr hr
  · intro h
    cases h with
    | inl h => obtain ⟨u,hu,hr⟩ := h; exact ⟨u,Or.inl hu,hr⟩
    | inr h => exact ⟨x,Or.inr rfl,h⟩

-- Intersections of nonempty feasible families remain feasible.
theorem intersection_feasible {I : Type} {arc edge : V → V → Prop} {bad seed : V → Prop}
    (family : I → V → Prop) (i0 : I)
    (hf : ∀ i, Feasible arc edge bad seed (family i)) :
    Feasible arc edge bad seed (fun v => ∀ i, family i v) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro v hv i; exact (hf i).1 v hv
  · intro u v hu huv i; exact (hf i).2.1 u v (hu i) huv
  · intro u v hu hv; exact (hf i0).2.2.1 u v (hu i0) (hv i0)
  · intro v hv; exact (hf i0).2.2.2 v (hv i0)

#print axioms closure_contains
#print axioms closure_closed
#print axioms closure_minimal
#print axioms closure_feasible
#print axioms kernel_iff
#print axioms diadem_iff
#print axioms closure_add_seed
#print axioms intersection_feasible
end CriticalClosure75
