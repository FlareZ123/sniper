import Std

/-! Independent finite necessary-profile check for the order-two Q=8
endpoint. All arithmetic uses signed integers, including negative shifts.
The profile generation follows A3's private-row normalization; the coherent
row tests below are new. No external math library or native_decide. -/
namespace Q8CoherentRow92
abbrev Row := Int × Int
abbrev Profile := Int × Int × List Row

def opts (Q : Int) : List Row :=
  ((List.range (Q-1).toNat).map (fun (i : Nat) => (i : Int)+1)).flatMap fun w =>
    (List.range Q.toNat).filterMap fun (z : Nat) =>
      let z : Int := z
      if 2*w < Q && (z+1) % (Int.gcd w Q : Int) == 0 && (z+w)%Q+2*w<Q
      then some (w,z) else none

def rowLists (options : List Row) : Nat → Int → List (List Row)
  | 0, rem => if rem==0 then [[]] else []
  | fuel+1, rem =>
    if rem==0 then [[]] else
      (options.zipIdx).flatMap fun (p,i) =>
        if p.1 <= rem then (rowLists (options.drop i) fuel (rem-p.1)).map (p::·) else []

def profiles (Q : Int) : List Profile :=
  (List.range Q.toNat).flatMap fun (i : Nat) =>
    (List.range Q.toNat).flatMap fun (j : Nat) =>
      let a : Int := 2*(i:Int)+1
      let b : Int := 2*(j:Int)+1
      if a<=b && 2*b<Q then
        let mass := Q-(a+b)/2
        (List.range Q.toNat).flatMap fun (h : Nat) =>
          (List.range Q.toNat).flatMap fun (e : Nat) =>
            let h : Int := (h:Int)+1
            let e : Int := (e:Int)+1
            if h+e<=mass && 3*e<=Q then
              (rowLists (opts Q) Q.toNat (mass-h-e)).filterMap fun rest =>
                let p := (h,(-2*h-1)%Q)::(e,Q-1)::rest
                if p.foldl (fun x (w,z) => x+(z+2*w)/Q) 0 == 2
                then some (a,b,p) else none
            else []
      else []

def ceilDiv (n d : Int) : Int := (n+d-1)/d

def residual (Q t : Int) (p : Row) : Int := (p.2-t*p.1)%Q

def caps (Q t : Int) (p : List Row) : Int :=
  p.foldl (fun x (w,z) => x+ceilDiv (t*w-z) Q) 0

def hit (Q t : Int) (p : List Row) (i : Nat) : Bool :=
  residual Q t (p[i]?.getD (0,0)) == Q-1

def axisFilter (Q : Int) (a b : Int) (p : List Row) : Bool :=
  let H := Q-1
  let gamma := H-caps Q H p-(a-1)/2-(b-1)/2
  gamma==2 && (List.range (2*Q-2).toNat).all (fun (n : Nat) =>
    let t : Int := n
    t==H || t-caps Q t p-(a-1)/2-ceilDiv ((t-H)*a) (2*Q)
                       -(b-1)/2-ceilDiv ((t-H)*b) (2*Q)<gamma)

-- Cheap necessary filters from A3; these only reduce the workload of
-- the new coherent test and are also separately proved necessary in prose.
def axisStrong (Q a b : Int) (p : List Row) : Bool :=
  axisFilter Q a b p && (List.range (2*Q-2).toNat).all (fun (n : Nat) =>
    let t : Int := n
    t==Q-1 || t-caps Q t p-ceilDiv (a*t-(Q-1)) (2*Q)-ceilDiv (b*t-(Q-1)) (2*Q)<2)

def deletionLB (Q t l a b : Int) (p : List Row) : Int :=
  ceilDiv (l*a) (2*Q)+l*b/(2*Q)+p.foldl (fun x r => x+(residual Q t r+l*r.1)/Q) 0

def additionUB (Q t l a b : Int) (p : List Row) : Int :=
  l*a/(2*Q)+ceilDiv (l*b) (2*Q)+p.foldl (fun x r => x+ceilDiv (l*r.1-residual Q t r) Q) 0

