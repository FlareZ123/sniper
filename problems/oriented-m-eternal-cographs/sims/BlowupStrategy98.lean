import Std

namespace BlowupStrategy98

def Winning (R V : Type) (arc : V → V → Prop) : Prop :=
  ∃ W : (R → V) → Prop, (∃ c, W c) ∧
    ∀ c, W c → Function.Injective c ∧
      ∀ a, (∀ r, c r ≠ a) → ∃ d, W d ∧
        (∃ r, d r = a) ∧ ∀ r, d r = c r ∨ arc (c r) (d r)

/-- Lift a finite strategy table to arbitrarily large vertex classes. The
    templates use at most one guard per class. Thin classes must be singletons.
    An attack in a fat class is permitted even if a guard is already in it. -/
theorem lift {R I T V : Type} [DecidableEq T] (i0 : I)
    (template : I → R → T) (fat : T → Bool)
    (baseArc : T → T → Prop) (arc : V → V → Prop)
    (cls : V → T) (rep : T → V)
    (hrep : ∀ t, cls (rep t) = t)
    (thin : ∀ u v, cls u = cls v → fat (cls u) = false → u = v)
    (hArc : ∀ u v, baseArc (cls u) (cls v) → arc u v)
    (step : I → T → I × (R → R))
    (tinj : ∀ i, Function.Injective (template i))
    (pinj : ∀ i j, Function.Injective (step i j).2)
    (psurj : ∀ i j, Function.Surjective (step i j).2)
    (hit : ∀ i j, (fat j = true ∨ ∀ r, template i r ≠ j) →
      ∃ r, template (step i j).1 ((step i j).2 r) = j)
    (legal : ∀ i j, (fat j = true ∨ ∀ r, template i r ≠ j) → ∀ r,
      let x := template i r
      let y := template (step i j).1 ((step i j).2 r)
      (x = y ∧ x ≠ j) ∨ baseArc x y) :
    Winning R V arc := by
  let W : (R → V) → Prop := fun c =>
    ∃ (i : I) (f : R → R), Function.Injective f ∧ Function.Surjective f ∧
      ∀ r, cls (c r) = template i (f r)
  refine ⟨W, ?_, ?_⟩
  · exact ⟨rep ∘ template i0, i0, id, fun _ _ h => h, fun r => ⟨r,rfl⟩,
      fun r => hrep _⟩
  · intro c hc
    rcases hc with ⟨i,f,hfi,hfs,hc⟩
    refine ⟨?_,?_⟩
    · intro r s e
      apply hfi
      apply tinj i
      rw [← hc r, ← hc s, e]
    · intro v hv
      let j := cls v
      have ha : fat j = true ∨ ∀ r, template i r ≠ j := by
        cases hfat : fat j with
        | true => exact Or.inl rfl
        | false =>
          apply Or.inr
          intro r hr
          obtain ⟨s,hs⟩ := hfs r
          have he : cls (c s) = cls v := by rw [hc s,hs,hr]
          exact hv s (thin (c s) v he (by rw [he]; exact hfat))
      let t := (step i j).1
      let p := (step i j).2
      let g := p ∘ f
      have gi : Function.Injective g := fun _ _ e => hfi (pinj i j e)
      have gs : Function.Surjective g := by
        intro r
        obtain ⟨s,hs⟩ := psurj i j r
        obtain ⟨q,hq⟩ := hfs s
        exact ⟨q,by simp [g,p,Function.comp_def,hq,hs]⟩
      let target : R → T := template t ∘ g
      let d : R → V := fun r =>
        if target r = j then v else if target r = cls (c r) then c r else rep (target r)
      have hd : ∀ r, cls (d r) = target r := by
        intro r
        unfold d
        split
        · rename_i h
          exact h.symm
        · split
          · rename_i h
            exact h.symm
          · exact hrep _
      refine ⟨d,⟨t,g,gi,gs,hd⟩,?_,?_⟩
      · obtain ⟨r,hr⟩ := hit i j ha
        obtain ⟨s,hs⟩ := hfs r
        have he : target s = j := by simpa [target,t,g,p,Function.comp_def,hs] using hr
        exact ⟨s,by simp [d,he]⟩
      · intro r
        have hl := legal i j ha (f r)
        dsimp only at hl
        change (template i (f r) = target r ∧ template i (f r) ≠ j) ∨
          baseArc (template i (f r)) (target r) at hl
        rw [← hc r] at hl
        rcases hl with ⟨e,ne⟩ | he
        · exact Or.inl (by simp [d,← e,ne])
        · exact Or.inr (hArc _ _ (by rw [hd]; exact he))

