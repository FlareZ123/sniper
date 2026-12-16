import Std

namespace Faithfulness50

def F (m : Nat) : Nat := 1+(m+1)*(m+1)/4
def Q (c b : Nat) : Nat :=
  let t := c/b
  let r := c%b
  1+(b-r)*(F t-1)+r*(F (t+1)-1)
def prime (p : Nat) : Bool :=
  p>=2 && (List.range (Nat.sqrt p+1)).all (fun d => d<2 || p%d != 0)
def primes (h : Nat) : List Nat := (List.range (h+1)).filter (fun p => h%p=0 && prime p)
def ceildiv (x y : Nat) : Nat := (x+y-1)/y
def oddUp (q : Nat) : Nat := q+(if q%2=0 then 1 else 0)
def lower (c m : Nat) : Nat := max 1127 (max (F (m-1)+1) ((c+2)*(c+2)))
def upper (m : Nat) : Nat := 2*F m-2

def basecap (h a : Nat) (ps : List Nat) : Nat :=
  if h=5 && a=2 then 2 else
  ps.foldl (fun b p => min b (if p=3 then h/3+1 else h/p*Nat.sqrt (4*p-5))) h

def zbound (h m c a : Nat) (ps : List Nat) : Nat :=
  ps.foldl (fun z l =>
    if l != 3 && m<8*(l-1) then z else
    let e := min c (if l=3 then (if h=3 && a>0 then 0 else 1) else l-2)
    max z (max (Q (c-e) (h/l)+e) (Q c (h/l+e)))) (Q c (basecap h a ps))

-- Sum of floor(k_i^2/4) after filling the largest balanced bins first.
-- No loop is necessary: all balanced bins have one of two sizes.
def greedy (N b t : Nat) : Nat :=
  let t := min t N
  let q := N/b
  let r := N%b
  let u := min t (r*(q+1))
  let v := t-u
  let w1 := u/(q+1)*((q+1)*(q+1)/4)+(u%(q+1))*(u%(q+1))/4
  let w2 := v/q*(q*q/4)+(v%q)*(v%q)/4
  w1+w2

def testLift (c n m _l t h : Nat) : Bool :=
  let d := 3*n / Nat.gcd h (3*n)
  let qbase := d*oddUp (ceildiv (max 3 (ceildiv (lower c m) h)) d)
  if qbase>upper m/h then true else
  let ps := primes h
  (List.range (Nat.sqrt (4*min (h-1) ((F m-1)/qbase)-1))).all fun a =>
    let z := zbound h m (m-a-t) a ps
    let q := d*oddUp (ceildiv (max qbase (z+1)) d)
    let hi := min (upper m/h) ((F m-1)/F a)
    q>hi || q*F a+(h-F a)*z>=F m

def testFull (c n m l t : Nat) : Bool :=
  (List.range ((upper m/3/l+1)/2)).all fun i => testLift c n m l t (l*(2*i+1))

def adaptive (c n m l N b : Nat) : Bool :=
  match (List.range (N+1)).find? (fun t => t>=2 && greedy N b t>=l-1) with
  | none => false
  | some t => testFull c n m l t

def checkRow (c n m : Nat) : Bool :=
  let j := (c-1)/n
  let h := 3*n
  let q := oddUp (max 3 (ceildiv (lower c m) h))
  if q*h>upper m then true else
  let root := Nat.sqrt (4*min (h-1) ((F m-1)/q)-1)
  if root<2 then true else
  let a := min ((n-1)/2) (root-2)
  if c>a+j*n || n%3=0 then true else
  (primes n).any fun l =>
    let b := 3*j*n/l
    let bf := b+(3*n/l+1)/2
    let N := c-a
    let Nf := c+1
    let cap := Nat.sqrt (4*l-5)
    m>=8*(l-1) || N>b*cap || Nf>bf*cap ||
    greedy N b (m/4)>=l-1 || greedy Nf bf (m/4)>=l-1 ||
    adaptive c n m l N b || adaptive c n m l Nf bf

