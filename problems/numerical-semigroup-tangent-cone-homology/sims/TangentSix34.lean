import Std

namespace TangentSix34

set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- The exact arithmetic statement is separate from the analytic Koszul
-- comparison and integral homology argument in the manuscript.
def g (i : Fin 6) : Nat := [11,13,14,16,17,18][i.val]!
def four : List (List Nat) :=
  [[0,3,5,5],[0,4,4,5],[1,2,5,5],[1,3,3,5],[1,3,4,4],
   [2,2,4,5],[2,3,3,4]]
def five : List (List Nat) :=
  [[0,0,0,1,4],[0,0,0,2,3],[0,0,1,2,2],[0,1,1,1,1]]

theorem sum_bounds (xs : List Nat) (h : ∀ x ∈ xs, 11 ≤ x ∧ x ≤ 18) :
    11 * xs.length ≤ xs.sum ∧ xs.sum ≤ 18 * xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : 11 ≤ x ∧ x ≤ 18 := h x (by simp)
    have ht : ∀ y ∈ xs, 11 ≤ y ∧ y ≤ 18 := fun y hy => h y (by simp [hy])
    have hb := ih ht
    simp only [List.length_cons, List.sum_cons]
    omega

theorem factorization_length (xs : List Nat) (h : ∀ x ∈ xs, 11 ≤ x ∧ x ≤ 18)
    (hs : xs.sum = 63) : xs.length = 4 ∨ xs.length = 5 := by
  have hb := sum_bounds xs h
  omega

theorem generator_range : ∀ i : Fin 6, 11 ≤ g i ∧ g i ≤ 18 := by decide

theorem four_exact : ∀ a b c d : Fin 6, a ≤ b → b ≤ c → c ≤ d →
    (g a + g b + g c + g d = 63 ↔ [a.val,b.val,c.val,d.val] ∈ four) := by decide

theorem five_exact : ∀ a b c d e : Fin 6, a ≤ b → b ≤ c → c ≤ d → d ≤ e →
    (g a + g b + g c + g d + g e = 63 ↔ [a.val,b.val,c.val,d.val,e.val] ∈ five) := by decide

def mask (xs : List Nat) : Nat := xs.foldl (fun m i => m ||| (2^i)) 0
def faces (xs : List (List Nat)) : List Nat :=
  (List.range 64).filter fun f => xs.any fun x => (f &&& mask x) == f

def rp : List (List Nat) :=
  [[0,1,2],[0,2,3],[0,1,4],[1,3,4],[2,3,4],
   [1,2,5],[0,3,5],[1,3,5],[0,4,5],[2,4,5]]

theorem base_exact : faces (four ++ five) = faces rp := by decide

theorem upper_cone : ∀ f : Fin 64, f.val ∈ faces five →
    (f.val ||| 1) ∈ faces five := by decide

theorem triangle_count : rp.length = 10 := by decide

theorem edge_degree : ∀ a b : Fin 6, a < b →
    (rp.filter fun f => f.contains a.val && f.contains b.val).length = 2 := by decide

theorem link_degree : ∀ a : Fin 6,
    (rp.filter fun f => f.contains a.val).length = 5 := by decide

#print axioms sum_bounds
#print axioms factorization_length
#print axioms generator_range
#print axioms four_exact
#print axioms five_exact
#print axioms base_exact
#print axioms upper_cone
#print axioms triangle_count
#print axioms edge_degree
#print axioms link_degree

end TangentSix34
