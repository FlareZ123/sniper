import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace DiskWitness14

def N : List Nat := [25,26,44,16335,4051,12324,14424,12440,14104,14104,14104,6232,16360,14312]
def E : List Nat := [25,26,44,4051,6232,12324,12440,14104,14312,16335]
def pop (m : Nat) : Nat := (List.range 14).countP (fun i => m.testBit i)
def union (es : List Nat) (s : Nat) : Nat :=
  es.zipIdx.foldl (fun u (e,i) => if s.testBit i then u ||| e else u) 0

def isGraph : Bool :=
  (List.range 14).all (fun i => (N.getD i 0).testBit i &&
    (List.range 14).all (fun j => (N.getD i 0).testBit j == (N.getD j 0).testBit i))
  && N.all (fun e => e < 2^14)

def sameHitFamilies : Bool :=
  E.all (fun e => N.contains e) && N.all (fun n => E.any (fun e => e &&& n == e))

def signedUnionCoefficients : List Int :=
  ((List.range (2^10)).foldl (fun (a : Array Int) s =>
    let j := 14 - pop (union E s)
    let v : Int := if pop s % 2 == 0 then 1 else -1
    a.set! j (a[j]! + v)) (Array.replicate 15 0)).toList

theorem valid_graph : isGraph = true := by decide

theorem equivalent_constraints : sameHitFamilies = true := by decide

theorem exact_shifted_coefficients : signedUnionCoefficients =
  [-1,0,0,3,0,-1,-3,0,3,1,0,-3,0,0,1] := by decide

def mulPoly (a b : List Int) : List Int :=
  (List.range (a.length + b.length - 1)).map fun k =>
    (List.range (k+1)).foldl (fun u i => u + a.getD i 0 * b.getD (k-i) 0) 0

def factorProduct : List Int :=
  let a : List Int := [-1,0,0,1]
  mulPoly (mulPoly (mulPoly a a) a) [1,0,0,0,0,1]

theorem exact_factorization : factorProduct =
  [-1,0,0,3,0,-1,-3,0,3,1,0,-3,0,0,1] := by decide

#print axioms exact_factorization
#print axioms valid_graph
#print axioms equivalent_constraints
#print axioms exact_shifted_coefficients

end DiskWitness14
