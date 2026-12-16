import Winkler80
namespace WinklerFull80
open Winkler80
set_option maxHeartbeats 0
set_option maxRecDepth 8192

def wave (a b : Nat) : List Nat :=
  if a ≤ b then (List.range (b-a)).map (fun i => a+i)
  else (List.range (a-b)).map (fun i => a-1-i)

def initialWord (n : Nat) : List Nat :=
  wave 1 n ++ [3, 2, 4, 5, 4, 3, 2, 1, 6, 5, 4, 3, 2, 7, 6, 5, 4, 3, 8, 7, 6, 5, 4, 3, 2, 1, 2, 9, 10, 9, 8, 7, 6, 5, 4, 3, 8, 7, 6, 5, 4, 11, 12, 11, 10, 9, 8, 7, 6, 5, 10, 9, 8, 7, 6, 7, 9, 10, 11, 13, 12, 11, 10, 9, 8, 14, 13, 12, 11, 10, 9, 8, 7] ++
  ((List.range (n-16)).flatMap (fun i => wave (i+16) (i+9))) ++
  [2, 3, 4, 5, 6, 7, 1, 2, 3, 4, 5, 6, 4, 5, 3, 4, 2].map (fun d => n-d)

def fine (i j : Nat) (marks : List (Nat × Nat)) : List Nat :=
  let pat := if marks.contains (i,0) then [1,2,3,2,1]
    else if marks.contains (i,1) then [3,2,1,2,3] else [2,1,3,2]
  pat.map (fun z => 2*j-2+z)

def suffix (ws marks : List (Nat × Nat)) : List Nat :=
  let tail := ws.flatMap (fun (a,b) => wave a b)
  tail.zipIdx.flatMap (fun (j,i) => fine i j marks)

def moves32 : List Nat := initialWord 32 ++ suffix [(12, 1), (13, 1), (11, 2), (6, 14), (5, 14), (7, 13), (7, 3), (11, 8), (10, 9), (5, 9), (7, 2), (12, 7), (5, 9), (4, 8), (4, 7), (3, 6), (10, 13), (12, 6), (11, 7), (8, 10), (12, 10)] [(3, 0), (24, 1), (11, 0), (47, 0), (32, 0), (64, 0), (75, 0)]
theorem replay32 : replay moves32 (start 32) = some (goal 32) := by decide

theorem optimum32 : Optimum 32 672 := by
  constructor
  · have h := replay_sound moves32 (start 32) (goal 32) replay32
    rw [show moves32.length = 672 by decide] at h
    exact h
  · intro t h
    have hb := path_bound 0 t h
    change 2016 ≤ 3*(t:Int) at hb
    omega
#print axioms optimum32

def moves38 : List Nat := initialWord 38 ++ suffix [(15, 1), (16, 1), (14, 2), (17, 2), (13, 3), (8, 17), (7, 17), (9, 16), (10, 15), (11, 14), (11, 10), (8, 9), (6, 16), (7, 4), (8, 5), (7, 15), (6, 14), (9, 3), (7, 4), (8, 5), (10, 6), (13, 11), (8, 12), (10, 7), (9, 8), (11, 9), (10, 13)] [(41, 1), (73, 0), (63, 0), (81, 0), (157, 1), (112, 0), (31, 0), (21, 0), (4, 0)]
theorem replay38 : replay moves38 (start 38) = some (goal 38) := by decide

theorem optimum38 : Optimum 38 950 := by
  constructor
  · have h := replay_sound moves38 (start 38) (goal 38) replay38
    rw [show moves38.length = 950 by decide] at h
    exact h
  · intro t h
    have hb := path_bound 0 t h
    change 2850 ≤ 3*(t:Int) at hb
    omega
#print axioms optimum38

def moves44 : List Nat := initialWord 44 ++ suffix [(3, 20), (2, 20), (4, 19), (1, 19), (5, 18), (1, 18), (6, 17), (11, 1), (12, 1), (10, 2), (9, 3), (8, 4), (12, 10), (13, 10), (14, 11), (8, 11), (9, 2), (10, 3), (15, 4), (15, 12), (16, 8), (11, 17), (10, 13), (9, 12), (15, 12), (6, 8), (5, 9), (16, 7), (10, 12), (9, 11), (5, 7), (10, 7)] [(14, 0), (24, 1), (59, 1), (120, 0), (162, 1), (138, 0), (154, 1), (177, 0), (232, 0), (188, 0), (214, 1)]
theorem replay44 : replay moves44 (start 44) = some (goal 44) := by decide

theorem optimum44 : Optimum 44 1276 := by
  constructor
  · have h := replay_sound moves44 (start 44) (goal 44) replay44
    rw [show moves44.length = 1276 by decide] at h
    exact h
  · intro t h
    have hb := path_bound 0 t h
    change 3828 ≤ 3*(t:Int) at hb
    omega
#print axioms optimum44
end WinklerFull80
