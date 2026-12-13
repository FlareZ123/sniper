import Std

/-! Outside-count split and signed-envelope certificates. -/
def F (a : Nat) : Nat := 1+(a+1)*(a+1)/4
def T (a : Nat) : Nat := a*(a+1)/2
def prime (p : Nat) : Bool := p>=2 && (List.range (p-2)).all (fun j => p%(j+2)!=0)
def primeFactors (h : Nat) : List Nat := ((List.range h).map (·+1)).filter (fun p => h%p==0 && prime p)
def sqrCap (h : Nat) : Nat := ((List.range (2*h)).reverse.find? (fun b => b*b<=4*h-5)).getD 0
def signedCap (h a : Nat) : Nat :=
  if h==5 && a==2 then 2 else if h==3 && a==1 then 1 else
  (primeFactors h).foldl (fun v p => min v (if p==3 then h/3+1 else h/p*sqrCap p)) h

def envelopeOK (h a j s : Nat) : Bool :=
  if h%2==0 || 2*a+1>h || F a>=h || (prime h && T a+1>=h) || j==0 || s<6 || s<=a || s-a>j*signedCap h a || j*h>s+1 then true
  else (h==7 && a==2 && j==1 && s==6) || (h==9 && a==4 && j==1 && s==8)

def envelopeFinite : Bool := (List.range 22).all fun i =>
  let h:=i+3
  (List.range ((h-1)/2+1)).all fun a =>
    let L:=signedCap h a
    (List.range ((a+1)/(h-L)+1)).all fun j =>
      (List.range (a+j*L+1)).all (envelopeOK h a j)

theorem envelope_profiles : envelopeFinite=true := by decide

theorem envelope_rank_nine : (List.range 3).all (fun i =>
  let k:=i+7
  (List.range 3).all fun d =>
    let m:=2*k-1+d
    9*m*m>((k+1)*(k+1)-1)*(m+8))=true := by decide

-- Elementary large-h envelope exclusion, from a+1<2 sqrt(h) and 5(a+1)>=2h.
theorem envelope_large (h a : Int) (hh : 25<=h) (ha : 0<=a)
    (h1 : (a+1)*(a+1)<4*h) (h2 : 2*h<=5*(a+1)) : False := by
  have p := Int.mul_nonneg (show 0<=5*(a+1)-2*h by omega) (show 0<=5*(a+1)+2*h by omega)
  have he : (5*(a+1)-2*h)*(5*(a+1)+2*h)=25*((a+1)*(a+1))-4*(h*h) := by grind
  rw [he] at p
  have q := Int.mul_nonneg (show 0<=h by omega) (show 0<=h-25 by omega)
  have hq : h*(h-25)=h*h-25*h := by grind
  rw [hq] at q
  omega

def choose (n r : Nat) : Nat :=
  if r>n then 0 else (List.range (min r (n-r))).foldl (fun v i => v*(n-i)/(i+1)) 1

def hyperNum (n b r t : Nat) : Nat :=
  ((List.range (min (min b r) t+1)).filter (fun x => r-x<=n-b)).foldl
    (fun v x => v+choose b x*choose (n-b) (r-x)) 0

def failureNum (m w P O t1 t2 : Nat) : Nat :=
  let n:=m-2*P; let r:=w-P
  let js:=(List.range (P+1)).filter (fun j => O-2*j<=n)
  let max1:=js.foldl (fun v j => if t1<=j then v else max v (hyperNum n (O-2*j) r (t1-j-1))) 0
  let max2:=js.foldl (fun v j => if t2<=j then v else max v (hyperNum n (O-2*j) (n-r) (t2-j-1))) 0
  max1+max2

def deterministicOK (m w O t1 t2 : Nat) : Bool :=
  (List.range (w+1)).all fun P =>
    let n:=m-2*P; let r:=w-P
    (List.range (P+1)).all fun j =>
      let b:=O-2*j
      if b>n then true else b+j>=t2 && max (r-(n-b)) (t1-j)<=min (min b r) (b+j-t2)

structure Config where
  lo : Nat
  hi : Nat
  w : Nat
  smin : Nat
  overlap : Bool
  ordinary : Bool
  deriving Repr

