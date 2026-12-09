import Std

/-! Supporting core for Bahturin--Olshanskii P7.
    No field or dimension library is assumed. The actual algebraic signature
    is kept (zero, addition, scalar multiplication, bilinear product).
    Finite-dimensional stabilization and the multiplication-algebra argument
    are mathematical steps in the accompanying manuscript, not hidden axioms. -/
namespace ProjectiveNilpotentAgent17

structure Ops (K A : Type) where
  zero : A
  add : A → A → A
  smul : K → A → A
  mul : A → A → A

structure ZeroLaws {K A : Type} (o : Ops K A) : Prop where
  add_zero : o.add o.zero o.zero = o.zero
  smul_zero : ∀ c, o.smul c o.zero = o.zero
  mul_zero : ∀ a, o.mul a o.zero = o.zero
  zero_mul : ∀ a, o.mul o.zero a = o.zero

structure IsHom {K A B : Type} (o : Ops K A) (p : Ops K B) (f : A → B) : Prop where
  zero : f o.zero = p.zero
  add : ∀ a b, f (o.add a b) = p.add (f a) (f b)
  smul : ∀ c a, f (o.smul c a) = p.smul c (f a)
  mul : ∀ a b, f (o.mul a b) = p.mul (f a) (f b)

inductive Term (K X : Type) where
  | var : X → Term K X
  | zero : Term K X
  | add : Term K X → Term K X → Term K X
  | smul : K → Term K X → Term K X
  | mul : Term K X → Term K X → Term K X

namespace Term
variable {K X Y A : Type}
def eval (o : Ops K A) (v : X → A) : Term K X → A
  | .var x => v x
  | .zero => o.zero
  | .add t u => o.add (eval o v t) (eval o v u)
  | .smul c t => o.smul c (eval o v t)
  | .mul t u => o.mul (eval o v t) (eval o v u)

def subst (s : X → Term K Y) : Term K X → Term K Y
  | .var x => s x
  | .zero => .zero
  | .add t u => .add (subst s t) (subst s u)
  | .smul c t => .smul c (subst s t)
  | .mul t u => .mul (subst s t) (subst s u)

theorem eval_subst (o : Ops K A) (v : Y → A) (s : X → Term K Y) (t : Term K X) :
    eval o v (subst s t) = eval o (fun x => eval o v (s x)) t := by
  induction t <;> simp_all [eval, subst]

theorem eval_zero (o : Ops K A) (h : ZeroLaws o) (t : Term K X) :
    eval o (fun _ => o.zero) t = o.zero := by
  induction t <;> simp_all [eval, h.add_zero, h.smul_zero, h.mul_zero]
end Term

/- Contexts have one distinguished linear input and may have sums of
   occurrences; all side factors are terms in the parameter variables only. -/
inductive Context (K X : Type) where
  | hole : Context K X
  | zero : Context K X
  | add : Context K X → Context K X → Context K X
  | smul : K → Context K X → Context K X
  | left : Term K X → Context K X → Context K X
  | right : Context K X → Term K X → Context K X

namespace Context
variable {K X A : Type}
def eval (o : Ops K A) (v : X → A) (y : A) : Context K X → A
  | .hole => y
  | .zero => o.zero
  | .add c d => o.add (eval o v y c) (eval o v y d)
  | .smul a c => o.smul a (eval o v y c)
  | .left t c => o.mul (Term.eval o v t) (eval o v y c)
  | .right c t => o.mul (eval o v y c) (Term.eval o v t)

def guarded : Context K X → Prop
  | .hole => False
  | .zero => True
  | .add c d => guarded c ∧ guarded d
  | .smul _ c => guarded c
  | .left _ _ => True
  | .right _ _ => True

theorem eval_hole_zero (o : Ops K A) (h : ZeroLaws o) (v : X → A) (c : Context K X) :
    eval o v o.zero c = o.zero := by
  induction c <;> simp_all [eval, h.add_zero, h.smul_zero, h.mul_zero, h.zero_mul]

theorem eval_params_zero (o : Ops K A) (h : ZeroLaws o) (y : A) (c : Context K X)
    (hc : guarded c) : eval o (fun _ => o.zero) y c = o.zero := by
  induction c with
  | hole => exact False.elim hc
  | zero => rfl
  | add c d ihc ihd =>
    simp only [guarded] at hc
    simp [eval, ihc hc.1, ihd hc.2, h.add_zero]
  | smul a c ih =>
    simp only [guarded] at hc
    simp [eval, ih hc, h.smul_zero]
  | left t c _ => simp [eval, Term.eval_zero o h t, h.zero_mul]
  | right c t _ => simp [eval, Term.eval_zero o h t, h.mul_zero]
