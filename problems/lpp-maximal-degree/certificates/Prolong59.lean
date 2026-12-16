import Std

namespace Prolong59

abbrev Three := Fin 3
variable {A : Type} [DecidableEq A]

-- A Latin square and three mutually disjoint transversal permutations.
structure Data (A : Type) where
  f : A → A → A
  tau : Three → A → A
  inv : Three → A → A
  left : ∀ a, Function.Injective (f a)
  right : ∀ b, Function.Injective (fun a => f a b)
  inv_tau : ∀ s a, inv s (tau s a) = a
  tau_inv : ∀ s b, tau s (inv s b) = b
  disjoint : ∀ a s t, tau s a = tau t a → s = t
  transversal : ∀ s, Function.Injective (fun a => f a (tau s a))

namespace Data
variable (D : Data A)

def find (a b : A) : Option Three :=
  if D.tau 0 a = b then some 0
  else if D.tau 1 a = b then some 1
  else if D.tau 2 a = b then some 2 else none

theorem find_eq (a b : A) (s : Three) : D.find a b = some s ↔ D.tau s a = b := by
  unfold find
  split <;> rename_i h0
  · constructor
    · intro h; have hs : s = 0 := by simpa using h.symm
      simpa [hs] using h0
    · intro h; have hs := D.disjoint a s 0 (h.trans h0.symm)
      simp [hs]
  · split <;> rename_i h1
    · constructor
      · intro h; have hs : s = 1 := by simpa using h.symm
        simpa [hs] using h1
      · intro h; have hs := D.disjoint a s 1 (h.trans h1.symm)
        simp [hs]
    · split <;> rename_i h2
      · constructor
        · intro h; have hs : s = 2 := by simpa using h.symm
          simpa [hs] using h2
        · intro h; have hs := D.disjoint a s 2 (h.trans h2.symm)
          simp [hs]
      · constructor
        · simp
        · intro h
          have hs := (show ∀ u : Three, u = 0 ∨ u = 1 ∨ u = 2 by decide) s
          rcases hs with rfl | rfl | rfl <;> contradiction

theorem find_none (a b : A) : D.find a b = none ↔ ∀ s, D.tau s a ≠ b := by
  constructor
  · intro h s he
    rw [← D.find_eq a b s] at he
    rw [h] at he
    contradiction
  · intro h
    cases e : D.find a b with
    | none => rfl
    | some s => exact False.elim (h s ((D.find_eq a b s).mp e))

def ext : Sum A Three → Sum A Three → Sum A Three
  | .inl a, .inl b => match D.find a b with
      | none => .inl (D.f a b)
      | some s => .inr s
  | .inl a, .inr s => .inl (D.f a (D.tau s a))
  | .inr s, .inl b => .inl (D.f (D.inv s b) b)
  | .inr s, .inr t => .inr (s+t)

theorem ext_row : ∀ a : Sum A Three, Function.Injective (D.ext a) := by
  intro a b c h
  cases a with
  | inl a =>
    cases b with
    | inl b =>
      cases c with
      | inl c =>
        simp only [ext] at h
        cases e : D.find a b <;> cases g : D.find a c <;> simp [e,g] at h
        · exact congrArg Sum.inl (D.left a h)
        · rename_i s t
          subst t
          exact congrArg Sum.inl (((D.find_eq a b s).mp e).symm.trans ((D.find_eq a c s).mp g))
      | inr t =>
        simp only [ext] at h
        cases e : D.find a b <;> simp [e] at h
        exact False.elim (((D.find_none a b).mp e t) (D.left a h).symm)
    | inr s =>
      cases c with
      | inl c =>
        simp only [ext] at h
        cases e : D.find a c <;> simp [e] at h
        exact False.elim (((D.find_none a c).mp e s) (D.left a h))
      | inr t =>
        simp only [ext, Sum.inl.injEq, Sum.inr.injEq] at h ⊢
        exact D.disjoint a s t (D.left a h)
  | inr s =>
    cases b with
    | inl b =>
      cases c with
      | inl c =>
        simp only [ext, Sum.inl.injEq] at h ⊢
        have e : D.f (D.inv s b) (D.tau s (D.inv s b)) = D.f (D.inv s c) (D.tau s (D.inv s c)) := by simpa [D.tau_inv] using h
        have g := D.transversal s e
        exact (D.tau_inv s b).symm.trans ((congrArg (D.tau s) g).trans (D.tau_inv s c))
      | inr t => simp [ext] at h
    | inr t =>
      cases c with
      | inl c => simp [ext] at h
      | inr u =>
        simp only [ext, Sum.inr.injEq] at h ⊢
        exact (show ∀ s t u : Three, s+t=s+u → t=u by decide) s t u h

