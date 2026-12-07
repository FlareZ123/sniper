import Std

namespace DeformedCubic63
open Lean.Grind
attribute [local instance] Semiring.natCast
variable {R : Type} [CommRing R]

-- Monic cubic and its first divided difference.
def f (a b c z : R) : R := z^3+a*z^2+b*z+c
def D (a b u v : R) : R := u^2+u*v+v^2+a*(u+v)+b
def g (u v : R) : R := u^2*v
def PA (b z : R) : R := b*z
def PB (a b z : R) : R := b*z-a*z^2-a^2*z

-- All equalities are literal row operations over Z; no division by 2 or 3.
theorem factor (a b c u v : R) :
    (u-v)*D a b u v = f a b c u-f a b c v := by
  unfold D f; grind

theorem edge_reduce (a b c u v : R) :
    u*D a b u v-f a b c u = g u v+g v u+a*u*v-c := by
  unfold D f g; grind

theorem edge_reduce_other (a b c u v : R) :
    v*D a b u v-f a b c v = g u v+g v u+a*u*v-c := by
  unfold D f g; grind

theorem triple_difference (a b u v w : R) :
    w*D a b u v-u*D a b v w =
      g u w-g w u+g v w-g v u+a*v*(w-u)+b*(w-u) := by
  unfold D g; grind

-- Endpoints on side A, middle on side B. Remove reverse-oriented edges
-- using the two edge rows. The remaining lower-degree correction telescopes.
theorem path_A (a b c u v w : R) :
    (w*D a b u v-u*D a b v w)
      -(v*D a b v w-f a b c v)
      +(v*D a b v u-f a b c v) =
    g u w-g w u+g u v-g w v+PA b w-PA b u := by
  unfold D f g PA; grind

-- Endpoints on side B, middle on side A. Remove the coefficient times
-- edge monomial using the degree-two edge rows multiplied by a.
theorem path_B (a b u v w : R) :
    (w*D a b u v-u*D a b v w)-a*(D a b v w-D a b v u) =
    g u w-g w u+g v w-g v u+PB a b w-PB a b u := by
  unfold D g PB; grind

theorem path_A_subtract (b u v w z : R) :
    (g u w-g w u+g u v-g w v+PA b w-PA b u)-
      (g u w-g w u+g u z-g w z+PA b w-PA b u) =
    g u v-g w v+g w z-g u z := by
  unfold PA; grind

theorem path_B_subtract (a b u v w z : R) :
    (g u w-g w u+g v w-g v u+PB a b w-PB a b u)-
      (g u w-g w u+g z w-g z u+PB a b w-PB a b u) =
    g v w-g v u+g z u-g z w := by
  unfold PB; grind

-- Two-edge path splitting is unchanged over an arbitrary coefficient ring.
-- The derivative appears by identifying both terminals.
theorem diagonal_derivative (a b u : R) :
    D a b u u=3*u^2+2*a*u+b := by unfold D; grind

section PathLifting
variable {V M : Type} [IntModule M]
variable (E : V → V → Prop) (e : V → V → M)

def anti : Prop := ∀ u v, e u v = -e v u

def squareClosed : Prop := ∀ u v w z,
  E u v → E v w → E w z → E z u →
  e u v+e v w+e w z+e z u=0

def pathLift (d : V → V → M) : Prop := ∀ u v w,
  E u v → E v w → d u w+e u v+e v w=0

-- Eliminating one difference variable per endpoint pair imposes precisely
-- the square relations. No assumptions on the additive target, and no
-- division or torsion-freeness assumption, are used.
theorem lift_implies_squares
    (sym : ∀ u v, E u v → E v u)
    (hanti : anti e) (d : V → V → M) (hlift : pathLift E e d) :
    squareClosed E e := by
  intro u v w z huv hvw hwz hzu
  have h1 := hlift u v w huv hvw
  have h2 := hlift u z w (sym z u hzu) (sym w z hwz)
  have h3 := hanti w z
  have h4 := hanti z u
  grind

