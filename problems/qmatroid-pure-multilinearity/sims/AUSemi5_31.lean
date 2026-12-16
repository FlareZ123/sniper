import Std

/- Degree-five doubled semisimple head: exact scalar and survivor checks.
   Low-bit polynomial basis over F2, modulus X^5+X^2+1 (37).
   All theorems use ordinary kernel reduction; no native_decide. -/
namespace AUSemi5
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def mulStep : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, z => z
  | k+1, a, b, z =>
    mulStep k ((a*2) ^^^ (if a.testBit 4 then 37 else 0)) (b/2)
      (z ^^^ (if b.testBit 0 then a else 0))
def mul (a b : Nat) : Nat := mulStep 5 a b 0
def sq (a : Nat) : Nat := mul a a
def fro : Nat → Nat → Nat
  | 0, a => a
  | i+1, a => fro i (sq a)
def inv (a : Nat) : Nat := mul (mul (fro 1 a) (fro 2 a)) (mul (fro 3 a) (fro 4 a))
def div (a b : Nat) : Nat := mul a (inv b)
def trace (a : Nat) : Nat := a ^^^ fro 1 a ^^^ fro 2 a ^^^ fro 3 a ^^^ fro 4 a

def orbit (b : Nat) : List Nat := [b, b ^^^ 1, inv b, inv (b ^^^ 1), div b (b ^^^ 1), div (b ^^^ 1) b]
def reps : List Nat := [2,4,6,10,20]
def all5 : List Nat := List.range 5

theorem nonzeroUnits : (List.range 32).all (fun a => a == 0 || (mul a (inv a) == 1)) = true := by decide

theorem frobenius5 : (List.range 32).all (fun a => fro 5 a == a) = true := by decide

theorem headCoverage : (List.range 32).all (fun a => a < 2 || (all5.flatMap (fun j => (orbit 2).map (fro j))).contains a) = true := by decide

theorem holeCoverage : (List.range 32).all (fun a => a < 2 || (reps.flatMap orbit).contains a) = true := by decide

def delta (b j : Nat) : Nat := div (b ^^^ fro j b) (2 ^^^ fro j 2)
def traceLaw (b x : Nat) : Nat := (List.range 4).foldl (fun a i => a ^^^ mul (delta b (i+1)) (fro (i+1) x)) 0
def traceKernel (b : Nat) : List Nat := (List.range 32).filter (fun x => traceLaw b x == 0)

theorem traceKernels : reps.map traceKernel = [[0,1],[0,2,9,11,20,22,29,31],[0,3],[0,1],[0,11]] := by decide

def headRatios : List Nat := orbit 2
-- Any two distinct nonzero members of g*{0,1,alpha,1+alpha}
-- give exactly one of the six possible ratios used by the search.
theorem headRatioCheck : ([1,2,3] : List Nat).all (fun a => ([1,2,3] : List Nat).all (fun b => a == b || headRatios.contains (div a b))) = true := by decide

theorem uniqueGenerator : (List.range 32).all (fun a => a == 0 || ([a, mul a 2, mul a 3] : List Nat).filter (fun b => ([a,mul a 2,mul a 3] : List Nat).contains (mul b 2)) == [a]) = true := by decide

structure Mat where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  deriving DecidableEq, BEq, Repr

def madd (A B : Mat) : Mat := ⟨A.a ^^^ B.a,A.b ^^^ B.b,A.c ^^^ B.c,A.d ^^^ B.d⟩
def mmul (A B : Mat) : Mat := ⟨mul A.a B.a ^^^ mul A.b B.c,mul A.a B.b ^^^ mul A.b B.d,mul A.c B.a ^^^ mul A.d B.c,mul A.c B.b ^^^ mul A.d B.d⟩
def det (A : Mat) : Nat := mul A.a A.d ^^^ mul A.b A.c
def minv (A : Mat) : Mat := let z := inv (det A); ⟨mul z A.d,mul z A.b,mul z A.c,mul z A.a⟩
-- Search coordinates: five successive triples (aI,bE12,cE21),
-- then trace coordinates on E22 with basis 2,9,20.
def coordBasis : List Mat := (List.range 5).flatMap (fun i => [⟨2^i,0,0,2^i⟩,⟨0,2^i,0,0⟩,⟨0,0,2^i,0⟩]) ++ [⟨0,0,0,2⟩,⟨0,0,0,9⟩,⟨0,0,0,20⟩]
def decode (m : Nat) : Mat := (coordBasis.zipIdx).foldl (fun A (B,i) => if m.testBit i then madd A B else A) ⟨0,0,0,0⟩

def commute (l : List Nat) : Bool :=
  match l.map decode with
  | [] => false
  | A::As =>
    let L := (A::As).map (fun B => mmul B (minv A))
    det A != 0 && L.all (fun B => L.all (fun C => mmul B C == mmul C B))

def survivors : List (List Nat) := [
[1,68614,8,32816,64,156032,512,4096],
[1,188706,109620,8,64,148864,512,4096],
[1,33842,224532,8,64,147840,512,4096],
[1,75782,8,147856,42144,64,512,4096],
[1,148754,216324,8,42016,64,512,4096],
[1,181666,108708,8,33968,64,512,4096],
[1,41122,223492,8,156048,64,512,4096],
[1,147714,223620,8,189728,64,512,4096],
[1,40994,75908,8,181552,64,512,4096],
[1,155906,67604,8,40992,64,512,4096],
[1,68612,8,148880,180640,64,512,4096],
[1,155922,224660,8,188832,64,512,4096],
[1,75780,8,181536,64,157056,512,4096],
[1,148738,68740,8,180656,64,512,4096],
[1,156930,248228,8,32944,64,512,4096],
[1,189858,109732,8,157072,64,512,4096]]

theorem survivorCommutation : survivors.all commute = true := by decide

theorem survivorScalars : survivors.all (fun l => ([1,8,64,512,4096] : List Nat).all l.contains) = true := by decide

#print axioms nonzeroUnits
#print axioms frobenius5
#print axioms headCoverage
#print axioms holeCoverage
#print axioms traceKernels
#print axioms headRatioCheck
#print axioms uniqueGenerator
#print axioms survivorCommutation
#print axioms survivorScalars
end AUSemi5