theorem ext_col : ∀ b : Sum A Three, Function.Injective (fun a => D.ext a b) := by
  intro b a c h
  cases b with
  | inl b =>
    cases a with
    | inl a =>
      cases c with
      | inl c =>
        simp only [ext] at h
        cases e : D.find a b <;> cases g : D.find c b <;> simp [e,g] at h
        · exact congrArg Sum.inl (D.right b h)
        · rename_i s t
          subst t
          have h1 := congrArg (D.inv s) ((D.find_eq a b s).mp e)
          have h2 := congrArg (D.inv s) ((D.find_eq c b s).mp g)
          simp only [D.inv_tau] at h1 h2
          exact congrArg Sum.inl (h1.trans h2.symm)
      | inr t =>
        simp only [ext] at h
        cases e : D.find a b <;> simp [e] at h
        have g := congrArg (D.tau t) (D.right b h)
        rw [D.tau_inv] at g
        exact False.elim (((D.find_none a b).mp e t) g)
    | inr s =>
      cases c with
      | inl c =>
        simp only [ext] at h
        cases e : D.find c b <;> simp [e] at h
        have g := congrArg (D.tau s) (D.right b h)
        rw [D.tau_inv] at g
        exact False.elim (((D.find_none c b).mp e s) g.symm)
      | inr t =>
        simp only [ext, Sum.inl.injEq, Sum.inr.injEq] at h ⊢
        have g := D.right b h
        exact D.disjoint (D.inv s b) s t ((D.tau_inv s b).trans (by rw [g, D.tau_inv]))
  | inr t =>
    cases a with
    | inl a =>
      cases c with
      | inl c =>
        simp only [ext, Sum.inl.injEq] at h ⊢
        exact D.transversal t h
      | inr u => simp [ext] at h
    | inr s =>
      cases c with
      | inl c => simp [ext] at h
      | inr u =>
        simp only [ext, Sum.inr.injEq] at h ⊢
        exact (show ∀ s u t : Three, s+t=u+t → s=u by decide) s u t h

-- The three marked cells on each old row have the intended new colours.
theorem marked (a : A) (s : Three) : D.ext (.inl a) (.inl (D.tau s a)) = .inr s := by
  simp [ext,(D.find_eq a (D.tau s a) s).mpr rfl]

-- Extension preserves any automorphism that commutes with the transversal maps.
def lift (g : A → A) : Sum A Three → Sum A Three
  | .inl a => .inl (g a)
  | .inr s => .inr s

theorem find_equivariant (g : A → A) (hg : Function.Injective g)
    (ht : ∀ s a, D.tau s (g a) = g (D.tau s a)) (a b : A) :
    D.find (g a) (g b) = D.find a b := by
  cases e : D.find a b with
  | some s => apply (D.find_eq (g a) (g b) s).mpr
              rw [ht, (D.find_eq a b s).mp e]
  | none => apply (D.find_none (g a) (g b)).mpr
            intro s h; apply (D.find_none a b).mp e s
            exact hg ((ht s a).symm.trans h)

theorem ext_equivariant (g : A → A) (hg : Function.Injective g)
    (hf : ∀ a b, D.f (g a) (g b) = g (D.f a b))
    (ht : ∀ s a, D.tau s (g a) = g (D.tau s a))
    (x y : Sum A Three) :
    D.ext (lift g x) (lift g y) = lift g (D.ext x y) := by
  have hi (s : Three) (b : A) : D.inv s (g b) = g (D.inv s b) := by
    have e : D.tau s (D.inv s (g b)) = D.tau s (g (D.inv s b)) := by
      rw [D.tau_inv,ht,D.tau_inv]
    simpa [D.inv_tau] using congrArg (D.inv s) e
  cases x <;> cases y <;> simp only [lift,ext]
  · rw [D.find_equivariant g hg ht]
    split <;> simp [hf]
  · rw [ht,hf]
  · rw [hi,hf]

#print axioms ext_equivariant
#print axioms ext_row
#print axioms ext_col
#print axioms marked
end Data

section Switch
variable {X Y : Type} [DecidableEq Y]

def flip (a b : Y) (v : Y) : Y := if v=a then b else if v=b then a else v

theorem flip_twice (a b v : Y) : flip a b (flip a b v) = v := by
  unfold flip
  split <;> rename_i h
  · subst v; by_cases e : b=a <;> simp [e]
  · split <;> rename_i e
    · subst v; simp
    · simp

theorem flip_injective (a b : Y) : Function.Injective (flip a b) := by
  intro v w h
  simpa only [flip_twice] using congrArg (flip a b) h

-- A selected subset of an injective line is closed under the colour switch.
-- The switched line is injective, even when the selected subset is proper.
theorem switch_line (f : X → Y) (hf : Function.Injective f) (p : X → Bool)
    (a b : Y) (closed : ∀ x, p x = true → ∃ z, p z = true ∧ f z = flip a b (f x)) :
    Function.Injective (fun x => if p x then flip a b (f x) else f x) := by
  intro x y h
  cases hx : p x <;> cases hy : p y <;> simp [hx,hy] at h
  · exact hf h
  · obtain ⟨z,hz,he⟩ := closed y hy
    have e : x=z := hf (h.trans he.symm)
    rw [e,hz] at hx
    contradiction
  · obtain ⟨z,hz,he⟩ := closed x hx
    have e : y=z := hf (h.symm.trans he.symm)
    rw [e,hz] at hy
    contradiction
  · exact hf (flip_injective a b h)

#print axioms switch_line
end Switch
end Prolong59
