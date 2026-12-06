import Std

namespace MixedBranching23

-- Physical arcs have identities, so deleting one does not delete a parallel arc.
structure Digraph (V E : Type) where
  tail : E → V
  head : E → V

inductive Reach {V : Type} (R : V → V → Prop) (s : V) : V → Prop where
  | refl : Reach R s s
  | snoc : Reach R s u → R u v → Reach R s v

namespace Reach
 theorem trans {V : Type} {R : V → V → Prop} {s u v : V}
    (h : Reach R s u) (k : Reach R u v) : Reach R s v := by
  induction k with
  | refl => exact h
  | snoc _ hstep ih => exact .snoc ih hstep
 theorem map {V W : Type} {R : V → V → Prop} {S : W → W → Prop}
    (f : V → W) (h : ∀ u v, R u v → Reach S (f u) (f v))
    {s t : V} (p : Reach R s t) : Reach S (f s) (f t) := by
  induction p with
  | refl => exact .refl
  | snoc _ hstep ih => exact trans ih (h _ _ hstep)
 theorem invariant {V : Type} {R : V → V → Prop} {s t : V} (P : V → Prop)
    (hs : P s) (h : ∀ u v, R u v → P u → P v) (p : Reach R s t) : P t := by
  induction p with
  | refl => exact hs
  | snoc _ hstep ih => exact h _ _ hstep ih
 theorem monotone_rank {V : Type} {R : V → V → Prop} (r : V → Nat)
    (h : ∀ u v, R u v → r u < r v) {s t : V} (p : Reach R s t) : r s ≤ r t := by
  induction p with
  | refl => exact Nat.le_refl _
  | snoc _ hstep ih => exact Nat.le_trans ih (Nat.le_of_lt (h _ _ hstep))
end Reach

namespace Digraph
 def step (D : Digraph V E) (I : E → Prop) (u v : V) : Prop :=
  ∃ e, I e ∧ D.tail e = u ∧ D.head e = v
 def weak (D : Digraph V E) (I : E → Prop) (u v : V) : Prop :=
  D.step I u v ∨ D.step I v u
 def incoming (D : Digraph V E) (I : E → Prop) (v : V) (e : E) : Prop :=
  I e ∧ D.head e = v
 def parent (D : Digraph V E) (I : E → Prop) (s : V) : Prop :=
  (∀ e, ¬ D.incoming I s e) ∧
  ∀ v, v ≠ s → ∃ e, D.incoming I v e ∧ ∀ f, D.incoming I v f → f = e
 def good (D : Digraph V E) (I : E → Prop) (s : V) : Prop :=
  D.parent I s ∧ (∀ v, Reach (D.step I) s v) ∧
    (∀ v, Reach (D.weak (fun e => ¬ I e)) s v)
 def ranked (D : Digraph V E) : Prop :=
  ∃ r : V → Nat, ∀ e, r (D.tail e) < r (D.head e)
 theorem edge_rank {D : Digraph V E} {I : E → Prop} {r : V → Nat}
    (h : ∀ e, I e → r (D.tail e) < r (D.head e)) {u v : V}
    (p : D.step I u v) : r u < r v := by
  obtain ⟨e, he, hu, hv⟩ := p
  rw [← hu, ← hv]; exact h e he
end Digraph

-- No hidden assumption that the source graph is acyclic: the selected tree
-- itself has a rank, derived from reachability and unique physical parents.
inductive LengthWalk {V : Type} (R : V → V → Prop) (s : V) : Nat → V → Prop where
  | nil : LengthWalk R s 0 s
  | snoc : LengthWalk R s n u → R u v → LengthWalk R s (n+1) v

theorem reach_length {V : Type} {R : V → V → Prop} {s v : V} (h : Reach R s v) :
    ∃ n, LengthWalk R s n v := by
  induction h with
  | refl => exact ⟨0, .nil⟩
  | snoc _ hr ih => obtain ⟨n, hn⟩ := ih; exact ⟨n+1, .snoc hn hr⟩

