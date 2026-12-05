import Std

namespace LinearDegreeAgent43

universe u v w z

/-- The nonassociative algebra operations needed for the degree argument.
Scalar compatibility is used only to bridge expression degree to monomial span. -/
structure Alg (K : Type u) (R : Type v) where
  zero : R
  add : R → R → R
  neg : R → R
  scale : K → R → R
  mul : R → R → R
  add_assoc : ∀ a b c, add (add a b) c = add a (add b c)
  add_comm : ∀ a b, add a b = add b a
  add_zero : ∀ a, add a zero = a
  neg_add : ∀ a, add (neg a) a = zero
  mul_zero : ∀ a, mul a zero = zero
  zero_mul : ∀ a, mul zero a = zero
  mul_add : ∀ a b c, mul a (add b c) = add (mul a b) (mul a c)
  add_mul : ∀ a b c, mul (add a b) c = add (mul a c) (mul b c)
  mul_neg : ∀ a b, mul a (neg b) = neg (mul a b)
  neg_mul : ∀ a b, mul (neg a) b = neg (mul a b)
  mul_scale : ∀ a c b, mul a (scale c b) = scale c (mul a b)
  scale_mul : ∀ c a b, mul (scale c a) b = scale c (mul a b)

def Alg.sub {K : Type u} {R : Type v} (A : Alg K R) (a b : R) : R := A.add a (A.neg b)

theorem Alg.sub_add_cancel {K : Type u} {R : Type v} (A : Alg K R) (a b : R) :
    A.add (A.sub a b) b = a := by
  rw [Alg.sub, A.add_assoc, A.neg_add, A.add_zero]

theorem Alg.sub_self {K : Type u} {R : Type v} (A : Alg K R) (a : R) : A.sub a a = A.zero := by
  rw [Alg.sub, A.add_comm, A.neg_add]

/-- The exact nonassociative product error identity, with no associativity of multiplication. -/
theorem product_error {K : Type u} {R : Type v} (A : Alg K R) (x y lx ly lxy : R) :
    A.sub (A.mul x y) lxy =
      A.add (A.mul (A.sub x lx) y)
        (A.add (A.mul lx (A.sub y ly)) (A.sub (A.mul lx ly) lxy)) := by
  calc
    A.sub (A.mul x y) lxy = A.sub (A.mul (A.add (A.sub x lx) lx) y) lxy := by rw [A.sub_add_cancel]
    _ = A.sub (A.add (A.mul (A.sub x lx) y) (A.mul lx y)) lxy := by rw [A.add_mul]
    _ = A.sub (A.add (A.mul (A.sub x lx) y) (A.mul lx (A.add (A.sub y ly) ly))) lxy := by rw [A.sub_add_cancel]
    _ = A.add (A.mul (A.sub x lx) y)
        (A.add (A.mul lx (A.sub y ly)) (A.sub (A.mul lx ly) lxy)) := by
          simp only [A.mul_add, Alg.sub, A.add_assoc]

/-- Polynomials are expressions; addition uses maximum monomial degree,
not the number of summands, and multiplication adds degrees. -/
inductive Expr (K : Type u) (I : Type v) where
  | zero
  | var (i : I)
  | add (p q : Expr K I)
  | neg (p : Expr K I)
  | scale (c : K) (p : Expr K I)
  | mul (p q : Expr K I)

def Expr.degree {K : Type u} {I : Type v} : Expr K I → Nat
  | .zero => 0
  | .var _ => 1
  | .add p q => max p.degree q.degree
  | .neg p => p.degree
  | .scale _ p => p.degree
  | .mul p q => p.degree + q.degree

def Expr.eval {K : Type u} {I : Type v} {R : Type w} (A : Alg K R) (x : I → R) : Expr K I → R
  | .zero => A.zero
  | .var i => x i
  | .add p q => A.add (p.eval A x) (q.eval A x)
  | .neg p => A.neg (p.eval A x)
  | .scale c p => A.scale c (p.eval A x)
  | .mul p q => A.mul (p.eval A x) (q.eval A x)

