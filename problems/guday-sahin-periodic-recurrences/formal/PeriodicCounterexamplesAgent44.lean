import Std

namespace PeriodicCounterexamplesAgent44

-- The exact r=4, m=5 positive-lag data in the author counterexample.
-- The lag-zero symbol is 1, but does not enter the actual recurrence.
def a (i j : Nat) : Nat :=
  if j == 0 || j == 5 || (i == 1 && j == 3) || (i == 3 && j == 1) then 1 else 0

def q : List Nat := (List.range 16).foldl (fun xs k =>
  let n := k+5
  xs ++ [(List.range 5).foldl (fun s j =>
    s + a (n%4) (j+1) * xs.getD (n-(j+1)) 0) 0]) [1,0,0,0,0]

abbrev Lag := Nat × Nat × Nat × Nat

def total : Lag → Nat
  | (a,b,c,d) => a+b+c+d

def support : List Lag :=
  (List.range 6).flatMap fun j0 =>
  (List.range 6).flatMap fun j1 =>
  (List.range 6).flatMap fun j2 =>
  (List.range 6).filterMap fun j3 =>
    if (j0+j1+j2+j3)%4 == 0 && j1%4 != (j0+1)%4 &&
      j2%4 != (j0+2)%4 && j3%4 != (j0+3)%4 &&
      a 0 j0 * a 1 j1 * a 2 j2 * a 3 j3 == 1 then
      some (j0,j1,j2,j3)
    else none

def nonconstantSupport : List Lag := support.filter (fun t => total t != 0)

def signedRhs (mask : Nat) : Int := nonconstantSupport.zipIdx.foldl (fun s (t,i) =>
  let sign : Int := if (mask / (2^i))%2 == 0 then 1 else -1
  s + sign * Int.ofNat (q.getD (20-total t) 0)) 0

theorem sequenceWitness : q = [1,0,0,0,0,1,0,0,0,0,1,1,0,1,0,1,1,0,1,1,1] := by decide

theorem supportWitness : support = [(0,0,0,0),(0,3,0,1),(0,3,0,5),(0,3,5,0),(5,5,5,1),(5,5,5,5)] := by decide

-- Every possible choice of the five nonconstant summand signs at n=20.
theorem noSignedFormula : ∀ mask : Fin 32, signedRhs mask.val ≠ Int.ofNat (q.getD 20 0) := by decide

abbrev Triple := Nat × Nat × Nat

def triples : List Triple :=
  (List.range 7).flatMap fun i =>
  (List.range 7).flatMap fun j =>
  (List.range 7).filterMap fun k =>
    if i+j+k == 9 then some (i,j,k) else none

def distinct : Triple → Bool
  | (i,j,k) => i != j && i != k && j != k

def sameResidue : Triple → Bool
  | (i,j,k) => i%3 == j%3 && i%3 == k%3

def admissible : Triple → Bool
  | (i,j,k) => j%3 != (i+1)%3 && k%3 != (i+2)%3

def W : Nat := triples.length
def Wstar : Nat := (triples.filter distinct).length
def Sstar : Nat := (triples.filter (fun t => distinct t && sameResidue t)).length
def N : Nat := (triples.filter admissible).length

theorem countWitness : (W,Wstar,Sstar,N) = (37,30,6,25) := by decide

theorem conjectureTwoFalse : N ≠ W-Wstar/2 := by decide

theorem correctedCount : 2*N = 2*W-Wstar+Sstar := by decide

#print axioms sequenceWitness
#print axioms supportWitness
#print axioms noSignedFormula
#print axioms countWitness
#print axioms conjectureTwoFalse
#print axioms correctedCount

end PeriodicCounterexamplesAgent44
