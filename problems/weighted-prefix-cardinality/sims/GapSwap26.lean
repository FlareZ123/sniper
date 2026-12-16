import Std

namespace GapSwap26

abbrev W (A T : Type) := List (Sum A T)
def free {A T : Type} (w : List A) : W A T := w.map Sum.inl
def singletons {A T : Type} (w : List A) : List (W A T) := w.map (fun x => [Sum.inl x])
def UD {A T : Type} (C : W A T → Prop) : Prop :=
  ∀ p q : List (W A T), (∀ w ∈ p, C w) → (∀ w ∈ q, C w) → p.flatten = q.flatten → p = q

def mono {A T : Type} (t : T) (r : List A) : W A T := Sum.inr t :: free r
def di {A T : Type} (t : T) (g : List A) (u : T) (r : List A) : W A T := Sum.inr t :: (free g ++ [Sum.inr u] ++ free r)
def projection {A T : Type} (w : W A T) : List T := w.filterMap (fun x => match x with | .inl _ => none | .inr t => some t)

theorem free_flatten {A T : Type} (w : List A) : (singletons (T:=T) w).flatten = free w := by
  induction w with
  | nil => rfl
  | cons a w ih => simp [singletons, free, List.flatten_cons] at ih ⊢; exact ih

theorem free_append {A T : Type} (u v : List A) : free (T:=T) (u++v) = free u ++ free v := by simp [free]

theorem projection_free {A T : Type} (w : List A) : projection (free (T:=T) w) = [] := by
  induction w with
  | nil => rfl
  | cons a w ih => simp [projection,free]

theorem projection_append {A T : Type} (u v : W A T) : projection (u++v) = projection u ++ projection v := by simp [projection]

theorem projection_mono {A T : Type} (t : T) (r : List A) : projection (mono t r) = [t] := by
  change t :: projection (free r) = [t]
  rw [projection_free]

theorem projection_di {A T : Type} (t u : T) (g r : List A) : projection (di t g u r) = [t,u] := by
  change t :: projection (free g ++ [Sum.inr u] ++ free r) = [t,u]
  rw [projection_append,projection_append,projection_free,projection_free]
  rfl

theorem mono_ne_di {A T : Type} (t u v : T) (r g s : List A) : mono t r ≠ di u g v s := by
  intro h
  have he := congrArg projection h
  rw [projection_mono,projection_di] at he
  have hl := congrArg List.length he
  simp at hl

theorem singletons_valid {A T : Type} (C : W A T → Prop) (hS : ∀ a : A, C [Sum.inl a]) (w : List A) :
    ∀ x ∈ singletons w, C x := by
  intro x hx
  simp [singletons] at hx
  obtain ⟨a, _, rfl⟩ := hx
  exact hS a

theorem valid_append {A T : Type} (C : W A T → Prop) (p q : List (W A T))
    (hp : ∀ w ∈ p, C w) (hq : ∀ w ∈ q, C w) : ∀ w ∈ p++q, C w := by
  intro w hw
  rcases List.mem_append.mp hw with h|h
  · exact hp w h
  · exact hq w h

theorem valid_chain {A T : Type} (C : W A T → Prop) (hS : ∀ a : A, C [Sum.inl a])
    (p q : W A T) (hp : C p) (hq : C q) (z : List A) :
    ∀ w ∈ p :: (singletons z ++ [q]), C w := by
  intro w hw
  simp only [List.mem_cons, List.mem_append, List.not_mem_nil, or_false] at hw
  rcases hw with h|(h|h)
  · exact h ▸ hp
  · exact singletons_valid C hS z w h
  · exact h ▸ hq

-- Compare two different first factors whose concatenations can be made equal
-- by adding only free singleton factors at the terminal end.
theorem finish_compare {A T : Type} (C : W A T → Prop) (hUD : UD C)
    (hS : ∀ a : A, C [Sum.inl a]) (p q : W A T) (P Q : List (W A T))
    (hp : ∀ w ∈ p::P, C w) (hq : ∀ w ∈ q::Q, C w)
    (base : W A T) (r s : List A)
    (hpr : (p::P).flatten = base ++ free r) (hqs : (q::Q).flatten = base ++ free s)
    (hc : r <+: s ∨ s <+: r) : p=q := by
  rcases hc with ⟨z,hz⟩|⟨z,hz⟩
  · have he : ((p::P) ++ singletons z).flatten = (q::Q).flatten := by
      rw [List.flatten_append,hpr,hqs,free_flatten,List.append_assoc,←free_append,hz]
    have heq := hUD _ _ (valid_append C _ _ hp (singletons_valid C hS z)) hq he
    exact (List.cons.inj heq).1
  · have he : (p::P).flatten = ((q::Q) ++ singletons z).flatten := by
      rw [List.flatten_append,hpr,hqs,free_flatten,List.append_assoc,←free_append,hz]
    have heq := hUD _ _ hp (valid_append C _ _ hq (singletons_valid C hS z)) he
    exact (List.cons.inj heq).1

