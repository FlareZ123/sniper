import Std

namespace GaussianVariance86
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def S : Nat := 1000000000000000
def H : Nat := 128
def cdiv (n d : Nat) : Nat := (n+d-1)/d
def mulUp (x y : Nat) : Nat := cdiv (x*y) S
def mulLo (x y : Nat) : Nat := x*y/S

/-- Integer lower and upper bounds on S exp(-(i/H)^2/2), i <= 6H.
    Odd/even alternating polynomials at z=(i/H)^2/128, then six squarings. -/
def expBounds (i : Nat) : Nat × Nat :=
  let num := i*i
  let den := 128*H*H
  let (_,_,l,_,u) := (List.range 13).foldl (fun (lo,hi,l,u,up) j =>
    let k := j+1
    let a := lo*num/(den*k)
    let b := cdiv (hi*num) (den*k)
    let l' : Int := if k%2=1 then l-b else l+a
    let u' : Int := if k%2=1 then u-a else u+b
    (a,b,l',u',if k=12 then u'.toNat else up))
    (S,S,(S:Int),(S:Int),S)
  (List.range 6).foldl (fun (a,b) _ => (mulLo a a,mulUp b b)) (min S l.toNat,min S u)

/-- CDF bounds at i/H, in reverse order, including both endpoints. -/
def grid : List (Nat × Nat) :=
  let cLo := 398942279*S/1000000000
  let cHi := 398942281*S/1000000000
  let (_,_,_,_,g) := (List.range (6*H)).foldl (fun (pl,pu,tl,tu,g) j =>
    let i := j+1
    let (a,b) := expBounds i
    let tl' := tl+pl+a
    let tu' := tu+pu+b
    let err := cdiv (i*S) (6*H^3)
    let l := S/2 + mulLo cLo (tl'/(2*H)-err)
    let u := min S (S/2 + mulUp cHi (cdiv tu' (2*H)+err))
    (a,b,tl',tu',(l,u)::g)) (S,S,0,0,[(S/2,S/2)])
  g

def powBound (up : Bool) (x n : Nat) : Nat :=
  (List.range n).foldl (fun v _ => if up then mulUp v x else mulLo v x) S

def meanLoNum (n : Nat) : Nat :=
  grid.dropLast.foldl (fun sum (_,u) => sum + (S-powBound true u n-powBound true (S-u) n)) 0

def meanHiNum (n : Nat) : Nat :=
  grid.tail.foldl (fun sum (l,_) => sum + (S-powBound false l n-powBound false (S-l) n)) 0 + H*S/1000000

def secondLoNum (n : Nat) : Nat :=
  ((grid.dropLast.reverse).zipIdx).foldl (fun sum ((_,u),j) =>
    sum+(2*j+1)*(S-powBound true u n+powBound false (S-u) n)) 0

def piLo : Nat := 314159265
def piHi : Nat := 314159266
def piScale : Nat := 100000000

/-- mu upper denominator H*S; second-moment lower denominator H^2*S.
    Test secondLo - (2/piLo)*meanHi^2 > 4/5. -/
def varianceCheck (n : Nat) : Bool :=
  decide (5*piLo*secondLoNum n*S > 4*piLo*H^2*S^2 + 10*piScale*(meanHiNum n)^2)

theorem finiteVariance : (List.range 7).all (fun j => varianceCheck (j+3)) = true := by decide +kernel

/-- For n >= 10 use monotonicity of the mean and second moment >= mean squared. -/
theorem tailVariance : 5*(piLo-2*piScale)*(meanLoNum 10)^2 > 4*piLo*H^2*S^2 := by decide +kernel

def atanPartial (z : Rat) (n : Nat) : Rat :=
  (List.range n).foldl (fun s j =>
    s + (if j%2=0 then 1 else -1)*z^(2*j+1)/((2*j+1:Nat):Rat)) 0

theorem piInterval :
  (piLo:Rat)/piScale < 16*atanPartial (1/5) 16-4*atanPartial (1/239) 17 ∧
  16*atanPartial (1/5) 17-4*atanPartial (1/239) 16 < (piHi:Rat)/piScale := by decide +kernel

theorem normalizer :
  2*((piHi:Rat)/piScale)*(398942279/1000000000:Rat)^2 < 1 ∧
  1 < 2*((piLo:Rat)/piScale)*(398942281/1000000000:Rat)^2 := by decide +kernel

theorem segmentMargin : piHi^2 < 10*piScale^2 := by decide +kernel

theorem meanTailMargin : (10:Rat)*(2/5:Rat)^18 < 1/1000000 := by decide +kernel

#print axioms finiteVariance
#print axioms tailVariance
#print axioms piInterval
#print axioms normalizer
#print axioms segmentMargin
#print axioms meanTailMargin

end GaussianVariance86
