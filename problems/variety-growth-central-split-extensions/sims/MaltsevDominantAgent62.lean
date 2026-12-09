import Std

namespace MaltsevDominantAgent62

universe u v w

-- A chosen Maltsev term may be added as a basic operation without changing
-- the clone or congruences.  The remaining signature has arbitrary arities.
structure Alg (S : Nat → Type u) (A : Type v) where
  p : A → A → A → A
  left : ∀ x y, p x y y = x
  right : ∀ x y, p x x y = y
  op : ∀ {k}, S k → (Fin k → A) → A

-- Literal polynomial terms: parameter symbols range over the algebra.
inductive Poly (S : Nat → Type u) (A : Type v) (V : Type w) where
  | var : V → Poly S A V
  | param : A → Poly S A V
  | mal : Poly S A V → Poly S A V → Poly S A V → Poly S A V
  | app : {k : Nat} → S k → (Fin k → Poly S A V) → Poly S A V

namespace Poly

def eval {S : Nat → Type u} {A : Type v} {V : Type w}
    (D : Alg S A) (t : Poly S A V) (x : V → A) : A :=
  match t with
  | .var i => x i
  | .param a => a
  | .mal a b c => D.p (eval D a x) (eval D b x) (eval D c x)
  | .app f ts => D.op f (fun i => eval D (ts i) x)

def mapParam {S : Nat → Type u} {A : Type v} {B : Type v} {V : Type w}
    (f : A → B) : Poly S A V → Poly S B V
  | .var i => .var i
  | .param a => .param (f a)
  | .mal a b c => .mal (mapParam f a) (mapParam f b) (mapParam f c)
  | .app g ts => .app g (fun i => mapParam f (ts i))

def subst {S : Nat → Type u} {A : Type v} {V W : Type w}
    (t : Poly S A V) (f : V → Poly S A W) : Poly S A W :=
  match t with
  | .var i => f i
  | .param a => .param a
  | .mal a b c => .mal (subst a f) (subst b f) (subst c f)
  | .app g ts => .app g (fun i => subst (ts i) f)

theorem eval_subst {S : Nat → Type u} {A : Type v} {V W : Type w}
    (D : Alg S A) (t : Poly S A V) (f : V → Poly S A W) (x : W → A) :
    eval D (subst t f) x = eval D t (fun i => eval D (f i) x) := by
  induction t with
  | var i => rfl
  | param a => rfl
  | mal a b c ha hb hc => simp [subst,eval,ha,hb,hc]
  | app g ts ih =>
    simp only [subst,eval]
    congr 1
    funext i
    exact ih i

end Poly

