import Std

namespace RepeatedRoles122

/-- Ordered selections of k distinct list positions. -/
def injCount : Nat → List Nat → Nat
  | 0, _ => 1
  | k+1, xs => (xs.map (fun x => injCount k (xs.erase x))).sum

/-- The nonnegative falling factorial, using truncated natural subtraction. -/
def fall (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => n * fall (n-1) k

theorem sum_const_map (xs : List Nat) (c : Nat) :
    (xs.map (fun _ => c)).sum = xs.length * c := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.add_mul, Nat.add_comm]

theorem injCount_eq_fall (k : Nat) (xs : List Nat) :
    injCount k xs = fall xs.length k := by
  induction k generalizing xs with
  | zero => rfl
  | succ k ih =>
    simp only [injCount, fall]
    have heq : xs.map (fun x => injCount k (xs.erase x)) =
        xs.map (fun _ => fall (xs.length-1) k) := by
      apply List.map_congr_left
      intro x hx
      rw [ih, List.length_erase_of_mem hx]
    rw [heq, sum_const_map]

/-- Remove each selected leaf once, in any given list order. -/
def eraseAll (xs : List Nat) : List Nat → List Nat
  | [] => xs
  | a :: as => eraseAll (xs.erase a) as

theorem eraseAll_length (xs used : List Nat) (hu : used.Nodup)
    (hs : used ⊆ xs) : (eraseAll xs used).length = xs.length-used.length := by
  induction used generalizing xs with
  | nil => simp [eraseAll]
  | cons a rest ih =>
    have hnd := List.nodup_cons.mp hu
    have ha : a ∈ xs := hs (by simp)
    have hrest : rest ⊆ xs.erase a := by
      intro b hb
      have hne : b ≠ a := by
        intro h
        subst b
        exact hnd.1 hb
      exact (List.mem_erase_of_ne hne).2 (hs (by simp [hb]))
    simp only [eraseAll, List.length_cons]
    rw [ih (xs.erase a) hnd.2 hrest, List.length_erase_of_mem ha]
    omega

theorem fresh_atom_count (xs used : List Nat) (k : Nat)
    (hu : used.Nodup) (hs : used ⊆ xs) :
    injCount k (eraseAll xs used) = fall (xs.length-used.length) k := by
  rw [injCount_eq_fall, eraseAll_length xs used hu hs]

theorem fall_insufficient (n k : Nat) (h : n < k) : fall n k = 0 := by
  induction k generalizing n with
  | zero => omega
  | succ k ih =>
    cases n with
    | zero => simp [fall]
    | succ n =>
      have hn : n < k := by omega
      simp [fall, ih n hn]

/-- Eight times the matching count, expressed through the first three power sums. -/
theorem quartic_matching_polynomial (p1 p2 p3 : Int) :
    (p2-p1)*(p2-p1) - 2*(p2-p1) - 4*(p3-3*p2+2*p1) =
    p2*p2 - 2*p1*p2 + p1*p1 - 4*p3 + 10*p2 - 6*p1 := by
  grind

#print axioms sum_const_map
#print axioms injCount_eq_fall
#print axioms eraseAll_length
#print axioms fresh_atom_count
#print axioms fall_insufficient
#print axioms quartic_matching_polynomial
end RepeatedRoles122