def Expr.sub {K : Type u} {I : Type v} (p q : Expr K I) : Expr K I := .add p (.neg q)

def Expr.subst {K : Type u} {I : Type v} {J : Type w} (s : I → Expr K J) : Expr K I → Expr K J
  | .zero => .zero
  | .var i => s i
  | .add p q => .add (p.subst s) (q.subst s)
  | .neg p => .neg (p.subst s)
  | .scale c p => .scale c (p.subst s)
  | .mul p q => .mul (p.subst s) (q.subst s)

/-- A compressed variable is a linear form, so substitution does not increase degree. -/
theorem Expr.linearSubst_degree {K : Type u} {I : Type v} {J : Type w}
    (s : I → Expr K J) (hs : ∀ i, (s i).degree ≤ 1) (p : Expr K I) :
    (p.subst s).degree ≤ p.degree := by
  induction p with
  | zero => exact Nat.le_refl _
  | var i => exact hs i
  | add p q hp hq => simp only [Expr.subst, Expr.degree]; omega
  | neg p hp => exact hp
  | scale c p hp => exact hp
  | mul p q hp hq => simp only [Expr.subst, Expr.degree]; omega

theorem Expr.subst_eval {K : Type u} {I : Type v} {J : Type w} {R : Type z}
    (A : Alg K R) (x : J → R) (s : I → Expr K J) (p : Expr K I) :
    (p.subst s).eval A x = p.eval A (fun i => (s i).eval A x) := by
  induction p with
  | zero => rfl
  | var i => rfl
  | add p q hp hq => simp [Expr.subst, Expr.eval, hp, hq]
  | neg p hp => simp [Expr.subst, Expr.eval, hp]
  | scale c p hp => simp [Expr.subst, Expr.eval, hp]
  | mul p q hp hq => simp [Expr.subst, Expr.eval, hp, hq]

/-- Operator polynomials use left/right multiplication by ordinary expressions.
A composition adds costs; a sum takes their maximum. -/
inductive OpExpr (K : Type u) (I : Type v) where
  | id
  | left (p : Expr K I)
  | right (p : Expr K I)
  | add (s t : OpExpr K I)
  | scale (c : K) (s : OpExpr K I)
  | comp (s t : OpExpr K I)

def OpExpr.cost {K : Type u} {I : Type v} : OpExpr K I → Nat
  | .id => 0
  | .left p => p.degree
  | .right p => p.degree
  | .add s t => max s.cost t.cost
  | .scale _ s => s.cost
  | .comp s t => s.cost + t.cost

def OpExpr.apply {K : Type u} {I : Type v} : OpExpr K I → Expr K I → Expr K I
  | .id, p => p
  | .left a, p => .mul a p
  | .right a, p => .mul p a
  | .add s t, p => .add (s.apply p) (t.apply p)
  | .scale c s, p => .scale c (s.apply p)
  | .comp s t, p => s.apply (t.apply p)

def OpExpr.eval {K : Type u} {I : Type v} {R : Type w} (A : Alg K R) (x : I → R) : OpExpr K I → R → R
  | .id, p => p
  | .left a, p => A.mul (a.eval A x) p
  | .right a, p => A.mul p (a.eval A x)
  | .add s t, p => A.add (s.eval A x p) (t.eval A x p)
  | .scale c s, p => A.scale c (s.eval A x p)
  | .comp s t, p => s.eval A x (t.eval A x p)

/-- The degree cost is genuinely additive under arbitrary operator composition,
including operator sums, so a product of linearly many bounded-cost selectors
raises degree by only a linear amount. -/
theorem OpExpr.apply_degree {K : Type u} {I : Type v} (s : OpExpr K I) (p : Expr K I) :
    (s.apply p).degree ≤ s.cost + p.degree := by
  induction s generalizing p with
  | id => simp [OpExpr.apply, OpExpr.cost]
  | left a => exact Nat.le_refl _
  | right a => simp [OpExpr.apply, OpExpr.cost, Expr.degree, Nat.add_comm]
  | add s t hs ht =>
    specialize hs p
    specialize ht p
    simp only [OpExpr.apply, OpExpr.cost, Expr.degree]
    omega
  | scale c s hs => exact hs p
  | comp s t hs ht =>
    have h1 := hs (t.apply p)
    have h2 := ht p
    simp only [OpExpr.apply, OpExpr.cost]
    omega