structure Cong {S : Nat → Type u} {A : Type v} (D : Alg S A) where
  rel : A → A → Prop
  refl : ∀ x, rel x x
  symm : ∀ {x y}, rel x y → rel y x
  trans : ∀ {x y z}, rel x y → rel y z → rel x z
  mal : ∀ {a a' b b' c c'}, rel a a' → rel b b' → rel c c' →
    rel (D.p a b c) (D.p a' b' c')
  op : ∀ {k} (f : S k) {x y : Fin k → A}, (∀ i, rel (x i) (y i)) →
    rel (D.op f x) (D.op f y)

structure Hom {S : Nat → Type u} {A B : Type v} (D : Alg S A) (E : Alg S B)
    (f : A → B) : Prop where
  mal : ∀ x y z, f (D.p x y z) = E.p (f x) (f y) (f z)
  op : ∀ {k} (g : S k) (x : Fin k → A), f (D.op g x) = E.op g (fun i => f (x i))

theorem eval_congr {S : Nat → Type u} {A : Type v} {V : Type w}
    {D : Alg S A} (r : Cong D) (t : Poly S A V) {x y : V → A}
    (h : ∀ i, r.rel (x i) (y i)) : r.rel (Poly.eval D t x) (Poly.eval D t y) := by
  induction t with
  | var i => exact h i
  | param a => exact r.refl a
  | mal a b c ha hb hc => exact r.mal ha hb hc
  | app g ts ih => exact r.op g ih

theorem eval_lift {S : Nat → Type u} {A B : Type v} {V : Type w}
    {D : Alg S A} {E : Alg S B} {f : A → B} (hf : Hom D E f)
    (s : B → A) (hs : ∀ b, f (s b) = b) (t : Poly S B V) (x : V → A) :
    f (Poly.eval D (Poly.mapParam s t) x) = Poly.eval E t (fun i => f (x i)) := by
  induction t with
  | var i => rfl
  | param b => exact hs b
  | mal a b c ha hb hc => simp [Poly.mapParam,Poly.eval,hf.mal,ha,hb,hc]
  | app g ts ih =>
    simp only [Poly.mapParam,Poly.eval,hf.op]
    congr 1
    funext i
    exact ih i

-- Direct image, not just image of an equivalence after choosing a section.
def imageRel {A B : Type v} (f : A → B) (r : A → A → Prop) (x y : B) : Prop :=
  ∃ a b, r a b ∧ f a = x ∧ f b = y

theorem lift_tuples {A B : Type v} {V : Type w} {f : A → B} {r : A → A → Prop}
    {x y : V → B} (h : ∀ i, imageRel f r (x i) (y i)) :
    ∃ a b : V → A, (∀ i, r (a i) (b i)) ∧ (∀ i, f (a i) = x i) ∧ (∀ i, f (b i) = y i) := by
  classical
  let a := fun i => Classical.choose (h i)
  let b := fun i => Classical.choose (Classical.choose_spec (h i))
  refine ⟨a,b,?_,?_,?_⟩
  · intro i
    exact (Classical.choose_spec (Classical.choose_spec (h i))).1
  · intro i
    exact (Classical.choose_spec (Classical.choose_spec (h i))).2.1
  · intro i
    exact (Classical.choose_spec (Classical.choose_spec (h i))).2.2

theorem image_lift {S : Nat → Type u} {A B : Type v}
    {D : Alg S A} {E : Alg S B} {f : A → B} (hf : Hom D E f) (r : Cong D)
    (a : A) (b : B) (h : imageRel f r.rel (f a) b) : ∃ c, r.rel a c ∧ f c = b := by
  obtain ⟨x,y,hxy,hx,hy⟩ := h
  refine ⟨D.p a x y,?_,?_⟩
  · have hh := r.mal (r.refl a) (r.refl x) hxy
    rw [D.left] at hh
    exact hh
  · rw [hf.mal,hx,hy,E.right]

-- Images of congruences under surjective homomorphisms are congruences.
noncomputable def imageCong {S : Nat → Type u} {A B : Type v}
    {D : Alg S A} {E : Alg S B} {f : A → B} (hf : Hom D E f)
    (hs : Function.Surjective f) (r : Cong D) : Cong E where
  rel := imageRel f r.rel
  refl := by
    intro x
    obtain ⟨a,ha⟩ := hs x
    exact ⟨a,a,r.refl a,ha,ha⟩
  symm := by
    rintro x y ⟨a,b,hab,ha,hb⟩
    exact ⟨b,a,r.symm hab,hb,ha⟩
  trans := by
    rintro x y z ⟨a,b,hab,ha,hb⟩ hyz
    have h : imageRel f r.rel (f b) z := by rw [hb]; exact hyz
    obtain ⟨c,hbc,hc⟩ := image_lift hf r b z h
    exact ⟨a,c,r.trans hab hbc,ha,hc⟩
  mal := by
    rintro a a' b b' c c' ⟨x,x',hx,hxa,hxa'⟩ ⟨y,y',hy,hyb,hyb'⟩ ⟨z,z',hz,hzc,hzc'⟩
    refine ⟨D.p x y z,D.p x' y' z',r.mal hx hy hz,?_,?_⟩
    · rw [hf.mal,hxa,hyb,hzc]
    · rw [hf.mal,hxa',hyb',hzc']
  op := by
    intro k g x y h
    obtain ⟨a,b,hab,ha,hb⟩ := lift_tuples h
    refine ⟨D.op g a,D.op g b,r.op g hab,?_,?_⟩
    · rw [hf.op]
      congr 1
      funext i
      exact ha i
    · rw [hf.op]
      congr 1
      funext i
      exact hb i

-- Literal self-centralization term condition, with arbitrary finite blocks
-- of variables and arbitrary polynomial parameters.
def Abelian {S : Nat → Type u} {A : Type v} {D : Alg S A} (r : Cong D) : Prop :=
  ∀ (m n : Nat) (t : Poly S A (Sum (Fin m) (Fin n)))
    (x x' : Fin m → A) (y y' : Fin n → A),
    (∀ i, r.rel (x i) (x' i)) → (∀ j, r.rel (y j) (y' j)) →
    Poly.eval D t (Sum.elim x y) = Poly.eval D t (Sum.elim x y') →
    Poly.eval D t (Sum.elim x' y) = Poly.eval D t (Sum.elim x' y')

-- A Maltsev rectangle has the fourth corner modulo the intersection.
theorem rectangle_mod {S : Nat → Type u} {A B : Type v}
    {D : Alg S A} {E : Alg S B} {f : A → B} (hf : Hom D E f)
    (r s : Cong D) (hm : ∀ x y, r.rel x y → s.rel x y → f x = f y)
    {a b c d : A} (hac : r.rel a c) (hbd : r.rel b d)
    (hab : s.rel a b) (hcd : s.rel c d) :
    f d = E.p (f c) (f a) (f b) := by
  have hr := r.mal (r.symm hac) (r.refl a) hbd
  rw [D.right] at hr
  have hs := s.mal hcd hab (s.refl b)
  rw [D.left] at hs
  have h := hm (D.p c a b) d hr hs
  rw [hf.mal] at h
  exact h.symm

theorem sumElim_rel {A : Type v} {m n : Nat} {r : A → A → Prop}
    {a a' : Fin m → A} {b b' : Fin n → A}
    (ha : ∀ i, r (a i) (a' i)) (hb : ∀ j, r (b j) (b' j)) :
    ∀ z, r (Sum.elim a b z) (Sum.elim a' b' z) := by
  intro z
  cases z with
  | inl i => exact ha i
  | inr j => exact hb j

theorem quotient_rectangle {S : Nat → Type u} {A B : Type v}
    {D : Alg S A} {E : Alg S B} {f : A → B} (hf : Hom D E f)
    (hsurj : Function.Surjective f) (r s : Cong D)
    (hm : ∀ x y, r.rel x y → s.rel x y → f x = f y)
    {m n : Nat} (t : Poly S B (Sum (Fin m) (Fin n)))
    (x x' : Fin m → B) (y y' : Fin n → B)
    (hx : ∀ i, imageRel f r.rel (x i) (x' i))
    (hy : ∀ j, imageRel f s.rel (y j) (y' j)) :
    Poly.eval E t (Sum.elim x' y') = E.p (Poly.eval E t (Sum.elim x' y))
      (Poly.eval E t (Sum.elim x y)) (Poly.eval E t (Sum.elim x y')) := by
  classical
  obtain ⟨a,a',ha,hax,hax'⟩ := lift_tuples hx
  obtain ⟨b,b',hb,hby,hby'⟩ := lift_tuples hy
  let sec := fun z => Classical.choose (hsurj z)
  have hsec : ∀ z, f (sec z) = z := fun z => Classical.choose_spec (hsurj z)
  let t' := Poly.mapParam sec t
  have he (u : Fin m → A) (v : Fin n → A) (u' : Fin m → B) (v' : Fin n → B)
      (hu : ∀ i, f (u i) = u' i) (hv : ∀ j, f (v j) = v' j) :
      f (Poly.eval D t' (Sum.elim u v)) = Poly.eval E t (Sum.elim u' v') := by
    have hh := eval_lift hf sec hsec t (Sum.elim u v)
    have heq : (fun i => f (Sum.elim u v i)) = Sum.elim u' v' := by
      funext i
      cases i with
      | inl i => exact hu i
      | inr j => exact hv j
    rw [heq] at hh
    exact hh
  have hh := rectangle_mod hf r s hm
    (eval_congr r t' (sumElim_rel ha (fun i => r.refl (b i))))
    (eval_congr r t' (sumElim_rel ha (fun i => r.refl (b' i))))
    (eval_congr s t' (sumElim_rel (fun i => s.refl (a i)) hb))
    (eval_congr s t' (sumElim_rel (fun i => s.refl (a' i)) hb))
  rw [he a' b' x' y' hax' hby',he a' b x' y hax' hby,
      he a b x y hax hby,he a b' x y' hax hby'] at hh
  exact hh

-- A nonabelian monolith forces its quotient kernel to be meet-prime.
-- The monolith hypothesis is exactly containment in every nonzero congruence.
theorem nonabelian_kernel_prime {S : Nat → Type u} {A B : Type v}
    {D : Alg S A} {E : Alg S B} {f : A → B} (hf : Hom D E f)
    (hsurj : Function.Surjective f) (mu : Cong E)
    (hmono : ∀ c : Cong E, (∃ x y, c.rel x y ∧ x ≠ y) → ∀ x y, mu.rel x y → c.rel x y)
    (hnonab : ¬ Abelian mu) (r s : Cong D)
    (hm : ∀ x y, r.rel x y → s.rel x y → f x = f y) :
    (∀ x y, r.rel x y → f x = f y) ∨ (∀ x y, s.rel x y → f x = f y) := by
  classical
  apply Classical.byContradiction
  intro hn
  have hr : ∃ x y, r.rel x y ∧ f x ≠ f y := by
    apply Classical.byContradiction
    intro h
    apply hn
    left
    intro x y hxy
    apply Classical.byContradiction
    intro hne
    exact h ⟨x,y,hxy,hne⟩
  have hs : ∃ x y, s.rel x y ∧ f x ≠ f y := by
    apply Classical.byContradiction
    intro h
    apply hn
    right
    intro x y hxy
    apply Classical.byContradiction
    intro hne
    exact h ⟨x,y,hxy,hne⟩
  obtain ⟨a,b,hab,hab'⟩ := hr
  obtain ⟨c,d,hcd,hcd'⟩ := hs
  let R := imageCong hf hsurj r
  let T := imageCong hf hsurj s
  have hmR := hmono R ⟨f a,f b,⟨a,b,hab,rfl,rfl⟩,hab'⟩
  have hmT := hmono T ⟨f c,f d,⟨c,d,hcd,rfl,rfl⟩,hcd'⟩
  apply hnonab
  intro m n t x x' y y' hx hy heq
  have hh := quotient_rectangle hf hsurj r s hm t x x' y y'
    (fun i => hmR _ _ (hx i)) (fun j => hmT _ _ (hy j))
  rw [heq,E.left] at hh
  exact hh.symm

-- Finite intersections are congruences, so binary primality extends to
-- every finite separating family.  No distributive lattice assumption.
def intersectCong {S : Nat → Type u} {A : Type v} {D : Alg S A}
    (r s : Cong D) : Cong D where
  rel := fun x y => r.rel x y ∧ s.rel x y
  refl := fun x => ⟨r.refl x,s.refl x⟩
  symm := fun h => ⟨r.symm h.1,s.symm h.2⟩
  trans := fun h g => ⟨r.trans h.1 g.1,s.trans h.2 g.2⟩
  mal := fun a b c => ⟨r.mal a.1 b.1 c.1,s.mal a.2 b.2 c.2⟩
  op := by
    intro k g x y h
    exact ⟨r.op g (fun i => (h i).1), s.op g (fun i => (h i).2)⟩

def topCong {S : Nat → Type u} {A : Type v} (D : Alg S A) : Cong D where
  rel := fun _ _ => True
  refl := fun _ => trivial
  symm := fun _ => trivial
  trans := fun _ _ => trivial
  mal := fun _ _ _ => trivial
  op := by
    intro k g x y h
    trivial

def listMeet {S : Nat → Type u} {A : Type v} {D : Alg S A} : List (Cong D) → Cong D
  | [] => topCong D
  | r :: rs => intersectCong r (listMeet rs)

theorem listMeet_iff {S : Nat → Type u} {A : Type v} {D : Alg S A}
    (rs : List (Cong D)) (x y : A) : (listMeet rs).rel x y ↔ ∀ r ∈ rs, r.rel x y := by
  induction rs with
  | nil => simp [listMeet,topCong]
  | cons r rs ih =>
    change (r.rel x y ∧ (listMeet rs).rel x y) ↔ _
    rw [ih]
    constructor
    · intro h s hs
      rcases List.mem_cons.mp hs with he | hs
      · subst s; exact h.1
      · exact h.2 s hs
    · intro h
      exact ⟨h r (by simp),fun s hs => h s (by simp [hs])⟩

theorem prime_finite_meet {S : Nat → Type u} {A B : Type v}
    {D : Alg S A} {E : Alg S B} {f : A → B} (hf : Hom D E f)
    (hsurj : Function.Surjective f) (mu : Cong E)
    (hmono : ∀ c : Cong E, (∃ x y, c.rel x y ∧ x ≠ y) → ∀ x y, mu.rel x y → c.rel x y)
    (hnonab : ¬ Abelian mu) (rs : List (Cong D))
    (hm : ∀ x y, (∀ r ∈ rs, r.rel x y) → f x = f y) :
    ∃ r ∈ rs, ∀ x y, r.rel x y → f x = f y := by
  classical
  induction rs with
  | nil =>
    have he : ∀ b c : B, b = c := by
      intro b c
      obtain ⟨x,hx⟩ := hsurj b
      obtain ⟨y,hy⟩ := hsurj c
      have hh := hm x y (by simp)
      rw [hx,hy] at hh
      exact hh
    exfalso
    apply hnonab
    intro m n t x x' y y' hx hy heq
    apply he
  | cons r rs ih =>
    have hm' : ∀ x y, r.rel x y → (listMeet rs).rel x y → f x = f y := by
      intro x y hr hs
      apply hm x y
      intro s hs'
      rcases List.mem_cons.mp hs' with h | h
      · subst s; exact hr
      · exact (listMeet_iff rs x y).mp hs s h
    rcases nonabelian_kernel_prime hf hsurj mu hmono hnonab r (listMeet rs) hm' with h | h
    · exact ⟨r,by simp,h⟩
    · obtain ⟨s,hs,hh⟩ := ih (fun x y hxy => h x y ((listMeet_iff rs x y).mpr hxy))
      exact ⟨s,by simp [hs],hh⟩

-- If no other separating kernel is below a nonabelian SI kernel,
-- the private-coordinate congruence contains the whole monolith.
theorem private_monolith_image {S : Nat → Type u} {A B : Type v}
    {D : Alg S A} {E : Alg S B} {f : A → B} (hf : Hom D E f)
    (hsurj : Function.Surjective f) (mu : Cong E)
    (hmono : ∀ c : Cong E, (∃ x y, c.rel x y ∧ x ≠ y) → ∀ x y, mu.rel x y → c.rel x y)
    (hnonab : ¬ Abelian mu) (rs : List (Cong D))
    (hother : ∀ r ∈ rs, ¬ (∀ x y, r.rel x y → f x = f y)) :
    ∀ x y, mu.rel x y → ∃ a b, (∀ r ∈ rs, r.rel a b) ∧ f a = x ∧ f b = y := by
  classical
  have hnonzero : ∃ a b, (listMeet rs).rel a b ∧ f a ≠ f b := by
    apply Classical.byContradiction
    intro hn
    have hm : ∀ a b, (∀ r ∈ rs, r.rel a b) → f a = f b := by
      intro a b hab
      apply Classical.byContradiction
      intro hne
      exact hn ⟨a,b,(listMeet_iff rs a b).mpr hab,hne⟩
    obtain ⟨r,hr,h⟩ := prime_finite_meet hf hsurj mu hmono hnonab rs hm
    exact hother r hr h
  obtain ⟨a,b,hab,hne⟩ := hnonzero
  let C := imageCong hf hsurj (listMeet rs)
  have hinc := hmono C ⟨f a,f b,⟨a,b,hab,rfl,rfl⟩,hne⟩
  intro x y hxy
  obtain ⟨u,v,huv,hu,hv⟩ := hinc x y hxy
  exact ⟨u,v,(listMeet_iff rs u v).mp huv,hu,hv⟩

-- Derive the full rectangle identity from the literal abelian term condition.
theorem abelian_rectangle {S : Nat → Type u} {A : Type v} {D : Alg S A}
    (mu : Cong D) (hab : Abelian mu) {m n : Nat}
    (t : Poly S A (Sum (Fin m) (Fin n)))
    (x x' : Fin m → A) (y y' : Fin n → A)
    (hx : ∀ i, mu.rel (x i) (x' i)) (hy : ∀ j, mu.rel (y j) (y' j)) :
    Poly.eval D t (Sum.elim x' y') = D.p (Poly.eval D t (Sum.elim x' y))
      (Poly.eval D t (Sum.elim x y)) (Poly.eval D t (Sum.elim x y')) := by
  let f : Sum (Fin m) (Fin n) → Poly S A (Sum (Fin m) (Fin n)) :=
    fun z => match z with | .inl i => .param (x i) | .inr j => .var (.inr j)
  let t0 := Poly.subst t f
  have ht0 (a : Fin m → A) (b : Fin n → A) :
      Poly.eval D t0 (Sum.elim a b) = Poly.eval D t (Sum.elim x b) := by
    unfold t0
    rw [Poly.eval_subst]
    congr 1
    funext z
    cases z <;> rfl
  let u := Poly.mal t t0 (Poly.param (Poly.eval D t (Sum.elim x y')))
  have hu (a : Fin m → A) (b : Fin n → A) :
      Poly.eval D u (Sum.elim a b) = D.p (Poly.eval D t (Sum.elim a b))
        (Poly.eval D t (Sum.elim x b)) (Poly.eval D t (Sum.elim x y')) := by
    simp only [u,Poly.eval,ht0]
  have heq : Poly.eval D u (Sum.elim x y) = Poly.eval D u (Sum.elim x y') := by
    rw [hu,hu,D.right,D.right]
  have hh := hab m n u x x' y y' hx hy heq
  rw [hu,hu,D.left] at hh
  exact hh.symm

-- Every polynomial commutes with the chosen Maltsev operation on a product
-- of fixed abelian congruence classes. This needs no uniform class sizes.
theorem abelian_affine_on_block {S : Nat → Type u} {A : Type v} {D : Alg S A}
    (mu : Cong D) (hab : Abelian mu) {n : Nat} (t : Poly S A (Fin n))
    (x y z : Fin n → A) (hx : ∀ i, mu.rel (y i) (x i))
    (hz : ∀ i, mu.rel (y i) (z i)) :
    Poly.eval D t (fun i => D.p (x i) (y i) (z i)) =
      D.p (Poly.eval D t x) (Poly.eval D t y) (Poly.eval D t z) := by
  let f : Fin n → Poly S A (Sum (Fin n) (Fin n)) := fun i =>
    .mal (.var (.inl i)) (.param (y i)) (.var (.inr i))
  let g := Poly.subst t f
  have hg (a b : Fin n → A) : Poly.eval D g (Sum.elim a b) =
      Poly.eval D t (fun i => D.p (a i) (y i) (b i)) := by
    unfold g
    rw [Poly.eval_subst]
    rfl
  have hh := abelian_rectangle mu hab g y x y z hx hz
  rw [hg,hg,hg,hg] at hh
  simpa only [D.left,D.right] using hh

def axis {A : Type v} {n : Nat} (a : Fin n → A) (i : Fin n) (b : A) : Fin n → A :=
  fun j => if j = i then b else a j

def partialTuple {A : Type v} {n : Nat} (a x : Fin n → A) (l : List (Fin n)) : Fin n → A :=
  fun j => if j ∈ l then x j else a j

theorem block_determined_partial {S : Nat → Type u} {A : Type v} {D : Alg S A}
    (mu : Cong D) (hab : Abelian mu) {n : Nat} (t u : Poly S A (Fin n))
    (a x : Fin n → A) (hx : ∀ i, mu.rel (a i) (x i))
    (hbase : Poly.eval D t a = Poly.eval D u a)
    (haxis : ∀ i, Poly.eval D t (axis a i (x i)) = Poly.eval D u (axis a i (x i)))
    (l : List (Fin n)) (hn : l.Nodup) :
    Poly.eval D t (partialTuple a x l) = Poly.eval D u (partialTuple a x l) := by
  induction l with
  | nil =>
    have he : partialTuple a x [] = a := by funext j; simp [partialTuple]
    rw [he]
    exact hbase
  | cons i l ih =>
    have hn' := List.nodup_cons.mp hn
    have hp : ∀ j, mu.rel (a j) (partialTuple a x l j) := by
      intro j
      unfold partialTuple
      split
      · exact hx j
      · exact mu.refl _
    have ha : ∀ j, mu.rel (a j) (axis a i (x i) j) := by
      intro j
      by_cases h : j = i
      · subst j
        simpa [axis] using hx i
      · simpa [axis,h] using mu.refl (a j)
    have he : (fun j => D.p (partialTuple a x l j) (a j) (axis a i (x i) j)) = partialTuple a x (i::l) := by
      funext j
      by_cases h : j = i
      · subst j
        simp [partialTuple,axis,hn'.1,D.right]
      · simp [partialTuple,axis,h,D.left]
    have ht := abelian_affine_on_block mu hab t (partialTuple a x l) a (axis a i (x i)) hp ha
    have hu := abelian_affine_on_block mu hab u (partialTuple a x l) a (axis a i (x i)) hp ha
    rw [he] at ht hu
    rw [ht,hu,ih hn'.2,hbase,haxis i]

-- Exact axis-data determination of every polynomial restriction to a block.
theorem abelian_block_determined {S : Nat → Type u} {A : Type v} {D : Alg S A}
    (mu : Cong D) (hab : Abelian mu) {n : Nat} (t u : Poly S A (Fin n))
    (a x : Fin n → A) (hx : ∀ i, mu.rel (a i) (x i))
    (hbase : Poly.eval D t a = Poly.eval D u a)
    (haxis : ∀ i b, mu.rel (a i) b →
      Poly.eval D t (axis a i b) = Poly.eval D u (axis a i b)) :
    Poly.eval D t x = Poly.eval D u x := by
  have h := block_determined_partial mu hab t u a x hx hbase
    (fun i => haxis i (x i) (hx i)) (List.finRange n) (List.nodup_finRange n)
  have he : partialTuple a x (List.finRange n) = x := by
    funext i
    simp [partialTuple,List.mem_finRange]
  rw [he] at h
  exact h

-- Private-coordinate witnesses can be combined with no uniformity of fibers.
section Private

variable {I : Type u} {B : I → Type v} (p : ∀ i, B i → B i → B i → B i)
variable (hL : ∀ i (x y : B i), p i x y y = x) (hR : ∀ i (x y : B i), p i x x y = y)
variable (R : ((i : I) → B i) → Prop)
variable (hclosed : ∀ x y z, R x → R y → R z → R (fun i => p i (x i) (y i) (z i)))
variable (theta : ∀ i, B i → B i → Prop)

def PrivatePair (i : I) : Prop := ∀ a b, theta i a b →
  ∃ x y, R x ∧ R y ∧ x i = a ∧ y i = b ∧ ∀ j, j ≠ i → x j = y j

include p hL hR hclosed

theorem private_replace (i : I) (hpriv : PrivatePair R theta i)
    (x : (j : I) → B j) (hx : R x) (b : B i) (hb : theta i (x i) b) :
    ∃ y, R y ∧ y i = b ∧ ∀ j, j ≠ i → y j = x j := by
  obtain ⟨u,v,hu,hv,hi,hj,hother⟩ := hpriv (x i) b hb
  refine ⟨fun j => p j (x j) (u j) (v j), hclosed x u v hx hu hv, ?_, ?_⟩
  · change p i (x i) (u i) (v i) = b
    rw [hi,hj,hR]
  · intro j h
    change p j (x j) (u j) (v j) = x j
    rw [hother j h,hL]

theorem private_glue_list (hRefl : ∀ i x, theta i x x)
    (l : List I) (hpriv : ∀ i ∈ l, PrivatePair R theta i)
    (x t : (i : I) → B i) (hx : R x) (ht : ∀ i, theta i (x i) (t i))
    (hout : ∀ i, i ∉ l → x i = t i) : R t := by
  induction l generalizing x with
  | nil =>
    have he : x = t := funext (fun i => hout i (by simp))
    exact he ▸ hx
  | cons i l ih =>
    obtain ⟨y,hy,hi,hyout⟩ := private_replace p hL hR R hclosed theta i
      (hpriv i (by simp)) x hx (t i) (ht i)
    apply ih (fun j hj => hpriv j (by simp [hj])) y hy
    · intro j
      by_cases h : j = i
      · subst j
        rw [hi]
        exact hRefl i _
      · rw [hyout j h]
        exact ht j
    · intro j hj
      by_cases h : j = i
      · subst j
        exact hi
      · rw [hyout j h]
        exact hout j (by simp [h,hj])

-- If the retained coordinates determine the monolith class at every
-- deleted coordinate, the fiber is exactly the product of those classes.
theorem exact_fiber_product (hRefl : ∀ i x, theta i x x)
    (l : List I) (hpriv : ∀ i ∈ l, PrivatePair R theta i)
    (hclass : ∀ x y, R x → R y → (∀ i, i ∉ l → x i = y i) →
      ∀ i ∈ l, theta i (x i) (y i))
    (x t : (i : I) → B i) (hx : R x) (hout : ∀ i, i ∉ l → x i = t i) :
    R t ↔ ∀ i ∈ l, theta i (x i) (t i) := by
  constructor
  · intro ht
    exact hclass x t hx ht hout
  · intro ht
    apply private_glue_list p hL hR R hclosed theta hRefl l hpriv x t hx
    · intro i
      by_cases hi : i ∈ l
      · exact ht i hi
      · rw [hout i hi]
        exact hRefl i _
    · exact hout

end Private

-- A majority polynomial makes every nontrivial congruence nonabelian.
theorem majority_obstruction {S : Nat → Type u} {A : Type v} {D : Alg S A}
    (r : Cong D) (a b : A) (hab : r.rel a b) (hne : a ≠ b)
    (t : Poly S A (Sum (Fin 1) (Fin 1)))
    (h00 : Poly.eval D t (Sum.elim (fun _ => a) (fun _ => a)) = a)
    (h01 : Poly.eval D t (Sum.elim (fun _ => a) (fun _ => b)) = a)
    (h10 : Poly.eval D t (Sum.elim (fun _ => b) (fun _ => a)) = a)
    (h11 : Poly.eval D t (Sum.elim (fun _ => b) (fun _ => b)) = b) :
    ¬ Abelian r := by
  intro h
  have he := h 1 1 t (fun _ => a) (fun _ => b) (fun _ => a) (fun _ => b)
    (fun _ => hab) (fun _ => hab) (h00.trans h01.symm)
  rw [h10,h11] at he
  exact hne he

#print axioms nonabelian_kernel_prime
#print axioms private_monolith_image
#print axioms abelian_block_determined
#print axioms private_glue_list
#print axioms exact_fiber_product
#print axioms majority_obstruction

end MaltsevDominantAgent62