end Context

variable {K A : Type}
def iter (f : A → A) : Nat → A → A
  | 0 => id
  | n+1 => fun x => f (iter f n x)

theorem hom_iter (o : Ops K A) (f : A → A) (h : IsHom o o f) (n : Nat) :
    IsHom o o (iter f n) := by
  induction n with
  | zero => exact ⟨rfl, fun _ _ => rfl, fun _ _ => rfl, fun _ _ => rfl⟩
  | succ n ih =>
    constructor
    · simp [iter, ih.zero, h.zero]
    · intro a b; simp [iter, ih.add, h.add]
    · intro c a; simp [iter, ih.smul, h.smul]
    · intro a b; simp [iter, ih.mul, h.mul]

def InRange (f : A → A) (x : A) : Prop := ∃ y, f y = x

theorem range_zero (o : Ops K A) (g : A → A) (hg : IsHom o o g) : InRange g o.zero :=
  ⟨o.zero, hg.zero⟩

theorem range_add (o : Ops K A) (g : A → A) (hg : IsHom o o g)
    {x y : A} (hx : InRange g x) (hy : InRange g y) : InRange g (o.add x y) := by
  obtain ⟨a, rfl⟩ := hx
  obtain ⟨b, rfl⟩ := hy
  exact ⟨o.add a b, hg.add a b⟩

theorem range_smul (o : Ops K A) (g : A → A) (hg : IsHom o o g)
    (c : K) {x : A} (hx : InRange g x) : InRange g (o.smul c x) := by
  obtain ⟨a, rfl⟩ := hx
  exact ⟨o.smul c a, hg.smul c a⟩

theorem range_mul (o : Ops K A) (g : A → A) (hg : IsHom o o g)
    {x y : A} (hx : InRange g x) (hy : InRange g y) : InRange g (o.mul x y) := by
  obtain ⟨a, rfl⟩ := hx
  obtain ⟨b, rfl⟩ := hy
  exact ⟨o.mul a b, hg.mul a b⟩

/- If the image of g is stable and g is injective there, the inverse
   of its restriction gives a genuine algebra retraction. This works
   without assuming a finite field or an idempotent power. -/
theorem stable_image_retraction (o : Ops K A) (g : A → A) (hg : IsHom o o g)
    (hs : ∀ x, ∃ y, g (g y) = g x)
    (hi : ∀ x y, InRange g x → InRange g y → g x = g y → x = y) :
    ∃ e : A → A, IsHom o o e ∧
      (∀ x, InRange g (e x)) ∧ (∀ x, InRange g x → e x = x) := by
  classical
  let e : A → A := fun x => g (Classical.choose (hs x))
  have he (x : A) : InRange g (e x) := ⟨Classical.choose (hs x), rfl⟩
  have hge (x : A) : g (e x) = g x := Classical.choose_spec (hs x)
  have hf (x : A) (hx : InRange g x) : e x = x := hi _ _ (he x) hx (hge x)
  refine ⟨e, ?_, he, hf⟩
  constructor
  · exact hf _ (range_zero o g hg)
  · intro a b
    apply hi _ _ (he _) (range_add o g hg (he a) (he b))
    rw [hge, hg.add, hg.add, hge, hge]
  · intro c a
    apply hi _ _ (he _) (range_smul o g hg c (he a))
    rw [hge, hg.smul, hg.smul, hge]
  · intro a b
    apply hi _ _ (he _) (range_mul o g hg (he a) (he b))
    rw [hge, hg.mul, hg.mul, hge, hge]

/- The two specialization maps kill opposite sets of variables. Their
   equations exhibit strict inclusion on both sides of the stable image. -/
theorem strict_between (o : Ops K A) (g p q : A → A) (y w : A)
    (hfix : ∀ x, p x = x → g x = x)
    (hw : InRange g w) (hwp : p w = o.zero) (hw0 : w ≠ o.zero)
    (hq : ∀ x, q (g x) = o.zero) (hyq : q y ≠ o.zero) :
    (∀ x, p x = x → InRange g x) ∧
    (∃ x, InRange g x ∧ p x ≠ x) ∧ (∃ x, ¬ InRange g x) := by
  refine ⟨?_, ⟨w, hw, ?_⟩, ⟨y, ?_⟩⟩
  · intro x hx; exact ⟨x, hfix x hx⟩
  · intro h; exact hw0 (h.symm.trans hwp)
  · rintro ⟨x, rfl⟩; exact hyq (hq x)

