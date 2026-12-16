import Std

/-! Finite exact arithmetic check for the angular Fourier obstruction.
The real-variable reduction and tail estimates are in the accompanying paper.
No real-analysis library is used; this does not assert a formal curve theorem.
-/
namespace PinchingFourierAgent59

abbrev Key := Int × Int
abbrev Poly := Std.HashMap Key Int
abbrev Uni := Std.HashMap Int Int

def pconst (x : Int) : Poly := ({} : Poly).insert (0,0) x

def putAdd (p : Poly) (k : Key) (x : Int) : Poly :=
  p.insert k (p.getD k 0 + x)

def addScaled (a b : Poly) (s : Int) : Poly :=
  b.fold (fun p k x => putAdd p k (s*x)) a

def mul (a b : Poly) : Poly := Id.run do
  let mut c : Poly := {}
  let bl := b.toList
  for ((i,j),x) in a.toList do
    if x != 0 then
      for ((k,l),y) in bl do
        if y != 0 then c := putAdd c (i+k,j+l) (x*y)
  return c

def sym (x : Int) (terms : List (Key × Int)) : Poly :=
  terms.foldl (fun p ((i,j),v) => (p.insert (i,j) v).insert (-i,-j) v) (pconst x)

def odd (terms : List (Key × Int)) : Poly :=
  terms.foldl (fun p ((i,j),v) => (p.insert (i,j) v).insert (-i,-j) (-v)) ({} : Poly)

def N : Nat := 56
def M : Nat := 12
def qtrial : Int := 100000000000000

def trial : List Int :=
  [15727103912406,810142162526,22035887932,-1403183109,-349437479,
   -47459864,-5616400,-640633,-73275,-8556,-1027,-127]

def weights : List (Int × Int) :=
  (0,qtrial) :: (trial.zipIdx.flatMap (fun (v,k) =>
    let l : Int := Int.ofNat (k+1)
    [(l,v),(-l,v)]))

def series (v : Poly) (d : Int) : Poly × Poly := Id.run do
  let mut a : Poly := {}
  let mut b : Poly := {}
  let mut p := pconst 1
  let mut choose : Int := 1
  for n in [:N+1] do
    let scale := choose * (4*d)^(N-n)
    a := addScaled a p scale
    b := addScaled b p (scale * Int.ofNat (2*n+1))
    if n < N then
      p := mul p v
      let k := Int.ofNat (n+1)
      choose := choose * (2*k) * (2*k-1) / (k*k)
  return (a,b)

def wden (k : Int) : Int := 1-4*k*k

def lcmDen (n : Nat) : Int := Int.ofNat <|
  (List.range (n+1)).foldl (fun a k => a.lcm (wden (Int.ofNat k)).natAbs) 1

def integrateAtZero (p : Poly) (lcm : Int) : Int := Id.run do
  let mut collapsed : Uni := {}
  for ((_,j),x) in p.toList do
    collapsed := collapsed.insert j (collapsed.getD j 0 + x)
  let mut total : Int := 0
  for (j,x) in collapsed.toList do
    if x != 0 then
      for (l,g) in weights do
        total := total + 2*x*g*(lcm / wden (j+2*l))
  return total

def residualNumerator (p : Poly) (lcm den : Int) : Nat := Id.run do
  let mut output : Uni := {}
  for ((i,j),x) in p.toList do
    if x != 0 then
      for (l,g) in weights do
        let k := i+l
        let z := 4*x*g*(lcm / wden (j+2*l))
        output := output.insert k (output.getD k 0 + z)
  for (l,g) in weights do
    output := output.insert l (output.getD l 0 - g*den)
  return output.fold (fun a _ x => a+x.natAbs) 0

def rat (a b : Int) : Rat := Rat.divInt a b

def ta : Rat := (rat 3 5)^(N+1) / (1-rat 3 5)
def tb : Rat := (rat 3 5)^(N+1) *
  ((Rat.ofInt (Int.ofNat (2*N+3))) / (1-rat 3 5) + 2*(rat 3 5)/(1-rat 3 5)^2)

def certificate : Bool := Id.run do
  -- A, B/i, C have denominator 480; rho has denominator 80.
  let A := sym 480 [((1,1),-52),((1,0),-13),((1,2),-13)]
  let Bi := odd [((1,1),26),((1,0),-13),((1,2),-13)]
  let C := sym 480 [((1,1),-52),((1,2),-26)]
  let rho := sym 80 [((1,0),-13)]
  let W := addScaled (mul A A) (mul Bi Bi) (-1)
  let D : Int := 576*441
  let V := addScaled (pconst D) W (-1)
  let Q : Int := (4*D)^N
  let (sa,sb) := series V D
  let s1 := mul sa C
  let s2 := mul sb (mul C C)
  -- 84672 / 85349376 = 1/1008, 1 / 85349376 = 1/(160)*5/2667168.
  let P := addScaled (addScaled ({} : Poly) s1 84672) (mul s2 rho) (-1)
  let L := lcmDen (4*N+4+2*M)
  let den := Q*85349376*L
  let resid := rat (Int.ofNat (residualNumerator P L den)) (den*qtrial)
  let residual := resid+8*(ta+tb)
  let tv := 212*residual
  let x := rat (integrateAtZero s1 L) (Q*L*qtrial)
  let y := rat (integrateAtZero s2 L) (Q*L*qtrial)
  let lower := rat 5 2667168*y - rat 20717 40000 * rat 1 504*x
  let certified := lower - 8*(ta+tb) - 16*tv
  let positive := 2*(trial.foldl (fun a b => a+b.natAbs) 0) < qtrial.natAbs
  return decide (positive ∧ resid < rat 1 (10^12) ∧
    8*(ta+tb) < rat 54 (10^11) ∧ residual < rat 541 (10^12) ∧
    tv < rat 115 (10^9) ∧ lower > rat 45 (10^7) ∧ certified > rat 26 (10^7))

-- Small rational comparisons are reduced by the kernel without native_decide.
theorem seriesRange :
    (2/5 : Rat) < ((1-13/40)^2)/(21/20)^2 ∧
    ((1+(13/40 : Rat))^2)/(21/20)^2 < 8/5 := by grind

theorem pinchingConstants :
    (37/50 : Rat) < 50/67 ∧ (50/33 : Rat) < 38/25 ∧
    32 * (39/50 : Rat) < 25 ∧ 4 * (1-(17/50 : Rat)^2) > 3 ∧
    (37/50 : Rat) / (2*(38/25)) > 1/5 ∧
    (37/50 : Rat)/(16*(38/25)^2) > 1/60 ∧
    (3 : Rat)/(15000*200^3) > 160/(10^13) ∧
    (40/27 : Rat) < 1+3013/6250 ∧
    1-(3013/6250 : Rat) < 258961/500000 ∧
    (258961/500000 : Rat) < 20717/40000 := by grind

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem certificatePass : certificate = true := by native_decide

#print axioms seriesRange
#print axioms pinchingConstants
#print axioms certificatePass

end PinchingFourierAgent59
