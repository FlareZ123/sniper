import Lean

/-! Finite arithmetic for the degree-eleven septenary Frobenius census.
No claim that these theorems alone verify the 16-million-family C++ run. -/
namespace FrobeniusCensus25

def q : Nat := 7

def m : Nat := 11

def affineReps : Nat := (q^(m-1)-1)/(q-1)

def groupOrder : Nat := q*(q*q-1)

def pencilClasses : Nat := (q^m-q)/groupOrder

def galoisOrbits : Nat := pencilClasses/m

theorem affineCount : affineReps = 47079208 := by decide

theorem groupCount : groupOrder = 336 := by decide

theorem coprime : Nat.gcd groupOrder m = 1 := by decide

theorem pencilCount : pencilClasses = 5884901 := by decide

theorem orbitCount : galoisOrbits = 534991 := by decide

theorem orbitCoverage : galoisOrbits * 88 = affineReps := by decide

-- A mask uses bit 10-i for member i. On four-element sets, the
-- greatest such mask is exactly the lexicographically smallest sorted list.
def mask (a b c : Nat) : Nat := 2^10 + 2^(10-a) + 2^(10-b) + 2^(10-c)

def anchored : List Nat := (List.range 11).flatMap (fun a =>
  (List.range 11).flatMap (fun b => ((List.range 11).filter (fun c =>
    0 < a && a < b && b < c)).map (fun c => mask a b c)))

def rotate (s k : Nat) : Nat := s / 2^k + (s % 2^k) * 2^(11-k)

def canonical (s : Nat) : Bool := (List.range 11).all (fun k => rotate s k <= s)

def lexSets : List Nat := anchored.filter canonical

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem anchoredCount : anchored.length = 120 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literalPatternCount : lexSets.length = 30 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literalOrbitCoverage : anchored.all (fun s =>
  (List.range 11).any (fun k => canonical (rotate s k))) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literalOrbitUnique : anchored.all (fun s =>
  ((List.range 11).filter (fun k => canonical (rotate s k))).length == 1) = true := by decide

theorem quadrupleCount : galoisOrbits * 30 = 16049730 := by decide

def irreducibleAxes : List (Nat × Nat) := (List.range 7).flatMap (fun t =>
  ((List.range 7).filter (fun n => n > 0 && (List.range 7).all (fun x =>
    (x*x + 7*7 - t*x + n) % 7 != 0))).map (fun n => (t,n)))

theorem axisCount : irreducibleAxes.length = 21 := by decide

theorem torusCount : galoisOrbits * 5 * 9 * irreducibleAxes.length = 505566495 := by decide

-- Literal polynomial arithmetic on the 11 coefficients, modulo X^11+X+3.
def add (a b : List Nat) : List Nat :=
  (List.range 11).map (fun i => (a[i]! + b[i]!) % 7)

def scale (s : Nat) (a : List Nat) : List Nat := a.map (fun x => (s*x)%7)

def mx (a : List Nat) : List Nat :=
  let c := a[10]!
  ((7*3-c*3)%7)::((a[0]!+7-c)%7)::((a.take 10).drop 1)

def mul (a b : List Nat) : List Nat :=
  b.reverse.foldl (fun u c => add (mx u) (scale c a)) (List.replicate 11 0)

def one : List Nat := 1 :: List.replicate 10 0

def X : List Nat := 0 :: 1 :: List.replicate 9 0

def frob (a : List Nat) : List Nat :=
  (List.range 7).foldl (fun u _ => mul u a) one

def fval (x : Nat) : Nat := (x^11+x+3)%7

theorem noLinearFactor : (List.range 7).all (fun x => fval x != 0) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem frobenius11 : (List.range 11).foldl (fun u _ => frob u) X = X := by decide

#print axioms affineCount
#print axioms groupCount
#print axioms coprime
#print axioms pencilCount
#print axioms orbitCount
#print axioms orbitCoverage
#print axioms anchoredCount
#print axioms literalPatternCount
#print axioms literalOrbitCoverage
#print axioms literalOrbitUnique
#print axioms quadrupleCount
#print axioms axisCount
#print axioms torusCount
#print axioms noLinearFactor
#print axioms frobenius11
end FrobeniusCensus25
