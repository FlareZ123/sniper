import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace SunWeight47

def a : Rat := 9 / 20

def normalized (n : Nat) : List Rat :=
  (List.range n).scanl
    (fun z i => z * ((2 * (n - i) : Nat) : Rat) / ((2*n - i : Nat) : Rat)) 1

def weightedBound (n : Nat) : Rat :=
  let v := normalized n
  let w := normalized (n-1) ++ [0]
  let d := List.zipWith (fun x y => x * (x-y)) v w
  let s := (List.zipWith (· * ·) ((List.range (n+1)).map (fun j => a ^ j)) d).sum
  (((n+1)*(2*n-1) : Nat) : Rat) / (1+a) * s

theorem finiteGateFull : (List.range' 2 126).all
    (fun n => decide (weightedBound n < (5 : Rat) / 6)) = true := by
  decide +kernel


theorem finiteGate (n : Nat) (hn : 2 ≤ n) (hN : n < 128) :
    weightedBound n < (5 : Rat) / 6 := by
  have hm : n ∈ List.range' 2 126 := List.mem_range'_1.mpr ⟨hn, by omega⟩
  exact of_decide_eq_true ((List.all_eq_true.mp finiteGateFull) n hm)

theorem lowRatio (n i : Nat) (hn : 128 ≤ n) (hi : i ≤ 12) :
    16*((n+1)*(2*n-1)) ≤ 9*((2*n-i)*(2*n-2-i)) := by
  let t := n-128
  have ht : n = t+128 := by omega
  have hbase : 16*((t+129)*(2*t+255)) ≤ 9*((2*t+244)*(2*t+242)) := by grind
  have h1 : 2*t+244 ≤ 2*n-i := by omega
  have h2 : 2*t+242 ≤ 2*n-2-i := by omega
  have hN : n+1 = t+129 := by omega
  have hNN : 2*n-1 = 2*t+255 := by omega
  calc
    16*((n+1)*(2*n-1)) = 16*((t+129)*(2*t+255)) := by rw [hN,hNN]
    _ ≤ 9*((2*t+244)*(2*t+242)) := hbase
    _ ≤ 9*((2*n-i)*(2*n-2-i)) := Nat.mul_le_mul_left _ (Nat.mul_le_mul h1 h2)

theorem allRatio (n i : Nat) (hn : 128 ≤ n) (hi : i < n) :
    127*((n+1)*(2*n-1)) ≤ 255*((2*n-i)*(2*n-2-i)) := by
  have h1 : n+1 ≤ 2*n-i := by omega
  have h2 : n-1 ≤ 2*n-2-i := by omega
  have h3 : 127*(2*n-1) ≤ 255*(n-1) := by omega
  calc
    127*((n+1)*(2*n-1)) = (n+1)*(127*(2*n-1)) := by ac_rfl
    _ ≤ (n+1)*(255*(n-1)) := Nat.mul_le_mul_left _ h3
    _ = 255*((n+1)*(n-1)) := by ac_rfl
    _ ≤ 255*((2*n-i)*(2*n-2-i)) := Nat.mul_le_mul_left _ (Nat.mul_le_mul h1 h2)

def totalMass : Rat := 2*a^2/(1-a)^3
def tailMass : Rat := 2*a^14/(1-a)*(13/(1-a)+a/(1-a)^2)

theorem tailGate :
    ((9:Rat)/16*(totalMass-tailMass)+(255:Rat)/127*tailMass)/(1+a) < (19:Rat)/20 := by
  decide +kernel

#print axioms finiteGate
#print axioms lowRatio
#print axioms allRatio
#print axioms tailGate

end SunWeight47
