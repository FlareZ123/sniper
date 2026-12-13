import Std

/-! Paired quotient overlap under small-prime outside counts 2,3,4. -/

def F (a : Nat) : Nat := 1+(a+1)*(a+1)/4
def T (a : Nat) : Nat := a*(a+1)/2

def prime (p : Nat) : Bool := p>=2 && (List.range (p-2)).all (fun j => p%(j+2)!=0)
def primeFactors (h : Nat) : List Nat := ((List.range h).map (·+1)).filter (fun p => h%p==0 && prime p)
def leastPrime (h : Nat) : Nat := (primeFactors h).headD h
def sqrCap (h : Nat) : Nat := ((List.range (2*h)).reverse.find? (fun b => b*b<=4*h-5)).getD 0

def Q (x b : Nat) : Nat :=
  let t:=x/b; let r:=x%b
  1+(b-r)*(F t-1)+r*(F (t+1)-1)

def signedZ (s h a m : Nat) : Nat :=
  let ps:=primeFactors h
  let L:=ps.foldl (fun v p => min v (if p==3 then h/3+1 else h/p*sqrCap p)) h
  let L:=if h==5 && a==2 then 2 else L
  let b:=(L+1)/2
  let x:=s-a
  ps.foldl (fun v p => if p==3 || m>=8*(p-1) then
      let e:=min x (p-2)
      max v (Q (x-e) ((h/p+1)/2)+e)
    else v) (Q x b)

structure Poly where
  A : Int
  B : Int
  C : Int
  deriving Repr

def value (p : Poly) (s : Int) : Int := p.A*s*s+p.B*s+p.C

def paymentPoly (h b g e : Int) : Poly :=
  ⟨h-2*b,2*b*h-2*h*g-8*b,h*g*g-2*b*h*g+4*b*h*e-8*b⟩

def tailOK (p : Poly) (s : Int) : Bool := p.A>=0 && 2*p.A*s+p.B>=0 && value p s>=0

def tailMode (h a : Nat) : Nat × Nat × Nat :=
  let l:=leastPrime h
  let s0:=max 6 (max ((h+1)/2) (2*a+1))
  if l==h then
    (if h==5 && a==2 then 1 else (sqrCap h+1)/2,0,s0)
  else if l==3 then ((h/3+1)/2,0,s0)
  else ((h/l+1)/2,l-2,max s0 (4*(l-1)+1))

def tailStart (h a : Nat) : Nat :=
  let (b,e,lo):=tailMode h a
  let p:=paymentPoly h b (a+e) e
  ((List.range 41).find? (fun s => s>=lo && tailOK p s)).getD 0

def residual (s h a q : Nat) : Bool :=
  (s==6 && h==7 && a==2 && q==9) ||
  (s==8 && h==9 && a==4 && q==11) ||
  (s==9 && h==9 && a==4 && q==13) ||
  (s==10 && h==15 && a==6 && q==9) ||
  (s==11 && h==15 && a==6 && q==11) ||
  (s==12 && h==15 && a==6 && q==13)

def preOK (h a start s : Nat) : Bool :=
  let x:=s-a
  if s<6 || s<=a || (a>=x && (x>=8 || a>2*x+1)) || (a<x && (h>=2*s || s>=start)) then true
  else
    let lo:=max 9 (((s+1)*(s+1)+h-1)/h)
    let lo:=if lo%2==0 then lo+1 else lo
    let hi:=min (((s+2)*(s+2)-1)/h) ((F (2*s+2)-1)/F a)
    let hi:=if hi%2==0 then hi-1 else hi
    if lo>hi then true else
      let z:=signedZ s h a (2*s+1)
      z>=hi || 2*z>=hi+2 || residual s h a hi

def profileOK (h a : Nat) : Bool :=
  if h%2==0 || 2*a+1>h || F a>=h || (prime h && T a+1>=h) then true
  else
    let start:=tailStart h a
    start>0 && (List.range (max start 23)).all (preOK h a start)

def finiteOK : Bool := (List.range 76).all (fun j =>
  let h:=j+5
  (List.range ((h-1)/2+1)).all (profileOK h))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_profiles : finiteOK=true := by decide

theorem tail_sound (p : Poly) (s s0 : Int) (hs : s0<=s)
    (ha : p.A>=0) (hd : 2*p.A*s0+p.B>=0) (hv : value p s0>=0) : value p s>=0 := by
  have hm := Int.mul_nonneg (show 0<=s-s0 by omega) (Int.mul_nonneg ha (show 0<=s-s0 by omega))
  have he := Int.mul_nonneg (show 0<=s-s0 by omega) hd
  have hid : value p s=value p s0+(s-s0)*(p.A*(s-s0))+(s-s0)*(2*p.A*s0+p.B) := by unfold value; grind
  rw [hid]
  omega

-- h>=81 tails, after the elementary coefficient estimates.
theorem tail_five_eighteenths (h u : Int) (hh : 81<=h) (hu : 5*h<=18*u) :
    3*(u*u)>10*h := by
  have hm := Int.mul_nonneg (show 0<=u by omega) (show 0<=u-22 by omega)
  have he : u*(u-22)=u*u-22*u := by grind
  rw [he] at hm
  omega

theorem tail_sixth (h u : Int) (hh : 81<=h) (hu : h<=6*u) :
    11*(u*u)>12*h := by
  have hm := Int.mul_nonneg (show 0<=u by omega) (show 0<=u-13 by omega)
  have he : u*(u-13)=u*u-13*u := by grind
  rw [he] at hm
  omega

theorem ternary_overlap (s : Int) (hs : 7<=s) :
    3*(s*(s+1)+2)>=2*(s+2)*(s+2)+12 := by
  have hp := Int.mul_nonneg (show 0<=s-7 by omega) (show 0<=s+2 by omega)
  have he : (s-7)*(s+2)=s*s-5*s-14 := by grind
  rw [he] at hp
  have he' : 3*(s*(s+1)+2)-(2*(s+2)*(s+2)+12)=s*s-5*s-14 := by grind
  omega

-- Tiny residual origin sets. Independent sign choices only translate supports.
def sums (h : Nat) (xs : List Nat) : List Nat :=
  xs.foldl (fun z x => (z++z.map (fun v => (v+x)%h)).eraseDups) [0]
def fullOriginOK : Bool :=
  (sums 9 [1,2,3,4]).length==9 &&
  ((List.range 7).map (·+1)).all (fun j => (sums 15 (((List.range 7).map (·+1)).filter (·!=j))).length==15)

theorem full_origins : fullOriginOK=true := by decide

theorem rank_nine_residuals : (9*17*17>99*(17+8) : Prop) ∧
  (9*18*18>99*(18+8) : Prop) ∧
  (9*19*19>117*(19+8) : Prop) ∧
  (9*20*20>117*(20+8) : Prop) := by decide

#print axioms finite_profiles
#print axioms tail_sound
#print axioms tail_five_eighteenths
#print axioms tail_sixth
#print axioms ternary_overlap
#print axioms full_origins
#print axioms rank_nine_residuals
