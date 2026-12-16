import Std
open Lean.Grind

namespace SlopePolynomial49

-- The degree-two graph identity is an actual quadratic identity, not merely
-- an identity of Boolean polarizations. These two evaluations recover all
-- diagonal and mixed coefficients in an arbitrary characteristic-two field.
theorem diagonalCoefficient {K : Type} [CommRing K]
    (a : K) (h : a * (1 : K)^2 = 0) : a = 0 := by grind

theorem mixedCoefficient {K : Type} [CommRing K]
    (a b c : K) (ha : a = 0) (hb : b = 0)
    (h : a * (1 : K)^2 + b * (1 : K)^2 + c = 0) : c = 0 := by grind

-- Works over a truncated polynomial ring, including rings with nilpotents.
-- The distinguished coordinate of a formal Jordan eigenvector is one.
theorem wedgeZeroUnimodular {K I : Type} [CommRing K]
    (v w : I → K) (i : I) (hi : v i = 1)
    (h : ∀ j k, v j * w k = v k * w j) :
    ∀ j, w j = w i * v j := by
  intro j
  have hh := h i j
  grind

-- Two disjoint chains sharing a formal eigenvalue must have the same scalar
-- on their common truncation; compare their unit coordinates.
theorem commonChainScalar {K I : Type} [CommRing K]
    (v w rv rw : I → K) (i j : I) (a b c : K)
    (hvi : v i = 1) (hwi : w i = 0)
    (_hvj : v j = 0) (hwj : w j = 1)
    (hv : ∀ k, rv k = a * v k) (hw : ∀ k, rw k = b * w k)
    (hs : ∀ k, rv k + rw k = c * (v k + w k)) : a = b := by
  have h1 := hs i
  have h2 := hs j
  rw [hv, hw] at h1 h2
  grind

-- Horner evaluation and its formal noncommutative directional derivative.
-- Coefficients in a matrix ring are central scalar matrices.
def eval {R : Type} [Ring R] (A : R) : List R → R
  | [] => 0
  | a :: p => a + A * eval A p

def deriv {R : Type} [Ring R] (A C : R) : List R → R
  | [] => 0
  | _ :: p => C * eval A p + A * deriv A C p

def comm {R : Type} [Ring R] (A C : R) : R := A*C-C*A

theorem commAddRight {R : Type} [Ring R] (a b c : R) :
    comm a (b+c) = comm a b + comm a c := by
  simp only [comm, Semiring.left_distrib, Semiring.right_distrib]
  grind

theorem commAddLeft {R : Type} [Ring R] (a b c : R) :
    comm (a+b) c = comm a c + comm b c := by
  simp only [comm, Semiring.left_distrib, Semiring.right_distrib]
  grind

theorem commMulRight {R : Type} [Ring R] (a b c : R) :
    comm a (b*c) = comm a b * c + b * comm a c := by
  simp only [comm, Ring.sub_eq_add_neg, Semiring.left_distrib, Semiring.right_distrib,
    Ring.neg_mul, Ring.mul_neg, Semiring.mul_assoc]
  grind

theorem commMulLeft {R : Type} [Ring R] (a b c : R) :
    comm (a*b) c = a * comm b c + comm a c * b := by
  simp only [comm, Ring.sub_eq_add_neg, Semiring.left_distrib, Semiring.right_distrib,
    Ring.neg_mul, Ring.mul_neg, Semiring.mul_assoc]
  grind

-- The following identity is the noncommutative divided-difference rule.
-- No diagonalizability or separability is used.
theorem evalComm {R : Type} [Ring R] (A : R) (p : List R)
    (hc : ∀ a ∈ p, A*a=a*A) : A * eval A p = eval A p * A := by
  induction p with
  | nil => simp [eval]; grind
  | cons a p ih =>
    have ha := hc a (by simp)
    have hp := ih (fun b hb => hc b (by simp [hb]))
    simp only [eval, Semiring.left_distrib, Semiring.right_distrib]
    rw [ha, Semiring.mul_assoc A (eval A p) A]
    rw [← hp]

theorem derivativeComm {R : Type} [Ring R] (A C : R) (p : List R)
    (hc : ∀ a ∈ p, (A*a=a*A) ∧ (C*a=a*C)) :
    comm A (deriv A C p) = comm (eval A p) C := by
  induction p with
  | nil => simp [comm, deriv, eval]; grind
  | cons a p ih =>
    have ha := hc a (by simp)
    have hp : ∀ b ∈ p, (A*b=b*A) ∧ (C*b=b*C) := fun b hb => hc b (by simp [hb])
    have heg := evalComm A p (fun b hb => (hp b hb).1)
    have hd := ih hp
    have hga : comm A (eval A p) = 0 := by unfold comm; grind
    have haa : comm A A = 0 := by unfold comm; grind
    have hac : comm a C = 0 := by unfold comm; grind
    simp only [deriv, eval, commAddRight, commMulRight, commAddLeft, commMulLeft]
    rw [hga, haa, hac, hd]
    simp only [Semiring.mul_zero, Semiring.zero_mul]
    grind

-- A vanishing polar functional expresses the derivative as a commuting
-- trace polynomial; the commutator identity then forces C to commute with R.
theorem radicalForcesCommute {R : Type} [Ring R] (A C : R) (p : List R)
    (hc : ∀ a ∈ p, (A*a=a*A) ∧ (C*a=a*C))
    (H : R) (hH : A*H=H*A) (hpol : deriv A C p + H = 0) :
    eval A p * C = C * eval A p := by
  have h := derivativeComm A C p hc
  have he : deriv A C p = -H := by grind
  rw [he] at h
  simp only [comm, Ring.neg_mul, Ring.mul_neg, hH] at h
  grind

#print axioms diagonalCoefficient
#print axioms mixedCoefficient
#print axioms wedgeZeroUnimodular
#print axioms commonChainScalar
#print axioms evalComm
#print axioms derivativeComm
#print axioms radicalForcesCommute

end SlopePolynomial49
