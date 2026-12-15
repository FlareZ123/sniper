import Std

/-! Independent integer checker for the all-order shift interval [1,21/20].
The real-variable reduction from these finite checks is in the manuscript. -/
namespace ForestBandCert115

def scale : Int := 100000000000

def choose (n k : Nat) : Nat :=
  if k > n then 0 else (List.range k).foldl (fun a i => a * (n-i) / (i+1)) 1

def nmax (j : Nat) : Nat := (143*j-60)/20

def hPair (j k : Nat) (n d : Int) : Int × Int :=
  if j <= k then (n^j*d^(k-j),(n+d)^k)
  else (n^j,d^(j-k)*(n+d)^k)

def hCandidates (j k : Nat) (lo hi den : Int) : List (Int × Int) :=
  let pd : Int := (k : Int)-(j : Int)
  let pn : Int := j
  [hPair j k lo den,hPair j k hi den] ++
  (if k > j && lo*pd < pn*den && pn*den < hi*pd then [hPair j k pn pd] else [])

-- Endpoint values of D_s at s=1 and 21/20, multiplied by 420*scale.
def dCandidates (j k : Nat) (w : Int) : List Int :=
  let p : Int := choose k (j-1)
  let m : Int := choose k j
  let n : Int := choose k (j+1)
  [420*(scale*m-w*p-(scale-w)*n),420*scale*m-441*w*p-400*(scale-w)*n]

def xnum (j k : Nat) (r d : Int) : Int := ((k : Int)-(j : Int)+1)*r-((j : Int)-1)*d

structure CentralRow where
  j : Nat
  depth : Nat
  index : Nat
  w : Int
  a : Int
  b : Int
  c : Int
  deriving Repr

def denom (p : CentralRow) : Int := 21*2^p.depth

def low (p : CentralRow) : Int := 3*2^p.depth+25*(p.index : Int)

def high (p : CentralRow) : Int := low p+25

def cq (p : CentralRow) (x dx : Int) : Int :=
  4*(p.a*denom p*denom p+p.b*x*denom p-p.c*x*x)+p.c*dx*dx

def centralK (p : CentralRow) (k : Nat) : Bool :=
  let j := p.j
  let d := denom p
  let xl := xnum j k (low p) d
  let xh := xnum j k (high p) d
  let ql := cq p xl (xh-xl)
  let qh := cq p xh (xh-xl)
  (dCandidates j k p.w).all (fun dn =>
    (hCandidates j k (low p) (high p) d).all (fun h =>
      420*ql*h.2 <= 4*d*d*dn*h.1 && 420*qh*h.2 <= 4*d*d*dn*h.1))

def central (p : CentralRow) : Bool :=
  p.j >= 2 && p.j <= 21 && p.depth <= 20 && p.index < 2^p.depth &&
  p.w >= 0 && p.w <= scale && p.c >= 0 &&
  p.a*denom p*(2*denom p+high p) >
    2*p.c*high p*((p.j : Int)-1)*(denom p+high p) &&
  (List.range (nmax p.j+1)).all (centralK p)

-- Normalize dyadic interval endpoints to a common denominator 2^20.
def cover (j : Nat) (rows : List CentralRow) : Bool :=
  let rec go (pos : Nat) : List CentralRow → Bool
    | [] => pos == 2^20
    | p::ps => p.j == j && p.depth <= 20 && p.index*2^(20-p.depth) == pos &&
                central p && go ((p.index+1)*2^(20-p.depth)) ps
  go 0 rows

structure UpperRow where
  j : Nat
  w : Int
  a : Int
  b : Int
  c : Int
  deriving Repr

-- The global interval for mu is [525*j/328,20*(j-1)/11]; d=7216
-- also accommodates its midpoint, used as the quadratic center.
def ud : Int := 7216

def ml (j : Nat) : Int := 11550*(j : Int)

def mh (j : Nat) : Int := 13120*((j : Int)-1)

def center (j : Nat) : Int := 5775*(j : Int)+6560*((j : Int)-1)

def uq (p : UpperRow) (x : Int) : Int := p.a*ud*ud+p.b*x*ud-p.c*x*x

def upperK (p : UpperRow) (k : Nat) : Bool :=
  let x := (k : Int)*ud-center p.j
  let q := uq p x
  (dCandidates p.j k p.w).all (fun dn =>
    (hCandidates p.j k 11 12 9).all (fun h => 420*q*h.2 <= ud*ud*dn*h.1))

def upperBudget (p : UpperRow) (mu : Int) : Bool :=
  5*uq p (mu-center p.j) > 3*p.c*mu*ud

def upper (p : UpperRow) : Bool :=
  p.j >= 9 && p.j < 81 && p.w >= 0 && p.w <= scale && p.c >= 0 &&
  upperBudget p (ml p.j) && upperBudget p (mh p.j) &&
  (List.range (nmax p.j+1)).all (upperK p)

-- Exhaustiveness of the two finite rank ranges, and empty upper intervals 2..8.
theorem lowerUpperEmpty : (List.range 7).all (fun k => mh (k+2) <= ml (k+2)) = true := by decide +kernel
#print axioms lowerUpperEmpty

end ForestBandCert115
