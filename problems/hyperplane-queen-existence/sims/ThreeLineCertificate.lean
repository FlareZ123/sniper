import Std

/-! Finite signed projection certificate modulo seven.
Checked by the Lean kernel using `decide`, not `native_decide`.
This verifies the low witness only; the general absorber and Weil bound
in the accompanying manuscript are analytic. -/
namespace ThreeLineCertificate
abbrev Vec := Int × Int × Int

def normals : Array Vec := #[(0,0,1),(0,1,-1),(0,1,0),(0,1,1),
  (1,-1,-1),(1,-1,0),(1,-1,1),(1,0,-1),(1,0,0),(1,0,1),
  (1,1,-1),(1,1,0),(1,1,1)]
def lines : Array Vec := #[(1,2,5),(1,3,2),(1,4,3)]
def dot (a b : Vec) : Int := a.1*b.1 + a.2.1*b.2.1 + a.2.2*b.2.2
def lineCount (v a : Vec) (r : Nat) : Int :=
  Int.ofNat (((List.range 7).filter fun t => (dot v a * Int.ofNat t) % 7 == Int.ofNat r).length)
def signedProjection (v : Vec) (r : Nat) : Int :=
  lineCount v lines[0]! r + lineCount v lines[1]! r - lineCount v lines[2]! r

theorem signed_projection_check :
  (List.range 13).all (fun i => (List.range 7).all (fun r => signedProjection normals[i]! r == 1)) = true := by decide

theorem zero_mask_check :
  (List.range 13).all (fun i =>
    let v := normals[i]!
    let a := dot v lines[0]! % 7 == 0
    let b := dot v lines[1]! % 7 == 0
    let c := dot v lines[2]! % 7 == 0
    !(a && b) && ((a || b) == c)) = true := by decide

#print axioms signed_projection_check
#print axioms zero_mask_check
end ThreeLineCertificate
