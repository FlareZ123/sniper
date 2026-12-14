import Agent34MultiaffineCore

/-!
Literal rational-coefficient multiaffine polynomial syntax and its density
theorem.  Coefficient trees include the constant (zero-dimensional) case.
Neither multiaffinity nor rationality of evaluation is an assumption of the
final theorem: both are derived structurally from the rational coefficients.
-/

namespace Agent34MultiaffinePolynomial

open Lean.Grind Agent34Multiaffine

/-- A squarefree polynomial in n ordered variables: split into the terms
without the first variable and its coefficient polynomial. -/
def CoeffTree : Nat → Type
  | 0 => Rat
  | n+1 => CoeffTree n × CoeffTree n

def eval {K : Type} [Field K] (embed : Rat → K) :
    (n : Nat) → CoeffTree n → Point K n → K
  | 0, a, _ => embed a
  | n+1, (a,b), (x,xs) => eval embed n a xs+x*eval embed n b xs

def evalRat (n : Nat) (p : CoeffTree n) (x : Point Rat n) : Rat :=
  eval id n p x

theorem zero_dimensional_eval {K : Type} [Field K] (embed : Rat → K)
    (a : Rat) (x : Point K 0) : eval embed 0 a x = embed a := rfl

theorem multiaffine_linear_combination {K : Type} [Field K]
    (n : Nat) (f g : Point K n → K) (a b : K)
    (hf : MultiAffine n f) (hg : MultiAffine n g) :
    MultiAffine n (fun x => a*f x+b*g x) := by
  induction n with
  | zero => trivial
  | succ n ih =>
      constructor
      · intro x y t xs
        change a*f (mix x y t,xs)+b*g (mix x y t,xs) = _
        rw [hf.1,hg.1]
        unfold mix
        grind
      · intro x
        exact ih (fun xs => f (x,xs)) (fun xs => g (x,xs)) (hf.2 x) (hg.2 x)

/-- Every syntactic coefficient tree evaluates to a separately affine
function in every dimension and over every field. -/
theorem eval_multiaffine {K : Type} [Field K] (embed : Rat → K)
    (n : Nat) (p : CoeffTree n) : MultiAffine n (eval embed n p) := by
  induction n with
  | zero => trivial
  | succ n ih =>
      obtain ⟨a,b⟩ := p
      constructor
      · intro x y t xs
        change eval embed n a xs+mix x y t*eval embed n b xs =
          mix (eval embed n a xs+x*eval embed n b xs)
            (eval embed n a xs+y*eval embed n b xs) t
        unfold mix
        grind
      · intro x
        change MultiAffine n (fun xs => eval embed n a xs+x*eval embed n b xs)
        have h := multiaffine_linear_combination n (eval embed n a) (eval embed n b)
          1 x (ih a) (ih b)
        simpa only [Semiring.one_mul] using h

/-- Evaluation at a rational point is exactly the embedded rational
evaluation of the same coefficient tree, not merely an existential value. -/
theorem eval_map_rational {K : Type} [Field K] [LT K]
    (e : RationalEmbedding K) (n : Nat) (p : CoeffTree n) (q : Point Rat n) :
    eval e.map n p (mapPoint e.map n q) = e.map (evalRat n p q) := by
  induction n with
  | zero => rfl
  | succ n ih =>
      obtain ⟨a,b⟩ := p
      obtain ⟨x,xs⟩ := q
      change eval e.map n a (mapPoint e.map n xs)+
        e.map x*eval e.map n b (mapPoint e.map n xs) =
        e.map (evalRat n a xs+x*evalRat n b xs)
      rw [ih a xs,ih b xs,e.map_add,e.map_mul]

section Ordered

variable {K : Type} [Field K] [LE K] [LT K]
  [Std.IsLinearOrder K] [Std.LawfulOrderLT K] [OrderedRing K]

omit [OrderedRing K] in
theorem embedding_zero_iff (e : RationalEmbedding K) (a : Rat) :
    e.map a = 0 ↔ a = 0 := by
  constructor
  · intro h
    apply Rat.le_antisymm
    · apply (e.le_iff a 0).mpr
      rw [h,e.map_zero]
      exact Std.le_refl _
    · apply (e.le_iff 0 a).mpr
      rw [h,e.map_zero]
      exact Std.le_refl _
  · intro h
    rw [h,e.map_zero]

/-- Literal polynomial form of the density theorem.  The only field-level
assumption beyond ordered-field structure is density of embedded rationals.
No density of polynomial zeros, MultiAffine predicate, rational corner-value
oracle, or positive-dimensional hypothesis is supplied by the caller. -/
theorem rational_polynomial_zeros_dense_in_boxes
    (e : RationalEmbedding K) (hdense : DenseRationals e)
    (n : Nat) (p : CoeffTree n) (x : Point K n)
    (hz : eval e.map n p x = 0) (lo hi : Point K n)
    (hx : StrictBox n lo hi x) :
    ∃ q : Point Rat n,
      StrictBox n lo hi (mapPoint e.map n q) ∧
      evalRat n p q = 0 ∧ eval e.map n p (mapPoint e.map n q) = 0 := by
  have hrational (q : Point Rat n) :
      ∃ a : Rat, eval e.map n p (mapPoint e.map n q) = e.map a :=
    ⟨evalRat n p q,eval_map_rational e n p q⟩
  obtain ⟨q,hq,hqz⟩ := rational_zeros_dense_in_boxes e hdense n (eval e.map n p)
    (eval_multiaffine e.map n p) hrational x hz lo hi hx
  have hrat : evalRat n p q = 0 :=
    (embedding_zero_iff e (evalRat n p q)).mp ((eval_map_rational e n p q).symm.trans hqz)
  exact ⟨q,hq,hrat,hqz⟩

omit [OrderedRing K] in
/-- Explicit zero-dimensional specialization: a vanishing constant has the
unique empty rational point as a zero, with no density assumption needed. -/
theorem zero_dimensional_rational_zero (e : RationalEmbedding K)
    (a : Rat) (x : Point K 0) (hz : eval e.map 0 a x = 0)
    (lo hi : Point K 0) :
    ∃ q : Point Rat 0,
      StrictBox 0 lo hi (mapPoint e.map 0 q) ∧ evalRat 0 a q = 0 := by
  have ha : a = 0 := (embedding_zero_iff e a).mp hz
  exact ⟨(),trivial,ha⟩

end Ordered

end Agent34MultiaffinePolynomial

#print axioms Agent34MultiaffinePolynomial.zero_dimensional_eval
#print axioms Agent34MultiaffinePolynomial.multiaffine_linear_combination
#print axioms Agent34MultiaffinePolynomial.eval_multiaffine
#print axioms Agent34MultiaffinePolynomial.eval_map_rational
#print axioms Agent34MultiaffinePolynomial.embedding_zero_iff
#print axioms Agent34MultiaffinePolynomial.rational_polynomial_zeros_dense_in_boxes
#print axioms Agent34MultiaffinePolynomial.zero_dimensional_rational_zero
#check Agent34MultiaffinePolynomial.rational_polynomial_zeros_dense_in_boxes
