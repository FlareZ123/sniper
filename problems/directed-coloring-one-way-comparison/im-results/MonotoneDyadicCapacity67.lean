import Std

namespace MonotoneDyadicCapacity67

-- The exponent is the amount of depth reserved above the bottom level.
def weight : List Nat → Nat
  | [] => 0
  | e :: xs => 2^e + weight xs

def Sorted (xs : List Nat) : Prop := xs.Pairwise (fun a b => b ≤ a)

-- Inorder labels of a binary tree of height at most h; a node with
-- exponent e is permitted only at depth at most h - e (depth starts at 1).
inductive Feasible : Nat → List Nat → Prop
  | empty (h : Nat) : Feasible h []
  | node {h e : Nat} {l r : List Nat} :
      e ≤ h → Feasible h l → Feasible h r → Feasible (h+1) (l ++ e :: r)

theorem weight_append (l r : List Nat) : weight (l ++ r) = weight l + weight r := by
  induction l with
  | nil => simp [weight]
  | cons e l ih => simp [weight, ih, Nat.add_assoc]

theorem weight_mem_le (xs : List Nat) (e : Nat) (he : e ∈ xs) : 2^e ≤ weight xs := by
  induction xs with
  | nil => simp at he
  | cons a xs ih =>
    simp only [List.mem_cons] at he
    rcases he with h | h
    · subst a; simp [weight]
    · have h' := ih h; change 2^e ≤ 2^a + weight xs; exact Nat.le_trans h' (Nat.le_add_left _ _)

theorem pow_dvd (a b : Nat) (hab : a ≤ b) : 2^a ∣ 2^b := by
  refine ⟨2^(b-a), ?_⟩
  rw [← Nat.pow_add]
  congr 1
  omega

theorem sum_dvd (xs : List Nat) (e : Nat) (he : ∀ a ∈ xs, e ≤ a) : 2^e ∣ weight xs := by
  induction xs with
  | nil => exact Nat.dvd_zero _
  | cons a xs ih =>
    exact Nat.dvd_add (pow_dvd e a (he a (by simp))) (ih (fun b hb => he b (by simp [hb])))

theorem sorted_split (l r : List Nat) (e : Nat) (hs : Sorted (l ++ e :: r)) :
    Sorted l ∧ Sorted r ∧ (∀ a ∈ l, e ≤ a) := by
  unfold Sorted at *
  have h := List.pairwise_append.mp hs
  exact ⟨h.1, (List.pairwise_cons.mp h.2.1).2, fun a ha => h.2.2 a ha e (by simp)⟩

theorem split_cross (xs : List Nat) (M : Nat) (hm : 0 < M) (hw : M ≤ weight xs) :
    ∃ (l : List Nat) (e : Nat) (r : List Nat),
      xs = l ++ e :: r ∧ weight l < M ∧ M ≤ weight l + 2^e := by
  induction xs generalizing M with
  | nil => simp [weight] at hw; omega
  | cons e xs ih =>
    by_cases h : M ≤ 2^e
    · exact ⟨[], e, xs, rfl, hm, by simpa [weight] using h⟩
    · have hpos : 0 < M - 2^e := by omega
      have hsum : M - 2^e ≤ weight xs := by simp [weight] at hw; omega
      obtain ⟨l, a, r, hxs, hl, hr⟩ := ih (M-2^e) hpos hsum
      refine ⟨e::l, a, r, ?_, ?_, ?_⟩
      · simp [hxs]
      · simp [weight]; omega
      · simp [weight]; omega

theorem lift {h : Nat} {xs : List Nat} (hf : Feasible h xs) : Feasible (h+1) xs := by
  induction hf with
  | empty h => exact Feasible.empty (h+1)
  | node he _ _ ihl ihr => exact Feasible.node (by omega) ihl ihr

-- Necessity: the left subtree sum is a multiple of the root weight,
-- so it leaves at least one root weight below the dyadic midpoint.
theorem necessary {h : Nat} {xs : List Nat} (hf : Feasible h xs) (hs : Sorted xs) :
    weight xs < 2^h := by
  induction hf with
  | empty h => simp [weight, Nat.two_pow_pos]
  | @node h e l r he _ _ ihl ihr =>
    obtain ⟨hsl, hsr, hrel⟩ := sorted_split l r e hs
    have hl := ihl hsl
    have hr := ihr hsr
    have hdiv := Nat.dvd_sub (pow_dvd e h he) (sum_dvd l e hrel)
    have hp : 0 < 2^h - weight l := by omega
    have hgap := Nat.le_of_dvd hp hdiv
    rw [weight_append, Nat.pow_succ]
    simp only [weight]
    omega

-- Sufficiency: the first crossing of the midpoint must land exactly
-- on it by divisibility. Recurse independently in the two subtrees.
theorem sufficient (h : Nat) (xs : List Nat) (hs : Sorted xs) (hw : weight xs < 2^h) :
    Feasible h xs := by
  induction h generalizing xs with
  | zero =>
    cases xs with
    | nil => exact Feasible.empty 0
    | cons e xs =>
      have hp := Nat.two_pow_pos e
      simp [weight] at hw
  | succ h ih =>
    by_cases hsmall : weight xs < 2^h
    · exact lift (ih xs hs hsmall)
    · have hM : 2^h ≤ weight xs := by omega
      obtain ⟨l, e, r, hxs, hl, hc⟩ := split_cross xs (2^h) (Nat.two_pow_pos h) hM
      subst xs
      obtain ⟨hsl, hsr, hrel⟩ := sorted_split l r e hs
      have he : e ≤ h := by
        by_cases hle : e ≤ h
        · exact hle
        · have hp : 2^(h+1) ≤ 2^e := Nat.pow_le_pow_right (by decide : 0 < 2) (by omega)
          have hm := weight_mem_le (l ++ e :: r) e (by simp)
          omega
      have hdiv := Nat.dvd_sub (pow_dvd e h he) (sum_dvd l e hrel)
      have hp : 0 < 2^h - weight l := by omega
      have hgap := Nat.le_of_dvd hp hdiv
      have hex : weight l + 2^e = 2^h := by omega
      have hr : weight r < 2^h := by
        rw [weight_append, Nat.pow_succ] at hw
        simp only [weight] at hw
        omega
      exact Feasible.node he (ih l hsl hl) (ih r hsr hr)

theorem exact_capacity (h : Nat) (xs : List Nat) (hs : Sorted xs) :
    Feasible h xs ↔ weight xs < 2^h :=
  ⟨fun hf => necessary hf hs, sufficient h xs hs⟩

#print axioms exact_capacity
end MonotoneDyadicCapacity67
