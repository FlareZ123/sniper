import Std

namespace PrimeGate50

-- All finite checks are literal kernel reduction, not native_decide.
def F (m : Nat) : Nat := 1 + (m+1)*(m+1)/4
def Q (c b : Nat) : Nat :=
  let t := c/b
  let r := c%b
  1 + (b-r)*(F t-1) + r*(F (t+1)-1)
def prime (p : Nat) : Bool :=
  p >= 2 && (List.range (Nat.sqrt p+1)).all (fun d => d < 2 || p%d != 0)
def b0 (l : Nat) : Nat := Nat.sqrt (4*l-5)+1
def poly (A B C : Int) (m : Nat) : Int := A*(m:Int)*(m:Int)+B*(m:Int)+C
def deriv (A B : Int) (m : Nat) : Int := 2*A*(m:Int)+B

def qmin (h lo : Nat) : Nat :=
  if h%3=0 then lo+(if lo%2=0 then 1 else 0)
  else 6*((lo+2)/6)+3

def checkSmall (h a L aj b d m : Nat) : Bool :=
  if m < aj+L then true else
  let z := Q (m-d) b
  let lo := max 3 (max ((57+h-1)/h) (max (F (m-1)/h+1) (z+1)))
  let q := qmin h lo
  let hi := min ((2*F m-2)/h) ((F m-1)/F a)
  q > hi || q*F a + (h-F a)*z >= F m

def checkProfile (h l a L : Nat) : Bool :=
  let aj := if h=l then a else 0
  match (List.range (L/2+1)).find? (fun t => t>0 && t*(L-t)+F aj>=l) with
  | none => false
  | some t =>
    let b := if h%3=0 then min (h/l*L) (h/3+1) else h/l*L
    let d := a+2*t
    let A : Int := (h:Int)-b
    let B : Int := 2*(b:Int)*((h:Int)-1)-2*(h:Int)*(d:Int)
    let C : Int := (h:Int)*(d:Int)*(d:Int)-2*(b:Int)*(h:Int)*(d:Int)+4*(b:Int)*((h:Int)+(F a:Int))-5*(b:Int)
    let start := max 1 (max d (aj+L))
    match (List.range (101-start)).find? (fun j => deriv A B (start+j)>=0 && poly A B C (start+j)>=0) with
    | none => false
    | some j =>
      let m0 := start+j
      F a<h && aj+2*t<=b0 l && b>0 && A>=0 &&
      (List.range (m0-(aj+L))).all (fun k => checkSmall h a L aj b d (aj+L+k))

def checkH (h : Nat) : Bool :=
  (List.range (h+1)).all fun l =>
    if l<5 || h%l != 0 || !prime l then true else
    (List.range (Nat.sqrt (4*h-5))).all fun a =>
      (List.range (l+1-b0 l)).all fun k => checkProfile h l a (b0 l+k)

-- The exact identity behind the monotone polynomial tail.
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

-- The parity-normalized lower endpoint is an admissible odd index,
-- and no admissible index above lo is smaller.
theorem oddIndexLower (lo q : Nat) (hq : q%2=1) (hl : lo<=q) :
    lo+(if lo%2=0 then 1 else 0)<=q := by
  split <;> omega

theorem mixedIndexLower (lo q : Nat) (hl : lo<=q) (_hlo : lo>=3)
    (hq : q%6=3) : 6*((lo+2)/6)+3<=q := by omega

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_5_19 : ([5,7,9,11,13,15,17,19] : List Nat).all checkH = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_21_39 : ([21,23,25,27,29,31,33,35,37,39] : List Nat).all checkH = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_41_59 : ([41,43,45,47,49,51,53,55,57,59] : List Nat).all checkH = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_61_69 : ([61,63,65,67,69] : List Nat).all checkH = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_71_79 : ([71,73,75,77,79] : List Nat).all checkH = true := by decide +kernel

#print axioms polynomialTail
#print axioms oddIndexLower
#print axioms mixedIndexLower
#print axioms check_5_19
#print axioms check_21_39
#print axioms check_41_59
#print axioms check_61_69
#print axioms check_71_79

end PrimeGate50
