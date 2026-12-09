import Std

/-! Pairwise short-lift propagation, independently of associativity.
The laws below are consequences of vector-space subtraction and bilinearity.
The rank hypotheses in `pair_degree_of_rank` are supplied by the actual
finite-dimensional vector spaces in the accompanying mathematical proof. -/
namespace PairDegreeCritic

structure Algebra (F V : Type) where
  zero : V
  add : V → V → V
  sub : V → V → V
  smul : F → V → V
  mul : V → V → V
  add_zero : ∀ a, add a zero = a
  sub_self : ∀ a, sub a a = zero
  add_sub_cancel : ∀ a b, add b (sub a b) = a
  zero_add : add zero zero = zero
  zero_sub : sub zero zero = zero
  smul_zero : ∀ c, smul c zero = zero
  zero_mul : ∀ a, mul zero a = zero
  mul_zero : ∀ a, mul a zero = zero
  mul_error : ∀ a b u v w,
    sub (mul a b) w =
      add (add (mul (sub a u) b) (mul u (sub b v))) (sub (mul u v) w)

inductive Expr (F : Type) where
  | zero
  | var (i : Nat)
  | add (a b : Expr F)
  | sub (a b : Expr F)
  | smul (c : F) (a : Expr F)
  | mul (a b : Expr F)

def Expr.deg : Expr F → Nat
  | .zero => 0
  | .var _ => 1
  | .add a b | .sub a b => max a.deg b.deg
  | .smul _ a => a.deg
  | .mul a b => a.deg + b.deg

def Expr.eval (A : Algebra F V) (x : Nat → V) : Expr F → V
  | .zero => A.zero
  | .var i => x i
  | .add a b => A.add (a.eval A x) (b.eval A x)
  | .sub a b => A.sub (a.eval A x) (b.eval A x)
  | .smul c a => A.smul c (a.eval A x)
  | .mul a b => A.mul (a.eval A x) (b.eval A x)

section
variable {F V W : Type} (A : Algebra F V) (B : Algebra F W)
variable (x : Nat → V) (y : Nat → W)
variable (D E : Nat)

def cap (t : Nat) := 2 * D + t * E

def K (t : Nat) (z : W) : Prop :=
  ∃ e : Expr F, e.deg ≤ cap D E t ∧ e.eval A x = A.zero ∧ e.eval B y = z

theorem kernel_zero (t : Nat) : K A B x y D E t B.zero := by
  exact ⟨.zero, Nat.zero_le _, rfl, rfl⟩

theorem kernel_add {t : Nat} {u v : W}
    (hu : K A B x y D E t u) (hv : K A B x y D E t v) :
    K A B x y D E t (B.add u v) := by
  obtain ⟨e, he, ea, eb⟩ := hu
  obtain ⟨f, hf, fa, fb⟩ := hv
  refine ⟨.add e f, ?_, ?_, ?_⟩
  · exact Nat.max_le.mpr ⟨he,hf⟩
  · simp [Expr.eval, ea, fa, A.zero_add]
  · simp [Expr.eval, eb, fb]

theorem kernel_sub {t : Nat} {u v : W}
    (hu : K A B x y D E t u) (hv : K A B x y D E t v) :
    K A B x y D E t (B.sub u v) := by
  obtain ⟨e, he, ea, eb⟩ := hu
  obtain ⟨f, hf, fa, fb⟩ := hv
  refine ⟨.sub e f, Nat.max_le.mpr ⟨he,hf⟩, ?_, ?_⟩
  · simp [Expr.eval, ea, fa, A.zero_sub]
  · simp [Expr.eval, eb, fb]

theorem kernel_smul {t : Nat} {u : W} (c : F)
    (hu : K A B x y D E t u) : K A B x y D E t (B.smul c u) := by
  obtain ⟨e, he, ea, eb⟩ := hu
  exact ⟨.smul c e, he, by simp [Expr.eval, ea, A.smul_zero], by simp [Expr.eval, eb]⟩

theorem kernel_mono {t s : Nat} (h : t ≤ s) {z : W}
    (hz : K A B x y D E t z) : K A B x y D E s z := by
  obtain ⟨e, hd, ea, eb⟩ := hz
  exact ⟨e, Nat.le_trans hd (Nat.add_le_add_left (Nat.mul_le_mul_right E h) _), ea, eb⟩

variable (liftA : V → Expr F) (liftB : W → Expr F)
variable (hA : ∀ a, (liftA a).eval A x = a)
variable (hB : ∀ b, (liftB b).eval B y = b)
variable (dA : ∀ a, (liftA a).deg ≤ D)
variable (dB : ∀ b, (liftB b).deg ≤ E)