theorem unique_length {D : Digraph V E} {I : E → Prop} {s v : V}
    (h : D.parent I s) {n m : Nat} (p : LengthWalk (D.step I) s n v)
    (q : LengthWalk (D.step I) s m v) : n = m := by
  induction p generalizing m with
  | nil =>
    cases q with
    | nil => rfl
    | snoc _ he =>
      obtain ⟨e, hi, _, hh⟩ := he
      exact False.elim (h.1 e ⟨hi, hh⟩)
  | @snoc n u v p step ih =>
    obtain ⟨e, he, hu, hv⟩ := step
    have hvs : v ≠ s := by intro eq; exact h.1 e ⟨he, hv.trans eq⟩
    cases q with
    | nil => exact False.elim (hvs rfl)
    | @snoc m u' _ q' step' =>
      obtain ⟨f, hf, hfu, hfv⟩ := step'
      obtain ⟨g, hg, huniq⟩ := h.2 v hvs
      have hef : e = f := (huniq e ⟨he, hv⟩).trans (huniq f ⟨hf, hfv⟩).symm
      have huu : u = u' := hu.symm.trans (hef ▸ hfu)
      rw [← huu] at q'
      exact congrArg (· + 1) (ih q')

theorem selected_rank {D : Digraph V E} {I : E → Prop} {s : V}
    (hp : D.parent I s) (hr : ∀ v, Reach (D.step I) s v) :
    ∃ r : V → Nat, ∀ e, I e → r (D.tail e) < r (D.head e) := by
  classical
  let r (v : V) := Classical.choose (reach_length (hr v))
  have walk (v : V) : LengthWalk (D.step I) s (r v) v := Classical.choose_spec (reach_length (hr v))
  refine ⟨r, ?_⟩
  intro e he
  have p := LengthWalk.snoc (walk (D.tail e)) (show D.step I (D.tail e) (D.head e) from ⟨e, he, rfl, rfl⟩)
  have h := unique_length hp p (walk (D.head e))
  omega

-- A40's actual physical graph, with the forced-root gadget already included.
inductive Vertex (V E : Type) where
  | old : V → Vertex V E
  | a : E → Vertex V E
  | b : E → Vertex V E
  | x : E → Vertex V E
  | root : Vertex V E
  | p : Vertex V E
  | q : Vertex V E

inductive Edge (E : Type) where
  | ua : E → Edge E
  | ub : E → Edge E
  | ux : E → Edge E
  | ab : E → Edge E
  | ax : E → Edge E
  | bx : E → Edge E
  | port : E → Edge E
  | rp | rq | rs | pq | ps | qs : Edge E

open Vertex Edge

-- orient e=true is x_e -> head(e), false is the reverse orientation.
def completion (D : Digraph V E) (s : V) (orient : E → Bool) : Digraph (Vertex V E) (Edge E) where
  tail
    | .ua e | .ub e | .ux e => .old (D.tail e)
    | .ab e | .ax e => .a e
    | .bx e => .b e
    | .port e => if orient e then .x e else .old (D.head e)
    | .rp | .rq | .rs => .root
    | .pq | .ps => .p
    | .qs => .q
  head
    | .ua e => .a e
    | .ub e | .ab e => .b e
    | .ux e | .ax e | .bx e => .x e
    | .port e => if orient e then .old (D.head e) else .x e
    | .rp => .p
    | .rq | .pq => .q
    | .rs | .ps | .qs => .old s

def canonical (I : E → Prop) : Edge E → Prop
  | .ua _ | .ab _ | .bx _ | .rp | .pq | .qs => True
  | .port e => I e
  | _ => False

noncomputable def orientOf (I : E → Prop) (e : E) : Bool := @decide (I e) (Classical.propDecidable _)

@[simp] theorem orientOf_true (I : E → Prop) (e : E) : orientOf I e = true ↔ I e := by
  classical
  simp [orientOf]

@[simp] theorem orientOf_false (I : E → Prop) (e : E) : orientOf I e = false ↔ ¬ I e := by
  classical
  simp [orientOf]

def project (D : Digraph V E) (s : V) : Vertex V E → V
  | .old v => v
  | .a e | .b e | .x e => D.tail e
  | .root | .p | .q => s

def selectedBack (orient : E → Bool) (J : Edge E → Prop) (e : E) : Prop := orient e = true ∧ J (.port e)

theorem no_root_entry (D : Digraph V E) (s : V) (o : E → Bool) (e : Edge E) :
    (completion D s o).head e ≠ .root := by
  cases e <;> simp [completion]
  split <;> simp

theorem force_root (D : Digraph V E) (s : V) (o : E → Bool)
    (J : Edge E → Prop) (r : Vertex V E) (h : (completion D s o).parent J r) : r = .root := by
  classical
  by_cases hn : r = .root
  · exact hn
  · obtain ⟨e, he, _⟩ := h.2 .root (Ne.symm hn)
    exact False.elim (no_root_entry D s o e he.2)

-- Every source selected arc lifts to the four-edge directed path.
theorem selected_lift_step (D : Digraph V E) (s : V) (I : E → Prop)
    {u v : V} (h : D.step I u v) :
    Reach ((completion D s (orientOf I)).step (canonical I)) (.old u) (.old v) := by
  obtain ⟨e, he, rfl, rfl⟩ := h
  have h1 : (completion D s (orientOf I)).step (canonical I) (.old (D.tail e)) (.a e) := ⟨.ua e, trivial, rfl, rfl⟩
  have h2 : (completion D s (orientOf I)).step (canonical I) (.a e) (.b e) := ⟨.ab e, trivial, rfl, rfl⟩
  have h3 : (completion D s (orientOf I)).step (canonical I) (.b e) (.x e) := ⟨.bx e, trivial, rfl, rfl⟩
  have h4 : (completion D s (orientOf I)).step (canonical I) (.x e) (.old (D.head e)) := by
    refine ⟨.port e, he, ?_, ?_⟩ <;> simp [completion, (orientOf_true I e).2 he]
  exact .snoc (.snoc (.snoc (.snoc .refl h1) h2) h3) h4

-- In the canonical residual, every unused original arc lifts to a two-edge
-- weak path; all private vertices attach to their tails.
theorem residual_lift_step (D : Digraph V E) (s : V) (I : E → Prop)
    {u v : V} (h : D.weak (fun e => ¬ I e) u v) :
    Reach ((completion D s (orientOf I)).weak (fun e => ¬ canonical I e)) (.old u) (.old v) := by
  rcases h with h | h <;> obtain ⟨e, he, rfl, rfl⟩ := h
  all_goals
    have hx : (completion D s (orientOf I)).step (fun e => ¬ canonical I e) (.old (D.tail e)) (.x e) :=
      ⟨.ux e, by simp [canonical], rfl, rfl⟩
    have hp : (completion D s (orientOf I)).step (fun e => ¬ canonical I e) (.old (D.head e)) (.x e) := by
      refine ⟨.port e, he, ?_, ?_⟩ <;> simp [completion, (orientOf_false I e).2 he]
  · exact .snoc (.snoc .refl (.inl hx)) (.inr hp)
  · exact .snoc (.snoc .refl (.inl hp)) (.inr hx)

-- All fixed and interface arcs strictly increase this explicit completion rank.
theorem canonical_rank (D : Digraph V E) (s : V) (I : E → Prop)
    (r : V → Nat) (hr : ∀ e, I e → r (D.tail e) < r (D.head e)) :
    (completion D s (orientOf I)).ranked := by
  let R : Vertex V E → Nat
    | .root => 0
    | .p => 1
    | .q => 2
    | .old v => 4 * r v + 3
    | .a e => 4 * r (D.tail e) + 4
    | .b e => 4 * r (D.tail e) + 5
    | .x e => 4 * (if orientOf I e then r (D.tail e) else max (r (D.tail e)) (r (D.head e))) + 6
  refine ⟨R, ?_⟩
  intro e
  cases e with
  | port e =>
    by_cases h : I e
    · have h' := hr e h
      simp [completion, R, (orientOf_true I e).2 h]; omega
    · have ht := Nat.le_max_right (r (D.tail e)) (r (D.head e))
      simp [completion, R, (orientOf_false I e).2 h]; omega
  | ux e | ax e | bx e =>
    by_cases h : I e
    · simp [completion, R, (orientOf_true I e).2 h]
    · have ht := Nat.le_max_left (r (D.tail e)) (r (D.head e))
      simp [completion, R, (orientOf_false I e).2 h]; omega
  | _ => simp [completion, R] <;> omega


theorem canonical_old_incoming (D : Digraph V E) (s v : V) (I : E → Prop) (f : Edge E) :
    (completion D s (orientOf I)).incoming (canonical I) (.old v) f ↔
    (f = .qs ∧ v = s) ∨ ∃ e, f = .port e ∧ I e ∧ D.head e = v := by
  cases f <;> simp [Digraph.incoming, completion, canonical]
  case port e => by_cases h : I e <;> simp [h, orientOf_true, orientOf_false]
  all_goals grind

theorem canonical_parent (D : Digraph V E) (s : V) (I : E → Prop)
    (h : D.parent I s) : (completion D s (orientOf I)).parent (canonical I) .root := by
  classical
  refine ⟨?_, ?_⟩
  · intro e he; exact no_root_entry D s (orientOf I) e he.2
  · intro v hv
    cases v with
    | old v =>
      by_cases hs : v = s
      · refine ⟨.qs, ?_, ?_⟩
        · exact (canonical_old_incoming D s v I .qs).2 (.inl ⟨rfl, hs⟩)
        · intro f hf
          rcases (canonical_old_incoming D s v I f).1 hf with ⟨he,_⟩ | ⟨e,_,he,hh⟩
          · exact he
          · exact False.elim (h.1 e ⟨he, hh.trans hs⟩)
      · obtain ⟨e,he,hu⟩ := h.2 v hs
        refine ⟨.port e, (canonical_old_incoming D s v I (.port e)).2 (.inr ⟨e,rfl,he.1,he.2⟩), ?_⟩
        intro f hf
        rcases (canonical_old_incoming D s v I f).1 hf with ⟨_,hs'⟩ | ⟨f',hf',hi,hh⟩
        · exact False.elim (hs hs')
        · rw [hf', hu f' ⟨hi,hh⟩]
    | a e =>
      refine ⟨.ua e, ⟨trivial,rfl⟩, ?_⟩
      intro f hf
      cases f <;> simp [Digraph.incoming, completion, canonical] at hf ⊢
      case port f => by_cases h' : I f <;> simp [h'] at hf
      all_goals assumption
    | b e =>
      refine ⟨.ab e, ⟨trivial,rfl⟩, ?_⟩
      intro f hf
      cases f <;> simp [Digraph.incoming, completion, canonical] at hf ⊢
      case port f => by_cases h' : I f <;> simp [h'] at hf
      all_goals assumption
    | x e =>
      refine ⟨.bx e, ⟨trivial,rfl⟩, ?_⟩
      intro f hf
      cases f <;> simp [Digraph.incoming, completion, canonical] at hf ⊢
      case port f => by_cases h' : I f <;> simp [h'] at hf
      all_goals assumption
    | p =>
      refine ⟨.rp, ⟨trivial,rfl⟩, ?_⟩
      intro f hf
      cases f <;> simp [Digraph.incoming, completion, canonical] at hf ⊢
      case port f => by_cases h' : I f <;> simp [h'] at hf
      all_goals assumption
    | q =>
      refine ⟨.pq, ⟨trivial,rfl⟩, ?_⟩
      intro f hf
      cases f <;> simp [Digraph.incoming, completion, canonical] at hf ⊢
      case port f => by_cases h' : I f <;> simp [h'] at hf
      all_goals assumption
    | root => exact False.elim (hv rfl)