def allowed (Q a b : Int) (p : List Row) : List Int :=
  (List.range (2*Q-3).toNat).filterMap fun (n : Nat) =>
    let t : Int := (n:Int)+1
    let upper := if t<Q then Q-1 else 2*Q-3
    let delBad := (List.range t.toNat).any fun (n : Nat) =>
      let l : Int := (n:Int)+1
      let L := deletionLB Q t l a b p
      L>l || (L==l && (hit Q (t-l) p 0 || (t>l && hit Q (t-l) p 1)))
    let addBad := (List.range (upper-t).toNat).any fun (n : Nat) =>
      let l : Int := (n:Int)+1
      additionUB Q t l a b p<=l && (hit Q (t+l) p 0 || hit Q (t+l) p 1)
    if delBad || addBad || deletionLB Q t t a b p==t then none else some t

-- Exact cap increments along Z=(P-1,0), using the two fixed residual bins.
def rowZ (Q a b : Int) (p : List Row) (za zb : Int) : Bool :=
  (List.range (2*Q-2).toNat).all fun (n : Nat) =>
    let t : Int := n
    let delta := t-(caps Q t p-caps Q 0 p)-ceilDiv (t*a-za) (2*Q)-ceilDiv (t*b-zb) (2*Q)
    delta<0 || (delta==0 && !hit Q t p 0 && (t==0 || !hit Q t p 1))

-- A shared hit fixes one residual to d-1. The other residual bin is
-- held fixed in every comparison; low/high s determines the fitting row.
def rowHit (Q a b : Int) (p : List Row) (t y : Int) (high : Bool) : Bool :=
  let upper := if high then Q-1 else 2*Q-3
  (List.range (upper+1).toNat).all fun (n : Nat) =>
    let tt : Int := n
    let l := tt-t
    let delta := l-(caps Q tt p-caps Q t p)-(l*a)/(2*Q)-ceilDiv (l*b-y) (2*Q)
    delta<0 || (delta==0 && tt != 0 && !hit Q tt p 0 && !hit Q tt p 1)

-- A high shared v weight forces the corresponding u weight minimal.
-- z is its residual bin at Z, so the exact hit interval is one bin wide.
def intervalOK (Q a z t : Int) (high : Bool) : Bool :=
  a==1 || (List.range (2*Q+4).toNat).any fun (n : Nat) =>
    let l : Int := (n:Int)-2
    let lo := Q+z-a*t+2*l*Q
    let hi := lo+1
    lo < (if high then 2*Q else Q) && (if high then Q else 0) < hi

abbrev Hit := Int × Bool × Int

def hitOptions (Q a b : Int) (p : List Row) (z : Int) : List Hit :=
  (allowed Q a b p).flatMap fun t =>
    [false,true].flatMap fun high =>
      if high && t>=Q then [] else
        if !intervalOK Q a z t high then [] else
          (List.range (2*Q).toNat).filterMap fun (n : Nat) =>
            let y : Int := n
            if rowHit Q a b p t y high &&
               (if high && t+Q<=2*Q-3 then rowHit Q a b p (t+Q) y false else true) &&
               (if !high && t>=Q then rowHit Q a b p (t-Q) y true else true)
            then some (t,high,y) else none

abbrev Survivor := Int × Int × Int × Int × Int × List Hit × List Hit

def survivors (Q : Int) : List Survivor :=
  (profiles Q).flatMap fun (a,b,p) =>
    if !axisStrong Q a b p || (allowed Q a b p).isEmpty || (allowed Q b a p).isEmpty then [] else
      (List.range (Q-2*a).toNat).flatMap fun (za : Nat) =>
        (List.range (Q-2*b).toNat).filterMap fun (zb : Nat) =>
          let za : Int := za
          let zb : Int := zb
          if !rowZ Q a b p za zb then none else
            let A := hitOptions Q a b p za
            let B := hitOptions Q b a p zb
            if A.isEmpty || B.isEmpty then none else some (a,b,za,zb,caps Q 3 p,A,B)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem profileCount : (profiles 8).length = 540 := by decide

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem survivorCount : (survivors 8).length = 57 := by decide

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem survivorShape : (survivors 8).all (fun (a,b,za,zb,cap3,A,B) =>
  a==1 && b==3 && za<=2 && zb==0 && cap3==1 &&
  A.all (fun (t,high,y) => (t==3 && !high && y<=6) || (t==3 && high && y==0) || (t==11 && !high && y==0)) &&
  B.all (fun (t,high,y) => ((t==3 && high) || (t==11 && !high)) && y<=2)) = true := by decide

