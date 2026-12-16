import Std

namespace GaussianGap86
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def S : Nat := 1000000000000000
def H : Nat := 128
def cdiv (n d : Nat) : Nat := (n+d-1)/d
def mulUp (x y : Nat) : Nat := cdiv (x*y) S
def mulLo (x y : Nat) : Nat := x*y/S

def expUpper (i : Nat) : Nat :=
  let num := i*i
  let den := 128*H*H
  let (_,_,u) := (List.range 12).foldl (fun (lo,hi,s) j =>
    let k := j+1
    let l := lo*num/(den*k)
    let h := cdiv (hi*num) (den*k)
    (l,h,if k%2=1 then s-l else s+h)) (S,S,S)
  (List.range 6).foldl (fun v _ => mulUp v v) (min S u)

def grid : List Nat :=
  let C := 398942281*S/1000000000
  let (_,_,g) := (List.range (6*H)).foldl (fun (prev,tr,g) j =>
    let i := j+1
    let v := expUpper i
    let t := tr+prev+v
    let integral := cdiv t (2*H) + cdiv (i*S) (6*H^3)
    (v,t,min S (S/2 + mulUp C integral) :: g)) (S,0,[])
  g

def powAux : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, y => y
  | fuel+1, x, n, y =>
    if n=0 then y else
      powAux fuel (mulUp x x) (n/2) (if n%2=1 then mulUp y x else y)

def powUp (x n : Nat) : Nat := powAux 10 x n S

def meanNum (n : Nat) : Nat :=
  grid.foldl (fun sum f => sum + (S-powUp f n-powUp (S-f) n)) 0

/-- Upper and lower fixed point log series for ratios n/d in [1,2].
    The upper series includes one unit for the omitted positive tail. -/
def logUnit (n d : Nat) (up : Bool) : Nat :=
  let z := if up then cdiv ((n-d)*S) (n+d) else (n-d)*S/(n+d)
  let mul := if up then mulUp else mulLo
  let z2 := mul z z
  let (_,s) := (List.range 22).foldl (fun (term,s) j =>
    let v := if up then cdiv term (2*j+1) else term/(2*j+1)
    (mul term z2,s+v)) (z,0)
  2*s+(if up then 1 else 0)

def logInt (n : Nat) (up : Bool) : Nat :=
  let k := n.log2
  k*logUnit 2 1 up+logUnit n (2^k) up

def blockCheck (a b : Nat) : Bool :=
  let total := meanNum a
  let target := total+636*S*H/1000
  decide (2*logInt b true*H^2*S < target^2)

def blocks : List (Nat × Nat) := [
 (2,2),(5,5),(6,6),(7,7),(8,8),(9,9),(10,10),(11,11),(12,12),
 (13,14),(15,16),(17,18),(19,21),(22,25),(26,30),(31,37),(38,46),
 (47,58),(59,76),(77,102),(103,141),(142,202),(203,300),(301,464),
 (465,746),(747,999)]

/-- Exact coverage of the finite domain, except the separately analytic n=1,3,4. -/
theorem coverage : (List.range 1000).all (fun n =>
    if n=0 || n=1 || n=3 || n=4 then true
    else blocks.any (fun (a,b) => a≤n && n≤b)) = true := by decide +kernel

/-- Exact rational check that the bound on the normalization constant is valid. -/
def piLo : Rat := 314159265/100000000
def piHi : Rat := 314159266/100000000

def atanPartial (z : Rat) (n : Nat) : Rat :=
  (List.range n).foldl (fun s j =>
    s + (if j%2=0 then 1 else -1)*z^(2*j+1)/((2*j+1 : Nat) : Rat)) 0

def atanLo (z : Rat) : Rat := atanPartial z 16
def atanHi (z : Rat) : Rat := atanPartial z 17

theorem piInterval :
  piLo < 16*atanLo (1/5)-4*atanHi (1/239) ∧
  16*atanHi (1/5)-4*atanLo (1/239) < piHi := by decide +kernel

theorem normalizer : 1 < 2*piLo*(398942281/1000000000 : Rat)^2 := by decide +kernel
theorem logRemainder : 18*S < 8*45*3^45 := by decide +kernel

/-- n=3 exceeds 0.636; n=4 falls below it, using the elementary orthant formula
    and the first three positive terms of the arcsine series. -/
def sqrtPiLo : Rat := 1772453849/1000000000
def sqrtPiHi : Rat := 1772453854/1000000000
def gap : Rat := 636/1000

def arcLo : Rat := 1/3 + (1/3 : Rat)^3/6 + 3*(1/3 : Rat)^5/40

def mu4Lo : Rat := (6/sqrtPiHi)*(1/4+arcLo/(2*piHi))

theorem smallConstants :
    sqrtPiLo^2 < piLo ∧ piHi < sqrtPiHi^2 ∧
    (gap+3/(2*sqrtPiLo))^2 < 2*(logInt 3 false : Rat)/(S : Rat) ∧
    2*(logInt 4 true : Rat)/(S : Rat) < (gap+mu4Lo)^2 := by decide +kernel

def fac (n : Nat) : Nat := (List.range n).foldl (fun p j => p*(j+1)) 1

def expLo (x : Rat) : Rat :=
  (List.range 18).foldl (fun sum k => sum + x^k/((fac k : Nat) : Rat)) 0

def t0 : Rat := 37/10
def delta : Rat := 127/200

def x0 : Rat := t0-delta

def sqrt2PiHi : Rat := 2506628278/1000000000

theorem tailConstants :
    t0^2 < 2*(logInt 1000 false : Rat)/(S : Rat) ∧
    delta*x0 > 1 ∧ delta < gap ∧ 2*piHi < sqrt2PiHi^2 ∧
    sqrt2PiHi*(1+x0^2) < expLo (delta*t0-delta^2/2)*x0 := by decide +kernel

-- The all-block proof below uses kernel reduction of exact natural arithmetic.
-- No native_decide or floating point.
theorem finiteBlocks : blocks.all (fun (a,b) => blockCheck a b) = true := by decide +kernel

#print axioms coverage
#print axioms piInterval
#print axioms normalizer
#print axioms logRemainder
#print axioms smallConstants
#print axioms tailConstants
#print axioms finiteBlocks
end GaussianGap86
