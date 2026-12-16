import Std

namespace HallPoset81

theorem sumSquares_le (xs : List Nat) :
    (xs.map (fun x => x*x)).sum ≤ xs.sum * xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [Nat.add_mul, Nat.mul_add, Nat.mul_add]
    omega

theorem expand_capacity (k s f r : Nat) :
    2*f*r + (k+s)*(k+s) + (k+2*s+s*s) =
      2*f*r + k*(k+1) + 2*s*(k+s+1) := by
  grind

theorem capacity_majorization (k s f r : Nat) (h : k+s+1 ≤ r) :
    2*f*r + (k+s)*(k+s) + (k+2*s+s*s) ≤
      2*(f+s)*r + k*(k+1) := by
  rw [expand_capacity]
  have hs := Nat.mul_le_mul_left (2*s) h
  have he : 2*(f+s)*r + k*(k+1) =
      2*f*r + k*(k+1) + 2*s*r := by grind
  rw [he]
  omega

theorem remove_incomparability_cost (m e total : Nat)
    (h : 2*m + 2*e ≤ total) : 2*m ≤ total - 2*e := by omega

def choose2 (k : Nat) : Nat := k*(k-1)/2

def colexCount (k e : Nat) : Nat :=
  if k == 0 then 1 else
  let l := (List.range (k+1)).foldl (fun a j => if choose2 j ≤ e then j else a) 0
  let s := e-choose2 l
  2^l + (2^s-1) + (k-l)

def maxTop (q r m : Nat) : Nat :=
  (List.range (q+1)).foldl (fun best k =>
    let b := (q-k)*r+k*(k+1)/2
    if 2*q-k ≤ m ∧ m ≤ b then
      max best (colexCount k (min (choose2 k) (b-m))) else best) 0

def tab : List Nat :=
  [40,36,34,33] ++ List.replicate 7 32 ++ [24,20,18,17] ++
  List.replicate 8 16 ++ [12,10,9] ++ List.replicate 9 8 ++
  [6,5] ++ List.replicate 10 4 ++ [3] ++ List.replicate 11 2 ++
  List.replicate 12 1

theorem exact_table : (List.range 71).map (fun i => maxTop 9 13 (i+47)) = tab := by decide

theorem range_47_84 : (List.range 38).all (fun i => maxTop 9 13 (i+47) ≤ 40) = true := by decide

theorem degree_17_19 : (List.range 30).all (fun i => maxTop 9 13 (i+55) ≤ 32) = true := by decide

#print axioms sumSquares_le
#print axioms expand_capacity
#print axioms capacity_majorization
#print axioms remove_incomparability_cost
#print axioms exact_table
#print axioms range_47_84
#print axioms degree_17_19

end HallPoset81