theorem squares_path_independence
    (sym : ∀ u v, E u v → E v u)
    (hanti : anti e) (hsq : squareClosed E e)
    (u v w z : V) (huv : E u v) (hvw : E v w)
    (huz : E u z) (hzw : E z w) :
    e u v+e v w=e u z+e z w := by
  have h := hsq u v w z huv hvw (sym z w hzw) (sym u z huz)
  have h1 := hanti w z
  have h2 := hanti z u
  grind

noncomputable def canonicalDifference (u w : V) : M := by
  classical
  exact if h : ∃ v, E u v ∧ E v w then
    -(e u (Classical.choose h)+e (Classical.choose h) w)
  else 0

theorem canonical_lift (sym : ∀ u v, E u v → E v u)
    (hanti : anti e) (hsq : squareClosed E e) :
    pathLift E e (canonicalDifference E e) := by
  intro u v w huv hvw
  have h : ∃ z, E u z ∧ E z w := ⟨v,huv,hvw⟩
  unfold canonicalDifference
  rw [dite_eq_left h]
  have hz := Classical.choose_spec h
  have he := squares_path_independence E e sym hanti hsq u (Classical.choose h) w v hz.1 hz.2 huv hvw
  grind

theorem canonical_anti (sym : ∀ u v, E u v → E v u)
    (hanti : anti e) (hsq : squareClosed E e) :
    ∀ u w, canonicalDifference E e u w = -canonicalDifference E e w u := by
  classical
  intro u w
  by_cases h : ∃ v, E u v ∧ E v w
  · obtain ⟨v,huv,hvw⟩ := h
    have hl := canonical_lift E e sym hanti hsq
    have h1 := hl u v w huv hvw
    have h2 := hl w v u (sym v w hvw) (sym u v huv)
    have h3 := hanti u v
    have h4 := hanti v w
    grind
  · have hn : ¬ ∃ v, E w v ∧ E v u := by
      intro h'
      obtain ⟨v,hwv,hvu⟩ := h'
      exact h ⟨v,sym v u hvu,sym w v hwv⟩
    unfold canonicalDifference
    rw [dite_eq_right h,dite_eq_right hn]
    grind

theorem canonical_diagonal (sym : ∀ u v, E u v → E v u)
    (hanti : anti e) (hsq : squareClosed E e) (u : V) :
    canonicalDifference E e u u=0 := by
  classical
  by_cases h : ∃ v, E u v ∧ E v u
  · obtain ⟨v,huv,hvu⟩ := h
    have h1 := canonical_lift E e sym hanti hsq u v u huv hvu
    have h2 := hanti u v
    grind
  · unfold canonicalDifference
    rw [dite_eq_right h]

-- The exact universal extension criterion for the signed path presentation.
theorem square_iff_lift (sym : ∀ u v, E u v → E v u)
    (hanti : anti e) :
    squareClosed E e ↔ ∃ d : V → V → M,
      (∀ u w, d u w = -d w u) ∧ (∀ u, d u u=0) ∧ pathLift E e d := by
  constructor
  · intro hs
    exact ⟨canonicalDifference E e, canonical_anti E e sym hanti hs,
      canonical_diagonal E e sym hanti hs, canonical_lift E e sym hanti hs⟩
  · intro h
    obtain ⟨d,_,_,hl⟩ := h
    exact lift_implies_squares E e sym hanti d hl
end PathLifting


section BinaryPresentation
variable {M : Type} [IntModule M]

-- A relation sequence x_(i+1)=2*x_i has x_i=2^i*x_0 in every
-- abelian target. The last bit-weighted relation imposes exactly N*x_0=0.
theorem doubled (x : Nat → M) (h : ∀ i, x (i+1) = (2 : Int) • x i) (i : Nat) :
    x i = ((2 : Int)^i) • x 0 := by
  induction i with
  | zero => simp [Int.pow_zero]; grind
  | succ i ih =>
    rw [h i, ih, ← IntModule.mul_zsmul]
    have he : (2 : Int) * 2^i = 2^(i+1) := by rw [Int.pow_succ]; grind
    rw [he]