include liftB hB dB in
theorem stationary_actions {t : Nat}
    (stable : ∀ z, K A B x y D E (t+1) z → K A B x y D E t z) :
    (∀ z w, K A B x y D E t z → K A B x y D E t (B.mul z w)) ∧
    (∀ z w, K A B x y D E t z → K A B x y D E t (B.mul w z)) := by
  constructor <;> intro z w hz <;> obtain ⟨e, hd, ea, eb⟩ := hz <;> apply stable
  · refine ⟨.mul e (liftB w), ?_, ?_, ?_⟩
    · have h := dB w
      simp only [Expr.deg, cap] at hd ⊢
      rw [Nat.add_mul]
      simp only [Nat.one_mul]
      omega
    · simp [Expr.eval, ea, A.zero_mul]
    · simp [Expr.eval, eb, hB]
  · refine ⟨.mul (liftB w) e, ?_, ?_, ?_⟩
    · have h := dB w
      simp only [Expr.deg, cap] at hd ⊢
      rw [Nat.add_mul]
      simp only [Nat.one_mul]
      omega
    · simp [Expr.eval, ea, A.mul_zero]
    · simp [Expr.eval, eb, hB]

-- A polynomial of bounded degree with a prescribed pair of evaluations.
def PairRep (t : Nat) (a : V) (b : W) : Prop :=
  ∃ e : Expr F, e.deg ≤ cap D E t ∧ e.eval A x = a ∧ e.eval B y = b

-- Recombine a short first-coordinate lift and a short kernel error.
include hA dA in
theorem reassemble {t : Nat} {a : V} {b : W}
    (hz : K A B x y D E t (B.sub b ((liftA a).eval B y))) :
    PairRep A B x y D E t a b := by
  obtain ⟨e, hd, ea, eb⟩ := hz
  refine ⟨.add (liftA a) e, ?_, ?_, ?_⟩
  · have h := dA a
    apply Nat.max_le.mpr
    exact ⟨Nat.le_trans h (by unfold cap; omega), hd⟩
  · simp [Expr.eval, hA, ea, A.add_zero]
  · simp [Expr.eval, eb, B.add_sub_cancel]

-- Subtracting a short first-coordinate lift from any short pair rep gives a short kernel error.
include hA dA in
theorem error_of_rep {t : Nat} {a : V} {b : W}
    (hr : PairRep A B x y D E t a b) :
    K A B x y D E t (B.sub b ((liftA a).eval B y)) := by
  obtain ⟨e, hd, ea, eb⟩ := hr
  refine ⟨.sub e (liftA a), ?_, ?_, ?_⟩
  · have h := dA a
    exact Nat.max_le.mpr ⟨hd, Nat.le_trans h (by unfold cap; omega)⟩
  · simp [Expr.eval, ea, hA, A.sub_self]
  · simp [Expr.eval, eb]

-- The central propagation theorem: no associativity, no field-size assumption.
include liftA hA dA in
theorem pair_degree_of_actions (hD : 1 ≤ D) (t : Nat)
    (right : ∀ z w, K A B x y D E t z → K A B x y D E t (B.mul z w))
    (left : ∀ z w, K A B x y D E t z → K A B x y D E t (B.mul w z)) :
    ∀ e : Expr F, PairRep A B x y D E t (e.eval A x) (e.eval B y) := by
  intro e
  induction e with
  | zero => exact ⟨.zero, Nat.zero_le _, rfl, rfl⟩
  | var i => exact ⟨.var i, by simp [Expr.deg, cap]; omega, rfl, rfl⟩
  | add e f he hf =>
    obtain ⟨e', ed, ea, eb⟩ := he
    obtain ⟨f', fd, fa, fb⟩ := hf
    exact ⟨.add e' f', Nat.max_le.mpr ⟨ed,fd⟩, by simp [Expr.eval, ea, fa], by simp [Expr.eval, eb, fb]⟩
  | sub e f he hf =>
    obtain ⟨e', ed, ea, eb⟩ := he
    obtain ⟨f', fd, fa, fb⟩ := hf
    exact ⟨.sub e' f', Nat.max_le.mpr ⟨ed,fd⟩, by simp [Expr.eval, ea, fa], by simp [Expr.eval, eb, fb]⟩
  | smul c e he =>
    obtain ⟨e', ed, ea, eb⟩ := he
    exact ⟨.smul c e', ed, by simp [Expr.eval, ea], by simp [Expr.eval, eb]⟩
  | mul e f he hf =>
    let a := e.eval A x
    let b := f.eval A x
    let u := e.eval B y
    let v := f.eval B y
    let s := (liftA a).eval B y
    let r := (liftA b).eval B y
    let w := (liftA (A.mul a b)).eval B y
    have ke : K A B x y D E t (B.sub u s) := error_of_rep A B x y D E liftA hA dA he
    have kf : K A B x y D E t (B.sub v r) := error_of_rep A B x y D E liftA hA dA hf
    have prod_defect : K A B x y D E t (B.sub (B.mul s r) w) := by
      refine ⟨.sub (.mul (liftA a) (liftA b)) (liftA (A.mul a b)), ?_, ?_, rfl⟩
      · have ha := dA a
        have hb := dA b
        have hc := dA (A.mul a b)
        simp only [Expr.deg, cap]
        exact Nat.max_le.mpr ⟨by omega, by omega⟩
      · simp [Expr.eval, hA, A.sub_self]
    have k : K A B x y D E t (B.sub (B.mul u v) w) := by
      rw [B.mul_error u v s r w]
      exact kernel_add A B x y D E (kernel_add A B x y D E (right _ _ ke) (left _ _ kf)) prod_defect
    exact reassemble A B x y D E liftA hA dA k

