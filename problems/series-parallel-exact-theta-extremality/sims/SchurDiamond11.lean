import Std

/- Integer coefficient certificate for the Schur reduction of two real
   polynomials after scaling the root disk to radius 153/100.
   Coefficients are listed in increasing degree. The complex-analytic
   disk criterion is proved independently in the accompanying manuscript. -/
namespace SchurDiamond11

def scale (p : List Int) : List Int :=
  (p.zipIdx).map fun (a,i) => a * 153^i * 100^(p.length-1-i)

def primitive (p : List Int) : List Int :=
  let g := p.foldl (fun g a => Nat.gcd g a.natAbs) 0
  if g = 0 then p else p.map (fun a => a / (g : Int))

def step (p : List Int) : List Int :=
  let a := p.getLastD 0
  let b := p.headD 0
  primitive ((p.zipWith (fun x y => a*x-b*y) p.reverse).drop 1)

def insideTest (p : List Int) : Bool :=
  decide ((p.headD 0).natAbs < (p.getLastD 0).natAbs)

def outsideTest (p : List Int) : Bool :=
  decide ((p.headD 0).natAbs > (p.getLastD 0).natAbs)

def sequence : Nat → List Int → List (List Int)
  | 0, p => [p]
  | n+1, p => p :: sequence n (step p)

def ring : List Int := [1,-6,12,-8,0,1,-3,6,-7,6,-3,1]
def theta : List Int := [-1,3,-2,1]

def rseq := sequence 9 (primitive (scale ring))
def tseq := sequence 3 (primitive (scale theta))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem ringSteps : rseq.map insideTest =
  [true,true,true,true,true,true,true,true,true,false] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem ringExterior : outsideTest (rseq.getLastD []) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem ringDegrees : rseq.map List.length = [12,11,10,9,8,7,6,5,4,3] := by decide

theorem thetaSteps : (tseq.take 3).map insideTest = [true,true,true] := by decide

theorem thetaDegrees : tseq.map List.length = [4,3,2,1] := by decide

theorem thetaNonzero : tseq.getLastD [] = [1] := by decide

#print axioms ringSteps
#print axioms ringExterior
#print axioms ringDegrees
#print axioms thetaSteps
#print axioms thetaDegrees
#print axioms thetaNonzero
end SchurDiamond11
