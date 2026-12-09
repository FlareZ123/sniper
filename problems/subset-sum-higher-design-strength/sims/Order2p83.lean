import Std
namespace Order2p83

def sign (n : Nat) : Int := if n%2==0 then 1 else -1

def choose (n k : Nat) : Int :=
  if k > n then 0 else
    Int.ofNat ((List.range (min k (n-k))).foldl (fun a i => a*(n-i)/(i+1)) 1)

def signedBinomSum (n L : Nat) (f : Nat → Int) : Int :=
  ((List.range (L+1)).foldl (fun (a,s) l =>
    (a*(n-l)/(l+1),s+sign l * Int.ofNat a * f l)) (1,0)).2

def oddraw (f k : Nat) : Int :=
  let v : Int := Int.ofNat (k/f)
  let K : Int := Int.ofNat k
  let F : Int := Int.ofNat f
  (-F)*(K*(K+1)/2-v*(K+1)+F*v*(v+1)/2)

def evenraw (f j : Nat) (eps : Int) : Int :=
  -eps * Int.ofNat (f*(j-j/f))

def inclusiveOdd (m d f k : Nat) : Int :=
  if f==1 then 0 else signedBinomSum (2*m/d) ((k-1)/d) (fun l => oddraw f (k-d*l))

def inclusiveEven (m d f j : Nat) (eps : Int) : Int :=
  if f==1 then 0 else signedBinomSum (m/d) ((j-1)/d) (fun l => evenraw f (j-d*l) eps)

def rawcontrast (p g h X : Nat) : Int :=
  let m := p*g
  let L := (p-1)/2
  let k := 2*(p*h+L)
  let F := fun v : Nat => (2*v-X%2+p-1-X%p)/p
  let D0 := h*((List.range p).map (fun v => F (v+1))).sum+p*h*(h-1)+
              ((List.range L).map (fun v => F (v+1)+2*h)).sum
  let unit := fun y : Nat =>
    ((List.range (k/g)).map (fun v0 =>
      let v := v0+1
      let i := (X+2*p-(v*y)%(2*p))%(2*p)
      if i<=k-g*v then 1+(k-g*v-i)/(2*p) else 0)).sum
  (-(Int.ofNat m))*(2*(Int.ofNat D0)-Int.ofNat (unit 1)-Int.ofNat (unit (p+1)))

def contrast (p e h X : Nat) : Int :=
  let g := p^e
  let m := p*g
  let L := (p-1)/2
  let j := p*h+L
  let k := 2*j
  let eps := sign X
  let leading := -(Int.ofNat (p*p*L))*(choose (2*g-3) (2*h)-choose (2*g-3) (2*h-1))
                -(Int.ofNat (p*L))*eps*sign h*(choose (g-2) h-choose (g-2) (h-1))
  let higher := ((List.range (e-1)).map fun i =>
      let f := p^(i+1)
      let d := p*f
      inclusiveOdd m d d k-inclusiveOdd m d f k+
      inclusiveEven m d d j eps-inclusiveEven m d f j eps).sum
  rawcontrast p g h X-oddraw g k-evenraw g j eps+leading+higher

def finite (p e : Nat) : Bool :=
  let g := p^e
  let L := (p-1)/2
  let middle := (g-1)/2
  (List.range middle).all fun h0 =>
    let h := h0+1
    ((contrast p e h L == 0) == (h == middle)) &&
    ((contrast p e h (L+p) == 0) == (h == middle))

def outsideA (p k s r0 : Nat) : Nat :=
  ((List.range ((k-r0)/p+1)).map fun z =>
    let r := r0+p*z
    if r>k then 0 else
    if r%2==1 then (k-r+1)/2 else
    if s==0 then (k-r+2)/2 else (k-r)/2).sum

def outsideTail (p : Nat) : Bool :=
  (List.range ((p*p-p)/2)).all fun i =>
    let k := p+1+2*i
    (List.range 2).all fun s =>
      (List.range (p-1)).any fun r => outsideA p k s (r+1) % p != 0

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem outside3 : outsideTail 3 = true := by decide +kernel
#print axioms outside3
theorem outside5 : outsideTail 5 = true := by decide +kernel
#print axioms outside5

theorem tail3_1 : finite 3 1 = true := by decide +kernel
#print axioms tail3_1
theorem tail5_1 : finite 5 1 = true := by decide +kernel
#print axioms tail5_1
theorem tail7_1 : finite 7 1 = true := by decide +kernel
#print axioms tail7_1
theorem tail11_1 : finite 11 1 = true := by decide +kernel
#print axioms tail11_1
theorem tail13_1 : finite 13 1 = true := by decide +kernel
#print axioms tail13_1
theorem tail17_1 : finite 17 1 = true := by decide +kernel
#print axioms tail17_1
theorem tail3_2 : finite 3 2 = true := by decide +kernel
#print axioms tail3_2
theorem tail3_3 : finite 3 3 = true := by decide +kernel
#print axioms tail3_3
theorem tail5_2 : finite 5 2 = true := by decide +kernel
#print axioms tail5_2
end Order2p83
