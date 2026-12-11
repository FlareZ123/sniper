import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace ConductanceDense4

def iabs (x : Int) : Int := max x (-x)

theorem abs_pair_monotone (x s t : Int) (hs : 0 ≤ s) (hst : s ≤ t) :
    iabs (x+s) + iabs (x-s) ≤ iabs (x+t) + iabs (x-t) := by
  unfold iabs
  omega

theorem concentrate_pair (x a b e : Int) (h : 0 ≤ b) (h' : b ≤ a)
    (he : 0 ≤ e) (heb : e ≤ b) :
    iabs (x+a+b) + iabs (x-a-b) + iabs (x+a-b) + iabs (x-a+b) ≤
    iabs (x+(a+e)+(b-e)) + iabs (x-(a+e)-(b-e)) +
    iabs (x+(a+e)-(b-e)) + iabs (x-(a+e)+(b-e)) := by
  have p := abs_pair_monotone x (a-b) (a-b+2*e) (by omega) (by omega)
  have h1 : x+a-b = x+(a-b) := by omega
  have h2 : x-a+b = x-(a-b) := by omega
  have h3 : x+(a+e)+(b-e) = x+a+b := by omega
  have h4 : x-(a+e)-(b-e) = x-a-b := by omega
  have h5 : x+(a+e)-(b-e) = x+(a-b+2*e) := by omega
  have h6 : x-(a+e)+(b-e) = x-(a-b+2*e) := by omega
  rw [h1,h2,h3,h4,h5,h6]
  omega

def weights (a d : Nat) : List Nat :=
  List.replicate (a/3) 3 ++ (if a%3=0 then [] else [a%3]) ++ (if d=0 then [] else [d])

def signedSums : List Nat → List Int
  | [] => [0]
  | a::r => (signedSums r).flatMap (fun x => [x+a,x-a])

def absNumer (a d center : Nat) : Nat :=
  ((signedSums (weights a d)).map (fun x => Int.natAbs (x+center))).foldl (·+·) 0

def absDenom (a d : Nat) : Nat := 2^(weights a d).length

def evenGate (n q d m : Nat) : Bool := Id.run do
  let u := n-2*q
  let uMax := min (3*q) (u*d)
  if m<q || 2*m>8*q+uMax || (u==0 && d != 0) then return false
  let a := min (3*q) (8*q+uMax-2*m)
  let k : Int := n/2
  let lhs : Int := (absDenom a d : Int)*(2*(k*k-5*k+1)+9*(q:Int)-m)
  return lhs <= 5*(absNumer a d 0 : Int)

def oddGate (n q m : Nat) : Bool := Id.run do
  let u := n-1-2*q
  let uMax := min (3*q) (4*u)+4+min u 4
  if m<max q 4 || 2*m>8*q+uMax || m>2*n then return false
  let a := min (3*q) (8*q+uMax-2*m)
  let d := if u==0 then 0 else 4
  let k : Int := n/2
  let lhs : Int := (absDenom a d : Int)*(2*(k*k-4*k+1)+9*(q:Int)-m)
  return lhs <= 5*(absNumer a d (n-1-4) : Int)

def evenBound (n qMax : Nat) : Bool :=
  (List.range (n/2+1)).all fun q => (List.range 5).all fun d =>
    (List.range (2*n+1)).all fun m => !evenGate n q d m || q<=qMax

def oddBound (n qMax : Nat) : Bool :=
  (List.range (n/2+1)).all fun q => (List.range (2*n+1)).all fun m =>
    !oddGate n q m || q<=qMax

theorem even10 : evenBound 10 4 = true := by decide
theorem even12 : evenBound 12 2 = true := by decide
theorem odd11 : oddBound 11 4 = true := by decide
theorem odd13 : oddBound 13 4 = true := by decide
theorem odd15 : oddBound 15 2 = true := by decide
theorem odd17 : (List.range 9).all (fun q => (List.range 35).all (fun m => !oddGate 17 q m)) = true := by decide

#print axioms abs_pair_monotone
#print axioms concentrate_pair
#print axioms even10
#print axioms even12
#print axioms odd11
#print axioms odd13
#print axioms odd15
#print axioms odd17
end ConductanceDense4
