import Std.Tactic

theorem mass11_dirty_count (h : Nat) (hh : h ≤ 1) :
    11 - 2*h - (6-2*h) = 5 := by omega

theorem mass11_trajectory (h : Nat) (hh : h ≤ 1) : 18-h > 15 := by omega

theorem mass11_heavy_interpolation (m : Nat) (hm : m ≤ 15) : m-7 < 9 := by omega

theorem mass11_center_invariance_coeffs :
    (10+17*10-10*18)%17 = 0 ∧ (45+17*45-10*81)%17 = 0 := by decide

def project (d x y : Nat) : Nat := (y+289-d*x)%17

def scalar (d : Nat) (N rows : List Nat) (m : Nat) : Nat :=
  let c := (N.foldl (fun s z => s+project d (z/17) (z%17)) 0 * (if N.length=3 then 6 else 13))%17
  let pos := (List.range 17).foldl (fun s x => s+(List.range 17).foldl (fun t y => if (rows[x]!.testBit y) then t+(((project d x y+17-c)%17)^m)%17 else t) 0) 0
  let neg := N.foldl (fun s z => s+(((project d (z/17) (z%17)+17-c)%17)^m)%17) 0
  (pos+17*289-neg)%17

def shapes : List (Nat × List Nat × List Nat) := [
 (5,[0,25,50],[65792,4112,257,128,1,32,2,16384,8192,64,1024,8,4,32768,2048,65536,512]),
 (5,[0,30,43],[514,513,257,32,65536,32768,64,16384,4,8192,8192,128,4096,8,2048,1024,16]),
 (5,[0,25,58,190],[144,9,65536,4608,256,64,1,32,8192,4,2,18432,128,8,1024,32768,256]),
 (5,[0,25,58,256],[160,10,65536,5120,256,64,1,2048,128,16,2,16384,256,4,1,40960,512]),
 (5,[0,30,56,194],[9216,18,512,9,256,16384,128,64,4,1,32,73728,128,32768,4096,2048,32]),
 (5,[0,30,56,263],[5120,10,512,5,256,16384,128,1,256,32768,32,8192,64,65536,32,10240,16]),
 (4,[0,17,51,187],[16640,130,1,1040,8,1,64,1,1,8192,4096,65568,512,4,1,2048,32768]),
 (5,[0,19,76,95],[1536,272,4,256,68,3,16384,4096,128,1024,2048,32,65536,1,8,32768,8192]),
 (5,[0,32,77,92],[2112,288,128,1,65540,8194,32768,16,128,512,1024,4096,16384,32768,1,8,512])]

set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem mass11_shape_moments : shapes.map (fun (d,N,r) => [8,9,10,11,12,13,14,15].map (scalar d N r)) =
 [[2,0,5,0,4,0,5,0],[15,0,6,0,16,0,10,0],[0,6,11,4,6,13,9,2],[15,0,5,0,13,0,5,0],[0,1,3,6,7,14,1,5],[2,0,6,0,1,0,10,0],[0,8,5,12,10,7,4,7],[4,0,0,0,2,0,0,0],[1,0,0,0,0,0,0,0]] := by decide

theorem mass11_dirty_invariants : [2*5,15*6,17*100-10*6^2,15*5,17*100-10,2*6].map (fun n : Nat => n%17) = [10,5,14,7,7,12] := by decide

#print axioms mass11_dirty_count
#print axioms mass11_trajectory
#print axioms mass11_heavy_interpolation
#print axioms mass11_center_invariance_coeffs
#print axioms mass11_shape_moments
#print axioms mass11_dirty_invariants
