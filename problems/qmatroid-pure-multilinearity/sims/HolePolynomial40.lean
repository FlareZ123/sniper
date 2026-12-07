import Std
open Lean.Grind

namespace HolePolynomial40

-- A coefficient model for truncated power series; only coefficients below
-- the truncation bound are used. The base ring can have nilpotents.
def conv {K : Type} [CommRing K] (a b : Nat -> K) : Nat -> K
  | 0 => a 0 * b 0
  | k+1 => a 0 * b (k+1) + conv (fun j => a (j+1)) b k

def mono {K : Type} [Zero K] [One K] (i : Nat) (j : Nat) : K :=
  if j = i then 1 else 0

def shift {K : Type} [Zero K] (i : Nat) (b : Nat -> K) (j : Nat) : K :=
  if i <= j then b (j-i) else 0

theorem conv_zero {K : Type} [CommRing K] (b : Nat -> K) (j : Nat) :
    conv (fun _ => 0) b j = 0 := by
  induction j with
  | zero => simp [conv] <;> grind
  | succ j ih => simp [conv,ih] <;> grind

theorem conv_mono {K : Type} [CommRing K] (i : Nat) (b : Nat -> K) (j : Nat) :
    conv (mono i) b j = shift i b j := by
  induction j generalizing i with
  | zero => cases i <;> simp [conv,mono,shift] <;> grind
  | succ j ih =>
    cases i with
    | zero =>
      have hz : (fun k : Nat => mono (0 : Nat) (k+1) : Nat -> K) = fun _ => 0 := by
        funext k
        simp [mono]
      simp [conv,mono,shift,conv_zero] <;> grind
    | succ i =>
      have hs : (fun k : Nat => mono (i+1) (k+1) : Nat -> K) = mono i := by
        funext k
        simp [mono]
      rw [conv,hs,ih]
      simp [mono,shift,Nat.succ_le_succ_iff,Nat.succ_sub_succ_eq_sub] <;> grind

-- An eigenjet has one monomial per Jordan-chain coordinate and zero
-- outside the chain. Its coefficient in the first chain row is 1.
def jet {K : Type} [Zero K] [One K] (index : Option Nat) : Nat -> K :=
  match index with
  | none => fun _ => 0
  | some i => mono i

-- Exact coefficient version of v wedge Rv = 0 in K[u]/u^h.
-- This derives all in-block Toeplitz coefficients AND all off-block zeros.
theorem jet_toeplitz {K I : Type} [CommRing K]
    (idx : I -> Option Nat) (anchor : I) (ha : idx anchor = some 0)
    (R : I -> Nat -> K) (h : Nat)
    (wedge : forall i k, k < h ->
       conv (jet (idx anchor)) (R i) k = conv (jet (idx i)) (R anchor) k) :
    forall i k, k < h -> R i k =
      match idx i with
      | none => 0
      | some a => shift a (R anchor) k := by
  intro i k hk
  have hw := wedge i k hk
  rw [ha] at hw
  simp only [jet,conv_mono,shift,Nat.zero_le,Nat.sub_zero,ite_true] at hw
  cases hi : idx i with
  | none => simpa [hi,jet,conv_zero] using hw
  | some a => simpa [hi,jet,conv_mono] using hw

-- Matching two Jordan jets modulo the shorter chain forces the same
-- truncated scalar series; no cancellation or field division is needed.
theorem shared_jet_scalar {K : Type} [CommRing K]
    (r s : Nat -> K) (h : Nat)
    (wedge : forall k, k < h -> conv (mono 0) r k = conv (mono 0) s k) :
    forall k, k < h -> r k = s k := by
  intro k hk
  simpa [conv_mono,shift] using wedge k hk

-- In any commutative ring, an anchor coordinate 1 suffices to infer
-- proportionality from the vanishing alternating minors, even with nilpotents.
theorem unit_anchor {K I : Type} [CommRing K] (v w : I -> K) (a : I)
    (ha : v a = 1) (h : forall i, v a * w i = w a * v i) :
    forall i, w i = w a * v i := by
  intro i
  have he := h i
  rw [ha] at he
  grind

-- In a field of characteristic two a homogeneous quadratic identity is
-- determined by coordinate squares and mixed coefficients. Evaluating at
-- basis vectors and their pair sums recovers these coefficients exactly.
theorem recover_mixed {K : Type} [CommRing K]
    (a b c : K) (ha : a = 0) (hc : c = 0) (hp : a+b+c = 0) : b = 0 := by
  grind

-- Balanced pairings across Jordan chains are constant on anti-diagonals.
theorem balanced_pair {K : Type} (B : Nat -> Nat -> K)
    (step : forall i j, B (i+1) j = B i (j+1)) :
    forall i j, B i j = B 0 (i+j) := by
  intro i
  induction i with
  | zero => intro j; simp
  | succ i ih =>
    intro j
    rw [step,ih]
    congr 1
    omega

-- If either chain has ended, every later anti-diagonal vanishes.
theorem balanced_truncation {K : Type} [Zero K] (B : Nat -> Nat -> K)
    (h l : Nat) (step : forall i j, B (i+1) j = B i (j+1))
    (first : forall i j, h <= i -> B i j = 0)
    (second : forall i j, l <= j -> B i j = 0) :
    forall i j, min h l <= i+j -> B i j = 0 := by
  intro i j hij
  rw [balanced_pair B step]
  by_cases hh : h <= i+j
  · have hh0 : B (i+j) 0 = 0 := first _ _ hh
    rw [balanced_pair B step] at hh0
    simpa using hh0
  · exact second _ _ (by omega)

-- The cubic obstruction on a triple of equal eigenvalues.
theorem cubic_unit {K : Type} [Field K] [IsCharP K 2]
    (r : K) (h0 : r ≠ 0) (h1 : r ≠ 1) : 1+r^3+(1+r)^3 ≠ 0 := by
  have he : 1+r^3+(1+r)^3 = r*(1+r) := by grind
  rw [he]
  grind

#print axioms conv_mono
#print axioms jet_toeplitz
#print axioms shared_jet_scalar
#print axioms unit_anchor
#print axioms recover_mixed
#print axioms balanced_pair
#print axioms balanced_truncation
#print axioms cubic_unit
end HolePolynomial40