def triple {T : Type} (a b c : T) : Fin 3 → T :=
  Fin.cases a (Fin.cases b (fun _ => c))

-- Classes 0,1,2 form a cyclic complete tripartition. Class 3 is isolated
-- on that side. Class 4 is the distinguished A vertex; class 5 is the rest.
def templ (i : Fin 4) : Fin 3 → Fin 6 :=
  match i.val with
  | 0 => triple 0 1 3
  | 1 => triple 0 1 5
  | 2 => triple 1 4 5
  | _ => triple 2 3 4

def fat (j : Fin 6) : Bool := j = 1 || j = 5

def base (u v : Fin 6) : Prop :=
  (u=0 ∧ v=1) ∨ (u=1 ∧ v=2) ∨ (u=2 ∧ v=0) ∨
  (u=4 ∧ v=1) ∨ (u=0 ∧ v=4) ∨ (u=2 ∧ v=4) ∨ (u=3 ∧ v=4) ∨
  (u=5 ∧ v=0) ∨ (u=5 ∧ v=3) ∨ (u=1 ∧ v=5) ∨ (u=2 ∧ v=5)

instance (u v : Fin 6) : Decidable (base u v) := by unfold base; infer_instance

def step (i : Fin 4) (j : Fin 6) : Fin 4 × (Fin 3 → Fin 3) :=
  match i.val, j.val with
  | 0, 1 => (2, triple 0 2 1)
  | 0, 2 => (3, triple 2 0 1)
  | 0, 4 => (2, triple 0 2 1)
  | 0, 5 => (2, triple 0 2 1)
  | 1, 1 => (1, triple 1 2 0)
  | 1, 2 => (3, triple 2 0 1)
  | 1, 3 => (0, triple 0 1 2)
  | 1, 4 => (2, triple 1 0 2)
  | 1, 5 => (1, triple 1 2 0)
  | 2, 0 => (1, triple 2 1 0)
  | 2, 1 => (1, triple 2 1 0)
  | 2, 2 => (3, triple 0 2 1)
  | 2, 3 => (3, triple 0 2 1)
  | 2, 5 => (1, triple 2 1 0)
  | 3, 0 => (0, triple 0 2 1)
  | 3, 1 => (0, triple 0 2 1)
  | 3, 5 => (2, triple 2 1 0)
  | _, _ => (i,triple 0 1 2)

def attack (i : Fin 4) (j : Fin 6) : Prop := fat j = true ∨ ∀ r, templ i r ≠ j
instance (i : Fin 4) (j : Fin 6) : Decidable (attack i j) := by unfold attack; infer_instance

theorem t_inj : ∀ i : Fin 4, ∀ a b : Fin 3, templ i a = templ i b → a = b := by decide
theorem p_inj : ∀ i : Fin 4, ∀ j : Fin 6, ∀ a b : Fin 3,
    (step i j).2 a = (step i j).2 b → a = b := by decide
theorem p_surj : ∀ i : Fin 4, ∀ j : Fin 6, ∀ a : Fin 3,
    ∃ b : Fin 3, (step i j).2 b = a := by decide
theorem s_hit : ∀ i : Fin 4, ∀ j : Fin 6, attack i j →
    ∃ r : Fin 3, templ (step i j).1 ((step i j).2 r) = j := by decide
theorem s_legal : ∀ i : Fin 4, ∀ j : Fin 6, attack i j → ∀ r : Fin 3,
    let x := templ i r
    let y := templ (step i j).1 ((step i j).2 r)
    (x = y ∧ x ≠ j) ∨ base x y := by decide

/-- Arbitrary nonempty classes 1 and 5, other classes singleton; additional
    arcs permitted. This gives the entire graph-family upper bound. -/
theorem triangle_isolate {V : Type} (arc : V → V → Prop)
    (cls : V → Fin 6) (rep : Fin 6 → V)
    (hrep : ∀ t, cls (rep t) = t)
    (thin : ∀ u v, cls u = cls v → fat (cls u) = false → u = v)
    (hArc : ∀ u v, base (cls u) (cls v) → arc u v) :
    Winning (Fin 3) V arc :=
  lift 0 templ fat base arc cls rep hrep thin hArc step
    t_inj p_inj p_surj s_hit s_legal

#print axioms lift
#print axioms t_inj
#print axioms p_inj
#print axioms p_surj
#print axioms s_hit
#print axioms s_legal
#print axioms triangle_isolate
end BlowupStrategy98