theorem OpExpr.apply_eval {K : Type u} {I : Type v} {R : Type w}
    (A : Alg K R) (x : I → R) (s : OpExpr K I) (p : Expr K I) :
    (s.apply p).eval A x = s.eval A x (p.eval A x) := by
  induction s generalizing p with
  | id => rfl
  | left a => rfl
  | right a => rfl
  | add s t hs ht => simp [OpExpr.apply, OpExpr.eval, Expr.eval, hs, ht]
  | scale c s hs => simp [OpExpr.apply, OpExpr.eval, Expr.eval, hs]
  | comp s t hs ht => simp [OpExpr.apply, OpExpr.eval, hs, ht]

/-- Substitute linear forms into an operator expression, preserving the
operator cost and the semantic action (on every vector, not just a generator). -/
def OpExpr.subst {K : Type u} {I : Type v} {J : Type w} (r : I → Expr K J) : OpExpr K I → OpExpr K J
  | .id => .id
  | .left p => .left (p.subst r)
  | .right p => .right (p.subst r)
  | .add s t => .add (s.subst r) (t.subst r)
  | .scale c s => .scale c (s.subst r)
  | .comp s t => .comp (s.subst r) (t.subst r)

theorem OpExpr.subst_eval {K : Type u} {I : Type v} {J : Type w} {R : Type z}
    (A : Alg K R) (x : J → R) (r : I → Expr K J) (s : OpExpr K I) (a : R) :
    (s.subst r).eval A x a = s.eval A (fun i => (r i).eval A x) a := by
  induction s generalizing a with
  | id => rfl
  | left p => simp [OpExpr.subst, OpExpr.eval, Expr.subst_eval]
  | right p => simp [OpExpr.subst, OpExpr.eval, Expr.subst_eval]
  | add s t hs ht => simp [OpExpr.subst, OpExpr.eval, hs, ht]
  | scale c s hs => simp [OpExpr.subst, OpExpr.eval, hs]
  | comp s t hs ht => simp [OpExpr.subst, OpExpr.eval, hs, ht]

theorem OpExpr.linearSubst_cost {K : Type u} {I : Type v} {J : Type w}
    (r : I → Expr K J) (hr : ∀ i, (r i).degree ≤ 1) (s : OpExpr K I) :
    (s.subst r).cost ≤ s.cost := by
  induction s with
  | id => exact Nat.le_refl _
  | left p => exact Expr.linearSubst_degree r hr p
  | right p => exact Expr.linearSubst_degree r hr p
  | add s t hs ht => simp only [OpExpr.subst, OpExpr.cost]; omega
  | scale c s hs => exact hs
  | comp s t hs ht => simp only [OpExpr.subst, OpExpr.cost]; omega