def configs (m : Nat) : List Config := Id.run do
  let r:=m/2
  let lo:=max 57 (F (m-1)+1)
  let hi:=2*F m-2
  let mk (k w smin : Nat) (ov : Bool) : Config := ⟨max lo (k*k),min hi ((k+1)*(k+1)-1),w,smin,ov,false⟩
  let base : List Config := [⟨max lo (((m+3)/2)*((m+3)/2)),hi,r,r,false,true⟩]
  if m%2==0 then return base++[mk r r (r-1) true,mk r (r-1) (r-1) true]
  else
    let k:=r+1
    let extras:=if k>=8 && k%2==0 then [⟨max lo (k*k+1),min hi (k*k+1),r-1,r-1,false,false⟩] else []
    return base++[mk k r (r-1) true,mk r r (r-1) false]++extras

def powers (p hi : Nat) : List Nat := ((List.range (hi+1)).map (fun i => p^i)).takeWhile (·<=hi)
-- Only small exponents are needed for m<=46 (M<1200).
def smallPowers (p hi : Nat) : List Nat := ((List.range 9).map (fun i => p^i)).takeWhile (·<=hi)

def feasibleMax (m : Nat) (c : Config) (R3 R5 R7 : Nat) : Nat :=
  let P:=R3*R5*R7
  if R3>m+3 || P>c.hi || c.lo>c.hi then 0 else
  ((List.range (c.hi/P+1)).reverse.find? fun j =>
    let M:=P*j
    M>=c.lo && M%2==1 && ((M%3!=0)==(R3==1)) && ((M%5!=0)==(R5==1)) && ((M%7!=0)==(R7==1)) && (m*m-M)*R3<=M*(m-1)).getD 0 * P

def target (c : Config) (w p : Nat) : Nat :=
  if p==7 then (if c.overlap then 3 else 0) else 2+(if c.ordinary then 0 else w-c.smin)

structure Row where
  count : Nat
  O : Nat
  t1 : Nat
  t2 : Nat
  deriving Repr

def row (m M : Nat) (c : Config) (p R : Nat) : Row :=
  let z:=min ((F m-1)/p) (M/p-1)
  let cap:=if z==0 then 0 else ((List.range (m+2)).reverse.find? (fun a => (a+1)*(a+1)<=4*z-1)).getD 0
  let w1:=c.w;let w2:=m-w1
  let a:=target c w1 p;let b:=target c w2 p
  ⟨(R-1)/(p-1),m-cap,if w1>=cap+a then 0 else a,if w2>=cap+b then 0 else b⟩

def profileOK (m : Nat) (c : Config) (R3 R5 R7 : Nat) : Bool :=
  let M:=feasibleMax m c R3 R5 R7
  if M==0 then true else
  let rows:=[row m M c 3 R3,row m M c 5 R5,row m M c 7 R7]
  let rows:=rows.filter (fun r => r.count>0 && (r.t1>0 || r.t2>0))
  match rows with
  | [] => true
  | [r] => if r.count==1 && deterministicOK m c.w r.O r.t1 r.t2 then true else
      (List.range (c.w+1)).all fun P => r.count*failureNum m c.w P r.O r.t1 r.t2 < choose (m-2*P) (c.w-P)
  | _ => (List.range (c.w+1)).all fun P =>
      rows.foldl (fun v r => v+r.count*failureNum m c.w P r.O r.t1 r.t2) 0 < choose (m-2*P) (c.w-P)

def checkM (m : Nat) : Bool := (configs m).all fun c =>
  (smallPowers 3 c.hi).all fun R3 =>
  (smallPowers 5 c.hi).all fun R5 =>
  (smallPowers 7 c.hi).all (profileOK m c R3 R5)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_10 : checkM 10=true := by decide
