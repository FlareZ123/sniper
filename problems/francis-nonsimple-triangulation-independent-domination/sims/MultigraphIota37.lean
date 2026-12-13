import Std

namespace MultigraphIota37
set_option maxRecDepth 8192
set_option maxHeartbeats 0

-- K4 with two vertices inserted into each of two opposite edges.
-- The planarity of the associated loopless plane multigraph is proved
-- by the digon-insertion construction in the manuscript.
def adj (a b : Fin 8) : Bool :=
  a != b &&
    ((a.val < 4 && b.val < 4) ||
     (a.val < 2 && 4 <= b.val && b.val < 6) ||
     (b.val < 2 && 4 <= a.val && a.val < 6) ||
     (2 <= a.val && a.val < 4 && 6 <= b.val) ||
     (2 <= b.val && b.val < 4 && 6 <= a.val))

def selected (m : Fin 256) (v : Fin 8) : Bool := m.val.testBit v.val

def count (m : Fin 256) : Nat :=
  ((List.finRange 8).filter (selected m)).length

def independent (m : Fin 256) : Bool :=
  (List.finRange 8).all fun a =>
    (List.finRange 8).all fun b =>
      !(selected m a && selected m b && adj a b)

def dominating (m : Fin 256) : Bool :=
  (List.finRange 8).all fun a =>
    (List.finRange 8).any fun b => selected m b && (a == b || adj a b)

def idSet (m : Fin 256) : Bool := independent m && dominating m

-- All 256 subsets, with the exact edge relation above. No native compiler trust.
theorem no_small_set : (List.finRange 256).all
    (fun m => !idSet m || decide (3 <= count m)) = true := by decide

theorem no_small_any (m : Fin 256) (h : idSet m = true) : 3 <= count m := by
  have hm := List.all_eq_true.mp no_small_set m (List.mem_finRange m)
  simpa [h] using hm

theorem explicit_set : idSet 193 = true := by decide

theorem explicit_size : count 193 = 3 := by decide

theorem eight_vertex_gap : 8 < 3 * count 193 := by decide

-- Arithmetic identity used for the balanced family of every order n >= 4.
theorem balanced_formula (p q : Nat) (h1 : p <= q) (h2 : q <= p + 1) :
    1 + p = (4 + p + q) / 2 - 1 := by omega

-- The averaging upper bound when at least three vertices are absent
-- from the independent union of the four extension sets.
theorem average_bound (n a b c d : Nat) (hn : 4 <= n)
    (h : a+b+c+d <= 2*n-3) :
    a <= n/2-1 ∨ b <= n/2-1 ∨ c <= n/2-1 ∨ d <= n/2-1 := by omega

#print axioms no_small_set
#print axioms no_small_any
#print axioms explicit_set
#print axioms explicit_size
#print axioms eight_vertex_gap
#print axioms balanced_formula
#print axioms average_bound
end MultigraphIota37
