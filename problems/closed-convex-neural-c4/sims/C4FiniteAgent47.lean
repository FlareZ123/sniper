/- Independent finite certificate for Liu's Problem 6.1.
   Lean 4.36.0-rc2, only Init. This checks finite mask combinatorics,
   not geometric realization or the source/priority gate. -/
import Init

namespace C4Finite

def p2 (n : Nat) : Nat := 2 ^ n

def subset (u v : Nat) : Bool := u &&& v == u

def maxima : List Nat := [30,7,13,25]
def base : List Nat := [0,4,8,5,9,6,12,24,7,13,25,30]
def opt : List Nat := [1,2,3,10,14,16,17,18,20,22,26,28]
def faces : List Nat := (List.range 32).filter fun w => maxima.any (subset w)
def code (m : Nat) : List Nat := base ++ (opt.zipIdx.filterMap fun (w,j) => if m.testBit j then some w else none)
def has (m w : Nat) : Bool := (code m).contains w

def encode (C : List Nat) : Nat := (opt.zipIdx.foldl (fun r (w,j) => if C.contains w then r + p2 j else r) 0)
def reflectWord (w : Nat) : Nat := ((w &&& 1) + (if w.testBit 1 then 16 else 0) + (if w.testBit 2 then 8 else 0) + (if w.testBit 3 then 4 else 0) + (if w.testBit 4 then 2 else 0))
def reflect (m : Nat) : Nat :=
  (m &&& 129) + (if m.testBit 1 then 32 else 0) + (if m.testBit 2 then 64 else 0) + (if m.testBit 3 then 256 else 0) + (if m.testBit 4 then 2048 else 0) + (if m.testBit 5 then 2 else 0) + (if m.testBit 6 then 4 else 0) + (if m.testBit 8 then 8 else 0) + (if m.testBit 9 then 1024 else 0) + (if m.testBit 10 then 512 else 0) + (if m.testBit 11 then 16 else 0)

def easy (m : Nat) : Bool := m.testBit 0 || m.testBit 4 || m.testBit 11

def cross (m : Nat) : Bool := m.testBit 9 || m.testBit 10

def left (m : Nat) : Bool :=
  !m.testBit 1 && ((m.testBit 3 && m.testBit 7 && !m.testBit 9 && !m.testBit 10)
    || (m.testBit 3 && m.testBit 9 && !m.testBit 10)
    || (m.testBit 2 && m.testBit 3 && !m.testBit 10)
    || (m.testBit 2 && m.testBit 7 && !m.testBit 9 && !m.testBit 10))
def neg (m : Nat) : Bool := !easy m && ((m.testBit 7 && !m.testBit 1 && !m.testBit 5 && !cross m) || left m || left (reflect m))
def crossNeg (m : Nat) : Bool := (m.testBit 3 && !m.testBit 10 && !m.testBit 1) || (m.testBit 8 && !m.testBit 9 && !m.testBit 5)

-- Work with small 7-bit residual masks. Map densely into original bits.
def expand (r : Nat) : Nat := [1,2,3,5,6,7,8].zipIdx.foldl (fun n (j,k) => if r.testBit k then n+p2 j else n) 0

def residual : List Nat := (List.range 128).map expand

def wordProject (m w : Nat) : Nat := encode ((code m) ++ (code m).map (fun c => c &&& w))

-- Exact rational rays with the same cyclic order and antipodality as
-- the original 16-ray arrangement. No floating point arithmetic.
abbrev Vec := Int × Int

def rays : Array Vec := #[(1,0),(2,1),(1,1),(1,2),(0,1),(-1,2),(-1,1),(-2,1),(-1,0),(-2,-1),(-1,-1),(-1,-2),(0,-1),(1,-2),(1,-1),(2,-1)]
def det (a b : Vec) : Int := a.1*b.2-a.2*b.1
def dot (a b : Vec) : Int := a.1*b.1+a.2*b.2
def vadd (a b : Vec) : Vec := (a.1+b.1,a.2+b.2)
def dir (j : Nat) : Vec := if j%2==0 then rays[j/2]! else vadd rays[j/2]! rays[(j/2+1)%16]!
def inside (sh : Nat × Int) (v : Vec) : Bool :=
  let a := rays[sh.1]!
  if sh.2 == -1 then det a v == 0 else
  if sh.2 == 0 then det a v == 0 && dot a v > 0 else
  if sh.2 == 8 then det a v >= 0 else
  det a v >= 0 && det v rays[(sh.1+sh.2.toNat)%16]! >= 0

def lab (shapes : List (Nat × Int)) (j : Nat) : Nat := shapes.zipIdx.foldl (fun n (sh,i) => if inside sh (dir j) then n+p2 (i+1) else n) 0

def arc (s e : Nat) : List Nat := (List.range 32).filter fun j => det (dir s) (dir j)>=0 && det (dir j) (dir e)>=0

def seedCode (sh : List (Nat × Int)) (s e : Nat) : List Nat := [0,30] ++ (List.range 32).map (lab sh) ++ (arc s e).map (fun j => 1+lab sh j)

structure Seed where
  target : Nat
  shapes : List (Nat × Int)
  s : Nat
  e : Nat
  lift : Nat
  deriving Repr

def seeds : List Seed := [⟨0,[(0,0),(0,1),(1,1),(2,0)],0,4,0⟩,
  ⟨4,[(0,1),(0,2),(2,1),(3,0)],0,6,4⟩,
  ⟨8,[(0,-1),(0,1),(1,7),(2,0)],0,4,0⟩,
  ⟨68,[(0,1),(0,2),(2,2),(3,1)],0,7,68⟩,
  ⟨72,[(0,-1),(0,1),(1,7),(2,1)],0,5,64⟩,
  ⟨130,[(8,8),(0,1),(1,1),(2,-1)],0,4,0⟩,
  ⟨134,[(8,8),(0,1),(1,1),(2,-1)],21,4,0⟩,
  ⟨264,[(1,-1),(0,2),(2,7),(0,-1)],1,16,0⟩]