/- The mathematical proof takes d(n) = dimension of a nontrivial
   relatively free algebra. Its strict monotonicity rules out any free
   algebra of finite rank between two consecutive dimensions. -/
theorem no_intermediate_free_rank (d : Nat → Nat) (hd : ∀ i j, i ≤ j → d i ≤ d j)
    (n r : Nat) (h₁ : d n < r) (h₂ : r < d (n+1)) : ∀ k, r ≠ d k := by
  intro k hk
  by_cases h : k ≤ n
  · have := hd k n h; omega
  · have := hd (n+1) k (by omega); omega

#print axioms Term.eval_subst
#print axioms Term.eval_zero
#print axioms Context.eval_hole_zero
#print axioms Context.eval_params_zero
#print axioms hom_iter
#print axioms stable_image_retraction
#print axioms strict_between
#print axioms no_intermediate_free_rank
end ProjectiveNilpotentAgent17

namespace ProjectiveNilpotentAgent17.BooleanRetracts

variable {K A X : Type} {k : Nat}

abbrev Choice (k : Nat) := Fin k → Bool → Bool

def inter (s t : Choice k) : Choice k := fun j b => s j b && t j b
def union (s t : Choice k) : Choice k := fun j b => s j b || t j b

def le (s t : Choice k) : Prop := ∀ j b, s j b = true → t j b = true

theorem hom_comp (o : Ops K A) (f g : A → A) (hf : IsHom o o f) (hg : IsHom o o g) :
    IsHom o o (fun a => f (g a)) where
  zero := by rw [hg.zero, hf.zero]
  add := by intro a b; rw [hg.add, hf.add]
  smul := by intro c a; rw [hg.smul, hf.smul]
  mul := by intro a b; rw [hg.mul, hf.mul]

structure SplitData (o : Ops K A) (x : X → A) (y : Fin k → A)
    (E C : A → A) : Prop where
  zero_add : ∀ a, o.add o.zero a = a
  add_zero : ∀ a, o.add a o.zero = a
  E_zero : E o.zero = o.zero
  C_zero : C o.zero = o.zero
  E_add : ∀ a b, E (o.add a b) = o.add (E a) (E b)
  C_add : ∀ a b, C (o.add a b) = o.add (C a) (C b)
  EE : ∀ a, E (E a) = E a
  CC : ∀ a, C (C a) = C a
  EC : ∀ a, E (C a) = o.zero
  CE : ∀ a, C (E a) = o.zero
  split : ∀ a, o.add (E a) (C a) = a
  E_nonzero : ∀ j, E (y j) ≠ o.zero
  C_nonzero : ∀ j, C (y j) ≠ o.zero
  naturalE : ∀ f, IsHom o o f → (∀ i, f (x i) = x i) → ∀ a, f (E a) = E (f a)
  naturalC : ∀ f, IsHom o o f → (∀ i, f (x i) = x i) → ∀ a, f (C a) = C (f a)

def selected (o : Ops K A) (y : Fin k → A) (E C : A → A) (s : Choice k) (j : Fin k) :=
  o.add (if s j false then E (y j) else o.zero) (if s j true then C (y j) else o.zero)

def component (y : Fin k → A) (E C : A → A) (j : Fin k) (b : Bool) :=
  if b then C (y j) else E (y j)

structure FreeData (o : Ops K A) (x : X → A) (y : Fin k → A) : Prop where
  lift : ∀ v : Fin k → A, ∃ f : A → A, IsHom o o f ∧
    (∀ i, f (x i) = x i) ∧ (∀ j, f (y j) = v j)
  unique : ∀ f g : A → A, IsHom o o f → IsHom o o g →
    (∀ i, f (x i) = g (x i)) → (∀ j, f (y j) = g (y j)) → f = g
  generated : ∀ H : A → Prop, H o.zero →
    (∀ a b, H a → H b → H (o.add a b)) →
    (∀ c a, H a → H (o.smul c a)) →
    (∀ a b, H a → H b → H (o.mul a b)) →
    (∀ i, H (x i)) → (∀ j, H (y j)) → ∀ a, H a

noncomputable def proj (o : Ops K A) (x : X → A) (y : Fin k → A) (E C : A → A)
    (F : FreeData o x y) (s : Choice k) : A → A :=
  Classical.choose (F.lift (selected o y E C s))

theorem proj_spec (o : Ops K A) (x : X → A) (y : Fin k → A) (E C : A → A)
    (F : FreeData o x y) (s : Choice k) :
    IsHom o o (proj o x y E C F s) ∧ (∀ i, proj o x y E C F s (x i) = x i) ∧
    (∀ j, proj o x y E C F s (y j) = selected o y E C s j) :=
  Classical.choose_spec (F.lift (selected o y E C s))