theorem free_injective {A T : Type} (r s : List A) (he : free (T:=T) r = free s) : r=s := by
  induction r generalizing s with
  | nil => cases s <;> simp [free] at he ⊢
  | cons a r ih =>
    cases s with
    | nil => simp [free] at he
    | cons b s =>
      have hh := List.cons.inj he
      have hab := Sum.inl.inj hh.1
      rw [hab, ih s hh.2]

-- Monomer tails in a given rare letter are prefix-free.
theorem mono_tail_prefix_eq {A T : Type} (C : W A T → Prop) (hUD : UD C)
    (hS : ∀ a : A, C [Sum.inl a]) (t : T) (r s : List A)
    (hr : C (mono t r)) (hs : C (mono t s)) (hc : r <+: s) : r=s := by
  have h : mono t r = mono t s := finish_compare C hUD hS _ _ [] [] (by simpa) (by simpa)
    [Sum.inr t] r s (by simp [mono]) (by simp [mono]) (Or.inl hc)
  have he : free (T:=T) r = free s := (List.cons.inj h).2
  exact free_injective r s he

-- A dimer's suffixes for a fixed ordered pair and literal gap are also prefix-free.
theorem dimer_tail_prefix_eq {A T : Type} (C : W A T → Prop) (hUD : UD C)
    (hS : ∀ a : A, C [Sum.inl a]) (t u : T) (g r s : List A)
    (hr : C (di t g u r)) (hs : C (di t g u s)) (hc : r <+: s) : r=s := by
  have h : di t g u r = di t g u s := finish_compare C hUD hS _ _ [] [] (by simpa) (by simpa)
    (Sum.inr t :: (free g ++ [Sum.inr u])) r s (by simp [di,List.append_assoc]) (by simp [di,List.append_assoc]) (Or.inl hc)
  have he : free (T:=T) r = free s := List.append_cancel_left (by simpa [di,List.append_assoc] using (List.cons.inj h).2 : (free g ++ [Sum.inr u]) ++ free r = (free g ++ [Sum.inr u]) ++ free s)
  exact free_injective r s he

-- If the dimer's inner gap starts with a monomer tail, its outer tail
-- is incomparable with every monomer tail of the second rare letter.
theorem covered_forces_free {A T : Type} (C : W A T → Prop) (hUD : UD C)
    (hS : ∀ a : A, C [Sum.inl a]) (t u : T) (m n g r : List A)
    (hm : C (mono t m)) (hn : C (mono u n)) (hd : C (di t g u r))
    (hg : m <+: g) : ¬ (r <+: n ∨ n <+: r) := by
  intro hc
  obtain ⟨z,hz⟩ := hg
  let base : W A T := Sum.inr t :: (free g ++ [Sum.inr u])
  have hp : ∀ w ∈ [di t g u r], C w := by simpa
  have hq := valid_chain C hS (mono t m) (mono u n) hm hn z
  have hpr : ([di t g u r]).flatten = base ++ free r := by simp [base,di,List.append_assoc]
  have hqs : (mono t m :: (singletons z ++ [mono u n])).flatten = base ++ free n := by
    simp [base,mono,List.flatten_append,free_flatten,←hz,List.append_assoc,free]
  have he := finish_compare C hUD hS (di t g u r) (mono t m) [] _ hp hq base r n hpr hqs hc
  exact mono_ne_di t t u m g r he.symm

-- Both orientations of an occupied ordered gap pair cannot coexist when
-- the first gap is covered. This is the decisive swap-collision lemma.
theorem swap_collision {A T : Type} (C : W A T → Prop) (hUD : UD C)
    (hS : ∀ a : A, C [Sum.inl a]) (t u : T) (m g f r s : List A)
    (hm : C (mono t m)) (hd : C (di t g u r)) (he : C (di u f t s))
    (hmg : m <+: g) (hrf : r <+: f) (hsg : s <+: g) : False := by
  obtain ⟨z,hz⟩ := hmg
  obtain ⟨x,hx⟩ := hrf
  let base : W A T := Sum.inr t :: (free g ++ [Sum.inr u] ++ free f ++ [Sum.inr t])
  have hp := valid_chain C hS (mono t m) (di u f t s) hm he z
  have hq := valid_chain C hS (di t g u r) (mono t m) hd hm x
  have hpr : (mono t m :: (singletons z ++ [di u f t s])).flatten = base ++ free s := by
    simp [base,mono,di,List.flatten_append,free_flatten,free,←hz,List.append_assoc]
  have hqs : (di t g u r :: (singletons x ++ [mono t m])).flatten = base ++ free m := by
    simp [base,mono,di,List.flatten_append,free_flatten,free,←hx,List.append_assoc]
  have hcmp := List.prefix_or_prefix_of_prefix hsg (show m <+: g from ⟨z,hz⟩)
  have h := finish_compare C hUD hS (mono t m) (di t g u r) _ _ hp hq base s m hpr hqs hcmp
  exact mono_ne_di t t u m g r h

#print axioms mono_tail_prefix_eq
#print axioms dimer_tail_prefix_eq
#print axioms covered_forces_free
#print axioms swap_collision

end GapSwap26
