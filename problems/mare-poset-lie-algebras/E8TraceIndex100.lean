import Std

set_option warningAsError true

namespace E8TraceIndex

-- The central vertex is 0; the arms have lengths 4, 2, 1.
def C (i j : Fin 8) : Int :=
  if i = j then 2 else
  if (i.val, j.val) ∈ ([(0,1),(1,0),(1,2),(2,1),(2,3),(3,2),(3,4),(4,3),
    (0,5),(5,0),(5,6),(6,5),(0,7),(7,0)] : List (Nat × Nat)) then -1 else 0

def invRows : Array (Array Int) := #[
  #[30,24,18,12,6,20,10,15],
  #[24,20,15,10,5,16,8,12],
  #[18,15,12,8,4,12,6,9],
  #[12,10,8,6,3,8,4,6],
  #[6,5,4,3,2,4,2,3],
  #[20,16,12,8,4,14,7,10],
  #[10,8,6,4,2,7,4,5],
  #[15,12,9,6,3,10,5,8]]

def B (i j : Fin 8) : Int := invRows[i.val]![j.val]!

def mul (A B : Fin 8 → Fin 8 → Int) (i j : Fin 8) : Int :=
  (List.finRange 8).foldl (fun s k => s + A i k * B k j) 0

theorem cartan_inverse : ∀ i j : Fin 8, mul C B i j = if i = j then 1 else 0 := by
  decide

theorem inverse_cartan : ∀ i j : Fin 8, mul B C i j = if i = j then 1 else 0 := by
  decide

-- The scalar consequence of the strict commutator inequality.
theorem t_at_least_two (t s : Nat) (hs : 1 ≤ s) (h : s < t*t) : 2 ≤ t := by
  cases t with
  | zero => simp at h
  | succ t =>
    cases t with
    | zero => simp at h; omega
    | succ t => omega

-- A connected adjoint component has at least 248 vertices, hence at least 247 edges.
theorem adjoint_edges (t m : Nat) (hm : m = 60*t) (h : 247 ≤ m) : 300 ≤ m := by
  omega

theorem adjoint_248_range (t : Nat) (h : 247 ≤ 60*t) (h2 : 3600*t ≤ 248*248) : 5 ≤ t ∧ t ≤ 17 := by
  omega

#print axioms cartan_inverse
#print axioms inverse_cartan
#print axioms t_at_least_two
#print axioms adjoint_edges
#print axioms adjoint_248_range

end E8TraceIndex
