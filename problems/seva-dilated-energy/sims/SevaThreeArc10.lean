import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace SevaThreeArc10

-- Integer-cell overlap counts, evaluated by interval intersections.
def arcs240 : List (Int × Int) := [(0,35),(121,157),(191,200)]
def arcs300 : List (Int × Int) := [(0,45),(152,196),(246,256)]
def ov (a b : Int × Int) (s : Int) : Nat :=
  (min a.2 (b.2+s) - max a.1 (b.1+s)).toNat

def overlap (m : Nat) (arcs : List (Int × Int)) (d : Nat) : Nat :=
  (arcs.map fun a => (arcs.map fun b => ov a b d + ov a b (Int.ofNat d - m)).sum).sum

def balances (m : Nat) (arcs : List (Int × Int)) : List Nat :=
  let r := (List.range m).map (overlap m arcs)
  [0,1,2].map fun c => ((List.range m).map fun d => r[d]! * r[(c+2*d)%m]!).sum

theorem balances240 : balances 240 arcs240 = [220394,220154,220081] := by decide
theorem balances300 : balances 300 arcs300 = [416287,416015,415898] := by decide

def cells (a : List (Int × Int)) : Nat := (a.map fun p => (p.2-p.1).toNat).sum
theorem masses : cells arcs240 = 80 ∧ cells arcs300 = 99 := by decide

def coeff (s : Int) : Int :=
  (([1,-2,-1,4,-1,-2,1] : List Int).zipIdx.map fun (b,j) => b * (max 0 (s+3-j))^3).sum

theorem density_kernel : ([-3,-2,-1,0,1,2,3] : List Int).map coeff = [0,1,6,10,6,1,0] := by decide

theorem lower240 : 245760*(5*220394+6*220154+220081) = 105719*12*80^3 := by decide
theorem lower300 : 11643588*(5*416287+6*416015+415898) = 4993423*12*99^3 := by decide

theorem beats_two_arcs : 105719*7 > 3*245760 ∧ 4993423*7 > 3*11643588 := by decide

theorem density_strict : 3*99 < 300 := by decide

-- Paley 17 supporting affine inequality (integer coefficients).
def maxEdges : Array Int := #[0,0,1,3,5,8,11,14,18]
def supportCoeff (n : Nat) : Int × Int :=
  let m := min n (17-n)
  let c : Int := Int.ofNat (m*(m-1)/2)
  let e := maxEdges[m]!
  (9*(8*Int.ofNat m-c)+(3*Int.ofNat n-17)^2-154-24*Int.ofNat n,
   -9*(2*e-c)+9+9*Int.ofNat n)

theorem support_coeff_nonneg : ((List.range 18).map supportCoeff).all (fun (a,b) => a>=0 && b>=0) = true := by decide

theorem support_equalities : supportCoeff 5 = (0,0) ∧ supportCoeff 6 = (0,0) := by decide

-- Exact folded-breakpoint integration of the stronger rational witness.
def arcs1200 : List (Int × Int) := [(0,43),(244,419),(849,1031)]
def fold (m d : Nat) : Nat := min (d % m) (m-d % m)
def insertUnique (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y::ys => if x<y then x::y::ys else if x=y then y::ys else y::insertUnique x ys

def sortUnique : List Nat → List Nat
  | [] => []
  | x::xs => insertUnique x (sortUnique xs)

def breakpoints (m : Nat) (arcs : List (Int × Int)) : List Nat :=
  let endpoints := arcs.flatMap fun (a,b) => [a,b]
  let base := endpoints.flatMap fun a => endpoints.map fun b => fold m ((a-b+Int.ofNat m).toNat)
  sortUnique ([0,m] ++ base.flatMap (fun d => [d,2*d,m-d]))

def twiceOverlap (m : Nat) (arcs : List (Int × Int)) (d : Nat) : Nat :=
  overlap (2*m) (arcs.map fun (a,b) => (2*a,2*b)) (d%(2*m))

def integral24 (m : Nat) (arcs : List (Int × Int)) : Nat :=
  let pts := breakpoints m arcs
  (pts.zipWith (fun u v =>
    let a := twiceOverlap m arcs u
    let b := twiceOverlap m arcs v
    let c := twiceOverlap m arcs (2*u)
    let d := twiceOverlap m arcs (2*v)
    (v-u)*(2*a*c+a*d+b*c+2*b*d)) pts.tail).sum

theorem stronger_integral : integral24 1200 arcs1200 = 660806860 := by decide
theorem stronger_mass : cells arcs1200 = 400 := by decide
theorem stronger_ratio : 660806860*76800000 = 33040343*24*400^3 := by decide
theorem stronger_than_concurrent : 33040343*5184000 > 2230171*76800000 := by decide

#print axioms balances240
#print axioms balances300
#print axioms masses
#print axioms density_kernel
#print axioms lower240
#print axioms lower300
#print axioms beats_two_arcs
#print axioms density_strict
#print axioms support_coeff_nonneg
#print axioms support_equalities
#print axioms stronger_integral
#print axioms stronger_mass
#print axioms stronger_ratio
#print axioms stronger_than_concurrent
end SevaThreeArc10
