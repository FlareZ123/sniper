import Std

/-! A general proper-to-unrestricted guessing conversion. The extra observed
neighbors are any orientation cover of the edges (or an over-cover).
The strategy is formally local, and all budgets are per-vertex. -/
namespace ProperOrdinaryLift9

variable {V : Type} {q : Nat}
abbrev Coloring (V : Type) (q : Nat) := V → Fin q
abbrev Rule (V : Type) (q : Nat) := Coloring V q → V → List (Fin q)

def Local (adj : V → V → Prop) (F : Rule V q) : Prop :=
  ∀ c d v, (∀ u, adj v u → c u = d u) → F c v = F d v

def Proper (adj : V → V → Prop) (c : Coloring V q) : Prop :=
  ∀ u v, adj u v → c u ≠ c v

def Wins (adj : V → V → Prop) (a : V → Nat) (properOnly : Bool) : Prop :=
  ∃ F : Rule V q, Local adj F ∧ (∀ c v, (F c v).length ≤ a v) ∧
    ∀ c, (properOnly = true → Proper adj c) → ∃ v, c v ∈ F c v

def addObserved (F : Rule V q) (E : V → List V) : Rule V q :=
  fun c v => F c v ++ (E v).map c

theorem mapped_local (E : List V) (c d : Coloring V q)
    (h : ∀ u ∈ E, c u = d u) : E.map c = E.map d := by
  induction E with
  | nil => rfl
  | cons u us ih =>
    simp only [List.map_cons]
    rw [h u (by simp),ih (fun v hv => h v (List.mem_cons_of_mem u hv))]

/-- Assign each edge to one of its endpoints, and let that endpoint append
    the other endpoint's observed color to its ordinary guess list. -/
theorem orientation_lift (adj : V → V → Prop) (a : V → Nat) (E : V → List V)
    (hE : ∀ v u, u ∈ E v → adj v u)
    (hcover : ∀ u v, adj u v → u ∈ E v ∨ v ∈ E u)
    (h : Wins (q:=q) adj a true) :
    Wins (q:=q) adj (fun v => a v+(E v).length) false := by
  obtain ⟨F,hlocal,hcap,hwin⟩ := h
  refine ⟨addObserved F E,?_,?_,?_⟩
  · intro c d v hcd
    unfold addObserved
    rw [hlocal c d v hcd,mapped_local (E v) c d (fun u hu => hcd u (hE v u hu))]
  · intro c v
    simp only [addObserved,List.length_append,List.length_map]
    exact Nat.add_le_add_right (hcap c v) _
  · intro c _
    classical
    by_cases hp : Proper adj c
    · obtain ⟨v,hv⟩ := hwin c (fun _ => hp)
      exact ⟨v,List.mem_append.mpr (Or.inl hv)⟩
    · have hbad : ∃ u v, adj u v ∧ c u = c v := by
        apply Classical.byContradiction
        intro hn
        apply hp
        intro u v huv heq
        exact hn ⟨u,v,huv,heq⟩
      obtain ⟨u,v,huv,heq⟩ := hbad
      rcases hcover u v huv with hu|hv
      · exact ⟨v,List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨u,hu,heq⟩))⟩
      · exact ⟨u,List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨v,hv,heq.symm⟩))⟩

theorem ordinary_to_proper (adj : V → V → Prop) (a : V → Nat)
    (h : Wins (q:=q) adj a false) : Wins (q:=q) adj a true := by
  obtain ⟨F,hl,hc,hw⟩ := h
  exact ⟨F,hl,hc,fun c _ => hw c (by simp)⟩

#print axioms orientation_lift
#print axioms ordinary_to_proper
end ProperOrdinaryLift9
