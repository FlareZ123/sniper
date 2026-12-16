import Std.Tactic

theorem mass13_active_dirty (h : Nat) (hh : h ≤ 2) :
    13 - 2*h - (2-h) > 6 := by omega

theorem mass13_mask_uniqueness (h : Nat) (hh : h ≤ 3) :
    2 * (9-h) > 13-2*h := by omega

theorem mass13_uniform_extension (h j : Nat) (hh : h ≤ 3) (hj : h ≤ j) :
    12-h-j < 13-2*h := by omega

theorem mass13_distinct_dirty (l : Nat) (hl : l ≤ 3) :
    24-2*l > 17 := by omega

theorem mass13_coincident_dirty (l : Nat) (hl : l ≤ 3) :
    6-l > 0 := by omega

def shapes : List (Nat × List Nat) := [(13,[12288,3,2048,1024,65536,512,128,1,32,32768,256,8192,64,16,16384,8,4]),(14,[24576,3,4,1024,16384,512,256,32768,8,128,2048,65536,64,32,1,16,4096])]
def mixed6 (d : Nat) (rows : List Nat) : Nat :=
  ((List.range 17).foldl (fun s x => s + (List.range 17).foldl (fun t y => if (rows[x]!.testBit y) then t + x^5*y else t) 0) 0 + 17 - d) % 17

theorem mass13_dirty_moments : shapes.map (fun (d,r) => mixed6 d r) = [7,8] := by decide

#print axioms mass13_active_dirty
#print axioms mass13_mask_uniqueness
#print axioms mass13_uniform_extension
#print axioms mass13_distinct_dirty
#print axioms mass13_coincident_dirty
#print axioms mass13_dirty_moments
