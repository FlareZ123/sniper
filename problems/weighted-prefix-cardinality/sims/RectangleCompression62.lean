import Std.Tactic

namespace RectangleCompression62

abbrev Box (A : Type) := List A × List A

def Prefix {A : Type} (u v : List A) : Prop := ∃ w, v = u ++ w

def Comp {A : Type} (u v : List A) : Prop := Prefix u v ∨ Prefix v u

def Separated {A : Type} (P : Box A → Prop) : Prop :=
  ∀ x y, P x → P y → Comp x.1 y.1 → Comp x.2 y.2 → x = y

def Encoding {A : Type} (P : Box A → Prop) (f : Box A → List A) : Prop :=
  (∀ x, P x → List.Perm (f x) (x.1 ++ x.2)) ∧
  (∀ x y, P x → P y → Comp (f x) (f y) → x = y)

theorem nil_comp {A : Type} (u : List A) : Comp [] u :=
  Or.inl ⟨u, rfl⟩

theorem comp_nil {A : Type} (u : List A) : Comp u [] :=
  Or.inr ⟨u, rfl⟩

theorem cons_comp {A : Type} {a b : A} {u v : List A}
    (h : Comp (a :: u) (b :: v)) : a = b ∧ Comp u v := by
  rcases h with ⟨z, hz⟩ | ⟨z, hz⟩
  · have hh := List.cons.inj hz
    exact ⟨hh.1.symm, Or.inl ⟨z, hh.2⟩⟩
  · have hh := List.cons.inj hz
    exact ⟨hh.1, Or.inr ⟨z, hh.2⟩⟩

theorem comp_cons {A : Type} (a : A) {u v : List A} (h : Comp u v) :
    Comp (a :: u) (a :: v) := by
  rcases h with ⟨z, hz⟩ | ⟨z, hz⟩
  · exact Or.inl ⟨z, by simp [hz]⟩
  · exact Or.inr ⟨z, by simp [hz]⟩

theorem coordinate_choice {A : Type} (P : Box A → Prop) (hP : Separated P)
    (h0 : ¬ P ([], [])) :
    (∀ x, P x → x.1 ≠ []) ∨ (∀ x, P x → x.2 ≠ []) := by
  classical
  by_cases h : ∀ x, P x → x.1 ≠ []
  · exact Or.inl h
  · have hex : ∃ x, P x ∧ x.1 = [] := by
      by_cases hh : ∃ x, P x ∧ x.1 = []
      · exact hh
      · exact False.elim (h (fun x hx hx0 => hh ⟨x,hx,hx0⟩))
    obtain ⟨x, hx, hx0⟩ := hex
    apply Or.inr
    intro y hy hy0
    have hc1 : Comp x.1 y.1 := by rw [hx0]; exact nil_comp _
    have hc2 : Comp x.2 y.2 := by rw [hy0]; exact comp_nil _
    have he := hP x y hx hy hc1 hc2
    have hy1 : y.1 = [] := by simpa [he] using hx0
    have hye : y = ([], []) := Prod.ext hy1 hy0
    exact h0 (hye ▸ hy)

theorem branch_first {A : Type} (P : Box A → Prop)
    (hne : ∀ x, P x → x.1 ≠ [])
    (child : ∀ a : A, ∃ f : Box A → List A, Encoding (fun x => P (a::x.1,x.2)) f) :
    ∃ f : Box A → List A, Encoding P f := by
  classical
  let fs : A → Box A → List A := fun a => Classical.choose (child a)
  have hf (a : A) : Encoding (fun x => P (a::x.1,x.2)) (fs a) := Classical.choose_spec (child a)
  let f : Box A → List A := fun x => match x.1 with
    | [] => []
    | a::u => a :: fs a (u,x.2)
  refine ⟨f, ?_, ?_⟩
  · intro x hx
    rcases x with ⟨u,v⟩
    cases u with
    | nil => exact False.elim (hne ([],v) hx rfl)
    | cons a u =>
      exact List.Perm.cons a ((hf a).1 (u,v) hx)
  · intro x y hx hy hxy
    rcases x with ⟨u,v⟩
    rcases y with ⟨s,t⟩
    cases u with
    | nil => exact False.elim (hne ([],v) hx rfl)
    | cons a u =>
      cases s with
      | nil => exact False.elim (hne ([],t) hy rfl)
      | cons b s =>
        have h : Comp (a :: fs a (u,v)) (b :: fs b (s,t)) := hxy
        obtain ⟨hab, htail⟩ := cons_comp h
        subst b
        have he := (hf a).2 (u,v) (s,t) hx hy htail
        exact congrArg (fun z : Box A => (a :: z.1,z.2)) he

