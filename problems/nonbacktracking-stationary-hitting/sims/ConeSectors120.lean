import Std

/- Exact finite certificate for the cubic cone sectors.
   Graph, p-adic Schur and polynomial-positivity arguments are analytic in
   q1-cone-balanced-complete-agent71.md.  This file checks the covering-vector
   constants, every retained profile's exact rational scalar formula and
   prime-valuation exclusion, and the valuation witnesses themselves. -/
namespace ConeSectors120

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
  X : Nat
  b : Nat
  a : Nat
  Y : Nat
  g : Nat
  v0 : Nat
  ell : Nat
  diagonal : Bool := false
  deriving Repr

def cases : List Case := [
  ⟨72,15,135,648,615,32,2,false⟩,
  ⟨60,15,251,1004,931,72,2,false⟩,
  ⟨80,20,227,908,844,63,2,false⟩,
  ⟨120,28,455,1950,1835,114,19,false⟩,
  ⟨196,38,703,3626,3482,143,2,false⟩,
  ⟨216,52,663,2754,2587,166,7,false⟩,
  ⟨260,65,767,3068,2869,198,5,true⟩,
  ⟨92,13,351,2484,2427,56,7,false⟩,
  ⟨156,31,930,4680,4483,196,7,false⟩,
  ⟨528,97,2619,14256,13765,490,3,true⟩,
  ⟨642,123,2870,14980,14421,558,5,false⟩,
  ⟨104,14,679,5044,4941,102,3,false⟩,
  ⟨112,14,467,3736,3670,65,3,false⟩,
  ⟨132,18,639,4686,4590,95,2,false⟩,
  ⟨648,87,3219,23976,23535,440,2,false⟩,
  ⟨70,29,87,210,169,40,5,false⟩,
  ⟨94,41,164,376,298,77,11,false⟩,
  ⟨176,76,171,396,318,77,11,false⟩,
  ⟨82,31,155,410,345,64,13,false⟩,
  ⟨98,35,140,392,337,54,2,false⟩,
  ⟨624,247,1159,2928,2463,464,7,false⟩,
  ⟨3588,2239,2239,3588,2187,1400,2,false⟩,
  ⟨2316,1563,1563,2316,1257,1058,3,false⟩,
  ⟨6503754,4706349,4706349,6503754,3098067,3405686,11,false⟩]

def checkCase (h : Case) : Bool := Id.run do
  let X : Rat := h.X; let Y : Rat := h.Y
  let a : Rat := h.a; let b : Rat := h.b; let v0 : Rat := h.v0
  let u := X-4; let t := 1/(X+Y); let f := X/(X+Y)
  let w := 1/(u+a+1); let v := 1/(v0+b+1)
  let eta := 1/(f/w+(1-f)/v)
  let Gi := 1/(1-t-w); let Go := 1/(1-t-v)
  let ci := 1/(1-2*w); let co := 1/(1-2*v); let c := 1/(1-w-v)
  let D := (1-t-w)*(w+t-2*t*eta/(1+eta))
  let U := (1-2*t)*t/(1+eta)+(w-t)^2
  let W := (1-2*t)*t/(1+eta)+(v-t)^2
  let Q := (1-t-w)*(f+(1-f)*w/(1-t))
  let L := Gi+X*ci+a*c; let lam := L-3*ci
  let go := Go+b*c+v0*co; let gi := lam-ci
  let ell := h.ell; let z0 := val ell go; let rr := val ell co
  let gamma := val ell c; let alpha := val ell ci; let lambda := val ell lam
  let m := min (val ell D) (min (val ell U) (val ell Q))
  let ex := 2*gamma-z0; let C := max (alpha + (if ell == 2 then 1 else 0)) lambda
  let j := m+alpha-C
  let common := primeOK ell && [go,co,c,ci,lam,D,U,Q,W,gi].all (valOK ell) &&
    h.X > 4 && h.X % 2 == 0 && h.b > 0 && h.a > 0 && h.a ≤ h.Y && h.b ≤ h.X &&
    h.X*h.a == h.Y*h.b && (h.X-4)*h.v0 == (h.a+1)*(h.b+1) &&
    h.v0 > 0 && h.g ≥ 2 && h.Y == h.v0+h.g+1 && z0 < rr
  return common && (if h.diagonal then
      val ell gi < min alpha ex && val ell D < -val ell gi
    else ex > C && val ell W < -2*z0+min rr (2*gamma+j))

-- Split into short closed computations; no native_decide or added axioms.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
 theorem finitePoles : cases.all checkCase = true := by decide +kernel

-- Radius-11 cover, exact integer coefficients.
def trial : List Nat := [10000000,9114399,7462753,5651057,4003915,2661414,
  1652471,946514,487355,213581,69459,9620]

def level (j : Nat) : Nat := if j == 0 then 1 else 3*2^(j-1)
def N : Nat := (trial.zipIdx.map (fun (a,j) => level j*a*a)).sum
def S : Nat := (trial.zipIdx.map (fun (a,j) => level j*a)).sum
def E : Nat := 3*N-2*((trial.zip trial.tail).zipIdx.map
  (fun ((a,b),j) => level (j+1)*a*b)).sum

theorem coverConstants : N = 2359416571524685 ∧ S = 1201558327 ∧ E = 585138707440395 := by decide
 theorem coverBound : 100*E < 27*N ∧ 27*S*S < 7511*(27*N-100*E) := by decide

#print axioms finitePoles
#print axioms coverConstants
#print axioms coverBound
end ConeSectors120
