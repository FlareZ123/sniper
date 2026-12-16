import Std

namespace CographTwoEdges98

def Winning (R V : Type) (arc : V → V → Prop) : Prop :=
  ∃ W : (R → V) → Prop, (∃ c, W c) ∧
    ∀ c, W c → Function.Injective c ∧
      ∀ a, (∀ r, c r ≠ a) → ∃ d, W d ∧
        (∃ r, d r = a) ∧ ∀ r, d r = c r ∨ arc (c r) (d r)

def triple {T : Type} (a b c : T) : Fin 3 → T :=
  Fin.cases a (Fin.cases b (fun _ => c))

def template (i : Fin 5) : Fin 3 → Fin 5 :=
  match i.val with
  | 0 => triple 1 2 4
  | 1 => triple 1 2 3
  | 2 => triple 0 3 4
  | 3 => triple 0 2 4
  | _ => triple 0 1 3

def step (i j : Fin 5) : Fin 5 × (Fin 3 → Fin 3) :=
  match i.val, j.val with
  | 0, 0 => (3, triple 0 1 2)
  | 0, 3 => (1, triple 0 1 2)
  | 0, 4 => (2, triple 0 2 1)
  | 1, 0 => (2, triple 0 2 1)
  | 1, 4 => (0, triple 0 2 1)
  | 2, 1 => (4, triple 0 2 1)
  | 2, 2 => (3, triple 0 1 2)
  | 2, 4 => (0, triple 2 1 0)
  | 3, 1 => (0, triple 2 1 0)
  | 3, 3 => (2, triple 0 2 1)
  | 3, 4 => (2, triple 0 2 1)
  | 4, 2 => (0, triple 2 0 1)
  | 4, 4 => (0, triple 2 0 1)
  | _, _ => (i, triple 0 1 2)

def baseArc (u v : Fin 5) : Prop :=
  (u = 1 ∧ v = 0) ∨ (u = 3 ∧ v = 2) ∨
  (u = 0 ∧ v = 4) ∨ (u = 2 ∧ v = 4) ∨
  (u = 4 ∧ v = 1) ∨ (u = 4 ∧ v = 3)

instance (u v : Fin 5) : Decidable (baseArc u v) := by unfold baseArc; infer_instance

def validAttack (i j : Fin 5) : Prop := j = 4 ∨ ∀ r, template i r ≠ j
instance (i j : Fin 5) : Decidable (validAttack i j) := by unfold validAttack; infer_instance

theorem template_inj : ∀ i : Fin 5, ∀ a b : Fin 3,
    template i a = template i b → a = b := by decide

theorem step_inj : ∀ i j : Fin 5, ∀ a b : Fin 3,
    (step i j).2 a = (step i j).2 b → a = b := by decide

theorem step_surj : ∀ i j : Fin 5, ∀ a : Fin 3,
    ∃ b : Fin 3, (step i j).2 b = a := by decide

theorem attack_hit : ∀ i j : Fin 5, validAttack i j →
    ∃ r : Fin 3, template (step i j).1 ((step i j).2 r) = j := by decide

theorem step_legal : ∀ i j : Fin 5, validAttack i j → ∀ r : Fin 3,
    let x := template i r
    let y := template (step i j).1 ((step i j).2 r)
    (x = y ∧ (j ≠ 4 ∨ x ≠ 4)) ∨ baseArc x y := by decide

variable {A : Type}

def place (a : A) (i : Fin 5) : Sum (Fin 4) A :=
  if h : i.val < 4 then .inl ⟨i.val,h⟩ else .inr a

def cls : Sum (Fin 4) A → Fin 5
  | .inl i => ⟨i.val, Nat.lt_trans i.isLt (by decide)⟩
  | .inr _ => 4

theorem cls_place (a : A) (i : Fin 5) : cls (place a i) = i := by
  unfold place
  split
  · rfl
  · apply Fin.ext
    simp [cls]
    omega

