import Std

/-! Exact finite arithmetic certificate for the DPV C2.14(2) counterexample.
The checked data identify Wronskians of seven positive Jacobi recurrences,
factor any designated double root, certify nonzero jet minors there, and
verify the signed Euclidean chains used in Sturm's theorem.  The analytic
Sturm theorem and spectral-measure bridge are justified in the manuscript,
not asserted as kernel-formalized here.  No native_decide or custom axioms.
-/
namespace DPVUpper142
abbrev Poly := List Rat

def add : Poly → Poly → Poly
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::add p q

def scale (c : Rat) (p : Poly) : Poly := p.map (c * ·)
def sub (p q : Poly) : Poly := add p (scale (-1) q)
def mul : Poly → Poly → Poly
  | [], _ => []
  | a::p, q => add (scale a q) (0 :: mul p q)
def trim (p : Poly) : Poly := (p.reverse.dropWhile (· == 0)).reverse
def same (p q : Poly) : Bool := trim p == trim q

def derivAux : Nat → Poly → Poly
  | _, [] => []
  | n, a::p => ((n : Rat)*a) :: derivAux (n+1) p

def deriv (p : Poly) : Poly := derivAux 1 p.tail

def ev (x : Rat) : Poly → Rat
  | [] => 0
  | a::p => a + x*ev x p

def nonzero (p : Poly) : Bool := !p.isEmpty && p == trim p

def step (a b : Rat) (p q : Poly) : Poly :=
  sub (mul [-a,1] p) (scale b q)

def jacobi35 (a1 a2 a3 a4 b1 b2 b3 b4 : Rat) : Poly × Poly :=
  let p0 : Poly := [1]
  let p1 : Poly := [0,1]
  let p2 := step a1 b1 p1 p0
  let p3 := step a2 b2 p2 p1
  let p4 := step a3 b3 p3 p2
  let p5 := step a4 b4 p4 p3
  (p3,p5)

def g (p : Poly) : Poly := sub (mul [0,1] (deriv p)) p

def wr (p3 p5 : Poly) : Poly :=
  sub (mul (g p3) (deriv (deriv p5))) (mul (g p5) (deriv (deriv p3)))

-- Bounded exact rational long division, then a signed remainder chain.
def divAux : Nat → Poly → Poly → Poly → Poly × Poly
  | 0, p, _, quo => (quo,p)
  | fuel+1, p, q, quo =>
    if p.isEmpty || q.isEmpty || p.length < q.length then (quo,p) else
      let term := List.replicate (p.length-q.length) 0 ++ [p.getLastD 0 / q.getLastD 1]
      divAux fuel (trim (sub p (mul term q))) q (trim (add quo term))

def divRem (p q : Poly) : Poly × Poly := divAux p.length (trim p) (trim q) []

def sturmTail : Nat → Poly → Poly → List Poly
  | 0, p, q => [p,q]
  | fuel+1, p, q => if q.length ≤ 1 then [p,q] else
      p :: sturmTail fuel q (trim (scale (-1) (divRem p q).2))

def sturm (p : Poly) : List Poly := sturmTail p.length p (trim (deriv p))

-- Do not trust the division algorithm: recheck every Euclidean identity,
-- strict degree descent and the terminal nonzero constant.
def validTail : Poly → Poly → List Poly → Bool
  | _, q, [] => nonzero q && q.length == 1
  | p, q, s::ss =>
    nonzero s && decide (s.length < q.length) &&
      same p (sub (mul (divRem p q).1 q) s) && validTail q s ss

def validSturm (chain : List Poly) : Bool :=
  match chain with
  | p::q::ss => nonzero p && nonzero q && decide (q.length < p.length) &&
      same q (deriv p) && validTail p q ss
  | _ => false

-- A true entry means a positive limiting sign.  All chain polynomials are nonzero.
def plusInf (p : Poly) : Bool := decide (0 < p.getLastD 0)
def minusInf (p : Poly) : Bool := if (p.length-1)%2 == 0 then plusInf p else !plusInf p

def variations : List Bool → Nat
  | a::b::cs => (if a == b then 0 else 1) + variations (b::cs)
  | _ => 0

def count (chain : List Poly) : Nat :=
  variations (chain.map minusInf) - variations (chain.map plusInf)

