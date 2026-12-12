import Std

namespace FactorialCZD7
open Lean.Grind
open Std
attribute [local instance] Semiring.natCast Ring.intCast

-- Ascending coefficient lists. The intended corrected 1996 multiplier
-- is gamma_k=(k^2+1/4)/k!, and gamma is positive for every k.
def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def mul (a b : List Int) : List Int :=
  match a with
  | [] => []
  | x :: xs => (b.map (x * ·)).zipWithAll (fun u v => u.getD 0 + v.getD 0) (0 :: mul xs b)

-- Polynomial addition by padded coefficientwise sum.
def add (a b : List Int) : List Int :=
  a.zipWithAll (fun u v => u.getD 0 + v.getD 0) b

def coefficients (v : List Int) (n : Nat) : List Int :=
  (v.zipIdx).map (fun (c,i) => c * Int.ofNat (fact n / fact i))

def vec : List Int := [-232,3063,-17320,55954,-115850,162103,-156467,103803,-45966,12695,-1884,100]
def p : List Int := coefficients vec 11
def q : List Int := add (mul p p) [1]

-- Clear all rational denominators once. The true image under gamma
-- is D*q, since (4*k^2+1)*f_k = 4*k!*D*q_k.
def den (k : Nat) : Nat := 4*k*k+1
def D : Nat := ((List.range 23).map den).foldl (·*·) 1

def f : List Int := (q.zipIdx).map (fun (a,k) => a * Int.ofNat (4 * fact k * (D / den k)))

def scaledDiagonal (a : List Int) : List Int := (a.zipIdx).map (fun (c,k) => c * Int.ofNat (den k))

def scaledOutput : List Int := (q.zipIdx).map (fun (c,k) => c * Int.ofNat (4 * fact k * D))

-- Exact checks are integer computations; no external solver.
set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem exact_diagonal : scaledDiagonal f = scaledOutput := by decide

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem sign_at_one : f.sum < 0 := by decide

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem constant_positive : 0 < f.head! := by decide

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem degree_and_leading : f.length = 23 ∧ q.length = 23 ∧ 0 < f.getLast! ∧ 0 < q.getLast! ∧ 0 < D := by decide

-- The exact polynomial q must really be P^2+1. Use Horner evaluation and
-- algebra over an arbitrary ordered field, not a finite sample of x.
section Ring
variable {F : Type} [CommRing F]
def eval (cs : List Int) (x : F) : F :=
  match cs with
  | [] => 0
  | a::as => (a : F) + x * eval as x

-- A direct expansion of the concrete list avoids trusted rational-to-real
-- casts or a formal polynomial library.
set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem q_square (x : F) : eval q x = eval p x ^ 2 + 1 := by
  simp [q,p,coefficients,vec,add,mul,eval,fact,List.zipIdx]
  grind
-- Discrete log differences of a single negative-root canonical factor.
-- Exponential and quadratic exponential factors cancel at orders 3 and 4.
theorem cubic_difference_factor (x : F) :
    (x+3)*(x+1)^3-x*(x+2)^3 = 2*x+3 := by grind

theorem quartic_difference_factor (x : F) :
    (x+3)^4*(x+1)^4-x*(x+4)*(x+2)^6 =
      6*x^4+48*x^3+140*x^2+176*x+81 := by grind

-- gamma=(k^2+1)/k! violates the third log difference at k=0.
theorem prior_cubic_violation : (5*8*8 : Nat) < 3*125 := by decide

-- gamma=(k^2+1/4)/k! violates the fourth log difference at k=0.
-- Denominators cleared from gamma4*gamma2^6*gamma0 > gamma3^4*gamma1^4.
theorem prior_quartic_violation :
    (65*17^6*24^4*4^4 : Nat) > 37^4*5^4*96*8^6*4 := by decide

end Ring

section Ordered
variable {F : Type} [Field F] [LE F] [LT F] [LawfulOrderLT F]
    [IsLinearOrder F] [OrderedRing F]
theorem q_positive (x : F) : 0 < eval q x := by
  rw [q_square]
  have h : 0 ≤ eval p x ^ 2 := OrderedRing.sq_nonneg
  grind
end Ordered

#print axioms exact_diagonal
#print axioms sign_at_one
#print axioms constant_positive
#print axioms degree_and_leading
#print axioms q_square
#print axioms q_positive
#print axioms cubic_difference_factor
#print axioms quartic_difference_factor
#print axioms prior_cubic_violation
#print axioms prior_quartic_violation
end FactorialCZD7
