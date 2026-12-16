import Std
namespace E3Alignment104
abbrev V := List Int
abbrev T := Int × Int × Int
def dot (a b : V) : Int := a[0]!*b[0]!+a[1]!*b[1]!+a[2]!*b[2]!+a[3]!*b[3]!
def diff (a b : V) : T := (a[0]!-b[0]!,a[1]!-b[1]!,a[2]!-b[2]!)
def cross (a b : T) : T := (a.2.1*b.2.2-a.2.2*b.2.1,a.2.2*b.1-a.1*b.2.2,a.1*b.2.1-a.2.1*b.1)
def dot3 (a b : T) : Int := a.1*b.1+a.2.1*b.2.1+a.2.2*b.2.2
def gcd3 (a : T) : Nat := Nat.gcd a.1.natAbs (Nat.gcd a.2.1.natAbs a.2.2.natAbs)
def gcds (a b c : T) : Nat := Nat.gcd (gcd3 a) (Nat.gcd (gcd3 b) (gcd3 c))
def idx : List Nat := List.range 4
def mkW (i j k l : Nat) : V := idx.map fun r =>
  (if r==i then -1 else 0)+(if r==j then 1 else 0)+(if r==k then 1 else 0)+(if r==l then 1 else 0)
def rows (i : Nat) : List V := idx.flatMap fun j => idx.flatMap fun k => idx.filterMap fun l =>
  if j<=k && k<=l && j != i && k != i && l != i then some (mkW i j k l) else none
def betas : List V := idx.flatMap fun j => idx.filterMap fun k =>
  if j<=k then some (idx.map fun r => (if r==j then 1 else 0)+(if r==k then 1 else 0)) else none
def vectors (p : Nat) : List V := (List.range p).flatMap fun a => (List.range p).flatMap fun b =>
  (List.range p).flatMap fun c => (List.range p).map fun d => [Int.ofNat a,Int.ofNat b,Int.ofNat c,Int.ofNat d]
def splitNormals : List V := (vectors 2).filter (fun w => w.foldl (·+·) 0 == 2)
def annihilates (v w x y z : V) : Bool := dot v x == dot v w && dot v y == dot v w && dot v z == dot v w
def torsionObstruction (g : Nat) (v w x y z : V) : Bool :=
  ((vectors g).filter (fun t => t[0]! == 0)).any fun t =>
    let p : Int := Int.ofNat g
    (dot t x-dot t w)%p == 0 && (dot t y-dot t w)%p == 0 && (dot t z-dot t w)%p == 0 &&
      betas.all (fun b => dot v b != dot v w || (dot t b-dot t w)%p != 0)
def classify (w x y z : V) : Bool :=
  let a := diff x w; let b := diff y w; let c := diff z w
  let ab := cross a b; let ac := cross a c; let bc := cross b c
  let det := dot3 ab c
  if det != 0 then det.natAbs <= 40
  else
    let g := gcds ab ac bc
    g>0 && g<=5 && gcds a b c == 1 &&
      (g==1 ||
       splitNormals.any (fun v => annihilates v w x y z && (g != 4 || torsionObstruction g v w x y z)) ||
       ((g==2 || g==3) && (vectors 4).any (fun v => v.any (· != 0) && annihilates v w x y z && torsionObstruction g v w x y z)))
def batch (i : Nat) : Bool := (rows 1).all fun x => (rows 2).all fun y => (rows 3).all fun z => classify (rows 0)[i]! x y z
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_alignment_batches : (List.range 10).all batch = true := by decide
#print axioms all_alignment_batches
end E3Alignment104