def verify (a1 a2 a3 a4 b1 b2 b3 b4 fac : Rat)
    (dbl : Option Rat) (S : Poly) (target : Nat) : Bool :=
  let (p3,p5) := jacobi35 a1 a2 a3 a4 b1 b2 b3 b4
  let W := wr p3 p5
  let chain := sturm S
  let F : Poly := match dbl with
    | none => [1]
    | some z => [z*z,-2*z,1]
  let rankCheck := match dbl with
    | none => true
    | some z => (ev z S != 0) && (ev z (g p3) != 0)
  decide (0 < b1 ∧ 0 < b2 ∧ 0 < b3 ∧ 0 < b4 ∧ 0 < fac) &&
    (trim W).length == 7 && (trim W).getLastD 0 == 16 &&
    same (scale (fac/16) W) (mul F S) && rankCheck &&
    validSturm chain &&
    decide (variations (chain.map plusInf) ≤ variations (chain.map minusInf)) &&
    count chain + (if dbl.isSome then 1 else 0) == target

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def residual0 : Poly := [58143820721972, -72053989624875, -192205899375000, 652684920937500, 1557490781250000, 1081031250000000, 250000000000000]

theorem witness0 : verify (-472 / 125) (833 / 1000) (-461 / 250) (-429 / 500) (109 / 500) (1 / 200) (173 / 1000) (21 / 100) 250000000000000 none residual0 0 = true := by decide +kernel

theorem sign_variations0 : variations ((sturm residual0).map minusInf) = 3 ∧ variations ((sturm residual0).map plusInf) = 3 := by decide +kernel

def residual1 : Poly := [9, -5, 36, -42, 16]

theorem witness1 : verify (3 / 2) (1 / 2) (-5 / 8) (13 / 8) (1 / 2) (27 / 4) 2 1 16 (some 0) residual1 1 = true := by decide +kernel

theorem sign_variations1 : variations ((sturm residual1).map minusInf) = 2 ∧ variations ((sturm residual1).map plusInf) = 2 := by decide +kernel

def residual2 : Poly := [-6313304, -7129050, 9845400, -78303125, 442841250, 430125000, 100000000]

theorem witness2 : verify (-39 / 20) (-61 / 25) (74 / 25) (-63 / 50) (1 / 50) (1 / 100) (12 / 5) (13 / 50) 100000000 none residual2 2 = true := by decide +kernel

theorem sign_variations2 : variations ((sturm residual2).map minusInf) = 4 ∧ variations ((sturm residual2).map plusInf) = 2 := by decide +kernel

def residual3 : Poly := [-174, -60, 203, 171, 48]

theorem witness3 : verify (-8 / 3) (1 / 3) (-311 / 81) (217 / 162) 3 (751 / 9) 27 1 48 (some 0) residual3 3 = true := by decide +kernel

theorem sign_variations3 : variations ((sturm residual3).map minusInf) = 3 ∧ variations ((sturm residual3).map plusInf) = 1 := by decide +kernel

def residual4 : Poly := [-81389503, 601021590, -150096000, -3195522000, 858450000, 3352500000, 2000000000]

theorem witness4 : verify (-113 / 50) (8 / 25) (6 / 5) (3 / 20) (53 / 100) (11 / 20) (57 / 100) (1 / 50) 2000000000 none residual4 4 = true := by decide +kernel

theorem sign_variations4 : variations ((sturm residual4).map minusInf) = 5 ∧ variations ((sturm residual4).map plusInf) = 1 := by decide +kernel

def residual5 : Poly := [5859, -10387200, 38496000, 91350000, 40000000]

theorem witness5 : verify (-837 / 200) (589 / 200) (-12939502367 / 1634000000) (6452522367 / 1634000000) (3 / 500) (5155041 / 344000) 76 1 40000000 (some (-3 / 10)) residual5 5 = true := by decide +kernel

theorem sign_variations5 : variations ((sturm residual5).map minusInf) = 4 ∧ variations ((sturm residual5).map plusInf) = 0 := by decide +kernel

def residual6 : Poly := [-5853891417, -166890850200, -441467280000, 3431229700000, 15490080000000, 18444000000000, 6400000000000]

theorem witness6 : verify (-837 / 200) (589 / 200) (-32149 / 500) (60333 / 1000) (3 / 500) (8137 / 1000) 1 1 6400000000000 none residual6 6 = true := by decide +kernel

theorem sign_variations6 : variations ((sturm residual6).map minusInf) = 6 ∧ variations ((sturm residual6).map plusInf) = 0 := by decide +kernel

theorem degree_and_cardinality : (1+3+5 : Nat) - 3 = 6 ∧ (List.range 7).length = 7 ∧ 6 < (List.range 7).length := by decide

#print axioms witness0
#print axioms sign_variations0
#print axioms witness1
#print axioms sign_variations1
#print axioms witness2
#print axioms sign_variations2
#print axioms witness3
#print axioms sign_variations3
#print axioms witness4
#print axioms sign_variations4
#print axioms witness5
#print axioms sign_variations5
#print axioms witness6
#print axioms sign_variations6
#print axioms degree_and_cardinality
end DPVUpper142
