import Std
namespace Order2pOutside83

def sign (n : Nat) : Int := if n%2==0 then 1 else -1

def choose (n k : Nat) : Int :=
  if k > n then 0 else
    Int.ofNat ((List.range (min k (n-k))).foldl (fun a i => a*(n-i)/(i+1)) 1)

def signedBinomSum (n L : Nat) (f : Nat → Int) : Int :=
  ((List.range (L+1)).foldl (fun (a,s) l =>
    (a*(n-l)/(l+1),s+sign l * Int.ofNat a * f l)) (1,0)).2

def first (f T : Nat) : Nat := if T%f==0 then f else T%f

def countRes (f N T : Nat) : Nat :=
  let r := first f T
  if r<=N then (N-r)/f+1 else 0

def oddraw (f k T : Nat) : Int :=
  let r : Int := Int.ofNat (first f T)
  let v : Int := Int.ofNat (countRes f k T)
  let K : Int := Int.ofNat k
  let F : Int := Int.ofNat f
  let tri := if T%f==0 then K*(K+1)/2 else 0
  (-F)*(tri-v*(K-r+1)+F*v*(v-1)/2)

def evenraw (f j T : Nat) (eps : Int) : Int :=
  let r := (T*((f+1)/2))%f
  (-eps)*Int.ofNat f*(Int.ofNat (if T%f==0 then j else 0)-Int.ofNat (countRes f j r))

def inclusiveOdd (m d f k x : Nat) : Int :=
  if f==1 then 0 else signedBinomSum (2*m/d) ((k-1)/d) (fun l => oddraw f (k-d*l) x)

def inclusiveEven (m d f j x : Nat) : Int :=
  if f==1 then 0 else signedBinomSum (m/d) ((j-1)/d) (fun l => evenraw f (j-d*l) x (sign x))

def rawcontrast (p g k x : Nat) : Int :=
  let m := p*g
  let R := x%g
  let unit := fun y : Nat =>
    ((List.range ((k-R)/g+1)).map (fun v =>
      let r := R+g*v
      let i := (((Int.ofNat x-Int.ofNat (r*y))/Int.ofNat g)%(Int.ofNat (2*p))).toNat
      if r<=k && i<=k-r then 1+(k-r-i)/(2*p) else 0)).sum
  Int.ofNat (m*(unit 1+unit (m+1)))

def leading (p g h off x : Nat) : Int :=
  let c0 : Int := Int.ofNat ((p-1)*(p+2)/2)
  let c1 : Int := Int.ofNat ((p-1)*(p-2)/2)
  let a := choose (2*g-3) (2*h-1)
  let b := choose (2*g-3) (2*h-2)
  Int.ofNat p*(if off==2 then c1*a-c0*b else c0*a-c1*b)
    -sign (x+h-1)*Int.ofNat (p*(p-1))*choose (g-2) (h-1)

def contrast (p e h off x : Nat) : Int :=
  let g := p^e
  let m := p*g
  let k := 2*p*h-off
  let j := k/2
  let higher := ((List.range (e-1)).map fun i =>
      let f := p^(i+1)
      let d := p*f
      inclusiveOdd m d d k x-inclusiveOdd m d f k x+
      inclusiveEven m d d j x-inclusiveEven m d f j x).sum
  rawcontrast p g k x-oddraw g k x-evenraw g j x (sign x)+leading p g h off x+higher

def finite (p e : Nat) : Bool :=
  let g := p^e
  let m := p*g
  (List.range (e-1)).all fun v0 =>
    let v := v0+1
    let b := g/p^v
    (List.range (((g-1)/2)/b)).all fun h0 =>
      let h := b*(h0+1)
      (List.range (p-1)).all fun t0 =>
        let x := p^v*(t0+1)
        contrast p e h 0 x != 0 && contrast p e h 2 x != 0 &&
        contrast p e h 0 (x+m) != 0 && contrast p e h 2 (x+m) != 0

/-- An odd divisor of twice an integer divides the integer. -/
theorem odd_div_two (p L s q : Int) (hp : p=2*L+1) (he : 2*s=p*q) :
    s=p*(s-L*q) := by grind

/-- The order-p odd leading contrast cannot vanish at k=2ph-2. -/
theorem leading_nonzero (p g h a : Int) (hp : 3<=p) (hg : g=p*a) :
    Not ((p-2)*g+2-2*p*h = 0) := by
  intro he
  have hdiv : p*((p-2)*a-2*h) = -2 := by grind
  by_cases hh : (p-2)*a-2*h >= 0
  · have := Int.mul_nonneg (by omega : 0<=p) hh
    omega
  · have hb : (p-2)*a-2*h <= -1 := by omega
    have hl := Int.mul_le_mul_of_nonneg_left hb (by omega : 0<=p)
    omega

set_option maxRecDepth 100000
set_option maxHeartbeats 0
#print axioms odd_div_two
#print axioms leading_nonzero
theorem tail3_2 : finite 3 2 = true := by decide +kernel
#print axioms tail3_2
theorem tail3_3 : finite 3 3 = true := by decide +kernel
#print axioms tail3_3
theorem tail3_4 : finite 3 4 = true := by decide +kernel
#print axioms tail3_4
theorem tail5_2 : finite 5 2 = true := by decide +kernel
#print axioms tail5_2
theorem tail7_2 : finite 7 2 = true := by decide +kernel
#print axioms tail7_2
end Order2pOutside83
