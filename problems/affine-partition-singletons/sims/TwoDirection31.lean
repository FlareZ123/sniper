import Std

/-! Exact finite arithmetic core for the two-direction mass-204 obstruction.
The ambient field is F_17. Coefficients are represented by residues 0,...,16.
For a normalized removed set B containing 0,1, put S=F_17\B and
R_S=prod_{s in S}(X-s). The Python check covers all normalized B; Lean checks orbit representatives.
For |B|=7 (|S|=10), a monic degree-five candidate P must satisfy
P^2-R_S of degree <=2. For |B|=6 (|S|=11), a monic degree-six candidate
must satisfy P^2-(X-t)R_S of degree <=2 for some t in F_17.
Descending coefficient comparison uniquely forces P, since 2 is invertible.
The result checks at most one candidate and a nonzero quadratic coefficient
of its residual on all affine representatives. Orbit coverage is replayed
by the independent exact Python certificate; the geometric bridge is analytic. -/
namespace TwoDirection31
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def modadd (a b : Nat) : Nat := (a+b)%17
def modsub (a b : Nat) : Nat := (a+17-b)%17
def modmul (a b : Nat) : Nat := (a*b)%17

def coeff (p : Array Nat) (i : Nat) : Nat := p.getD i 0

def timesLinear (p : Array Nat) (t : Nat) : Array Nat :=
  ((List.range (p.size+1)).map fun i =>
    modsub (if i=0 then 0 else coeff p (i-1)) (modmul t (coeff p i))).toArray

def rootPoly (S : List Nat) : Array Nat :=
  S.foldl timesLinear #[1]

-- Descending coefficient comparison written without a generic convolution.
def halfSub (a b : Nat) : Nat := (9*(a+17-b%17))%17

def candidate5 (F : Array Nat) : Option Nat :=
  let p4 := halfSub (coeff F 9) 0
  let p3 := halfSub (coeff F 8) (p4*p4)
  let p2 := halfSub (coeff F 7) (2*p4*p3)
  let p1 := halfSub (coeff F 6) (2*p4*p2+p3*p3)
  let p0 := halfSub (coeff F 5) (2*p4*p1+2*p3*p2)
  if (2*p4*p0+2*p3*p1+p2*p2)%17 == coeff F 4 &&
     (2*p3*p0+2*p2*p1)%17 == coeff F 3 then
    some (modsub ((2*p2*p0+p1*p1)%17) (coeff F 2))
  else none

def candidate6 (R : Array Nat) (t : Nat) : Option Nat :=
  let f := fun i => modsub (coeff R (i-1)) (modmul t (coeff R i))
  let p5 := halfSub (f 11) 0
  let p4 := halfSub (f 10) (p5*p5)
  let p3 := halfSub (f 9) (2*p5*p4)
  let p2 := halfSub (f 8) (2*p5*p3+p4*p4)
  let p1 := halfSub (f 7) (2*p5*p2+2*p4*p3)
  let p0 := halfSub (f 6) (2*p5*p1+2*p4*p2+p3*p3)
  if (2*p5*p0+2*p4*p1+2*p3*p2)%17 == f 5 &&
     (2*p4*p0+2*p3*p1+p2*p2)%17 == f 4 &&
     (2*p3*p0+2*p2*p1)%17 == f 3 then
    some (modsub ((2*p2*p0+p1*p1)%17) (f 2))
  else none

def removed (mask : Nat) : List Nat :=
  [0,1] ++ ((List.range 15).filter (fun j => mask.testBit j)).map (fun j => j+2)

def candidates (B : List Nat) : List Nat :=
  let S := (List.range 17).filter (fun x => !(B.contains x))
  let R := rootPoly S
  if B.length == 7 then
    [candidate5 R].filterMap id
  else if B.length == 6 then
    (List.range 17).filterMap (fun t => candidate6 R t)
  else []

def maskOK (mask : Nat) : Bool :=
  let B := removed mask
  let cs := candidates B
  cs.length <= 1 && cs.all (fun c => c != 0)

def reps6 : List Nat := [15, 23, 39, 71, 135, 263, 27, 43, 75, 139, 267, 523, 1035, 2059, 4107, 8203, 51, 83, 147, 275, 531, 2067, 4115, 99, 163, 291, 547, 323, 579, 1091, 643, 45, 77, 141, 269, 525, 1037, 4109, 101, 165, 1285, 2309, 1541, 5125, 57, 89, 2073, 105, 113]
def reps7 : List Nat := [31, 47, 79, 143, 271, 527, 55, 87, 151, 279, 535, 1047, 2071, 4119, 8215, 103, 167, 295, 551, 1063, 2087, 4135, 199, 327, 583, 1095, 2119, 647, 1159, 59, 91, 155, 283, 539, 1051, 2075, 4123, 8219, 107, 299, 555, 2091, 4139, 8235, 331, 1099, 2123, 4171, 8267, 651, 1163, 4235, 8331, 2315, 2571, 3083, 5131, 6155, 115, 179, 563, 4147, 339, 595, 2195, 355, 611, 675, 1347, 109, 173, 557, 333, 4173, 3333]

-- All representative profiles, with the original recurrence, not a stored
-- success flag.
theorem profiles6 : reps6.all maskOK = true := by decide
theorem profiles7 : reps7.all maskOK = true := by decide

def nonzeroRootCount (a c : Nat) : Nat :=
  ((List.range 16).map (fun n => n+1)).countP (fun n => n^a%17 == c)

theorem root_five : ∀ c : Fin 17, nonzeroRootCount 5 c.val < 5 := by decide
theorem root_six : ∀ c : Fin 17, nonzeroRootCount 6 c.val < 6 := by decide

#print axioms profiles6
#print axioms profiles7
#print axioms root_five
#print axioms root_six
end TwoDirection31
