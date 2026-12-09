import Std

/-! Independent integer certificate for the zeros of the Mellin denominator.
The analytic polynomial tail, derivative bounds and contour interpretation are
proved in the companion manuscript. This file kernel-checks the polynomial
coefficient generation, integer evaluation, contour margin and winding,
as well as the rational error estimates. -/
namespace ReuleauxMellin

def Q : Int := 10^50
def S : Int := 141421356237309504880168872420969807856967187537694

theorem sqrt_bracket : S*S ≤ 2*Q*Q ∧ 2*Q*Q < (S+1)*(S+1) := by decide +kernel

def factorial (n : Nat) : Nat := (List.range n).foldl (fun a k => a*(k+1)) 1

def rising (n : Nat) : Nat := (List.range n).foldl (fun a k => a*(2*k+5)) 1

def commonDen (N : Nat) : Nat := 4^(N-1)*factorial (N-1)

def polyStep (xs : List Int) : List Int :=
  List.zipWith (· - ·) (List.zipWith (· - ·) (xs ++ [0,0]) (0::xs ++ [0])) (0::0::xs)

def pad (xs : List Int) (n : Nat) : List Int := xs ++ List.replicate (n-xs.length) 0

/-- Exact common-denominator numerators of the truncated unscaled binomial polynomial. -/
def numerators (N : Nat) : List Int :=
  let D := commonDen N
  let (_, ps) := (List.range N).foldl (fun (ts,ps) n =>
    let c := Int.ofNat (rising n * (D / (4^n * factorial n)))
    (polyStep ts,List.zipWith (· + ·) ps (pad (ts.map (c*·)) (2*N-1))))
    ([1],List.replicate (2*N-1) 0)
  ps

def scaledCoeffs (N : Nat) : List Int :=
  (numerators N).map (fun c => c*S / (8*Int.ofNat (commonDen N)))

-- Fixed-point complex arithmetic: exact integer rounding at the scale Q.
def term (c k m sign a b d : Int) (deriv : Bool) : Int × Int :=
  let x := d*k+sign*a
  let y := sign*b
  let den := x*x+y*y
  if deriv then
    (m*((-sign*c*d*d*(x*x-y*y))/(den*den)),m*((2*sign*c*d*d*x*y)/(den*den)))
  else
    (m*(c*d*x/den),m*((-c*d*y)/den))

def addC (x y : Int × Int) : Int × Int := (x.1+y.1,x.2+y.2)

def evalG (cs : List Int) (a b d : Int) (deriv : Bool) : Int × Int :=
  let (x,y) := (cs.zipIdx).foldl (fun acc (c,j) =>
    let j := Int.ofNat j
    addC acc (addC (term c (j+3) 2 1 a b d deriv)
      (addC (term c (j+4) 1 1 a b d deriv)
        (addC (term c (j+1) 1 (-1) a b d deriv) (term c (j+2) 2 (-1) a b d deriv))))) (0,0)
  if deriv then (Q-9*x/16,(-9*y)/16) else (Q*a/d-9*x/16,Q*b/d-9*y/16)

def cross (z w : Int × Int) : Int :=
  let det := z.1*w.2-z.2*w.1
  if z.2 ≤ 0 ∧ 0 < w.2 ∧ 0 < det then 1
  else if w.2 ≤ 0 ∧ 0 < z.2 ∧ det < 0 then -1 else 0

def edgePoint (edge i : Nat) : Int × Int :=
  let i := Int.ofNat i
  if edge == 0 then (5+2*i,-400)
  else if edge == 1 then (75,-400+2*i)
  else if edge == 2 then (75-2*i,400)
  else (5,400-2*i)

def edgeLen (edge : Nat) : Nat := if edge % 2 == 0 then 35 else 400

def margin (z : Int × Int) : Bool := decide (4 * Int.ofNat (max z.1.natAbs z.2.natAbs) > Q)

def segmentData (cs : List Int) (edge start len : Nat) : Bool × Int :=
  let zs := (List.range (len+1)).map (fun j =>
    let (a,b) := edgePoint edge (start+j)
    evalG cs a b 100 false)
  (zs.all margin, (List.zipWith cross zs zs.tail).foldl (·+·) 0)

-- Rational arithmetic bounds, including the tail and integer rounding ledger.
def W : Rat := 2/(305/100)+1/(405/100)+1/(25/100)+2/(125/100)
def W1 : Rat := 2/(305/100)^2+1/(405/100)^2+1/(25/100)^2+2/(125/100)^2
def W2 : Rat := 4/(343/100)^3+2/(443/100)^3+2/(56/100)^3+4/(156/100)^3

theorem strip_bounds : (9/16 : Rat)*W<4 ∧ 1+(9/16 : Rat)*W1<11 ∧ (9/16 : Rat)*W2<10 := by
  unfold W W1 W2; decide +kernel

def rounding : Rat := 8*((2^100 : Rat)/8+159)/(10^50) + (12*159+4)/(10^50)
def tail (N : Nat) : Rat := (2*(N:Rat)^2+8*(N:Rat)+12)/2^N

theorem err_bounds : 8*tail 24+rounding < (1/1000 : Rat) ∧
    8*tail 80+rounding < (1/10^18 : Rat) := by
  unfold tail rounding; decide +kernel

theorem margins : (11/50 : Rat)+2/1000<1/4 ∧
    (1/10^14 : Rat)+1/10^18+5*(1/10^12)^2 < 1/10^12 := by decide +kernel

