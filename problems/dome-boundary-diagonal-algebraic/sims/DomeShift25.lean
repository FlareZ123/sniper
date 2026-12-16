import DomeCollar25

namespace DomeShift25
open DomeCollar25

/-! Residue circle parametrizations for the three possible one-unit
    angular shifts of the GP5.1 target, with exact homogeneous resultants. -/
def red (v : Vec) : Vec := (v.1%7,v.2.1%7,v.2.2%7)
def inv7 (a : Int) : Int := (a^5)%7
def basis (a b : Vec) : Vec × Vec × Vec :=
  let d := red (subV b a)
  let e : Vec := if dot d (1,0,0)%7=1 then (-1,0,0) else (1,0,0)
  let v := red (subV d e)
  let refl (w : Vec) := red (subV w (scaleV (2*inv7 (dot v v)*dot v w) v))
  (red (scaleV 4 (addV a b)),red (scaleV 4 (refl (0,1,0))),red (scaleV 4 (refl (0,0,1))))
def configs : List (List Vec) :=
  [[(5,0,0),(0,4,2),(2,0,0),(0,2,4)],
   [(5,0,0),(0,4,2),(2,0,0),(0,5,3)],
   [(2,0,4),(0,4,2),(2,0,0),(0,3,2)]]
def bases (a : List Vec) : List (Vec × Vec × Vec) :=
  (List.range 4).map (fun i => basis (vget a i) (vget a ((i+1)%4)))
def getB (a : List (Vec × Vec × Vec)) (i : Nat) : Vec × Vec × Vec :=
  a[i]?.getD ((0,0,0),(0,0,0),(0,0,0))
def ncoeff (b : Vec × Vec × Vec) (k : Nat) : Vec :=
  if k=0 then b.2.1 else if k=1 then scaleV 2 b.2.2 else scaleV (-1) b.2.1
def coefficient (b : List (Vec × Vec × Vec)) (i j k l : Nat) : Int :=
  let bi := getB b i; let bj := getB b j
  let d := subV bi.1 bj.1
  let u := ncoeff bi k; let v := ncoeff bj l
  ((dot d d+4)*dc k*dc l+2*dot d u*dc l-2*dot d v*dc k-2*dot u v)%7
def tbl (a : List Vec) (i j : Nat) : List (List Int) :=
  (List.range 3).map (fun k => (List.range 3).map (coefficient (bases a) i j k))
def outputs (a : List Vec) : Poly × Poly :=
  let t01 := tbl a 0 1; let t12 := tbl a 1 2; let t23 := tbl a 2 3
  let t03 := tbl a 0 3; let t02 := tbl a 0 2
  let r := decode (res ((List.range 3).map (col t01)) ((List.range 3).map fun i => liftZ (coeffRow t12 i)) 2 2)
  let s := decode (res ((List.range 3).map (col t03)) ((List.range 3).map fun i => liftZ (col t23 i)) 2 2)
  let f := (List.range 3).map (col t02)
  (res f r 2 4,res f s 2 4)
def c1 : List Vec := configs[0]?.getD []
def c2 : List Vec := configs[1]?.getD []
def c3 : List Vec := configs[2]?.getD []
def a1 : Poly := [4,0,5,2,2,6,0,5,4,0,1,3,0,0,0,3,2]
def b1 : Poly := [2,1,6,1,1,5,1,2,1,3,4,3,6,5,3,5,2]
def g1 : Poly := [4,4,1,6,3,5,2,3,5,3,3,4,3,3,5,3]
def h1 : Poly := [3,1,3,3,6,3,6,2,4,0,2,2,2,6,5,4]
def a2 : Poly := [4,0,2,6,0,5,6,3,1,5,3,2,5,2,4,2,1]
def b2 : Poly := [2,3,5,2,3,1,1,4,5,3,6,1,6,0,6,3,5]
def g2 : Poly := [2,3,6,3,4,2,2,1,0,3,2,0,3,5,2,1]
def h2 : Poly := [0,1,2,4,0,2,1,6,2,6,5,4,6,6,1,4]
def a3 : Poly := [0,0,4,6,1,6,3,0,0,0,6,0,2,0,5,0,4]
def b3 : Poly := [4,0,2,0,2,3,6,6,2,6,2,3,4,6,4]
def g3 : Poly := [1,0,5,5,3,1,6,0,5,0,6,5,3,4,0,0]
def h3 : Poly := [2,0,5,2,0,1,3,2,4,6,2,0,6,0,3,3]
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem shift1_resultants : outputs c1 = (a1,b1) := by decide
theorem shift2_resultants : outputs c2 = (a2,b2) := by decide
theorem shift3_resultants : outputs c3 = (a3,b3) := by decide
theorem shift_bezout : pa (pm g1 a1) (pm h1 b1) = [1] ∧
  pa (pm g2 a2) (pm h2 b2) = [1] ∧ pa (pm g3 a3) (pm h3 b3) = [1] := by decide
theorem shift_infinity : cp a1 16 ≠ 0 ∧ cp a2 16 ≠ 0 ∧ cp a3 16 ≠ 0 := by decide
#print axioms shift1_resultants
#print axioms shift2_resultants
#print axioms shift3_resultants
#print axioms shift_bezout
#print axioms shift_infinity
end DomeShift25