def seedValid (z : Seed) : Bool :=
  let C := seedCode z.shapes z.s z.e
  let C' := C ++ (opt.zipIdx.filterMap fun (w,j) => if z.lift.testBit j then some w else none)
  let arc' := arc z.s z.e
  let witness (w : Nat) := arc'.any fun j => j%2==1 && 1+lab z.shapes j==w
  det (dir z.s) (dir z.e)>0 &&
  C'.all (faces.contains ·) && base.all (C'.contains ·) &&
  encode C' == z.target &&
  (!z.lift.testBit 2 || witness 7) && (!z.lift.testBit 6 || witness 25)

def seedMasks : List Nat := seeds.flatMap fun z => [z.target,reflect z.target]

-- Directed certificate: every parent precedes its child; product masks
-- are checked literally. A certificate can prove existence without
-- reducing a full search in the kernel.
structure Step where
  target : Nat
  parent : Nat
  projection : Nat
  deriving Repr

def stepOK (z : Step) : Bool :=
  z.parent < z.target && faces.contains z.projection &&
  wordProject z.parent z.projection == z.target
def certificate : List Step := [
  ⟨2,0,2⟩,
  ⟨6,4,2⟩,
  ⟨10,0,10⟩,
  ⟨14,4,10⟩,
  ⟨32,0,16⟩,
  ⟨34,2,16⟩,
  ⟨36,4,16⟩,
  ⟨38,6,16⟩,
  ⟨40,8,16⟩,
  ⟨42,10,16⟩,
  ⟨46,14,16⟩,
  ⟨66,64,2⟩,
  ⟨70,68,2⟩,
  ⟨74,64,10⟩,
  ⟨78,68,10⟩,
  ⟨96,64,16⟩,
  ⟨98,66,16⟩,
  ⟨100,68,16⟩,
  ⟨102,68,30⟩,
  ⟨104,72,16⟩,
  ⟨106,74,16⟩,
  ⟨110,78,16⟩,
  ⟨138,130,10⟩,
  ⟨142,134,10⟩,
  ⟨162,0,18⟩,
  ⟨166,4,18⟩,
  ⟨170,8,18⟩,
  ⟨174,14,18⟩,
  ⟨226,64,18⟩,
  ⟨230,68,18⟩,
  ⟨234,72,18⟩,
  ⟨238,78,18⟩,
  ⟨258,256,2⟩,
  ⟨262,260,2⟩,
  ⟨266,256,10⟩,
  ⟨270,260,10⟩,
  ⟨288,0,20⟩,
  ⟨290,2,20⟩,
  ⟨292,4,20⟩,
  ⟨294,6,20⟩,
  ⟨296,8,20⟩,
  ⟨298,10,20⟩,
  ⟨302,14,20⟩,
  ⟨352,64,20⟩,
  ⟨354,66,20⟩,
  ⟨356,68,20⟩,
  ⟨358,70,20⟩,
  ⟨360,72,20⟩,
  ⟨362,74,20⟩,
  ⟨366,78,20⟩,
  ⟨416,160,20⟩,
  ⟨418,130,20⟩,
  ⟨422,134,20⟩,
  ⟨426,138,20⟩,
  ⟨430,142,20⟩,
  ⟨480,224,20⟩,
  ⟨482,226,20⟩,
  ⟨486,230,20⟩,
  ⟨490,234,20⟩,
  ⟨494,238,20⟩
]
def certificateMasks : List Nat := seedMasks ++ certificate.map Step.target

def reachableParents : Bool := certificate.foldl (fun (ok,seen) z =>
  (ok && seen.contains z.parent, z.target::seen)) (true,seedMasks) |>.1

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_seed_geometry_combinatorics : seeds.all seedValid = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_steps_correct : certificate.all stepOK = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_parents_reachable : reachableParents = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem residual_exact : residual.all (fun m => certificateMasks.contains m == !neg m) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem residual_count : (residual.filter fun m => !neg m).length = 73 := by decide

def chunk (k : Nat) : List Nat := (List.range 512).map (fun m => k*512+m)
def census (k : Nat) : Nat × Nat × Nat × Bool :=
 let ms := chunk k
 ((ms.filter easy).length,
  (ms.filter fun m => !easy m && cross m && !neg m).length,
  (ms.filter fun m => !easy m && cross m && neg m).length,
  ms.all fun m => easy m || !cross m || (neg m == crossNeg m))
-- Each chunk has at most 512 masks. Kernel reduction rather than native_decide.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem census0 : census 0 = (384,0,0,true) := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem census1 : census 1 = (384,96,32,true) := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem census2 : census 2 = (384,96,32,true) := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem census3 : census 3 = (384,128,0,true) := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem census4 : census 4 = (512,0,0,true) := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem census5 : census 5 = (512,0,0,true) := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem census6 : census 6 = (512,0,0,true) := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem census7 : census 7 = (512,0,0,true) := by decide

#print axioms census0
#print axioms census1
#print axioms census2
#print axioms census3
#print axioms census4
#print axioms census5
#print axioms census6
#print axioms census7
#print axioms exact_seed_geometry_combinatorics
#print axioms all_steps_correct
#print axioms all_parents_reachable
#print axioms residual_exact
#print axioms residual_count
end C4Finite
