import Std

set_option warningAsError true
namespace ExtremalPhase100

-- A maximal internal gap uses the whole a-budget and forces the least b-count.
theorem extremal_counts (K d A B g : Nat)
    (hd : d ≤ B) (hK : A+B ≤ K) (hg : g ≤ A) (he : K-d ≤ g) :
    B=d ∧ A=K-d ∧ g=K-d := by omega

-- For any list of gaps, if the total equals one entry, all others vanish.
theorem gap_sum_decomp (xs : List Nat) (i : Nat) (hi : i < xs.length) :
    xs.sum = (xs.take i).sum + xs[i] + (xs.drop (i+1)).sum := by
  induction xs generalizing i with
  | nil => simp at hi
  | cons a xs ih =>
    cases i with
    | zero => simp
    | succ i =>
      have h : i < xs.length := by simpa using hi
      have he := ih i h
      simp [List.take_succ_cons, List.drop_succ_cons] at *
      omega

theorem sum_zero_replicate (xs : List Nat) (h : xs.sum = 0) :
    xs = List.replicate xs.length 0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp at h
    calc
      a :: xs = 0 :: List.replicate xs.length 0 := by
        rw [h.1]
        exact congrArg (List.cons 0) (ih h.2)
      _ = List.replicate (a :: xs).length 0 := by simp [List.replicate_succ]

theorem unique_maximal_gap (xs : List Nat) (i : Nat) (hi : i < xs.length)
    (h : xs.sum = xs[i]) :
    xs = List.replicate i 0 ++ [xs[i]] ++ List.replicate (xs.length-i-1) 0 := by
  have hs := gap_sum_decomp xs i hi
  have h1 : (xs.take i).sum = 0 := by omega
  have h2 : (xs.drop (i+1)).sum = 0 := by omega
  have he : xs = xs.take i ++ [xs[i]] ++ xs.drop (i+1) := by
    have hsplit := List.take_append_drop i xs
    rw [List.drop_eq_getElem_cons hi] at hsplit
    simp at hsplit ⊢
  rw [sum_zero_replicate _ h1, sum_zero_replicate _ h2] at he
  simpa [Nat.min_eq_left (by omega : i ≤ xs.length), Nat.sub_sub] using he

-- (1-q^d) p^(K-d) >= 2 p^K, p=2/3, q=1/3, d>=2.
theorem extremal_margin (d : Nat) (hd : 2 ≤ d) :
    2 * 2^d + 1 ≤ 3^d := by
  obtain ⟨t, ht⟩ := Nat.exists_eq_add_of_le hd
  rw [ht, Nat.pow_add, Nat.pow_add]
  have hp : 2^t ≤ 3^t := Nat.pow_le_pow_left (by decide) t
  have hpos : 0 < 2^t := Nat.two_pow_pos t
  omega

#print axioms extremal_counts
#print axioms gap_sum_decomp
#print axioms unique_maximal_gap
#print axioms extremal_margin
end ExtremalPhase100
