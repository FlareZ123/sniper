import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace SixPointFiberTradesAgent18

structure V3 where
  x : Bool
  y : Bool
  z : Bool
  deriving DecidableEq, Repr

def dot (a b : V3) : Bool :=
  (a.x && b.x) ^^ (a.y && b.y) ^^ (a.z && b.z)

def cross (a b : V3) : V3 :=
  ⟨(a.y && b.z) ^^ (a.z && b.y),
   (a.z && b.x) ^^ (a.x && b.z),
   (a.x && b.y) ^^ (a.y && b.x)⟩

def det (a b c : V3) : Bool := dot a (cross b c)

/-- Explicit bitwise summation of a product of three linear forms. -/
def allV3 : List V3 :=
  [⟨false,false,false⟩,⟨false,false,true⟩,
   ⟨false,true,false⟩,⟨false,true,true⟩,
   ⟨true,false,false⟩,⟨true,false,true⟩,
   ⟨true,true,false⟩,⟨true,true,true⟩]

def parity (l : List Bool) : Bool := l.foldl Bool.xor false

theorem integrate_three (a b c : V3) :
    parity (allV3.map (fun x => dot a x && dot b x && dot c x)) = det a b c := by
  rcases a with ⟨a1,a2,a3⟩
  rcases b with ⟨b1,b2,b3⟩
  rcases c with ⟨c1,c2,c3⟩
  cases a1 <;> cases a2 <;> cases a3 <;> cases b1 <;> cases b2 <;> cases b3 <;>
    cases c1 <;> cases c2 <;> cases c3 <;> decide

/-- Exceptional dual polynomial for three rows and two columns. -/
def exceptional (a b : V3) : Bool :=
  (a.x && b.y) ^^ (a.x && b.z) ^^ (a.y && b.z) ^^
  (b.x && a.y && a.z) ^^ (b.y && a.x && a.z) ^^ (b.z && a.x && a.y)

def minors (a b : V3) : List Bool :=
  [true,a.x,a.y,a.z,b.x,b.y,b.z,
   (a.x && b.y) ^^ (a.y && b.x),
   (a.x && b.z) ^^ (a.z && b.x),
   (a.y && b.z) ^^ (a.z && b.y)]

def pairing (i j : Nat) : Bool := parity <| allV3.flatMap fun a =>
  allV3.map fun b => exceptional a b && ((minors a b)[i]!) && ((minors a b)[j]!)

/-- Closed finite replay: exceptional polynomial is orthogonal to every
    product of two minors on M_(3,2)(F2). -/
theorem exceptional_base :
    (List.range 10).all (fun i => (List.range 10).all (fun j => !(pairing i j))) = true := by
  decide

/-- It detects the six invertible 2-by-2 matrices in the first two rows. -/
theorem exceptional_detects_GL2 :
    parity (allV3.flatMap fun a => allV3.map fun b =>
      !a.z && !b.z && ((a.x && b.y) ^^ (a.y && b.x)) && exceptional a b) = true := by
  decide

#print axioms integrate_three
#print axioms exceptional_base
#print axioms exceptional_detects_GL2
end SixPointFiberTradesAgent18
