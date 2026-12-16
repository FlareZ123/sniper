import Std

/-! Exact integer checker for the uniform-gamma=2 small-rank dual certificate.
Adapted from the binomial-fiber idea of A23; independent interval method:
quadratic interpolation error is C (x_u-x_l)^2/4, so only endpoint
quadratics need checking. All fractions below have positive denominators.
The real-variable reduction is proved in the accompanying manuscript. -/
namespace UniformForestCert115

def scale : Int := 100000000000

def choose (n k : Nat) : Nat :=
  if k > n then 0 else
    (List.range k).foldl (fun a i => a * (n-i) / (i+1)) 1

structure Row where
  j : Nat
  l : Nat
  u : Nat
  w : Int
  a : Int
  b : Int
  c : Int
  deriving Repr

-- All boxes have r endpoints (48+17 l)/240 and (48+17 u)/240,
-- with 0<=l<u<=16, covering [1/5,4/3].
def den : Int := 240

def rnum (i : Nat) : Int := 48+17*(i : Int)

def hPair (j k : Nat) (n d : Int) : Int × Int :=
  if j <= k then (n^j*d^(k-j),(n+d)^k)
  else (n^j,d^(j-k)*(n+d)^k)

def xnum (j k : Nat) (n d : Int) : Int :=
  ((k : Int)-(j : Int)+1)*n-((j : Int)-1)*d

def qNum (p : Row) (x dl : Int) : Int :=
  4*(p.a*den*den+p.b*x*den-p.c*x*x)+p.c*dl*dl

def checkK (p : Row) (k : Nat) : Bool :=
  let j := p.j
  let dcoef : Int := scale*(choose k j : Int)-p.w*(choose k (j-1) : Int)
                 -(scale-p.w)*(choose k (j+1) : Int)
  let lo := rnum p.l
  let hi := rnum p.u
  let hl := hPair j k lo den
  let hh := hPair j k hi den
  let pn : Int := j
  let pd : Int := (k : Int)-(j : Int)
  let hp := if k > j && lo*pd < pn*den && pn*den < hi*pd
            then [hPair j k pn pd] else []
  let hs := [hl,hh] ++ hp
  let xl := xnum j k lo den
  let xh := xnum j k hi den
  let dl := xh-xl
  let ql := qNum p xl dl
  let qh := qNum p xh dl
  hs.all (fun hv => ql*hv.2 <= 4*den*den*dcoef*hv.1 &&
                    qh*hv.2 <= 4*den*den*dcoef*hv.1)

def check (p : Row) : Bool :=
  p.j >= 2 && p.j <= 21 && p.l < p.u && p.u <= 16 &&
  p.w >= 0 && p.w <= scale && p.c >= 0 &&
  p.a*den*(2*den+rnum p.u) > p.c*2*rnum p.u*((p.j : Int)-1)*(den+rnum p.u) &&
  (List.range (7*p.j-3)).all (checkK p)

def checkRank (j : Nat) (rows : List Row) : Bool :=
  let rec go (l : Nat) : List Row -> Bool
    | [] => l == 16
    | p::ps => p.j == j && p.l == l && check p && go p.u ps
  go 0 rows

end UniformForestCert115