-- All 870 segments are covered once; adjacent chunks share endpoints.
def chunks : List (Nat × Nat × Nat) :=
  [(0,0,35), (1,0,40), (1,40,40), (1,80,40), (1,120,40), (1,160,40), (1,200,40), (1,240,40), (1,280,40), (1,320,40), (1,360,40), (2,0,35), (3,0,40), (3,40,40), (3,80,40), (3,120,40), (3,160,40), (3,200,40), (3,240,40), (3,280,40), (3,320,40), (3,360,40)]

def chunkEdges : List (Nat × Nat) := chunks.flatMap fun (edge,start,len) =>
  (List.range len).map fun i => (edge,start+i)

def fullEdges : List (Nat × Nat) := (List.range 4).flatMap fun edge =>
  (List.range (edgeLen edge)).map fun i => (edge,i)

theorem coverage : chunkEdges = fullEdges := by decide +kernel

theorem exact_denominators :
    ((List.range 24).all fun n => commonDen 24 % (4^n*factorial n) == 0) = true ∧
    ((List.range 80).all fun n => commonDen 80 % (4^n*factorial n) == 0) = true := by decide +kernel

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem chunk0 : segmentData (scaledCoeffs 24) 0 0 35 = (true,0) := by decide +kernel
theorem chunk1 : segmentData (scaledCoeffs 24) 1 0 40 = (true,0) := by decide +kernel
theorem chunk2 : segmentData (scaledCoeffs 24) 1 40 40 = (true,0) := by decide +kernel
theorem chunk3 : segmentData (scaledCoeffs 24) 1 80 40 = (true,0) := by decide +kernel
theorem chunk4 : segmentData (scaledCoeffs 24) 1 120 40 = (true,0) := by decide +kernel
theorem chunk5 : segmentData (scaledCoeffs 24) 1 160 40 = (true,1) := by decide +kernel
theorem chunk6 : segmentData (scaledCoeffs 24) 1 200 40 = (true,1) := by decide +kernel
theorem chunk7 : segmentData (scaledCoeffs 24) 1 240 40 = (true,0) := by decide +kernel
theorem chunk8 : segmentData (scaledCoeffs 24) 1 280 40 = (true,0) := by decide +kernel
theorem chunk9 : segmentData (scaledCoeffs 24) 1 320 40 = (true,0) := by decide +kernel
theorem chunk10 : segmentData (scaledCoeffs 24) 1 360 40 = (true,0) := by decide +kernel
theorem chunk11 : segmentData (scaledCoeffs 24) 2 0 35 = (true,0) := by decide +kernel
theorem chunk12 : segmentData (scaledCoeffs 24) 3 0 40 = (true,0) := by decide +kernel
theorem chunk13 : segmentData (scaledCoeffs 24) 3 40 40 = (true,0) := by decide +kernel
theorem chunk14 : segmentData (scaledCoeffs 24) 3 80 40 = (true,0) := by decide +kernel
theorem chunk15 : segmentData (scaledCoeffs 24) 3 120 40 = (true,0) := by decide +kernel
theorem chunk16 : segmentData (scaledCoeffs 24) 3 160 40 = (true,0) := by decide +kernel
theorem chunk17 : segmentData (scaledCoeffs 24) 3 200 40 = (true,0) := by decide +kernel
theorem chunk18 : segmentData (scaledCoeffs 24) 3 240 40 = (true,0) := by decide +kernel
theorem chunk19 : segmentData (scaledCoeffs 24) 3 280 40 = (true,0) := by decide +kernel
theorem chunk20 : segmentData (scaledCoeffs 24) 3 320 40 = (true,0) := by decide +kernel
theorem chunk21 : segmentData (scaledCoeffs 24) 3 360 40 = (true,0) := by decide +kernel

def contourData : List (Bool × Int) := chunks.map (fun (e,s,n) => segmentData (scaledCoeffs 24) e s n)

theorem contourData_exact : contourData = [(true,0), (true,0), (true,0), (true,0), (true,0), (true,1), (true,1), (true,0), (true,0), (true,0), (true,0), (true,0), (true,0), (true,0), (true,0), (true,0), (true,0), (true,0), (true,0), (true,0), (true,0), (true,0)] := by
  simp only [contourData, chunks, List.map_cons, List.map_nil, chunk0, chunk1, chunk2, chunk3, chunk4, chunk5, chunk6, chunk7, chunk8, chunk9, chunk10, chunk11, chunk12, chunk13, chunk14, chunk15, chunk16, chunk17, chunk18, chunk19, chunk20, chunk21]

theorem contour_certificate : contourData.all Prod.fst = true ∧ (contourData.map Prod.snd).foldl (·+·) 0 = 2 := by
  rw [contourData_exact]; decide +kernel

def center : Int × Int := evalG (scaledCoeffs 80) 434580909082974 372901481658448 (10^15) false
def centerDeriv : Int × Int := evalG (scaledCoeffs 80) 434580909082974 372901481658448 (10^15) true

theorem root_residual : (Int.ofNat center.1.natAbs+Int.ofNat center.2.natAbs)*10^14 < Q := by decide +kernel

theorem root_derivative : centerDeriv.1^2+centerDeriv.2^2 > (11*Q/10)^2 := by decide +kernel

#print axioms coverage
#print axioms contour_certificate
#print axioms root_residual
#print axioms root_derivative
#print axioms err_bounds
end ReuleauxMellin