#print axioms split_10
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_11 : checkM 11=true := by decide
#print axioms split_11
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_12 : checkM 12=true := by decide
#print axioms split_12
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_13 : checkM 13=true := by decide
#print axioms split_13
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_14 : checkM 14=true := by decide
#print axioms split_14
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_15 : checkM 15=true := by decide
#print axioms split_15
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_16 : checkM 16=true := by decide
#print axioms split_16
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_17 : checkM 17=true := by decide
#print axioms split_17
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_18 : checkM 18=true := by decide
#print axioms split_18
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_19 : checkM 19=true := by decide
#print axioms split_19
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_20 : checkM 20=true := by decide
#print axioms split_20
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_21 : checkM 21=true := by decide
#print axioms split_21
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_22 : checkM 22=true := by decide
#print axioms split_22
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_23 : checkM 23=true := by decide
#print axioms split_23
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_24 : checkM 24=true := by decide
#print axioms split_24
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_25 : checkM 25=true := by decide
#print axioms split_25
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_26 : checkM 26=true := by decide
#print axioms split_26
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_27 : checkM 27=true := by decide
#print axioms split_27
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_28 : checkM 28=true := by decide
#print axioms split_28
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_29 : checkM 29=true := by decide
#print axioms split_29
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_30 : checkM 30=true := by decide
#print axioms split_30
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_31 : checkM 31=true := by decide
#print axioms split_31
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_32 : checkM 32=true := by decide
#print axioms split_32
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_33 : checkM 33=true := by decide
#print axioms split_33
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_34 : checkM 34=true := by decide
#print axioms split_34
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_35 : checkM 35=true := by decide
#print axioms split_35
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_36 : checkM 36=true := by decide
#print axioms split_36
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_37 : checkM 37=true := by decide
#print axioms split_37
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_38 : checkM 38=true := by decide
#print axioms split_38
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_39 : checkM 39=true := by decide
#print axioms split_39
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_40 : checkM 40=true := by decide
#print axioms split_40
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_41 : checkM 41=true := by decide
#print axioms split_41
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_42 : checkM 42=true := by decide
#print axioms split_42
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_43 : checkM 43=true := by decide
#print axioms split_43
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_44 : checkM 44=true := by decide
#print axioms split_44
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_45 : checkM 45=true := by decide
#print axioms split_45
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_46 : checkM 46=true := by decide
#print axioms split_46
def binNum (n t : Nat) : Nat := (List.range (t+1)).foldl (fun v i => v+choose n i) 0
-- Multiply the sum of probability bounds by 12*2^(n3+n5+n7).
def tailMain (m : Nat) : Bool :=
  let x:=m+1
  let n3:=2*x/5-1;let n5:=11*x/20-1;let n7:=3*x/5-1
  12*(m+2)*binNum n3 3*2^(n5+n7)+3*(x*x-2)*binNum n5 3*2^(n3+n7)+2*(x*x-2)*binNum n7 2*2^(n3+n5)<12*2^(n3+n5+n7)

def tailSkew (m : Nat) : Bool :=
  let x:=m+1;let n:=11*x/20-2
  (x*x-2)*binNum n 4<4*2^n

theorem split_tail_bases : (List.range 5).all (fun i => tailMain (i+47) && tailSkew (i+47))=true := by decide

theorem coefficient_growth (m : Int) (hm : 47<=m) :
  4*(m+7)<=5*(m+2) ∧ 4*((m+6)*(m+6)-2)<=5*((m+1)*(m+1)-2) := by
  have p := Int.mul_nonneg (show 0<=m-47 by omega) (show 0<=m+9 by omega)
  have hp : (m-47)*(m+9)=m*m-38*m-423 := by grind
  rw [hp] at p
  have he : 5*((m+1)*(m+1)-2)-4*((m+6)*(m+6)-2)=m*m-38*m-141 := by grind
  omega

-- Larger-prime generation; r=floor(m/2)>=5 and m+1<=2r+2.
theorem generation_large_prime (r : Int) (hr : 5<=r) : (2*r+2)*(2*r+2)<7*r*r := by
  have p := Int.mul_nonneg (show 0<=r-5 by omega) (show 0<=3*r+7 by omega)
  have hp : (r-5)*(3*r+7)=3*(r*r)-8*r-35 := by grind
  rw [hp] at p
  have he : 7*r*r-(2*r+2)*(2*r+2)=3*(r*r)-8*r-4 := by grind
  omega

#print axioms envelope_profiles
#print axioms envelope_rank_nine
#print axioms envelope_large
#print axioms split_tail_bases
#print axioms coefficient_growth
#print axioms generation_large_prime
