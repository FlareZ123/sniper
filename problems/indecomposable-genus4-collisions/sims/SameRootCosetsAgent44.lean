import Std

namespace SameRootCosetsAgent44

-- Column encodings: 1=(1,0), 2=(0,1), 3=(1,1), 0=(0,0).
def columns0 : List Nat := [1,1,1,2,2,2,3,3,3,0]
def columns1 : List Nat := [1,1,1,2,2,2,3,3,3,3]

def synWeight : List Nat → Nat → Nat × Nat
  | [], _ => (0,0)
  | c::cs, x =>
    let (s,w) := synWeight cs (x/2)
    if x%2 = 1 then (s ^^^ c,w+1) else (s,w)

def histogram (cs : List Nat) : List Nat :=
  let records := (List.range (2^cs.length)).map (synWeight cs)
  (List.range (cs.length+1)).map fun j =>
    (records.filter fun p => p.1 == 2 && p.2 == j).length

def rowWeight (cs : List Nat) (u : Nat) : Nat :=
  (cs.filter fun c =>
    let v := c &&& u
    ((v%2)+(v/2)%2)%2 == 1).length

def rowWeights (cs : List Nat) : List Nat :=
  (List.range 4).map (rowWeight cs)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem row_weight_inequivalence :
  rowWeights columns0 = [0,6,6,6] ∧
  rowWeights columns1 = [0,7,7,6] := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem coset_histograms :
  histogram columns0 = [0,3,12,28,52,66,52,28,12,3,0] ∧
  histogram columns1 = [0,3,12,28,52,66,52,28,12,3,0] := by decide

-- Classification of the only possible [9,2,>=6] binary generator columns.
-- Three nonzero row weights are a+c,b+c,a+b. The length includes d zero columns.
theorem length_nine_classification (a b c d : Nat)
    (hs : a+b+c+d ≤ 9) (h1 : 6 ≤ a+c) (h2 : 6 ≤ b+c)
    (h3 : 6 ≤ a+b) : a = 3 ∧ b = 3 ∧ c = 3 ∧ d = 0 := by omega

-- Rank is twice the sum of all multiplicities (the common list above).
theorem rank2560 :
    2 * (((histogram columns0).zipIdx).foldl (fun acc p => acc + p.1*p.2) 0) = 2560 := by
  rw [coset_histograms.1]
  decide

theorem shifted_rank2048 :
    2 * (((histogram columns0).zipIdx).foldl (fun acc p => acc + p.1*(p.2-1)) 0) = 2048 := by
  rw [coset_histograms.1]
  decide

#print axioms shifted_rank2048
#print axioms row_weight_inequivalence
#print axioms coset_histograms
#print axioms length_nine_classification
#print axioms rank2560
end SameRootCosetsAgent44
