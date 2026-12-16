import Std
/-! Exact finite premises of the additive replacement in AG(3,8).
    E is encoded by binary polynomials modulo X^6+X+1.
    The analytic proof identifies the quotient field and proves irreducibility. -/
namespace AdditiveEight30
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def step (a : Nat) : Nat :=
  let v := 2*a
  if v >= 64 then v ^^^ 67 else v

def mulAux : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | n+1, a, b =>
    (if b % 2 == 1 then a else 0) ^^^ mulAux n (step a) (b/2)

def mul (a b : Nat) : Nat := mulAux 6 a b

-- Any proper factor of a degree-six polynomial has an irreducible
-- factor of degree at most three; check every monic candidate.
def polyRem (d b : Nat) : Nat :=
  ((List.range (7-d)).reverse).foldl
    (fun r j => if r / 2^(j+d) % 2 == 1 then r ^^^ (b*2^j) else r) 67
def irreducibleCheck : Bool :=
  (List.range 3).all (fun i =>
    let d := i+1
    (List.range (2^d)).all (fun j => polyRem d (2^d+j) != 0))

def els : List Nat := List.range 64
def f8 : List Nat := [0,1,14,15,22,23,24,25]

def pow8 (a : Nat) : Nat :=
  let a2 := mul a a
  let a4 := mul a2 a2
  mul a4 a4

def subfieldChecks : Bool :=
  els.filter (fun a => pow8 a == a) == f8 &&
  f8.all (fun a => f8.all (fun b => f8.contains (a ^^^ b) && f8.contains (mul a b))) &&
  f8.all (fun a => a == 0 || f8.any (fun b => mul a b == 1))

-- A linear map over F2; no nonzero vector has image on its F8-axis.
def bcols : List Nat := [33,11,52,15,3,40]
def B (a : Nat) : Nat :=
  ((List.range 6).zip bcols).foldl
    (fun s (i,c) => if a / 2^i % 2 == 1 then s ^^^ c else s) 0

def spreadChecks : Bool :=
  (els.map B).Nodup &&
  els.all (fun a => a == 0 || f8.all (fun t => B a != mul t a))

def span (xs : List Nat) : List Nat :=
  xs.foldl (fun s x => s ++ s.map (fun y => y ^^^ x)) [0]
def S : List Nat := span [1,14,22,36]
def image (t : Nat) : List Nat := S.map (fun a => a ^^^ mul t (B a))
def axis (v : Nat) : List Nat := f8.map (fun a => mul a v)
def containsAxis (t : Nat) : Bool :=
  (List.range 63).any (fun v => (axis (v+1)).all (image t).contains)
def good : List Nat := f8.filter containsAxis

-- The six good slices have the indicated axis.  The two bad slices
-- have no complete affine line, since their images are F2-subspaces.
def goodDirections : List (Nat × Nat) :=
  [(0,1),(14,6),(15,4),(22,10),(23,3),(24,5)]

def directionChecks : Bool :=
  goodDirections.all (fun (t,v) => v != 0 && (axis v).all (image t).contains)

theorem polynomial_irreducible : irreducibleCheck = true := by decide
theorem subfield : subfieldChecks = true := by decide
theorem spread : spreadChecks = true := by decide
theorem span_size : S.length = 16 ∧ S.Nodup := by decide
theorem six_good_slices : good = [0,14,15,22,23,24] := by decide
theorem good_axes : directionChecks = true := by decide
theorem counts : 64 - S.length + 2 * good.length = 60 ∧
    (f8.length - good.length) * S.length = 32 := by decide

#print axioms polynomial_irreducible
#print axioms subfield
#print axioms spread
#print axioms span_size
#print axioms six_good_slices
#print axioms good_axes
#print axioms counts
end AdditiveEight30