def checkC (c : Nat) : Bool :=
  (List.range ((c-2)/2)).all fun i =>
    let n := 2*i+3
    (List.range 5).all fun d => checkRow c n (2*c+1+d)

-- The exact scalar part of the strengthened faithful-word-ball estimate.
-- Here b=c*t+r, and alpha is a common bound for generator boundaries.
theorem faithfulDeficiency (c b t r alpha : Int) (hc : 0<c)
    (ht : 3<=t) (hr0 : 0<=r) (hrc : r<c) (hb : b=c*t+r)
    (ha : 4*alpha<=3*c) :
    b*b < b+2*c*t*b-c*t*(t+1)*alpha+2*r*max 0 (b-(t+1)*alpha) := by
  have hct : 0<=c*t := Int.mul_nonneg (by omega) (by omega)
  have hbpos : 0<b := by
    have hh := Int.mul_le_mul_of_nonneg_left (show 1<=t by omega) (show 0<=c by omega)
    simp at hh
    omega
  have hct1 : 0<=c*t*(t+1) := Int.mul_nonneg hct (by omega)
  have hpay := Int.mul_le_mul_of_nonneg_left ha hct1
  have hrmax : 0<=max 0 (b-(t+1)*alpha) := by omega
  have hextra := Int.mul_nonneg (show 0<=2*r by omega) hrmax
  have hr2 : r*r<c*c := by
    have hm := Int.mul_pos (show 0<c-r by omega) (show 0<c+r by omega)
    have he : (c-r)*(c+r)=c*c-r*r := by
      grind
    omega
  by_cases ht3 : t=3
  · subst t
    have hmax : r<=max 0 (b-(3+1)*alpha) := by
      omega
    have hrr := Int.mul_le_mul_of_nonneg_left hmax (show 0<=2*r by omega)
    have he : 4*(b+2*c*3*b-c*3*(3+1)*alpha+2*r*max 0 (b-(3+1)*alpha)-b*b) =
        4*b+36*c*c-48*c*alpha-4*r*r+8*r*max 0 (b-4*alpha) := by
      rw [hb]
      grind
    have hn := Int.mul_nonneg hr0 hr0
    have hpos : 0 < 4*b+36*c*c-48*c*alpha-4*r*r+8*r*max 0 (b-4*alpha) := by
      grind
    omega
  · have ht4 : 4<=t := by omega
    have hp := Int.mul_nonneg (show 0<=t-4 by omega) (show 0<=t+1 by omega)
    have htpoly : 4<=t*t-3*t := by
      have he : (t-4)*(t+1)=t*t-3*t-4 := by
        grind
      omega
    have hc2 : 0<=c*c := Int.mul_nonneg (by omega) (by omega)
    have hm := Int.mul_le_mul_of_nonneg_left htpoly hc2
    have he : 4*(b+2*c*t*b-c*t*(t+1)*alpha+2*r*max 0 (b-(t+1)*alpha)-b*b) =
        4*b+4*c*c*t*t-4*r*r-4*c*t*(t+1)*alpha+8*r*max 0 (b-(t+1)*alpha) := by
      rw [hb]
      grind
    have hpos : 0<4*b+4*c*c*t*t-4*r*r-4*c*t*(t+1)*alpha+8*r*max 0 (b-(t+1)*alpha) := by
      grind
    omega

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_21_24 : ([21,22,23,24] : List Nat).all checkC = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_25_29 : ([25,26,27,28,29] : List Nat).all checkC = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_30_34 : ([30,31,32,33,34] : List Nat).all checkC = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_35_39 : ([35,36,37,38,39] : List Nat).all checkC = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_40_45 : ([40,41,42,43,44,45] : List Nat).all checkC = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_46_51 : ([46,47,48,49,50,51] : List Nat).all checkC = true := by decide +kernel

#print axioms faithfulDeficiency
#print axioms check_21_24
#print axioms check_25_29
#print axioms check_30_34
#print axioms check_35_39
#print axioms check_40_45
#print axioms check_46_51

end Faithfulness50
