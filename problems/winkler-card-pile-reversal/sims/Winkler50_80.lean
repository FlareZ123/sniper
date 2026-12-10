import WinklerFull80
namespace Winkler50_80
open Winkler80 WinklerFull80
set_option maxHeartbeats 0
set_option maxRecDepth 8192

def alternateWord (n : Nat) : List Nat :=
  wave 1 n ++ [1,2] ++ wave (n-1) 1 ++ [4,3] ++ wave 5 (n-2) ++
  wave (n-3) 2 ++ [5,4,3,4] ++
  (List.range (n-10)).flatMap (fun i => [i+6,i+5]) ++
  [n-2,n-1] ++ wave (n-1) 7 ++ wave (n-2) 8 ++ [n-2,n-3,n-2]

def moves50 : List Nat := alternateWord 50 ++ suffix
  [(4,1),(4,24),(2,24),(5,23),(3,23),(6,22),(2,22),(16,2),(18,2),(15,3),(19,3),(11,21),(13,4),(12,5),(13,20),(14,19),(11,6),(13,14),(12,7),(14,15),(13,4),(15,16),(14,11),(17,5),(18,6),(15,11),(8,11),(17,15),(18,15),(19,16),(13,16),(18,21),(20,16),(19,17),(14,17),(12,16),(14,7),(8,11),(15,8),(12,15),(11,12)]
  [(7,0),(32,1),(53,1),(92,0),(129,0),(160,0),(186,0),(196,0),(211,0),(233,1),(243,0),(264,0),(276,0),(303,0)]

theorem replay50 : replay moves50 (start 50) = some (goal 50) := by decide

theorem optimum50 : Optimum 50 1650 := by
  constructor
  · have h := replay_sound moves50 (start 50) (goal 50) replay50
    rw [show moves50.length = 1650 by decide] at h
    exact h
  · intro t h
    have hb := path_bound 0 t h
    change 4950 ≤ 3*(t:Int) at hb
    omega
#print axioms optimum50
end Winkler50_80