theorem selected_E (o : Ops K A) (x : X → A) (y : Fin k → A) (E C : A → A)
    (D : SplitData o x y E C) (s : Choice k) (j : Fin k) :
    E (selected o y E C s j) = if s j false then E (y j) else o.zero := by
  cases h₁ : s j false <;> cases h₂ : s j true <;>
    simp [selected, h₁, h₂, D.E_add, D.E_zero, D.EE, D.EC, D.add_zero, D.zero_add]

theorem selected_C (o : Ops K A) (x : X → A) (y : Fin k → A) (E C : A → A)
    (D : SplitData o x y E C) (s : Choice k) (j : Fin k) :
    C (selected o y E C s j) = if s j true then C (y j) else o.zero := by
  cases h₁ : s j false <;> cases h₂ : s j true <;>
    simp [selected, h₁, h₂, D.C_add, D.C_zero, D.CC, D.CE, D.add_zero, D.zero_add]

theorem proj_component (o : Ops K A) (x : X → A) (y : Fin k → A) (E C : A → A)
    (D : SplitData o x y E C) (F : FreeData o x y) (s : Choice k) (j : Fin k) (b : Bool) :
    proj o x y E C F s (component y E C j b) =
      if s j b then component y E C j b else o.zero := by
  obtain ⟨h, hx, hy⟩ := proj_spec o x y E C F s
  cases b
  · simp only [component, Bool.false_eq_true, ↓reduceIte]
    rw [D.naturalE _ h hx, hy, selected_E o x y E C D s j]
  · simp only [component, ↓reduceIte]
    rw [D.naturalC _ h hx, hy, selected_C o x y E C D s j]

theorem comp_nonzero (o : Ops K A) (x : X → A) (y : Fin k → A) (E C : A → A)
    (D : SplitData o x y E C) (j : Fin k) (b : Bool) : component y E C j b ≠ o.zero := by
  cases b <;> simp [component, D.E_nonzero, D.C_nonzero]

theorem proj_inter (o : Ops K A) (x : X → A) (y : Fin k → A) (E C : A → A)
    (D : SplitData o x y E C) (F : FreeData o x y) (s t : Choice k) :
    (fun a => proj o x y E C F s (proj o x y E C F t a)) = proj o x y E C F (inter s t) := by
  obtain ⟨hs, hxs, hys⟩ := proj_spec o x y E C F s
  obtain ⟨ht, hxt, hyt⟩ := proj_spec o x y E C F t
  obtain ⟨hi, hxi, hyi⟩ := proj_spec o x y E C F (inter s t)
  apply F.unique _ _ (hom_comp o _ _ hs ht) hi
  · intro i; simp [hxt, hxs, hxi]
  · intro j
    simp only [hyt, hyi, selected, hs.add]
    have hp := proj_component o x y E C D F s j false
    have hm := proj_component o x y E C D F s j true
    simp [component] at hp hm
    cases a₁ : s j false <;> cases a₂ : s j true <;>
      cases b₁ : t j false <;> cases b₂ : t j true <;>
      simp_all [inter, hs.zero]

theorem proj_idem (o : Ops K A) (x : X → A) (y : Fin k → A) (E C : A → A)
    (D : SplitData o x y E C) (F : FreeData o x y) (s : Choice k) (a : A) :
    proj o x y E C F s (proj o x y E C F s a) = proj o x y E C F s a := by
  have h : inter s s = s := by funext j b; cases h : s j b <;> simp [inter, h]
  have he := congrFun (proj_inter o x y E C D F s s) a
  simpa only [h] using he

theorem proj_fixed (o : Ops K A) (x : X → A) (y : Fin k → A) (E C : A → A)
    (D : SplitData o x y E C) (F : FreeData o x y) (s : Choice k) (a : A) :
    InRange (proj o x y E C F s) a ↔ proj o x y E C F s a = a := by
  constructor
  · rintro ⟨v, rfl⟩; exact proj_idem o x y E C D F s v
  · intro h; exact ⟨a, h⟩

