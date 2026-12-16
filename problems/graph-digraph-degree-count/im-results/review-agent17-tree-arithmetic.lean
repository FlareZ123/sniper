import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000

def cutCap (v r : Nat) : Nat :=
  (r+1)^2 / 4 - ((r+1) - (v-(r+1))/2)

def packed (v : Nat) : Nat :=
  let dp := (List.range (v-1)).foldl (fun dp i =>
    let b := i+1
    let val := (List.range (min b (v-3))).foldl
      (fun z j => max z (cutCap v (j+1) + dp[b-(j+1)]!)) 0
    dp ++ [max val dp[i]!]) [0]
  dp.getLast!

example : (List.range 7).map (fun i => packed (i+8)+1) = [8,9,12,15,19,23,28] := by decide
example : ((List.range 7).all (fun i => decide ((packed (i+8)+1)^10 <= 16^(i+8)))) = true := by decide
example : ([6,8,10,12,14].all (fun v => decide ((1+v*v/4-v)^10 <= 16^v))) = true := by decide
example : (1+15*15/4 : Nat)^10 <= 16^15 := by decide
example : (15*15+4 : Nat)^10 <= 4^10 * 16^15 := by decide
example : (6:Nat)^10 <= 5^10 * 16 := by decide
example : (20:Nat)^20 * 16^2 <= 9*28^19 := by decide
example : (240:Nat)*81 <= 400*49 := by decide
example (a b : Nat) :
  (a*b+a+b)^2 + 4*a*b = a*b*(a+2)*(b+2) + (a+b)^2 := by grind
