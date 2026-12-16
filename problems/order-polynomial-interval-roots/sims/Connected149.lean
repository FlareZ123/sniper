import Lean
open Lean.Grind Std
namespace Connected149

-- Candidate normalized polynomial G = den * T_127(P5*P14), ascending coefficients.
def den : Int := 29505466255056687756614115937575

def coeff : List Int := [
 -340959687961009692189403651865625, 2015348912358337047018458318859360,
 -3951668864967318264010809658852040, 578301627430120351042018225610768,
 10808987466993204889246942021484818, -21729966104016741214894632764742256,
 21165261774894286773927926288711860, -9857513349376592627643975533263504,
 -1869200830146347431929013318980909, 6186150120365366783601965053117488,
 -4156708705005690185133759927661140, 1437866614987475939520216151981584,
 -245723726371669638980599183778826, -241069249601066333736618597588528,
 276993842120275817845813191210420, -43983615434776581980688105749448,
 -46470482918269409549563843086543, 4333138601632025781139562108376,
 21765427922537878735258303687200, 14062819203852336636742025917200,
 3416704091643059942648730566760, 281633085805164506550828250560]

def isum (xs : List Int) : Int := xs.foldl (· + ·) 0

def fac (n : Nat) : Nat := (List.range n).foldl (fun a j => a*(j+1)) 1

def choose (n k : Nat) : Nat :=
 if k > n then 0 else fac n / (fac k * fac (n-k))

def eval (x : Int) : Int := isum ((List.range coeff.length).map fun i => coeff.getD i 0 * x^i)

def scaledEval (a b : Int) : Int :=
 isum ((List.range coeff.length).map fun i => coeff.getD i 0 * a^i * b^(21-i))

def powerSum (m t : Nat) : Int := isum ((List.range t).map fun j => (Int.ofNat (j+1))^m)

def H (t : Nat) : Int := isum ((List.range t).map fun j =>
  Int.ofNat (choose (j+127) 127) * powerSum 5 (j+1) * powerSum 14 (j+1))

def B (t : Nat) : Int := Int.ofNat (choose (t+127) 128)

def sampleOK (t : Nat) : Bool := decide (B t * eval (Int.ofNat t) = den * H t)

def transformedCoeff (i : Nat) : Int :=
 isum ((List.range (i+1)).map fun j => coeff.getD j 0 * Int.ofNat (choose (21-j) (i-j)))

def sign (a : Int) : Int := if a < 0 then -1 else if a = 0 then 0 else 1

def variations : List Int → Nat
 | [] => 0
 | [_] => 0
 | a::b::cs => (if a=b then 0 else 1) + variations (b::cs)

def signs : List Int := ((List.range 22).map (fun i => sign (transformedCoeff i))).filter (· != 0)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem interpolationSamples : ((List.range 22).map (·+1)).all sampleOK = true := by decide

theorem degreeData : coeff.length = 22 ∧ coeff.getD 21 0 ≠ 0 ∧ den > 0 := by decide

theorem alternatingSigns : scaledEval 0 1 < 0 ∧ scaledEval 1 2 > 0 ∧
 scaledEval 411 500 < 0 ∧ scaledEval 83 100 > 0 ∧ scaledEval 1 1 > 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem descartesVariations : variations signs = 3 := by decide

end Connected149
#print axioms Connected149.interpolationSamples
#print axioms Connected149.degreeData
#print axioms Connected149.alternatingSigns
#print axioms Connected149.descartesVariations