def bitValue (xs : List Bool) (i : Nat) : Int :=
  match xs with
  | [] => 0
  | b::bs => (if b then (2 : Int)^i else 0)+bitValue bs (i+1)

def bitSum (x : Nat → M) (xs : List Bool) (i : Nat) : M :=
  match xs with
  | [] => 0
  | b::bs => (if b then x i else 0)+bitSum x bs (i+1)

theorem bitSum_value (x : Nat → M)
    (h : ∀ i, x (i+1) = (2 : Int) • x i) (xs : List Bool) (i : Nat) :
    bitSum x xs i = bitValue xs i • x 0 := by
  induction xs generalizing i with
  | nil => simp [bitSum,bitValue]; grind
  | cons b bs ih =>
    simp only [bitSum,bitValue,ih (i+1)]
    cases b <;> simp
    · grind
    · rw [doubled x h i, IntModule.add_zsmul]

theorem binary_relation_iff (x : Nat → M)
    (h : ∀ i, x (i+1) = (2 : Int) • x i) (xs : List Bool) :
    bitSum x xs 0=0 ↔ bitValue xs 0 • x 0=0 := by
  rw [bitSum_value x h xs 0]

-- Exact converse assignment, for any target element.
theorem binary_assignment (y : M) (xs : List Bool)
    (hy : bitValue xs 0 • y = 0) :
    ∃ x : Nat → M, x 0=y ∧ (∀ i, x (i+1)=(2 : Int) • x i) ∧ bitSum x xs 0=0 := by
  let x : Nat → M := fun i => ((2 : Int)^i) • y
  have h0 : x 0=y := by dsimp [x]; exact IntModule.one_zsmul y
  have h : ∀ i, x (i+1)=(2 : Int) • x i := by
    intro i
    dsimp [x]
    rw [← IntModule.mul_zsmul]
    have he : (2 : Int) * 2^i=2^(i+1) := by rw [Int.pow_succ]; grind
    rw [he]
  refine ⟨x,h0,h,?_⟩
  rw [bitSum_value x h xs 0,h0]
  exact hy
end BinaryPresentation

-- The exact vertex count of the subcubic port-path construction followed
-- by uniform odd subdivision. Each original vertex has positive degree.
theorem graph_size (n e L : Int) :
    (4*e-n)+(L-1)*(5*e-2*n) = (5*L-1)*e-(2*L-1)*n := by grind

-- Bound for the final graph when total binary length is K, number of
-- cyclic factors c <= K, popcount B <= K+c, and q=m-3 anchors.
theorem size_bound (K B c q : Int) (hcK : c ≤ K)
    (hBK : B ≤ K+c) (hq : 0 ≤ q) :
    81*K+27*B+q*(12*K+3*B+3*c+1) ≤ (135+21*q)*K+q := by
  have h1 : 0 ≤ q*(21*K-(12*K+3*B+3*c)) := Int.mul_nonneg hq (by omega)
  have h2 : q*(21*K-(12*K+3*B+3*c)) = 21*q*K-q*(12*K+3*B+3*c) := by grind
  have h3 : (135+21*q)*K=135*K+21*q*K := by grind
  have h4 : q*(12*K+3*B+3*c+1)=q*(12*K+3*B+3*c)+q := by grind
  omega

#print axioms factor
#print axioms edge_reduce
#print axioms edge_reduce_other
#print axioms triple_difference
#print axioms path_A
#print axioms path_B
#print axioms path_A_subtract
#print axioms path_B_subtract
#print axioms diagonal_derivative
#print axioms lift_implies_squares
#print axioms squares_path_independence
#print axioms canonical_lift
#print axioms canonical_anti
#print axioms canonical_diagonal
#print axioms square_iff_lift
#print axioms doubled
#print axioms bitSum_value
#print axioms binary_relation_iff
#print axioms binary_assignment
#print axioms graph_size
#print axioms size_bound
end DeformedCubic63
