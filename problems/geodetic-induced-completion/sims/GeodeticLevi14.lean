import Std

namespace GeodeticLevi14
-- All numbers encode binary polynomial coefficients, low coefficient first.
-- modpoly includes the leading bit 2^k.
def mulAux (modpoly top : Nat) : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | n+1, a, b =>
    let a' := if 2*a < top then 2*a else (2*a) ^^^ modpoly
    (if b % 2 = 1 then a else 0) ^^^ mulAux modpoly top n a' (b/2)

def mul8 := mulAux 11 8 3
def mul16 := mulAux 19 16 4

def mat (a b c d e f : Nat) : List Nat := [a,b,c,b,d,e,c,e,f]
def basis (a b c : Nat) : Bool :=
  a != 0 && b != 0 && a != b && c != 0 && c != a && c != b && c != (a ^^^ b)
def good6 (a b c d e f : Nat) : Bool :=
  basis a b c && basis b d e && basis c e f &&
  basis (a ^^^ b) (b ^^^ d) (c ^^^ e) &&
  basis (a ^^^ c) (b ^^^ e) (c ^^^ f) &&
  basis (b ^^^ c) (d ^^^ e) (e ^^^ f) &&
  basis (a ^^^ b ^^^ c) (b ^^^ d ^^^ e) (c ^^^ e ^^^ f)
def good (M : List Nat) : Bool := good6 M[0]! M[1]! M[2]! M[4]! M[5]! M[8]!

-- Only distinct nonzero binary projective points must be nonorthogonal.
def offRow (x a b c : Nat) : Bool :=
  (x == 1 || a != 0) && (x == 2 || b != 0) &&
  (x == 3 || a ^^^ b != 0) && (x == 4 || c != 0) &&
  (x == 5 || a ^^^ c != 0) && (x == 6 || b ^^^ c != 0) &&
  (x == 7 || a ^^^ b ^^^ c != 0)
def off6 (a b c d e f : Nat) : Bool :=
  offRow 1 a b c && offRow 2 b d e && offRow 4 c e f &&
  offRow 3 (a ^^^ b) (b ^^^ d) (c ^^^ e) &&
  offRow 5 (a ^^^ c) (b ^^^ e) (c ^^^ f) &&
  offRow 6 (b ^^^ c) (d ^^^ e) (e ^^^ f) &&
  offRow 7 (a ^^^ b ^^^ c) (b ^^^ d ^^^ e) (c ^^^ e ^^^ f)
def offGood (M : List Nat) : Bool := off6 M[0]! M[1]! M[2]! M[4]! M[5]! M[8]!

def adj (mul : Nat → Nat → Nat) (a b c d e f : Nat) : List Nat :=
  mat (mul d f ^^^ mul e e) (mul b f ^^^ mul c e) (mul b e ^^^ mul c d)
      (mul a f ^^^ mul c c) (mul a e ^^^ mul b c) (mul a d ^^^ mul b b)

def det (mul : Nat → Nat → Nat) (M A : List Nat) : Nat :=
  mul M[0]! A[0]! ^^^ mul M[1]! A[1]! ^^^ mul M[2]! A[2]!

def normalizedTriples : List (Nat × Nat × Nat) :=
  (List.range 8).flatMap fun d => (List.range 8).flatMap fun e =>
    (List.range 8).map fun f => (d,e,f)

def passingTriples := normalizedTriples.filter fun (d,e,f) => good (mat 1 2 4 d e f)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem exactEight : passingTriples = [(4,3,6),(4,5,7),(5,1,6),(5,6,7),(6,1,3),(6,5,2),(7,3,2),(7,6,3)] := by decide

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem noInverse8 : passingTriples.all (fun (d,e,f) => !(good (adj mul8 1 2 4 d e f))) = true := by decide

set_option maxHeartbeats 0 in
theorem witness16 :
  good (mat 6 9 11 2 13 9) = true ∧
  good (adj mul16 6 9 11 2 13 9) = true ∧
  det mul16 (mat 6 9 11 2 13 9) (adj mul16 6 9 11 2 13 9) = 10 := by decide

def offPassingTriples := normalizedTriples.filter fun (d,e,f) => offGood (mat 1 2 4 d e f)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem exact24 : offPassingTriples.length = 24 := by decide

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem noInverseOff8 : offPassingTriples.all (fun (d,e,f) => !(offGood (adj mul8 1 2 4 d e f))) = true := by decide

#print axioms exact24
#print axioms noInverseOff8
#print axioms exactEight
#print axioms noInverse8
#print axioms witness16
end GeodeticLevi14