theorem place_inj (a : A) : Function.Injective (place a) := by
  intro i j h
  have h' := congrArg cls h
  simpa only [cls_place] using h'

theorem place_cls_inl (a : A) (i : Fin 4) : place a (cls (A := A) (.inl i)) = .inl i := by
  simp [place,cls,i.isLt]

theorem place_four (a : A) : place a 4 = .inr a := by rfl

theorem place_indep (a b : A) (i : Fin 5) (h : i ≠ 4) : place a i = place b i := by
  have h' : i.val < 4 := by
    have hi := i.isLt
    have hn : i.val ≠ 4 := fun e => h (Fin.ext e)
    omega
  simp [place,h']

-- The two pairs have fixed orientation 1->0 and 3->2;
-- all vertices of A receive arcs from 0,2 and send arcs to 1,3.
-- Additional arcs inside A are unrestricted.
theorem two_edges (a0 : A) (arc : Sum (Fin 4) A → Sum (Fin 4) A → Prop)
    (h : ∀ u v, baseArc (cls u) (cls v) → arc u v) :
    Winning (Fin 3) (Sum (Fin 4) A) arc := by
  let W : (Fin 3 → Sum (Fin 4) A) → Prop := fun c =>
    ∃ (i : Fin 5) (a : A) (f : Fin 3 → Fin 3),
      Function.Injective f ∧ Function.Surjective f ∧
      c = place a ∘ template i ∘ f
  refine ⟨W, ?_, ?_⟩
  · exact ⟨place a0 ∘ template 0, 0,a0,id,fun _ _ h => h,fun r => ⟨r,rfl⟩,rfl⟩
  · intro c hc
    rcases hc with ⟨i,a,f,hfi,hfs,rfl⟩
    refine ⟨?_,?_⟩
    · intro r s e
      exact hfi (template_inj i _ _ (place_inj a e))
    · intro v hv
      let j := cls v
      let b := match v with | .inl _ => a | .inr x => x
      have hb : place b j = v := by
        cases v with
        | inl x => exact place_cls_inl a x
        | inr x => exact place_four x
      have ha : validAttack i j := by
        cases v with
        | inr x => exact Or.inl rfl
        | inl x =>
          apply Or.inr
          intro r hr
          obtain ⟨s,hs⟩ := hfs r
          apply hv s
          change place a (template i (f s)) = .inl x
          rw [hs,hr]
          exact place_cls_inl a x
      let t := (step i j).1
      let p := (step i j).2
      let g := p ∘ f
      have gi : Function.Injective g := fun r s e => hfi (step_inj i j _ _ e)
      have gs : Function.Surjective g := by
        intro r
        obtain ⟨s,hs⟩ := step_surj i j r
        obtain ⟨q,hq⟩ := hfs s
        exact ⟨q,by simp [g,p,Function.comp_def,hq,hs]⟩
      refine ⟨place b ∘ template t ∘ g,⟨t,b,g,gi,gs,rfl⟩,?_,?_⟩
      · obtain ⟨r,hr⟩ := attack_hit i j ha
        obtain ⟨s,hs⟩ := hfs r
        exact ⟨s,by simpa [t,g,p,Function.comp_def,hs,hr] using hb⟩
      · intro r
        have hl := step_legal i j ha (f r)
        dsimp only at hl
        change place b (template t (p (f r))) = place a (template i (f r)) ∨
          arc (place a (template i (f r))) (place b (template t (p (f r))))
        rcases hl with ⟨e,hs⟩ | he
        · apply Or.inl
          change template i (f r) = template t (p (f r)) at e
          rw [← e]
          rcases hs with hj | hx
          · have hv' : b = a := by
              cases v with
              | inl x => rfl
              | inr x => exact False.elim (hj rfl)
            rw [hv']
          · exact place_indep b a _ hx
        · exact Or.inr (h _ _ (by simpa only [cls_place] using he))

#print axioms template_inj
#print axioms step_inj
#print axioms step_surj
#print axioms attack_hit
#print axioms step_legal
#print axioms two_edges
end CographTwoEdges98
