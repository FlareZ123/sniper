import Std

namespace OddCosine36

-- Gaussian integers and Laurent coefficients; no floating-point arithmetic.
abbrev G := Int × Int

def ga (a b : G) : G := (a.1+b.1, a.2+b.2)
def gm (a b : G) : G := (a.1*b.1-a.2*b.2, a.1*b.2+a.2*b.1)
def gc (a : G) : G := (a.1,-a.2)
def gi (k : Nat) : G := [(1,0),(0,1),(-1,0),(0,-1)][k%4]!
def zsum (xs : List G) : G := xs.foldl ga (0,0)
def wt (n x : Nat) : Nat := ((List.range n).filter (fun j => x.testBit j)).length
def ch (n b x : Nat) : Int := if wt n (b &&& x)%2=0 then 1 else -1

def support5 (x : Nat) : Bool := [1,5,8,13,14,16,17,21,24,29,30].contains x

-- Invert the source CNOT suffix-parity permutation, then the final H.
-- Each output amplitude (multiplied by sqrt(2*2^n)) has two monomials.
def amp (n : Nat) (s : Nat → Bool) (x : Nat) : List (Int × G) :=
  let y := x ^^^ (x >>> 1)
  let h := 2^(n-1)
  let z0 := y % h
  [0,1].map fun k =>
    let z := z0 + k*h
    let sign := if y.testBit (n-1) && k=1 then 2 else 0
    let e := if z=0 then 0 else wt n z - 1
    (if s z then 1 else 0, gi (sign+e))

-- Physical X,Y,Z (numbered 0,1,2), with Y=iXZ, acting on ket x.
def dest (p j x : Nat) : Nat := if p=2 then x else x ^^^ 2^j
def factor (p j x : Nat) : G :=
  if p=0 then (1,0) else if p=1 then gi (if x.testBit j then 3 else 1)
  else gi (if x.testBit j then 2 else 0)

def coeff (n : Nat) (s : Nat → Bool) (p j : Nat) (e : Int) : G :=
  zsum ((List.range (2^n)).flatMap fun x =>
    (amp n s x).flatMap fun (u,a) =>
      (amp n s (dest p j x)).map fun (v,b) =>
        if u-v=e then gm (gm a (factor p j x)) (gc b) else (0,0))

def expected (n p j : Nat) (e : Int) : G :=
  if e=0 then (0,0) else if p=1 && j=n-1 then (-2,0) else (2,0)

def physicalCheck (n : Nat) (s : Nat → Bool) : Bool :=
  (List.range 3).all fun p => (List.range n).all fun j =>
    ([-1,0,1] : List Int).all fun e => coeff n s p j e == expected n p j e

-- Direct source-circuit certificate: all 45 Gaussian Laurent coefficients.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem five_physical : physicalCheck 5 support5 = true := by decide

-- Independently derive conjugated monomial shift/character masks from
-- source permutation, final H, and local phase P. Phases checked directly above.
def row (n j p : Nat) : Nat × Nat :=
  let a := if j=0 then 1 else 2^j + 2^(j-1)
  let b := 2^n - 2^j
  let d0 := if p=2 then 0 else a
  let b0 := if p=0 then 0 else b
  let h := 2^(n-1)
  let d := d0 % h + b0 / h * h
  let c := b0 % h + d0 / h * h
  (d,c ^^^ d)

def walsh (n b : Nat) (s : Nat → Bool) : Int :=
  ((List.range (2^n)).filter s).foldl (fun w z => w+ch n b z) 0

def overlap (n d b : Nat) (s : Nat → Bool) : Int :=
  walsh n b (fun z => s z && s (z ^^^ d))

def rowCheck (n : Nat) (s : Nat → Bool) (j p : Nat) : Bool :=
  let (d,b) := row n j p
  let odd := ch n b d = -1
  if odd then s d && walsh n b s == -1 && overlap n d b s == 0
  else !s d && walsh n b s - overlap n d b s == -1

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem five_fourier : (List.range 5).all (fun j => (List.range 3).all (rowCheck 5 support5 j)) = true := by decide

-- General Walsh cancellation of an involutively paired finite multiset.
def pairSum (xs : List (Int × Int)) : Int := xs.foldl (fun a p => a+p.1+p.2) 0

theorem pairSum_zero (xs : List (Int × Int)) (h : ∀ p ∈ xs, p.2 = -p.1) : pairSum xs = 0 := by
  induction xs with
  | nil => rfl
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp [pairSum, hp] at *
    simpa [Int.add_assoc, Int.add_right_neg] using ht

-- Coefficientwise general expansion of the nonexceptional h=T^s sum.
-- W = weighted support count; J = weighted translated intersection.
-- Coordinates are coefficients of T^-1, T^0, T^1, respectively.
abbrev L := G × G × G

def base (eps W J : Int) : L :=
  ((eps*W-J,0), ((-1-eps)*W+2*J,0), (W-J,0))
def addL (a b : L) : L := (ga a.1 b.1, ga a.2.1 b.2.1, ga a.2.2 b.2.2)

-- Correction at x=0 and x=d after inserting the exceptional i at x=0.
def correction (eps : Int) (shift : Bool) : L :=
  if shift then ((-1,1),(0,0),(-eps,-eps))
  else ((0,0),(-1-eps,1-eps),(0,0))

theorem odd_coefficients (W J : Int) (hW : W = -1) (hJ : J = 0) :
    addL (base (-1) W J) (correction (-1) true) = ((0,1),(0,0),(0,1)) := by
  subst W; subst J; decide

theorem even_coefficients (W J : Int) (h : W-J = -1) :
    addL (base 1 W J) (correction 1 false) = ((-1,0),(0,0),(-1,0)) := by
  simp [addL, base, correction, ga]
  omega

-- If epsilon=-1, invariance under translation forces the intersection sum zero.
theorem antisym_zero (J : Int) (h : J = -J) : J = 0 := by omega

-- Converse: real/imaginary coefficient at the wrong endpoint precludes
-- uniform cosine scaling for the wrong choice of s(d).
theorem odd_wrong_shift (W J : Int) :
    addL (base (-1) W J) (correction (-1) false) ≠ ((0,1),(0,0),(0,1)) := by
  simp [addL, base, correction, ga]

theorem even_wrong_shift (W J : Int) :
    addL (base 1 W J) (correction 1 true) ≠ ((-1,0),(0,0),(-1,0)) := by
  simp [addL, base, correction, ga]

#print axioms five_physical
#print axioms five_fourier
#print axioms pairSum_zero
#print axioms odd_coefficients
#print axioms even_coefficients
#print axioms antisym_zero
#print axioms odd_wrong_shift
#print axioms even_wrong_shift
end OddCosine36
