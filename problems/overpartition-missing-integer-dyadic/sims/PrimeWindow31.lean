import Std

namespace PrimeWindow31

def indicator (m i : Nat) : Bool :=
  let r := (m * (2*i+1)) % 30
  10 < r && r < 20

def sign (i : Nat) : Int :=
  if indicator 1 i == indicator 5 i then 1 else -1

def signs : List Int := (List.range 15).map sign

def step (v : List Int) : List Int :=
  (List.range 15).map fun i => sign i * ((List.range 9).map fun k => v[(9*i+k)%15]!).sum

def v4 : List Int := step (step (step signs))

theorem signs_exact : signs = [1,-1,1,1,-1,-1,-1,1,-1,-1,-1,1,1,-1,1] := by decide

theorem v4_exact : v4 = [23,-9,29,9,-23,-23,-9,29,-9,-23,-23,9,29,-9,23] := by decide

theorem signed_numerator : v4.sum = 23 := by decide

theorem cell_count : 15 * 9^3 = 10935 := by decide

theorem negative_cell_count (n : Int) (h : 10935 - 2*n = 23) : n = 5456 := by omega

theorem positive_cell_count (n : Int) (h : 10935 - 2*n = 23) : 10935 - n = 5479 := by omega

theorem parity_projection (lower old new : Int) :
    (2*lower + old + new) % 2 = (old + new) % 2 := by omega

#print axioms signs_exact
#print axioms v4_exact
#print axioms signed_numerator
#print axioms cell_count
#print axioms negative_cell_count
#print axioms positive_cell_count
#print axioms parity_projection
end PrimeWindow31
