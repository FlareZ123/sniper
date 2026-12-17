import Std

namespace ScalarMarkedCentralizer6

def tri (n : Nat) := n * (n + 1) / 2
def tetra (n : Nat) := n * (n + 1) * (n + 2) / 6
def four (n : Nat) := n * (n + 1) * (n + 2) * (n + 3) / 24
def idx (f : Nat → Nat) (n : Nat) : Nat :=
  (List.range (n+1)).foldl (fun k i => if f i ≤ n then i else k) 0
def m2 (n : Nat) : Nat :=
  let t := idx tri n
  tetra t + tri (n-tri t)
def m3 (n : Nat) : Nat :=
  let t := idx tetra n
  four t + m2 (n-tetra t)

-- All diffuse partitions of a total marked-centralizer cost <= 6.
theorem diffuse_six : ∀ s q : Fin 7,
    0 < s.val → 0 < q.val → s.val+q.val ≤ 6 → m2 s.val + m3 q.val ≤ 8 := by decide

-- Starting comparisons for e=1 and e=2 in the unbounded smaller-base induction.
theorem small_bases : m2 14 = 30 ∧ 30 < 4^2+2*4+9 ∧
    m2 12 = 23 ∧ 23 < 3^2+4*3+9 := by decide

-- The exact critical-budget ordinary shadow bounds.
theorem ordinary_table : (List.range 7).map m2 = [0,1,2,4,5,7,10] := by decide
theorem third_table : (List.range 7).map m3 = [0,1,2,3,5,6,7] := by decide

#print axioms diffuse_six
#print axioms small_bases
#print axioms ordinary_table
#print axioms third_table

end ScalarMarkedCentralizer6
