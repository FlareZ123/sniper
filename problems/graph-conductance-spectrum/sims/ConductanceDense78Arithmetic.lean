import Std
set_option maxRecDepth 20000
set_option maxHeartbeats 0
namespace ConductanceDense78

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

def coarseEven (L n q d m : Nat) : Bool := Id.run do
  let u := n-2*q
  let b := min ((L-1)*q) (u*d)
  if m<max q L || 2*m>2*L*q+b || 2*m>L*n || (u==0 && d != 0) then return false
  let a := min ((L-1)*q) (2*L*q+b-2*m)
  return marginGate n q m 0 false a (L-1) d

def coarseOdd (L n q m : Nat) : Bool := Id.run do
  let u := n-1-2*q
  let b := min ((L-1)*q) (L*u)+L+min u L
  if m<max q L || 2*m>2*L*q+b || 2*m>L*n then return false
  let a := min ((L-1)*q) (2*L*q+b-2*m)
  return marginGate n q m (n-1-L) true a (L-1) (if u=0 then 0 else L)

def evenNone (L n : Nat) : Bool :=
  (List.range (n/2+1)).all fun q => (List.range (L+1)).all fun d =>
    (List.range (L*n/2+1)).all fun m => !coarseEven L n q d m

def oddNone (L n : Nat) : Bool :=
  (List.range (n/2+1)).all fun q => (List.range (L*n/2+1)).all fun m => !coarseOdd L n q m

theorem even7_18 : evenNone 7 18 = true := by decide
theorem even7_20 : evenNone 7 20 = true := by decide
theorem odd7_19 : oddNone 7 19 = true := by decide
theorem odd7_21 : oddNone 7 21 = true := by decide
theorem odd7_23 : oddNone 7 23 = true := by decide
theorem odd7_25 : oddNone 7 25 = true := by decide
theorem even8_18 : evenNone 8 18 = true := by decide
theorem even8_20 : evenNone 8 20 = true := by decide
theorem even8_22 : evenNone 8 22 = true := by decide
theorem odd8_19 : oddNone 8 19 = true := by decide
theorem odd8_21 : oddNone 8 21 = true := by decide
theorem odd8_23 : oddNone 8 23 = true := by decide
theorem odd8_25 : oddNone 8 25 = true := by decide
theorem odd8_27 : oddNone 8 27 = true := by decide
#print axioms even7_18
#print axioms even7_20
#print axioms odd7_19
#print axioms odd7_21
#print axioms odd7_23
#print axioms odd7_25
#print axioms even8_18
#print axioms even8_20
#print axioms even8_22
#print axioms odd8_19
#print axioms odd8_21
#print axioms odd8_23
#print axioms odd8_25
#print axioms odd8_27
end ConductanceDense78
