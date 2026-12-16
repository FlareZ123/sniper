import Std
set_option maxRecDepth 20000
set_option maxHeartbeats 0
namespace ConductanceDense6

def weights (a cap : Nat) : List Nat :=
  List.replicate (a/cap) cap ++ (if a%cap=0 then [] else [a%cap])
-- Binomial count row: one pass rather than expanding all sign choices.
def pascal : Nat → List Nat
  | 0 => [1]
  | n+1 => let r := pascal n; List.zipWith (·+·) (0::r) (r++[0])

def absNumer (a cap d c : Nat) : Nat :=
  let r := a/cap
  let b := a%cap
  ((pascal r).zipIdx.map fun (h,i) =>
    let x : Int := (c:Int)+ (2*(i:Int)-r)*cap
    h*(Int.natAbs (x+b+d)+Int.natAbs (x+b-d)+Int.natAbs (x-b+d)+Int.natAbs (x-b-d))).foldl (·+·) 0

def marginGate (n q m c : Nat) (odd : Bool) (a cap d : Nat) : Bool :=
  let k : Int := n/2
  let b := if odd then 4 else 5
  let lhs : Int := (2^(a/cap+2) : Nat)*(2*(k*k-b*k+1)+9*(q:Int)-m)
  lhs <= 5*(absNumer a cap d c : Int)

def coarseEven (n q d m : Nat) : Bool := Id.run do
  let u := n-2*q
  let b := min (5*q) (u*d)
  if m<max q 6 || 2*m>12*q+b || (u==0 && d != 0) then return false
  let a := min (5*q) (12*q+b-2*m)
  return marginGate n q m 0 false a 5 d

def coarseOdd (n q m : Nat) : Bool := Id.run do
  let u := n-1-2*q
  let b := min (5*q) (6*u)+6+min u 6
  if m<max q 6 || 2*m>12*q+b || 2*m>6*n then return false
  let a := min (5*q) (12*q+b-2*m)
  return marginGate n q m (n-1-6) true a 5 (if u=0 then 0 else 6)

def coarseEvenNone (n : Nat) : Bool :=
  (List.range (n/2+1)).all fun q => (List.range 7).all fun d =>
    (List.range (6*n/2+1)).all fun m => !coarseEven n q d m

def coarseOddBound (n qmax : Nat) : Bool :=
  (List.range (n/2+1)).all fun q => (List.range (6*n/2+1)).all fun m =>
    !coarseOdd n q m || q<=qmax

def coarseOddNone (n : Nat) : Bool :=
  (List.range (n/2+1)).all fun q => (List.range (6*n/2+1)).all fun m =>
    !coarseOdd n q m

theorem even16 : coarseEvenNone 16 = true := by decide
theorem even18 : coarseEvenNone 18 = true := by decide
theorem odd17 : coarseOddNone 17 = true := by decide
theorem odd19 : coarseOddNone 19 = true := by decide
theorem odd21 : coarseOddNone 21 = true := by decide
#print axioms even16
#print axioms even18
#print axioms odd17
#print axioms odd19
#print axioms odd21
end ConductanceDense6
