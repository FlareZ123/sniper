import Std
namespace FK65QuarticBoundary65
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- Bit arithmetic in F_2[X]/(X^16+X^12+X^3+X+1).
-- Same carry-free convention as FK65Subfield98, independent modulus/witness.
def p : Nat := 69643

def mulLoop : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | k+1, a, b =>
    if b=0 then 0 else
      let a' := if a.testBit 15 then (a <<< 1) ^^^ p else a <<< 1
      (if b.testBit 0 then a else 0) ^^^ mulLoop k a' (b >>> 1)
def mul (a b : Nat) := mulLoop 16 a b

def powLoop : Nat → Nat → Nat → Nat
  | 0, _, _ => 1
  | k+1, a, b =>
    if b=0 then 1 else mul (if b.testBit 0 then a else 1) (powLoop k (mul a a) (b >>> 1))
def pow (a b : Nat) := powLoop (b.log2+1) a b

def remLoop : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | k+1, a, b =>
    if a=0 || a.log2<b.log2 then a else remLoop k (a ^^^ (b <<< (a.log2-b.log2))) b
def rem (a b : Nat) := remLoop (a.log2+1) a b

def gcdLoop : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | k+1, a, b => if b=0 then a else gcdLoop k b (rem a b)
def gcd (a b : Nat) := gcdLoop (a.log2+1) a b

theorem rabin_degree : p.log2=16 := by decide
theorem rabin_frobenius : pow 2 65536=2 := by decide
theorem rabin_gcd : gcd p (pow 2 256 ^^^ 2)=1 := by decide

-- Trace and second elementary symmetric function of the binary conjugates.
def tsLoop : Nat → Nat → Nat → Nat → Nat×Nat
  | 0, _, t, s => (t,s)
  | n+1, a, t, s => tsLoop n (mul a a) (t ^^^ a) (s ^^^ mul t a)
def ts (a : Nat) := tsLoop 16 a 0 0

def A : Nat := 35897
def d : Nat := 50239
def u : Nat := 48774

def C (a x : Nat) := pow a 2 ^^^ pow x 2 ^^^ x
def U (a x : Nat) := mul (pow a 2 ^^^ 1) (pow x 2) ^^^ mul (pow a 2) x ^^^
  mul (pow a 3) (pow a 2 ^^^ a ^^^ 1)
def E1 (a x z : Nat) := pow z 2 ^^^ mul (pow a 2) z ^^^ mul (a ^^^ 1) (pow x 2) ^^^
  mul a x ^^^ pow a 4

def E (a x : Nat) := pow a 10 ^^^ pow a 9 ^^^ pow a 8 ^^^ mul (pow a 7) (pow x 2) ^^^
  mul (pow a 7) x ^^^ pow a 7 ^^^ pow a 6 ^^^ mul (pow a 4) (pow x 4) ^^^
  mul (pow a 4) (pow x 2) ^^^ mul (pow a 2) (pow x 4) ^^^ mul (pow a 2) (pow x 3) ^^^
  mul a (pow x 6) ^^^ mul a (pow x 5) ^^^ mul a (pow x 4) ^^^ mul a (pow x 3) ^^^ pow x 6

theorem witness_range : A<65536 ∧ d<65536 ∧ u<65536 := by decide
theorem witness_traceA : ts A=(1,0) := by decide
theorem witness_traceU : (ts u).1=0 := by decide
theorem witness_C : C A d=11644 := by decide
theorem witness_U : U A d=16584 := by decide
theorem witness_CU : mul (C A d) u=U A d := by decide
theorem witness_E1 : E1 A d u=0 := by decide
theorem witness_E : E A d=0 := by decide

-- The exact support of E(A,d), encoded as (A exponent,d exponent).
def terms : List (Nat×Nat) := [(10,0),(9,0),(8,0),(7,2),(7,1),(7,0),(6,0),
  (4,4),(4,2),(2,4),(2,3),(1,6),(1,5),(1,4),(1,3),(0,6)]

def toggle (x : Nat×Nat) (l : List (Nat×Nat)) : List (Nat×Nat) :=
  if l.contains x then l.filter (· != x) else x::l

def translatedMonomial (ij : Nat×Nat) : List (Nat×Nat) :=
  ((List.range (ij.1+1)).filter (fun i => i &&& ij.1 == i)).flatMap (fun i =>
    ((List.range (ij.2+1)).filter (fun j => j &&& ij.2 == j)).map (fun j => (i,j)))
def shifted : List (Nat×Nat) := (terms.flatMap translatedMonomial).foldl (fun l x => toggle x l) []
def vals (l : List (Nat×Nat)) := (List.range 7).map (fun j =>
  ((l.filter (fun ij => ij.2==j)).map Prod.fst).foldl min 100)

theorem vals0 : vals terms=[6,7,4,1,1,1,0] := by decide
theorem vals1 : vals shifted=[2,1,1,1,1,0,1] := by decide

-- The lower-hull inequalities for the two Newton polygons, with slopes
-- -5/3,-1/3 at A=0 and -1,-1/4,+1 at A=1.
theorem polygon0 :
  (List.range 7).all (fun i =>
    if i≤3 then 3*(vals terms)[i]!+5*i≥18
    else 3*(vals terms)[i]!+i≥6) = true := by decide
theorem polygon1 :
  (List.range 7).all (fun i =>
    if i≤1 then (vals shifted)[i]!+i≥2
    else if i≤5 then 4*(vals shifted)[i]!+i≥5
    else (vals shifted)[i]!≥1) = true := by decide

theorem genus_bound : (200-1)*(200-2)/2=19701 := by decide
theorem point_bound (r : Nat) (hr : 65536≤r) : 1000+39402*r<r*r+1 := by
  have h := Nat.mul_le_mul_right r hr
  omega

theorem residue_coverage (k : Nat) (hk : 2≤k) : k%16≠0 ∨ k=16 ∨ 32≤k := by omega

#print axioms rabin_degree
#print axioms rabin_frobenius
#print axioms rabin_gcd
#print axioms witness_range
#print axioms witness_traceA
#print axioms witness_traceU
#print axioms witness_C
#print axioms witness_U
#print axioms witness_CU
#print axioms witness_E1
#print axioms witness_E
#print axioms vals0
#print axioms vals1
#print axioms polygon0
#print axioms polygon1
#print axioms genus_bound
#print axioms point_bound
#print axioms residue_coverage
end FK65QuarticBoundary65
