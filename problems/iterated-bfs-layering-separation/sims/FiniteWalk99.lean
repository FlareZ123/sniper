import Std
namespace FiniteWalk99
abbrev Arc (V : Type) := V × V
def revArc (e : Arc V) : Arc V := (e.2,e.1)
@[simp] theorem rev_rev (e : Arc V) : revArc (revArc e) = e := by cases e; rfl
def revWalk (l : List (Arc V)) := l.reverse.map revArc
theorem revWalk_involutive (l : List (Arc V)) : revWalk (revWalk l) = l := by
  simp [revWalk, List.map_reverse, List.map_map, Function.comp_def]
theorem reverse_prefix_count (p : Arc V → Bool) (l : List (Arc V)) :
    (revWalk l).dropLast.countP p = l.tail.countP (p ∘ revArc) := by
  cases l <;> simp [revWalk, List.countP_map]
theorem boundary_counts {T : Type} (p : T → Bool) (a b : T) (mid : List T) :
    (a :: (mid ++ [b])).dropLast.countP p + (if p b then 1 else 0) =
      (a :: (mid ++ [b])).tail.countP p + (if p a then 1 else 0) := by
  rw [List.dropLast_cons_of_ne_nil (by simp), List.dropLast_concat]
  simp [List.countP_cons, List.countP_append]
  omega
def alt : Nat → Bool → List Bool
  | 0, _ => []
  | n+1, b => b :: alt n (!b)
theorem alt_length (n : Nat) (b : Bool) : (alt n b).length = n := by
  induction n generalizing b with
  | zero => rfl
  | succ n ih => simp [alt, ih]
theorem alt_complement (n : Nat) (b : Bool) :
    (alt n b).countP id + (alt n (!b)).countP id = n := by
  induction n generalizing b with
  | zero => rfl
  | succ n ih =>
    cases b <;> simp [alt, List.countP_cons] at * <;> omega
theorem alt_difference (n : Nat) :
    (alt n false).countP id ≤ (alt n true).countP id ∧
    (alt n true).countP id ≤ (alt n false).countP id + 1 := by
  induction n with
  | zero => simp [alt]
  | succ n ih => simp [alt, List.countP_cons]; omega
theorem alt_count (n : Nat) (b : Bool) :
    2 * (alt n b).countP id ≤ n+1 ∧ n ≤ 2 * (alt n b).countP id+1 := by
  have h := alt_complement n false
  have j := alt_difference n
  cases b <;> simp at * <;> omega
#print axioms revWalk_involutive
#print axioms reverse_prefix_count
#print axioms boundary_counts
#print axioms alt_count
end FiniteWalk99