-- The numerical exclusion after transporting the high shared hit to t=11.
-- deltaN=(P-1-s)*d/(2P), z the low shared residual at Z,
-- c the corresponding normalized u weight. The sum cannot wrap modulo 16m.
theorem noWrapSmall (m z deltaN c : Int)
    (_hm : 0 < m) (hz : 0 <= z ∧ z < 3*m)
    (hd : 0 <= deltaN ∧ deltaN < m) (hc : 0 <= c ∧ c <= 7) :
    5*m <= z+c*deltaN+5*m ∧ z+c*deltaN+5*m < 16*m := by
  have h0 := Int.mul_nonneg hc.1 hd.1
  have h1 := Int.mul_le_mul_of_nonneg_right hc.2 hd.1
  omega

-- P <= 18 and an odd coefficient c < P/2 imply c <= 7.
theorem smallOrder (P c : Int) (hP : P <= 18) (hc : 2*c < P)
    (ho : c % 2 = 1) : c <= 7 := by omega
-- A transported hit at the low shared row cannot be at t=3:
-- its other residual has bin >=7, contradicting the profile table.
theorem lowHitAt3 (m zb deltaN : Int)
    (_hm : 0 < m) (hz : 0 <= zb ∧ zb < m)
    (hd : 0 <= deltaN ∧ deltaN < 8*m) :
    7*m <= zb+deltaN+7*m ∧ zb+deltaN+7*m < 16*m := by omega

-- A second shared hit at t=11 forces c*delta >=13m; the
-- transported high hit has residual <3m on this low shared row.
theorem coefficientLB (m c delta : Int)
    (hm : 0 < m) (hd : 0 < delta ∧ delta <= m)
    (h : 13*m <= c*delta) : 13 <= c := by
  by_cases hc : 13<=c
  · exact hc
  · have h' := Int.mul_le_mul_of_nonneg_right (show c<=12 by omega) (show 0<=delta by omega)
    omega

-- The endpoint at P-2 prohibits z+u>=3m, whereas the opposite
-- axis residual is z+m-u>=0. Hence u<2m.
theorem endpointBound (m z u : Int)
    (h1 : 0 <= z+m-u) (h2 : z+u < 3*m) : u < 2*m := by omega

-- x and y are scaled (P/m) times the two positive hit residuals +1.
-- The modular conditions are exact necessary consequences of the hits.
def parameterOK (P c r h : Int) : Bool :=
  13<=c && c%2==1 && 4*c<P && 2<=r && 8*r<P && 0<h && 8*h<=P &&
  let x := (11*P-8*c*(r+h)-1)%(16*P)+1
  let y := (-8*c*h-1)%(16*P)+1
  x<=3*P-8*c && 8*c-P<x && y<=3*P

def params (maxP : Nat) : List (Int × Int × Int × Int) :=
  (List.range (maxP+1)).flatMap fun (p : Nat) =>
    let P : Int := p
    if P<8 then [] else
      (List.range (P/4+1).toNat).flatMap fun (cc : Nat) =>
        let c : Int := cc
        if 13<=c && c%2==1 && 4*c<P then
          (List.range (P/8+1).toNat).flatMap fun (rr : Nat) =>
            (List.range (P/8+1).toNat).filterMap fun (hh : Nat) =>
              let r : Int := rr
              let h : Int := hh
              if parameterOK P c r h then some (P,c,r,h) else none
        else []

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem noParams64 : (params 64).isEmpty = true := by decide

#print axioms profileCount
#print axioms survivorCount
#print axioms survivorShape
#print axioms noWrapSmall
#print axioms smallOrder
#print axioms lowHitAt3
#print axioms coefficientLB
#print axioms endpointBound
#print axioms noParams64
end Q8CoherentRow92
