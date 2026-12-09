import Std

namespace LaneHeaders23

-- false = a, true = b; the number of b's is additive.
def bcount : List Bool → Nat
  | [] => 0
  | x :: xs => (if x then 1 else 0) + bcount xs

theorem bcount_append (xs ys : List Bool) :
    bcount (xs ++ ys) = bcount xs + bcount ys := by
  induction xs with
  | nil => simp [bcount]
  | cons x xs ih => simp [bcount, ih, Nat.add_assoc]

theorem bcount_zeros (n : Nat) : bcount (List.replicate n false) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ, bcount, ih]

theorem bcount_ones (n : Nat) : bcount (List.replicate n true) = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ, bcount, ih, Nat.add_comm]

-- A proper prefix ending at the same positive b-rank cannot itself end in b.
theorem ending_rank_antichain (xs ys : List Bool) (s : Nat)
    (hx : bcount (xs ++ [true]) = s)
    (hy : bcount (ys ++ [true]) = s)
    (h : ∃ t, ys ++ [true] = (xs ++ [true]) ++ t) :
    xs ++ [true] = ys ++ [true] := by
  obtain ⟨t, ht⟩ := h
  rcases List.eq_nil_or_concat t with hnil | ⟨init,last,hcons⟩
  · subst t
    simpa using ht.symm
  · rw [hcons, List.concat_eq_append, ← List.append_assoc] at ht
    have hh := congrArg List.getLast? ht
    simp only [List.getLast?_append, List.getLast?_singleton, Option.some_or] at hh
    have heq : true = last := Option.some.inj hh
    subst last
    have hb := congrArg bcount ht
    simp [bcount_append, bcount] at hb
    simp [bcount_append, bcount] at hx hy
    omega

-- Distinct terminating bases of equal b-rank remain incomparable after arbitrary a-padding.
theorem padded_lane_collision (xs ys : List Bool) (s m n : Nat)
    (hx : bcount (xs ++ [true]) = s)
    (hy : bcount (ys ++ [true]) = s)
    (h : ∃ t, (ys ++ [true]) ++ List.replicate n false =
        ((xs ++ [true]) ++ List.replicate m false) ++ t) :
    xs ++ [true] = ys ++ [true] := by
  obtain ⟨t, ht⟩ := h
  have p1 : (xs ++ [true]).IsPrefix ((ys ++ [true]) ++ List.replicate n false) := by
    exact ⟨List.replicate m false ++ t, by simpa [List.append_assoc] using ht.symm⟩
  have p2 : (ys ++ [true]).IsPrefix ((ys ++ [true]) ++ List.replicate n false) :=
    ⟨List.replicate n false, rfl⟩
  rcases List.prefix_or_prefix_of_prefix p1 p2 with hxy | hyx
  · obtain ⟨tail, ht'⟩ := hxy
    exact ending_rank_antichain xs ys s hx hy ⟨tail,ht'.symm⟩
  · obtain ⟨tail, ht'⟩ := hyx
    exact (ending_rank_antichain ys xs s hy hx ⟨tail,ht'.symm⟩).symm

-- Different unary-run headers cannot become comparable by appending any tails.
theorem unary_header_collision (k l : Nat) (xs ys : List Bool)
    (h : (List.replicate k true ++ [false] ++ xs).IsPrefix
      (List.replicate l true ++ [false] ++ ys)) : k = l := by
  induction k generalizing l with
  | zero =>
    cases l with
    | zero => rfl
    | succ l => simp [List.replicate_succ] at h
  | succ k ih =>
    cases l with
    | zero => simp [List.replicate_succ] at h
    | succ l =>
      have h' : (List.replicate k true ++ [false] ++ xs).IsPrefix
          (List.replicate l true ++ [false] ++ ys) := by
        simpa [List.replicate_succ] using h
      exact congrArg Nat.succ (ih l h')

theorem bcount_padded (xs : List Bool) (n : Nat) :
    bcount (xs ++ List.replicate n false) = bcount xs := by
  simp [bcount_append, bcount_zeros]

#print axioms bcount_append
#print axioms ending_rank_antichain
#print axioms padded_lane_collision
#print axioms unary_header_collision
#print axioms bcount_padded
end LaneHeaders23