theorem range_le_iff (o : Ops K A) (x : X → A) (y : Fin k → A) (E C : A → A)
    (D : SplitData o x y E C) (F : FreeData o x y) (s t : Choice k) :
    (∀ a, InRange (proj o x y E C F s) a → InRange (proj o x y E C F t) a) ↔ le s t := by
  constructor
  · intro h j b hb
    have h₁ := proj_component o x y E C D F s j b
    simp [hb] at h₁
    have h₂ := h _ ⟨_, h₁⟩
    have ht := (proj_fixed o x y E C D F t _).mp h₂
    rw [proj_component o x y E C D F t j b] at ht
    cases htb : t j b
    · simp [htb] at ht; exact False.elim (comp_nonzero o x y E C D j b ht.symm)
    · rfl
  · intro h a ha
    obtain ⟨v, rfl⟩ := ha
    have hi : inter t s = s := by
      funext j b
      cases hs : s j b
      · simp [inter, hs]
      · simp [inter, hs, h j b hs]
    have he := congrFun (proj_inter o x y E C D F t s) v
    exact (proj_fixed o x y E C D F t _).mpr (by simpa only [hi] using he)

theorem range_meet (o : Ops K A) (x : X → A) (y : Fin k → A) (E C : A → A)
    (D : SplitData o x y E C) (F : FreeData o x y) (s t : Choice k) (a : A) :
    InRange (proj o x y E C F (inter s t)) a ↔
      InRange (proj o x y E C F s) a ∧ InRange (proj o x y E C F t) a := by
  constructor
  · intro h
    constructor
    · apply (range_le_iff o x y E C D F (inter s t) s).mpr _ a h
      intro j b hh; cases h : s j b <;> simp [inter, h] at hh ⊢
    · apply (range_le_iff o x y E C D F (inter s t) t).mpr _ a h
      intro j b hh; cases h : t j b <;> simp [inter, h] at hh ⊢
  · rintro ⟨hs, ht⟩
    refine ⟨a, ?_⟩
    rw [← congrFun (proj_inter o x y E C D F s t) a]
    rw [(proj_fixed o x y E C D F t a).mp ht, (proj_fixed o x y E C D F s a).mp hs]

/-- The union range is the least algebra-closed set containing both ranges. -/
theorem range_join_least (o : Ops K A) (x : X → A) (y : Fin k → A) (E C : A → A)
    (D : SplitData o x y E C) (F : FreeData o x y) (s t : Choice k) (H : A → Prop)
    (hz : H o.zero) (ha : ∀ a b, H a → H b → H (o.add a b))
    (hc : ∀ c a, H a → H (o.smul c a)) (hm : ∀ a b, H a → H b → H (o.mul a b))
    (hs : ∀ a, InRange (proj o x y E C F s) a → H a)
    (ht : ∀ a, InRange (proj o x y E C F t) a → H a) :
    ∀ a, InRange (proj o x y E C F (union s t)) a → H a := by
  let p := proj o x y E C F (union s t)
  obtain ⟨hp, hpx, hpy⟩ := proj_spec o x y E C F (union s t)
  have hchosen (j : Fin k) (b : Bool) : H (if union s t j b then component y E C j b else o.zero) := by
    cases hh : union s t j b
    · simpa [hh] using hz
    · simp only [↓reduceIte]
      have hor : s j b = true ∨ t j b = true := by
        cases hs : s j b <;> cases ht : t j b <;> simp_all [union]
      rcases hor with h | h
      · apply hs _
        exact ⟨component y E C j b, by rw [proj_component o x y E C D F s j b]; simp [h]⟩
      · apply ht _
        exact ⟨component y E C j b, by rw [proj_component o x y E C D F t j b]; simp [h]⟩
  have hall : ∀ a, H (p a) := by
    apply F.generated (fun a => H (p a))
    · simpa [p, hp.zero] using hz
    · intro a b h₁ h₂; change H (proj o x y E C F (union s t) (o.add a b)); rw [hp.add]; exact ha _ _ h₁ h₂
    · intro c a h; change H (proj o x y E C F (union s t) (o.smul c a)); rw [hp.smul]; exact hc _ _ h
    · intro a b h₁ h₂; change H (proj o x y E C F (union s t) (o.mul a b)); rw [hp.mul]; exact hm _ _ h₁ h₂
    · intro i; change H (proj o x y E C F (union s t) (x i)); rw [hpx]
      exact hs _ ⟨x i, (proj_spec o x y E C F s).2.1 i⟩
    · intro j; change H (proj o x y E C F (union s t) (y j)); rw [hpy]
      exact ha _ _ (by simpa [component] using hchosen j false)
        (by simpa [component] using hchosen j true)
  rintro a ⟨v, rfl⟩
  exact hall v

#print axioms proj_inter
#print axioms range_le_iff
#print axioms range_meet
#print axioms range_join_least
end ProjectiveNilpotentAgent17.BooleanRetracts