theorem canonical_reach (D : Digraph V E) (s : V) (I : E → Prop)
    (hr : ∀ v, Reach (D.step I) s v) :
    ∀ v, Reach ((completion D s (orientOf I)).step (canonical I)) .root v := by
  let R := (completion D s (orientOf I)).step (canonical I)
  have rp' : Reach R .root .p := .snoc .refl ⟨.rp,trivial,rfl,rfl⟩
  have rq' : Reach R .root .q := .snoc rp' ⟨.pq,trivial,rfl,rfl⟩
  have rs' : Reach R .root (.old s) := .snoc rq' ⟨.qs,trivial,rfl,rfl⟩
  have old' (v : V) : Reach R .root (.old v) :=
    Reach.trans rs' (Reach.map (fun v : V => (Vertex.old v : Vertex V E)) (fun _ _ h => selected_lift_step D s I h) (hr v))
  have aa (e : E) : Reach R .root (.a e) := .snoc (old' (D.tail e)) ⟨.ua e,trivial,rfl,rfl⟩
  have bb (e : E) : Reach R .root (.b e) := .snoc (aa e) ⟨.ab e,trivial,rfl,rfl⟩
  intro v
  cases v with
  | old v => exact old' v
  | a e => exact aa e
  | b e => exact bb e
  | x e => exact .snoc (bb e) ⟨.bx e,trivial,rfl,rfl⟩
  | root => exact .refl
  | p => exact rp'
  | q => exact rq'

theorem canonical_residual (D : Digraph V E) (s : V) (I : E → Prop)
    (hr : ∀ v, Reach (D.weak (fun e => ¬ I e)) s v) :
    ∀ v, Reach ((completion D s (orientOf I)).weak (fun e => ¬ canonical I e)) .root v := by
  let R := (completion D s (orientOf I)).weak (fun e => ¬ canonical I e)
  have rq' : Reach R .root .q := .snoc .refl (.inl ⟨.rq,by simp [canonical],rfl,rfl⟩)
  have rs' : Reach R .root (.old s) := .snoc .refl (.inl ⟨.rs,by simp [canonical],rfl,rfl⟩)
  have rp' : Reach R .root .p := .snoc rs' (.inr ⟨.ps,by simp [canonical],rfl,rfl⟩)
  have old' (v : V) : Reach R .root (.old v) :=
    Reach.trans rs' (Reach.map (fun v : V => (Vertex.old v : Vertex V E)) (fun _ _ h => residual_lift_step D s I h) (hr v))
  have xx (e : E) : Reach R .root (.x e) := .snoc (old' (D.tail e)) (.inl ⟨.ux e,by simp [canonical],rfl,rfl⟩)
  intro v
  cases v with
  | old v => exact old' v
  | a e => exact .snoc (xx e) (.inr ⟨.ax e,by simp [canonical],rfl,rfl⟩)
  | b e => exact .snoc (old' (D.tail e)) (.inl ⟨.ub e,by simp [canonical],rfl,rfl⟩)
  | x e => exact xx e
  | root => exact .refl
  | p => exact rp'
  | q => exact rq'

theorem forward (D : Digraph V E) (s : V) (I : E → Prop) (h : D.good I s) :
    (completion D s (orientOf I)).ranked ∧ (completion D s (orientOf I)).good (canonical I) .root := by
  obtain ⟨r, hr⟩ := selected_rank h.1 h.2.1
  exact ⟨canonical_rank D s I r hr, canonical_parent D s I h.1,
    canonical_reach D s I h.2.1, canonical_residual D s I h.2.2⟩

-- A reversed interface may itself be selected as the parent of x_e.  Do not
-- wrongly project such an arc to the source branching.  The implication for
-- x_e only asserts reachability of the tail when the interface points outward.
def reachableInvariant (D : Digraph V E) (s : V) (o : E → Bool) (J : Edge E → Prop) : Vertex V E → Prop
  | .old v => Reach (D.step (selectedBack o J)) s v
  | .a e | .b e => Reach (D.step (selectedBack o J)) s (D.tail e)
  | .x e => o e = true → Reach (D.step (selectedBack o J)) s (D.tail e)
  | .root | .p | .q => True

theorem reachable_invariant_step (D : Digraph V E) (s : V) (o : E → Bool) (J : Edge E → Prop)
    (u v : Vertex V E) (h : (completion D s o).step J u v) :
    reachableInvariant D s o J u → reachableInvariant D s o J v := by
  obtain ⟨e,he,rfl,rfl⟩ := h
  cases e <;> simp [completion, reachableInvariant]
  case port e =>
    by_cases h' : o e = true
    · simp [h',reachableInvariant]
      intro ht
      exact .snoc ht ⟨e,⟨h',he⟩,rfl,rfl⟩
    · simp [h',reachableInvariant]
  all_goals first | exact fun ht _ => ht | exact fun _ => .refl | exact .refl

theorem reverse_reach (D : Digraph V E) (s : V) (o : E → Bool) (J : Edge E → Prop)
    (hr : ∀ v, Reach ((completion D s o).step J) .root v) :
    ∀ v, Reach (D.step (selectedBack o J)) s v := by
  intro v
  exact Reach.invariant (s := (Vertex.root : Vertex V E)) (reachableInvariant D s o J) trivial (reachable_invariant_step D s o J) (hr (.old v))

-- Quotienting residual physical edges to their original endpoints: fixed
-- edges collapse to equality, surviving interfaces give an unused source arc.
theorem residual_project_direct (D : Digraph V E) (s : V) (o : E → Bool) (J : Edge E → Prop)
    {u v : Vertex V E} (h : (completion D s o).step (fun e => ¬ J e) u v) :
    Reach (D.weak (fun e => ¬ selectedBack o J e)) (project D s u) (project D s v) := by
  obtain ⟨e,he,rfl,rfl⟩ := h
  cases e <;> simp [completion, project]
  case port e =>
    have he' : ¬ selectedBack o J e := fun h => he h.2
    have hs : D.step (fun e => ¬ selectedBack o J e) (D.tail e) (D.head e) := ⟨e,he',rfl,rfl⟩
    by_cases h' : o e = true
    · simp [h',project]; exact .snoc .refl (.inl hs)
    · simp [h',project]; exact .snoc .refl (.inr hs)
  all_goals exact .refl

theorem reverse_residual (D : Digraph V E) (s : V) (o : E → Bool) (J : Edge E → Prop)
    (hr : ∀ v, Reach ((completion D s o).weak (fun e => ¬ J e)) .root v) :
    ∀ v, Reach (D.weak (fun e => ¬ selectedBack o J e)) s v := by
  have reverseWeak {u v : V} (h : Reach (D.weak (fun e => ¬ selectedBack o J e)) u v) :
      Reach (D.weak (fun e => ¬ selectedBack o J e)) v u := by
    induction h with
    | refl => exact .refl
    | snoc _ hstep ih => exact Reach.trans (.snoc .refl (Or.symm hstep)) ih
  intro v
  apply Reach.map (project D s) _ (hr (.old v))
  intro u w hw
  rcases hw with hw | hw
  · exact residual_project_direct D s o J hw
  · exact reverseWeak (residual_project_direct D s o J hw)

theorem reverse_edge_rank (D : Digraph V E) (s : V) (o : E → Bool) (J : Edge E → Prop)
    (r : Vertex V E → Nat) (hr : ∀ e, r ((completion D s o).tail e) < r ((completion D s o).head e)) :
    ∀ e, selectedBack o J e → r (.old (D.tail e)) < r (.old (D.head e)) := by
  intro e he
  have h1 := hr (.ux e)
  have h2 := hr (.port e)
  simp [completion,he.1] at h1 h2
  exact Nat.lt_trans h1 h2

theorem port_incoming (D : Digraph V E) (s v : V) (o : E → Bool) (J : Edge E → Prop) (e : E) :
    (completion D s o).incoming J (.old v) (.port e) ↔ D.incoming (selectedBack o J) v e := by
  by_cases ho : o e = true <;> simp [Digraph.incoming,completion,selectedBack,ho, and_comm, and_left_comm, and_assoc]

theorem old_incoming_nonroot (D : Digraph V E) (s v : V) (hvs : v ≠ s) (o : E → Bool) (J : Edge E → Prop) (f : Edge E)
    (h : (completion D s o).incoming J (.old v) f) :
    ∃ e, f = .port e ∧ D.incoming (selectedBack o J) v e := by
  cases f <;> simp [Digraph.incoming,completion] at h
  case port e =>
    refine ⟨e,rfl,(port_incoming D s v o J e).1 ?_⟩
    simpa [Digraph.incoming,completion] using h
  all_goals exact False.elim (hvs h.2.symm)

theorem reverse (D : Digraph V E) (s : V) (o : E → Bool) (J : Edge E → Prop) (rt : Vertex V E)
    (ha : (completion D s o).ranked) (h : (completion D s o).good J rt) :
    D.good (selectedBack o J) s := by
  have rootEq := force_root D s o J rt h.1
  rw [rootEq] at h
  have hreach := reverse_reach D s o J h.2.1
  have hres := reverse_residual D s o J h.2.2
  obtain ⟨r,hr⟩ := ha
  have hr' := reverse_edge_rank D s o J r hr
  refine ⟨⟨?_, ?_⟩,hreach,hres⟩
  · intro e he
    have hlt := hr' e he.1
    have hle := Reach.monotone_rank (R := D.step (selectedBack o J)) (fun v => r (.old v)) (fun _ _ h => Digraph.edge_rank (r := fun v => r (.old v)) hr' h) (hreach (D.tail e))
    rw [he.2] at hlt
    exact (Nat.not_lt_of_ge hle) hlt
  · intro v hvs
    obtain ⟨f,hf,hu⟩ := h.1.2 (.old v) (by simp)
    obtain ⟨e,hfe,he⟩ := old_incoming_nonroot D s v hvs o J f hf
    refine ⟨e,he,?_⟩
    intro e' he'
    have hi := hu (.port e') ((port_incoming D s v o J e').2 he')
    rw [hfe] at hi
    exact Edge.port.inj hi

-- Literal free-root original; same constructed instance also proves hardness
-- of the prescribed-root problem by prescribing its forced new root.
theorem nonseparating_acyclic_completion_iff (D : Digraph V E) (s : V) :
    (∃ I : E → Prop, D.good I s) ↔
    ∃ (o : E → Bool) (J : Edge E → Prop) (rt : Vertex V E),
      (completion D s o).ranked ∧ (completion D s o).good J rt := by
  constructor
  · rintro ⟨I,h⟩
    exact ⟨orientOf I,canonical I,.root,forward D s I h⟩
  · rintro ⟨o,J,rt,ha,h⟩
    exact ⟨selectedBack o J, reverse D s o J rt ha h⟩

#print axioms selected_rank
#print axioms canonical_parent
#print axioms canonical_rank
#print axioms forward
#print axioms reverse
#print axioms nonseparating_acyclic_completion_iff
end MixedBranching23