-- The bounded-dimension argument requires only strict growth of an integer rank
-- at a nonstationary step, and positive rank for a nonzero starting subspace.
theorem finite_rank_stops (d : Nat) (rank : Nat → Nat) (good : Nat → Prop)
    (positive : 1 ≤ rank 0) (bounded : ∀ i, rank i ≤ d)
    (strict : ∀ i, ¬good i → rank i < rank (i+1)) :
    ∃ i < d, good i := by
  by_cases h : ∃ i < d, good i
  · exact h
  · have ng : ∀ i < d, ¬good i := by
      intro i hi hg
      exact h ⟨i,hi,hg⟩
    have lower : ∀ i ≤ d, i+1 ≤ rank i := by
      intro i
      induction i with
      | zero => intro _; exact positive
      | succ i ih =>
        intro hi
        have prev := ih (by omega)
        have st := strict i (ng i (by omega))
        omega
    have hd := lower d (Nat.le_refl d)
    have hb := bounded d
    omega

-- Full short-pair theorem, under the explicitly isolated linear-algebra rank inputs.
-- `d` is the dimension of the second factor (or any upper bound).
include liftA liftB hA hB dA dB in
theorem pair_degree_of_rank (hD : 1 ≤ D) (d : Nat) (hd : 1 ≤ d)
    (rank : Nat → Nat) (bounded : ∀ i, rank i ≤ d)
    (nonzero_rank : (∃ z, K A B x y D E 0 z ∧ z ≠ B.zero) → 1 ≤ rank 0)
    (strict : ∀ i, ¬(∀ z, K A B x y D E (i+1) z → K A B x y D E i z) → rank i < rank (i+1)) :
    ∀ e : Expr F, PairRep A B x y D E (d-1) (e.eval A x) (e.eval B y) := by
  by_cases nz : ∃ z, K A B x y D E 0 z ∧ z ≠ B.zero
  · obtain ⟨t, ht, stable⟩ := finite_rank_stops d rank
      (fun i => ∀ z, K A B x y D E (i+1) z → K A B x y D E i z)
      (nonzero_rank nz) bounded strict
    obtain ⟨right,left⟩ := stationary_actions A B x y D E liftB hB dB stable
    intro e
    obtain ⟨f, fd, fa, fb⟩ := pair_degree_of_actions A B x y D E liftA hA dA hD t right left e
    have htd : t ≤ d-1 := by omega
    exact ⟨f, Nat.le_trans fd (Nat.add_le_add_left (Nat.mul_le_mul_right E htd) _), fa, fb⟩
  · have trivial : ∀ z, K A B x y D E 0 z → z = B.zero := by
      intro z hz
      by_cases eq : z = B.zero
      · exact eq
      · exact False.elim (nz ⟨z,hz,eq⟩)
    have right : ∀ z w, K A B x y D E 0 z → K A B x y D E 0 (B.mul z w) := by
      intro z w hz
      rw [trivial z hz, B.zero_mul]
      exact kernel_zero A B x y D E 0
    have left : ∀ z w, K A B x y D E 0 z → K A B x y D E 0 (B.mul w z) := by
      intro z w hz
      rw [trivial z hz, B.mul_zero]
      exact kernel_zero A B x y D E 0
    intro e
    obtain ⟨f, fd, fa, fb⟩ := pair_degree_of_actions A B x y D E liftA hA dA hD 0 right left e
    exact ⟨f, Nat.le_trans fd (Nat.add_le_add_left (Nat.mul_le_mul_right E (Nat.zero_le (d-1))) _), fa, fb⟩
end

-- With both local bounds 2^(d-1), the pair bound becomes (d+1)*2^(d-1).
theorem uniform_pair_cost (d D : Nat) (hd : 1 ≤ d) :
    cap D D (d-1) = (d+1)*D := by
  unfold cap
  rw [← Nat.add_mul]
  congr 1
  omega

#print axioms kernel_zero
#print axioms kernel_add
#print axioms kernel_sub
#print axioms kernel_smul
#print axioms kernel_mono
#print axioms stationary_actions
#print axioms pair_degree_of_actions
#print axioms finite_rank_stops
#print axioms pair_degree_of_rank
#print axioms uniform_pair_cost
end PairDegreeCritic
