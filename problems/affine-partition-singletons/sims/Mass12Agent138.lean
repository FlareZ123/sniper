import Std.Tactic

theorem mass12_active_dirty (h : Nat) (hh : h ≤ 2) :
    12 - 2*h - (8-2*h) = 4 := by omega

theorem mass12_mask_uniqueness (h : Nat) (hh : h ≤ 2) :
    2 * (9-h) > 12-2*h := by omega

theorem mass12_uniform_extension (h j : Nat) (hh : h ≤ 2) (hj : h ≤ j) :
    11-h-j < 12-2*h := by omega

theorem mass12_trajectory (h : Nat) (hh : h ≤ 2) :
    18-h > 15 := by omega

theorem mass12_infinity (r : Nat) (hr : r ≥ 7) : r-2 > 3 := by omega

def shapes : List (Nat × List Nat) := [(8,[65792,4112,257,128,1,32,2,16384,8192,64,1024,8,4,32768,2048,65536,512]),(13,[514,513,257,32,65536,32768,64,16384,4,8192,8192,128,4096,8,2048,1024,16])]
def scalar (d : Nat) (rows : List Nat) (m : Nat) : Nat :=
  ((List.range 17).foldl (fun s x => s + (List.range 17).foldl (fun t y => if (rows[x]!.testBit y) then t + ((y + 17 - d + 17*5 - (5*((x+16)%17)))%17)^m else t) 0) 0 + 17*17^m - ((d+17-5)%17)^m - ((5+17-d)%17)^m) % 17

theorem mass12_dirty_moments : shapes.map (fun (d,r) => [8,9,10,11,12,13,14,15].map (scalar d r)) = [[2,0,5,0,4,0,5,0],[15,0,6,0,16,0,10,0]] := by decide

theorem mass12_invariant_coeff : (10*9)%17 = 5 := by decide

#print axioms mass12_active_dirty
#print axioms mass12_mask_uniqueness
#print axioms mass12_uniform_extension
#print axioms mass12_trajectory
#print axioms mass12_infinity
#print axioms mass12_dirty_moments
#print axioms mass12_invariant_coeff