theorem branch_second {A : Type} (P : Box A → Prop)
    (hne : ∀ x, P x → x.2 ≠ [])
    (child : ∀ a : A, ∃ f : Box A → List A, Encoding (fun x => P (x.1,a::x.2)) f) :
    ∃ f : Box A → List A, Encoding P f := by
  classical
  let fs : A → Box A → List A := fun a => Classical.choose (child a)
  have hf (a : A) : Encoding (fun x => P (x.1,a::x.2)) (fs a) := Classical.choose_spec (child a)
  let f : Box A → List A := fun x => match x.2 with
    | [] => []
    | a::v => a :: fs a (x.1,v)
  refine ⟨f, ?_, ?_⟩
  · intro x hx
    rcases x with ⟨u,v⟩
    cases v with
    | nil => exact False.elim (hne (u,[]) hx rfl)
    | cons a v =>
      exact (List.Perm.cons a ((hf a).1 (u,v) hx)).trans List.perm_middle.symm
  · intro x y hx hy hxy
    rcases x with ⟨u,v⟩
    rcases y with ⟨s,t⟩
    cases v with
    | nil => exact False.elim (hne (u,[]) hx rfl)
    | cons a v =>
      cases t with
      | nil => exact False.elim (hne (s,[]) hy rfl)
      | cons b t =>
        have h : Comp (a :: fs a (u,v)) (b :: fs b (s,t)) := hxy
        obtain ⟨hab, htail⟩ := cons_comp h
        subst b
        have he := (hf a).2 (u,v) (s,t) hx hy htail
        exact congrArg (fun z : Box A => (z.1,a :: z.2)) he

-- All bounded disjoint two-coordinate prefix rectangles admit a Parikh-preserving
-- encoding as a one-dimensional prefix antichain, with no alphabet-size limit.
theorem compress {A : Type} (N : Nat) (P : Box A → Prop)
    (hbound : ∀ x, P x → x.1.length + x.2.length ≤ N)
    (hsep : Separated P) : ∃ f : Box A → List A, Encoding P f := by
  classical
  induction N using Nat.strongRecOn generalizing P with
  | ind N ih =>
    by_cases h0 : P ([], [])
    · have huniq (x : Box A) (hx : P x) : x = ([], []) :=
        hsep x ([],[]) hx h0 (comp_nil _) (comp_nil _)
      refine ⟨fun x => x.1 ++ x.2, ?_, ?_⟩
      · intro x _; exact List.Perm.refl _
      · intro x y hx hy _
        exact (huniq x hx).trans (huniq y hy).symm
    · rcases coordinate_choice P hsep h0 with hfirst | hsecond
      · apply branch_first P hfirst
        intro a
        let Q : Box A → Prop := fun x => P (a::x.1,x.2)
        by_cases hq : ∃ x, Q x
        · obtain ⟨x, hx⟩ := hq
          have hN := hbound (a::x.1,x.2) hx
          have hn : N-1 < N := by simp at hN; omega
          apply ih (N-1) hn Q
          · intro y hy
            have hh := hbound (a::y.1,y.2) hy
            simp at hh
            omega
          · intro x y hx hy h1 h2
            have he := hsep (a::x.1,x.2) (a::y.1,y.2) hx hy (comp_cons a h1) h2
            have h3 := congrArg Prod.fst he
            have h4 := congrArg Prod.snd he
            exact Prod.ext (List.cons.inj h3).2 h4
        · refine ⟨fun _ => [], ?_, ?_⟩
          · intro x hx; exact False.elim (hq ⟨x,hx⟩)
          · intro x y hx hy _; exact False.elim (hq ⟨x,hx⟩)
      · apply branch_second P hsecond
        intro a
        let Q : Box A → Prop := fun x => P (x.1,a::x.2)
        by_cases hq : ∃ x, Q x
        · obtain ⟨x,hx⟩ := hq
          have hN := hbound (x.1,a::x.2) hx
          have hn : N-1 < N := by simp at hN; omega
          apply ih (N-1) hn Q
          · intro y hy
            have hh := hbound (y.1,a::y.2) hy
            simp at hh
            omega
          · intro x y hx hy h1 h2
            have he := hsep (x.1,a::x.2) (y.1,a::y.2) hx hy h1 (comp_cons a h2)
            have h3 := congrArg Prod.fst he
            have h4 := congrArg Prod.snd he
            exact Prod.ext h3 (List.cons.inj h4).2
        · refine ⟨fun _ => [], ?_, ?_⟩
          · intro x hx; exact False.elim (hq ⟨x,hx⟩)
          · intro x y hx hy _; exact False.elim (hq ⟨x,hx⟩)

#print axioms coordinate_choice
#print axioms branch_first
#print axioms branch_second
#print axioms compress
end RectangleCompression62
