import Std

/-! Exact integer checker for the interval dual certificates.
The common coefficient denominator is 10^11. All other denominators are
positive. Arithmetic uses cross-products, without rational normalization. -/
namespace ShiftForestCertInt23

def scale : Int := 100000000000

def choose (n k : Nat) : Nat :=
  if k > n then 0 else
    (List.range k).foldl (fun a i => a * (n-i) / (i+1)) 1

structure Row where
  j : Nat
  ln : Int
  ld : Int
  hn : Int
  hd : Int
  gn : Int
  gd : Int
  w : Int
  a : Int
  b : Int
  c : Int
  deriving Repr

-- h_jk(r)=r^j/(1+r)^k, represented by numerator and denominator.
def hPair (j k : Nat) (n d : Int) : Int × Int :=
  if j <= k then (n^j*d^(k-j),(n+d)^k)
  else (n^j,d^(j-k)*(n+d)^k)

def xnum (j k : Nat) (n d : Int) : Int :=
  ((k : Int)-(j : Int)+1)*n-((j : Int)-1)*d

-- Q(x)=(a+b*x-c*x^2)/scale; return Q*scale as a fraction.
def qPair (p : Row) (x d : Int) : Int × Int :=
  (p.a*d*d+p.b*x*d-p.c*x*x,d*d)

def leFrac (a b : Int × Int) : Bool := a.1*b.2 <= b.1*a.2

def checkK (p : Row) (k : Nat) : Bool :=
  let j := p.j
  let dcoef : Int := scale*(choose k j : Int)-p.w*(choose k (j-1) : Int)
                 -(scale-p.w)*(choose k (j+1) : Int)
  let hl := hPair j k p.ln p.ld
  let hh := hPair j k p.hn p.hd
  let pn : Int := j
  let pd : Int := (k : Int)-(j : Int)
  let hp := if dcoef < 0 && k > j && p.ln*pd < pn*p.ld && pn*p.hd < p.hn*pd
            then [hPair j k pn pd] else []
  let hs := [hl,hh] ++ hp
  let xl := xnum j k p.ln p.ld
  let xh := xnum j k p.hn p.hd
  let ql := qPair p xl p.ld
  let qh := qPair p xh p.hd
  let vc := 2*p.c
  let vb := p.b
  let qv := if p.c > 0 && ((vc*xl < vb*p.ld && vb*p.hd < vc*xh) ||
                           (vc*xh < vb*p.hd && vb*p.ld < vc*xl))
            then [(4*p.c*p.a+p.b*p.b,4*p.c)] else []
  let qs := [ql,qh] ++ qv
  hs.all (fun hv => qs.all (fun qv => leFrac qv (dcoef*hv.1,hv.2)))

def check (p : Row) : Bool :=
  p.j >= 2 && p.j <= 21 && p.ln > 0 && p.ld > 0 && p.hn > 0 && p.hd > 0 &&
  p.ln*p.hd < p.hn*p.ld && p.gn > 0 && p.gd > 0 &&
  p.w >= 0 && p.w <= scale && p.c >= 0 &&
  p.a*p.gd*p.hd*(2*p.hd+p.hn) >
      p.c*p.gn*p.hn*((p.j : Int)-1)*(p.hd+p.hn) &&
  (List.range (7*p.j-3)).all (checkK p)

-- A band cover is a consecutive list with exactly the specified rank, cap,
-- and endpoints; this checks the full partition, not just individual boxes.
def checkBand (j : Nat) (gn gd ln ld hn hd : Int) (rows : List Row) : Bool :=
  let rec go (n d : Int) : List Row -> Bool
    | [] => n*hd == hn*d
    | p::ps => p.j == j && p.gn*gd == gn*p.gd && p.ln*d == n*p.ld &&
                 p.hn*hd <= hn*p.hd && check p && go p.hn p.hd ps
  go ln ld rows

end ShiftForestCertInt23
