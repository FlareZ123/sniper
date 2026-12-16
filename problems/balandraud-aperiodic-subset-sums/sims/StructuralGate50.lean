import Std

namespace StructuralGate50

-- All finite checks are literal kernel reduction, not native_decide.
def F (m : Nat) : Nat := 1 + (m+1)*(m+1)/4
def Q (c b : Nat) : Nat :=
  let t := c/b
  let r := c%b
  1 + (b-r)*(F t-1) + r*(F (t+1)-1)
def prime (p : Nat) : Bool :=
  p >= 2 && (List.range (Nat.sqrt p+1)).all (fun d => d < 2 || p%d != 0)
def primes (h : Nat) : List Nat := (List.range (h+1)).filter (fun p => h%p=0 && prime p)
def basecap (h a : Nat) : Nat :=
  if h=5 && a=2 then 2 else
  (primes h).foldl (fun b p => min b (if p=3 then h/3+1 else h/p*Nat.sqrt (4*p-5))) h

def budgetZ (h a m den : Nat) : Nat :=
  let c := m-a-m/den
  (primes h).foldl (fun z l =>
    if l != 3 && (den=5 || m<10*(l-1)) then z else
    let e := min c (if l=3 then (if h=3 && a>0 then 0 else 1) else l-2)
    max z (max (Q (c-e) (h/l)+e) (Q c (h/l+e)))) (Q c (basecap h a))

def poly (A B C : Int) (m : Nat) : Int := A*(m:Int)*(m:Int)+B*(m:Int)+C
def deriv (A B : Int) (m : Nat) : Int := 2*A*(m:Int)+B

def qmin (h lo : Nat) : Nat :=
  if h%3=0 then lo+(if lo%2=0 then 1 else 0)
  else 6*((lo+2)/6)+3

def checkSmall (h a m z : Nat) (adaptive : Bool) : Bool :=
  let lo := max 3 (max ((57+h-1)/h) (max (F (m-1)/h+1) (z+1)))
  let q := qmin h lo
  let hi0 := min ((2*F m-2)/h) ((F m-1)/F a)
  let hi := if adaptive then min hi0 (5*(F m-1)/(3*h)) else hi0
  q > hi || q*F a + (h-F a)*z >= F m

def tailStart (h a num den b d : Nat) (e : Int) (mstart : Nat) : Option Nat :=
  let H : Int := h
  let N : Int := num
  let D : Int := den
  let B0 : Int := b
  let dd : Int := d
  let A := H*N*N-B0*D*D
  let B := 2*B0*H*N*D-2*H*N*dd*D-2*B0*D*D
  let C := H*dd*dd*D*D-2*B0*H*dd*D*D+4*B0*D*D*(H*(1+e)+(F a:Int))-5*B0*D*D
  if A<0 || b=0 then none else
  let start := max mstart (max 1 ((d*den+num-1)/num))
  ((List.range (61-start)).find? (fun i =>
    deriv A B (start+i)>=0 && poly A B C (start+i)>=0)).map (fun i => start+i)

def checkFixed (h a b d : Nat) (e : Int) (mstart : Nat) (adaptive : Bool) : Bool :=
  match tailStart h a 1 1 b d e mstart with
  | none => false
  | some m0 => (List.range (m0-mstart)).all (fun j =>
    let m := mstart+j
    let z := max 1 ((Q (m-d) b : Int)+e).toNat
    checkSmall h a m z adaptive)

def budgetTail (h a den : Nat) : Option Nat :=
  let initial := tailStart h a (den-1) den (basecap h a) a 0 1
  (primes h).foldl (fun cur l =>
    if den=5 && l != 3 then cur else
    let e := if l=3 then (if h=3 && a>0 then 0 else 1) else l-2
    let ms := if l=3 then 1 else 10*(l-1)
    match tailStart h a (den-1) den (h/l) (a+e) e ms, cur with
    | none, _ => cur
    | some m0, none => some m0
    | some m0, some m1 => some (min m0 m1)) initial

def checkBudget (h a den : Nat) : Bool :=
  match budgetTail h a den with
  | none => false
  | some m0 => (List.range (m0-1)).all (fun j =>
    let m := j+1
    checkSmall h a m (budgetZ h a m den) false)

def checkProfile (h a : Nat) : Bool :=
  F a < h &&
  (h%3!=0 || a=0 || checkFixed h a h a (-2) (a+2) false) &&
  (h%3!=0 || (h=3 && a>0) || checkFixed h a h (a+2) 0 (a+3) false) &&
  (h%3!=0 || (h=3 && a>0) || checkFixed h a (2*h/3) (a+4) 0 (a+4) false) &&
  (h%5!=0 || a<2 || (h=5 && a != 2) ||
    checkFixed h a (if h%3=0 then min (3*h/5) (h/3+1) else 3*h/5) (a+2) 0 1 true) &&
  checkBudget h a 5 && checkBudget h a 4

def checkH (h : Nat) : Bool :=
  (List.range (Nat.sqrt (4*h-5))).all (checkProfile h)

-- Monotone polynomial tail, independent of the finite certificate.
theorem polynomialTail (A B C m u : Int) (ha : 0<=A) (hu : 0<=u)
    (hd : 0<=2*A*m+B) (hp : 0<=A*m*m+B*m+C) :
    0<=A*(m+u)*(m+u)+B*(m+u)+C := by
  have h1 := Int.mul_nonneg hd hu
  have h2 := Int.mul_nonneg (Int.mul_nonneg ha hu) hu
  have eq : A*(m+u)*(m+u)+B*(m+u)+C =
      A*m*m+B*m+C+(2*A*m+B)*u+A*u*u := by
    simp only [Int.mul_add, Int.add_mul, Int.mul_assoc]
    grind
  rw [eq]
  omega

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_3_19 : ([3,5,7,9,11,13,15,17,19] : List Nat).all checkH = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_21_39 : ([21,23,25,27,29,31,33,35,37,39] : List Nat).all checkH = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_41_59 : ([41,43,45,47,49,51,53,55,57,59] : List Nat).all checkH = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_61_79 : ([61,63,65,67,69,71,73,75,77,79] : List Nat).all checkH = true := by decide +kernel

#print axioms polynomialTail
#print axioms check_3_19
#print axioms check_21_39
#print axioms check_41_59
#print axioms check_61_79

end StructuralGate50
