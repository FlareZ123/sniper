import Std

/- Exact finite certificate for the balanced cubic cone obstruction.
   Graph, p-adic Schur and polynomial-positivity arguments are analytic in
   q1-cone-balanced-complete-agent71.md.  This file checks the covering-vector
   constants, every retained profile's exact rational scalar formula and
   prime-valuation exclusion, and the valuation witnesses themselves. -/
namespace ConeBalanced71

-- A factor exponent, with a large fuel bound and a separate exact witness.
def ord (p : Nat) : Nat → Nat → Nat
  | 0, _ => 0
  | n+1, a => if a != 0 && a % p == 0 then 1 + ord p n (a / p) else 0

def ordOK (p n : Nat) : Bool :=
  let k := ord p 256 n
  n % (p^k) == 0 && n % (p^(k+1)) != 0

def val (p : Nat) (x : Rat) : Int :=
  (ord p 256 x.num.natAbs : Int) - (ord p 256 x.den : Int)

def valOK (p : Nat) (x : Rat) : Bool := ordOK p x.num.natAbs && ordOK p x.den

def primeOK (p : Nat) : Bool :=
  p ≥ 2 && (List.range (p-2)).all (fun n => p % (n+2) != 0)

structure Case where
  r : Nat
  s : Nat
  z : Nat
  ell : Nat
  diagonal : Bool := false
  deriving Repr

def cases : List Case := [
  ⟨22,9,2,5,false⟩, ⟨25,3,209,7,false⟩, ⟨27,7,579,13,false⟩,
  ⟨27,20,2,2,false⟩, ⟨32,7,5,7,false⟩, ⟨33,7,502,2,true⟩,
  ⟨34,23,2,3,false⟩, ⟨36,19,4568,2,false⟩, ⟨37,3,142,1229,false⟩,
  ⟨39,23,76,3,false⟩, ⟨46,7,107,5,false⟩, ⟨49,17,25,2,false⟩,
  ⟨59,27,1,2,false⟩, ⟨83,31,1,41,false⟩, ⟨93,5,1,2,true⟩,
  ⟨94,43,8,2,false⟩, ⟨111,29,1,37,false⟩, ⟨222,107,8,2,false⟩,
  ⟨275,199,43,11,false⟩, ⟨411,251,1,2,false⟩,
  ⟨445,83,3,5,false⟩, ⟨445,288,3,5,false⟩, ⟨473,255,2,5,false⟩,
  ⟨599,274,1,2,false⟩, ⟨647,169,1,5,false⟩, ⟨822,605,8,2,false⟩,
  ⟨899,564,1,3,false⟩, ⟨953,582,1,2,false⟩, ⟨1039,171,1,3,false⟩]

-- The literal integer parametrization of the balanced degree classes.
def checkCase (h : Case) : Bool := Id.run do
  let r := h.r; let s := h.s; let k := if r % 2 == 0 then 1 else 2
  let un := k*r*r*h.z; let pn := k*r*s*h.z; let vn := k*s*s*h.z
  let xn := un+4
  let u : Rat := un; let p : Rat := pn; let v0 : Rat := vn; let X : Rat := xn
  let t := 1/(2*X); let w := 1/(u+p); let v := 1/(v0+p)
  let eta := 2/(u+2*p+v0)
  let Gi := 1/(1-t-w); let Go := 1/(1-t-v)
  let ci := 1/(1-2*w); let co := 1/(1-2*v); let c := 1/(1-w-v)
  let D := (1-t-w)*(w+t-2*t*eta/(1+eta))
  let U := (1-2*t)*t/(1+eta)+(w-t)^2
  let W := (1-2*t)*t/(1+eta)+(v-t)^2
  let Q := (1-t-w)*(1+w/(1-t))/2
  let L := Gi+X*ci+(p-1)*c; let lam := L-3*ci
  let go := Go+(p-1)*c+v0*co; let gi := lam-ci
  let ell := h.ell; let z0 := val ell go; let rr := val ell co
  let gamma := val ell c; let alpha := val ell ci; let lambda := val ell lam
  let m := min (val ell D) (min (val ell U) (val ell Q))
  let ex := 2*gamma-z0; let C := max (alpha + (if ell == 2 then 1 else 0)) lambda
  let j := m+alpha-C
  let common := primeOK ell && [go,co,c,ci,lam,D,U,Q,W,gi].all (valOK ell) &&
    r > s && s > 0 && h.z > 0 && Nat.gcd r s == 1 && r ≥ 21 &&
    un*vn == pn*pn && un % 2 == 0 && 21*(pn-1)>xn && 4*(pn-1)<3*xn &&
    xn<10000000 && z0 < rr && (p-1)*c == p
  return common && (if h.diagonal then
      val ell gi < min alpha ex && val ell D < -val ell gi
    else ex > C && val ell W < -2*z0+min rr (2*gamma+j))

-- Split into short closed computations; no native_decide or added axioms.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
 theorem finitePoles : cases.all checkCase = true := by decide +kernel

-- Integer radius-21 covering trial, with exact weighted-level sums.
def trial : List Nat := [100000,93343,80694,66313,52502,40356,30256,22188,
  15942,11231,7758,5251,3477,2248,1413,859,501,276,141,63,23,5]

def level (j : Nat) : Nat := if j == 0 then 1 else 3*2^(j-1)
def N : Nat := (trial.zipIdx.map (fun (a,j) => level j*a*a)).sum
def S : Nat := (trial.zipIdx.map (fun (a,j) => level j*a)).sum
def E : Nat := 3*N-2*((trial.zip trial.tail).zipIdx.map
  (fun ((a,b),j) => level (j+1)*a*b)).sum

theorem coverConstants : N = 1099536543175 ∧ S = 441157117 ∧ E = 215697296109 := by decide
 theorem coverBound : 5*E < N ∧ S*S < 10000000*(N-5*E) := by decide

#print axioms finitePoles
#print axioms coverConstants
#print axioms coverBound
end ConeBalanced71