/-- If the compressed variables simultaneously linearly recover the original
variables on two factors, they recover every pair of multiplication operators.
The same substitution works on both factors, which is essential. -/
theorem pair_operator_reconstruct {K : Type u} {I : Type v} {J : Type w}
    {R S : Type z} (A : Alg K R) (B : Alg K S)
    (x : I → R) (x' : I → S) (y : J → R) (y' : J → S)
    (r : I → Expr K J) (h : ∀ i, (r i).eval A y = x i ∧ (r i).eval B y' = x' i)
    (op : OpExpr K I) : ∃ t : OpExpr K J,
      (∀ a, t.eval A y a = op.eval A x a) ∧
      (∀ b, t.eval B y' b = op.eval B x' b) := by
  have ha : (fun i => (r i).eval A y) = x := funext (fun i => (h i).1)
  have hb : (fun i => (r i).eval B y') = x' := funext (fun i => (h i).2)
  refine ⟨op.subst r, ?_, ?_⟩
  · intro a; rw [OpExpr.subst_eval, ha]
  · intro b; rw [OpExpr.subst_eval, hb]

/-- A word of arbitrary multiplication operators, before compression. -/
inductive Side (R : Type v) where
  | left (a : R)
  | right (a : R)

def Side.apply {K : Type u} {R : Type v} (A : Alg K R) : Side R → R → R
  | .left a, x => A.mul a x
  | .right a, x => A.mul x a

def run {K : Type u} {R : Type v} (A : Alg K R) : List (Side R) → R → R
  | [], x => x
  | s :: w, x => s.apply A (run A w x)

/-- Finite sums of arbitrary words of multiplication operators applied to defects.
This is the additive part of ideal generation, which suffices for monomials. -/
inductive ErrorSpan {K : Type u} {R : Type v} (A : Alg K R) (D : R → Prop) : R → Prop where
  | zero : ErrorSpan A D A.zero
  | add {a b} : ErrorSpan A D a → ErrorSpan A D b → ErrorSpan A D (A.add a b)
  | word (w : List (Side R)) (d : R) : D d → ErrorSpan A D (run A w d)

theorem ErrorSpan.base {K : Type u} {R : Type v} {A : Alg K R} {D : R → Prop} {d : R}
    (hd : D d) : ErrorSpan A D d := ErrorSpan.word [] d hd

theorem ErrorSpan.left {K : Type u} {R : Type v} {A : Alg K R} {D : R → Prop} {x : R}
    (h : ErrorSpan A D x) (a : R) : ErrorSpan A D (A.mul a x) := by
  induction h with
  | zero => rw [A.mul_zero]; exact .zero
  | add h1 h2 ih1 ih2 => rw [A.mul_add]; exact .add ih1 ih2
  | word w d hd => exact .word (.left a :: w) d hd

theorem ErrorSpan.right {K : Type u} {R : Type v} {A : Alg K R} {D : R → Prop} {x : R}
    (h : ErrorSpan A D x) (a : R) : ErrorSpan A D (A.mul x a) := by
  induction h with
  | zero => rw [A.zero_mul]; exact .zero
  | add h1 h2 ih1 ih2 => rw [A.add_mul]; exact .add ih1 ih2
  | word w d hd => exact .word (.right a :: w) d hd

/-- Only binary multiplication and variables are needed in the original problem's monomials. -/
inductive Monomial (I : Type v) where
  | var (i : I)
  | mul (p q : Monomial I)

def Monomial.eval {K : Type u} {I : Type v} {R : Type w} (A : Alg K R) (x : I → R) : Monomial I → R
  | .var i => x i
  | .mul p q => A.mul (p.eval A x) (q.eval A x)

structure AlgHom {K : Type u} {R : Type v} {Q : Type w} (A : Alg K R) (B : Alg K Q) (f : R → Q) : Prop where
  zero : f A.zero = B.zero
  add : ∀ a b, f (A.add a b) = B.add (f a) (f b)
  neg : ∀ a, f (A.neg a) = B.neg (f a)
  mul : ∀ a b, f (A.mul a b) = B.mul (f a) (f b)

theorem AlgHom.sub {K : Type u} {R : Type v} {Q : Type w} {A : Alg K R} {B : Alg K Q} {f : R → Q}
    (hf : AlgHom A B f) (a b : R) : f (A.sub a b) = B.sub (f a) (f b) := by
  rw [Alg.sub, Alg.sub, hf.add, hf.neg]

/-- The generator and product defects of a section. The section need not be
linear for monomial generation; this is slightly stronger than the proof needs. -/
inductive Defect {K : Type u} {I : Type v} {R : Type w} {Q : Type z}
    (A : Alg K R) (B : Alg K Q) (x : I → R) (f : R → Q) (s : Q → R) : R → Prop where
  | gen (i : I) : Defect A B x f s (A.sub (x i) (s (f (x i))))
  | prod (a b : Q) : Defect A B x f s (A.sub (A.mul (s a) (s b)) (s (B.mul a b)))

theorem defect_in_kernel {K : Type u} {I : Type v} {R : Type w} {Q : Type z}
    {A : Alg K R} {B : Alg K Q} {x : I → R} {f : R → Q} {s : Q → R}
    (hf : AlgHom A B f) (hs : ∀ a, f (s a) = a) {d : R} (hd : Defect A B x f s d) :
    f d = B.zero := by
  cases hd with
  | gen i => rw [hf.sub, hs, B.sub_self]
  | prod a b => rw [hf.sub, hf.mul, hs, hs, hs, B.sub_self]

/-- Every monomial differs from its section lift by a finite sum of word-actions
on generator and product defects. No bound on monomial depth is assumed. -/
theorem monomial_error {K : Type u} {I : Type v} {R : Type w} {Q : Type z}
    (A : Alg K R) (B : Alg K Q) (x : I → R) (f : R → Q) (s : Q → R)
    (hf : AlgHom A B f) (t : Monomial I) :
    ErrorSpan A (Defect A B x f s) (A.sub (t.eval A x) (s (f (t.eval A x)))) := by
  induction t with
  | var i => exact ErrorSpan.base (.gen i)
  | mul u v hu hv =>
    simp only [Monomial.eval]
    rw [hf.mul, product_error]
    exact .add (hu.right (v.eval A x)) (.add (hv.left (s (f (u.eval A x)))) (ErrorSpan.base (.prod _ _)))

/-- Semantic representability by a polynomial expression of bounded degree. -/
def HasDegree {K : Type u} {I : Type v} {R : Type w} (A : Alg K R) (x : I → R) (D : Nat) (r : R) : Prop :=
  ∃ p : Expr K I, p.degree ≤ D ∧ p.eval A x = r

theorem HasDegree.mono {K : Type u} {I : Type v} {R : Type w} {A : Alg K R} {x : I → R} {D E : Nat} {r : R}
    (h : HasDegree A x D r) (hle : D ≤ E) : HasDegree A x E r := by
  obtain ⟨p,hp,he⟩ := h
  exact ⟨p, Nat.le_trans hp hle, he⟩

theorem HasDegree.add {K : Type u} {I : Type v} {R : Type w} {A : Alg K R} {x : I → R} {D : Nat} {a b : R}
    (ha : HasDegree A x D a) (hb : HasDegree A x D b) : HasDegree A x D (A.add a b) := by
  obtain ⟨p,hp,he⟩ := ha
  obtain ⟨q,hq,hf⟩ := hb
  refine ⟨.add p q, ?_, ?_⟩
  · simp only [Expr.degree]; omega
  · simp [Expr.eval, he, hf]

theorem HasDegree.sub {K : Type u} {I : Type v} {R : Type w} {A : Alg K R} {x : I → R} {D : Nat} {a b : R}
    (ha : HasDegree A x D a) (hb : HasDegree A x D b) : HasDegree A x D (A.sub a b) := by
  obtain ⟨p,hp,he⟩ := ha
  obtain ⟨q,hq,hf⟩ := hb
  refine ⟨p.sub q, ?_, ?_⟩
  · simp only [Expr.sub, Expr.degree]; omega
  · simp [Expr.sub, Expr.eval, Alg.sub, he, hf]

theorem HasDegree.mul {K : Type u} {I : Type v} {R : Type w} {A : Alg K R} {x : I → R} {D E : Nat} {a b : R}
    (ha : HasDegree A x D a) (hb : HasDegree A x E b) : HasDegree A x (D+E) (A.mul a b) := by
  obtain ⟨p,hp,he⟩ := ha
  obtain ⟨q,hq,hf⟩ := hb
  refine ⟨.mul p q, ?_, ?_⟩
  · simp only [Expr.degree]; omega
  · simp [Expr.eval, he, hf]

/-- Precise degree transfer: assuming degree D lifts from a quotient and
operator-word compression cost C on its kernel, EVERY original monomial
has degree at most 2D+C (not just bounded-depth monomials). -/
theorem degree_transfer {K : Type u} {I : Type v} {R : Type w} {Q : Type z}
    (A : Alg K R) (B : Alg K Q) (x : I → R) (f : R → Q) (s : Q → R)
    (hf : AlgHom A B f) (hs : ∀ a, f (s a) = a) (D C : Nat) (hD : 1 ≤ D)
    (hlift : ∀ a, HasDegree A x D (s a))
    (hcompress : ∀ w : List (Side R), ∃ op : OpExpr K I,
      op.cost ≤ C ∧ ∀ d : R, f d = B.zero → op.eval A x d = run A w d)
    (t : Monomial I) : HasDegree A x (2*D+C) (t.eval A x) := by
  have hdef : ∀ d, Defect A B x f s d → HasDegree A x (2*D) d := by
    intro d hd
    cases hd with
    | gen i =>
      have hx : HasDegree A x D (x i) := ⟨.var i,hD,rfl⟩
      exact (hx.sub (hlift _)).mono (by omega)
    | prod a b =>
      have h1 := (hlift a).mul (hlift b)
      have h2 := (hlift (B.mul a b)).mono (show D ≤ D+D by omega)
      simpa only [Nat.two_mul] using h1.sub h2
  have herr : ∀ r, ErrorSpan A (Defect A B x f s) r → HasDegree A x (2*D+C) r := by
    intro r hr
    induction hr with
    | zero => exact ⟨.zero, Nat.zero_le _, rfl⟩
    | add h1 h2 ih1 ih2 => exact ih1.add ih2
    | word w d hd =>
      obtain ⟨op,hc,he⟩ := hcompress w
      obtain ⟨p,hp,hev⟩ := hdef d hd
      refine ⟨op.apply p, ?_, ?_⟩
      · have hb := OpExpr.apply_degree op p
        omega
      · rw [OpExpr.apply_eval, hev, he d (defect_in_kernel hf hs hd)]
  have he := herr _ (monomial_error A B x f s hf t)
  have hl := (hlift (f (t.eval A x))).mono (show D ≤ 2*D+C by omega)
  have h := he.add hl
  rw [A.sub_add_cancel] at h
  exact h

/-- The actual number of leaves of a monomial (the source's notion of degree). -/
def Monomial.degree {I : Type v} : Monomial I → Nat
  | .var _ => 1
  | .mul p q => p.degree + q.degree

/-- Linear span of values of monomials of degree at most D, defined without
requiring Mathlib. Closure under negatives and scalar multiplication is explicit. -/
inductive MonomialSpan {K : Type u} {I : Type v} {R : Type w}
    (A : Alg K R) (x : I → R) (D : Nat) : R → Prop where
  | zero : MonomialSpan A x D A.zero
  | mon (t : Monomial I) : t.degree ≤ D → MonomialSpan A x D (t.eval A x)
  | add {a b} : MonomialSpan A x D a → MonomialSpan A x D b → MonomialSpan A x D (A.add a b)
  | neg {a} : MonomialSpan A x D a → MonomialSpan A x D (A.neg a)
  | scale (c : K) {a} : MonomialSpan A x D a → MonomialSpan A x D (A.scale c a)

theorem MonomialSpan.mono {K : Type u} {I : Type v} {R : Type w}
    {A : Alg K R} {x : I → R} {D E : Nat} {a : R}
    (h : MonomialSpan A x D a) (hle : D ≤ E) : MonomialSpan A x E a := by
  induction h with
  | zero => exact .zero
  | mon t ht => exact .mon t (Nat.le_trans ht hle)
  | add _ _ h1 h2 => exact .add h1 h2
  | neg _ ih => exact .neg ih
  | scale c _ ih => exact .scale c ih

theorem MonomialSpan.mul {K : Type u} {I : Type v} {R : Type w}
    {A : Alg K R} {x : I → R} {D E : Nat} {a b : R}
    (ha : MonomialSpan A x D a) (hb : MonomialSpan A x E b) : MonomialSpan A x (D+E) (A.mul a b) := by
  induction ha with
  | zero => rw [A.zero_mul]; exact .zero
  | mon t ht =>
    induction hb with
    | zero => rw [A.mul_zero]; exact .zero
    | mon u hu => exact .mon (.mul t u) (by simp only [Monomial.degree]; omega)
    | add _ _ h1 h2 => rw [A.mul_add]; exact .add h1 h2
    | neg _ ih => rw [A.mul_neg]; exact .neg ih
    | scale c _ ih => rw [A.mul_scale]; exact .scale c ih
  | add _ _ h1 h2 => rw [A.add_mul]; exact .add h1 h2
  | neg _ ih => rw [A.neg_mul]; exact .neg ih
  | scale c _ ih => rw [A.scale_mul]; exact .scale c ih

/-- Exact semantic bridge: degree of a polynomial expression bounds all
monomial degrees in its linear expansion, not merely its formal tree depth. -/
theorem Expr.inMonomialSpan {K : Type u} {I : Type v} {R : Type w}
    (A : Alg K R) (x : I → R) (p : Expr K I) : MonomialSpan A x p.degree (p.eval A x) := by
  induction p with
  | zero => exact .zero
  | var i => exact .mon (.var i) (Nat.le_refl _)
  | add p q hp hq =>
    exact .add (hp.mono (by simp only [Expr.degree]; omega)) (hq.mono (by simp only [Expr.degree]; omega))
  | neg p hp => exact .neg hp
  | scale c p hp => exact .scale c hp
  | mul p q hp hq => exact hp.mul hq

theorem HasDegree.inMonomialSpan {K : Type u} {I : Type v} {R : Type w}
    {A : Alg K R} {x : I → R} {D : Nat} {a : R}
    (h : HasDegree A x D a) : MonomialSpan A x D a := by
  obtain ⟨p,hp,rfl⟩ := h
  exact (Expr.inMonomialSpan A x p).mono hp

/-- The conditional transfer theorem in exactly the monomial-span language
of the original question: the only analytic input is the compression bound
and low-degree quotient lifts. -/
theorem linear_degree_span_transfer {K : Type u} {I : Type v} {R : Type w} {Q : Type z}
    (A : Alg K R) (B : Alg K Q) (x : I → R) (f : R → Q) (s : Q → R)
    (hf : AlgHom A B f) (hs : ∀ a, f (s a) = a) (D C : Nat) (hD : 1 ≤ D)
    (hlift : ∀ a, HasDegree A x D (s a))
    (hcompress : ∀ w : List (Side R), ∃ op : OpExpr K I,
      op.cost ≤ C ∧ ∀ d : R, f d = B.zero → op.eval A x d = run A w d)
    (hgen : ∀ r : R, ∃ p : Expr K I, p.eval A x = r) :
    ∀ r : R, MonomialSpan A x (2*D+C) r := by
  have ht : ∀ t : Monomial I, MonomialSpan A x (2*D+C) (t.eval A x) := fun t =>
    (degree_transfer A B x f s hf hs D C hD hlift hcompress t).inMonomialSpan
  have hspan : ∀ d a, MonomialSpan A x d a → MonomialSpan A x (2*D+C) a := by
    intro d a h
    induction h with
    | zero => exact .zero
    | mon t _ => exact ht t
    | add _ _ h1 h2 => exact .add h1 h2
    | neg _ ih => exact .neg ih
    | scale c _ ih => exact .scale c ih
  intro r
  obtain ⟨p,rfl⟩ := hgen r
  exact hspan _ _ (Expr.inMonomialSpan A x p)

/-- Generic coordinatewise product and absorption for noncommuting selectors. -/
structure MonoidZero (S : Type u) where
  one : S
  zero : S
  mul : S → S → S
  one_mul : ∀ a, mul one a = a
  mul_one : ∀ a, mul a one = a
  zero_mul : ∀ a, mul zero a = zero
  mul_zero : ∀ a, mul a zero = zero

def selectorProd {S : Type u} (M : MonoidZero S) : List S → S
  | [] => M.one
  | a :: xs => M.mul a (selectorProd M xs)

theorem selectorProd_one {S : Type u} (M : MonoidZero S) (xs : List S)
    (h : ∀ x ∈ xs, x = M.one) : selectorProd M xs = M.one := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    rw [selectorProd, h a (by simp), ih (fun x hx => h x (by simp [hx])), M.one_mul]

theorem selectorProd_zero {S : Type u} (M : MonoidZero S) (xs : List S)
    (h : M.zero ∈ xs) : selectorProd M xs = M.zero := by
  induction xs with
  | nil => simp at h
  | cons a xs ih =>
    rcases List.mem_cons.mp h with h | h
    · rw [selectorProd, ← h, M.zero_mul]
    · rw [selectorProd, ih h, M.mul_zero]

theorem selectorProd_map {S : Type u} {T : Type v} (M : MonoidZero S) (N : MonoidZero T)
    (f : S → T) (h1 : f M.one = N.one) (hm : ∀ x y, f (M.mul x y) = N.mul (f x) (f y))
    (xs : List S) : f (selectorProd M xs) = selectorProd N (xs.map f) := by
  induction xs with
  | nil => exact h1
  | cons a xs ih => simp [selectorProd, hm, ih]

/-- Any finite cover of competing coordinates by local selectors gives a single
selector, with no commutativity assumption and no uniformity of other images. -/
theorem cover_selector {S : Type u} {I : Type v} (M : MonoidZero S)
    {T : I → Type w} (N : ∀ i, MonoidZero (T i)) (f : ∀ i, S → T i)
    (h1 : ∀ i, f i M.one = (N i).one)
    (hm : ∀ i a b, f i (M.mul a b) = (N i).mul (f i a) (f i b))
    (target : I) (bad : I → Prop) (xs : List S)
    (hgood : ∀ a ∈ xs, f target a = (N target).one)
    (hcover : ∀ i, bad i → ∃ a ∈ xs, f i a = (N i).zero) :
    f target (selectorProd M xs) = (N target).one ∧
      ∀ i, bad i → f i (selectorProd M xs) = (N i).zero := by
  constructor
  · rw [selectorProd_map M (N target) (f target) (h1 target) (hm target)]
    apply selectorProd_one
    intro y hy
    obtain ⟨a,ha,he⟩ := List.mem_map.mp hy
    rw [← he, hgood a ha]
  · intro i hi
    rw [selectorProd_map M (N i) (f i) (h1 i) (hm i)]
    apply selectorProd_zero
    obtain ⟨a,ha,he⟩ := hcover i hi
    exact List.mem_map.mpr ⟨a,ha,he⟩

/-- Costs add along the product of selector expressions. -/
def opProduct {K : Type u} {I : Type v} : List (OpExpr K I) → OpExpr K I
  | [] => .id
  | a :: xs => .comp a (opProduct xs)

theorem opProduct_cost {K : Type u} {I : Type v} (xs : List (OpExpr K I)) (B : Nat)
    (h : ∀ a ∈ xs, a.cost ≤ B) : (opProduct xs).cost ≤ xs.length * B := by
  induction xs with
  | nil => simp [opProduct, OpExpr.cost]
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    simp only [opProduct, OpExpr.cost, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

#print axioms Alg.sub_add_cancel
#print axioms Alg.sub_self
#print axioms product_error
#print axioms Expr.linearSubst_degree
#print axioms Expr.subst_eval
#print axioms OpExpr.apply_degree
#print axioms OpExpr.apply_eval
#print axioms OpExpr.subst_eval
#print axioms OpExpr.linearSubst_cost
#print axioms pair_operator_reconstruct
#print axioms ErrorSpan.left
#print axioms ErrorSpan.right
#print axioms defect_in_kernel
#print axioms monomial_error
#print axioms degree_transfer
#print axioms MonomialSpan.mul
#print axioms Expr.inMonomialSpan
#print axioms HasDegree.inMonomialSpan
#print axioms linear_degree_span_transfer
#print axioms selectorProd_one
#print axioms selectorProd_zero
#print axioms selectorProd_map
#print axioms cover_selector
#print axioms opProduct_cost

end LinearDegreeAgent43
