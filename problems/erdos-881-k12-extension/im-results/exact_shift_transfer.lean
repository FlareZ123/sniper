import Lean

namespace ShiftTransfer

def sumN : List Nat → Nat
  | [] => 0
  | x :: xs => x + sumN xs

@[simp] theorem sumN_nil : sumN [] = 0 := rfl
@[simp] theorem sumN_cons (x : Nat) (xs : List Nat) : sumN (x :: xs) = x + sumN xs := rfl

theorem sumN_append (xs ys : List Nat) : sumN (xs ++ ys) = sumN xs + sumN ys := by
  induction xs with
  | nil => simp [sumN]
  | cons x xs ih => simp [sumN, ih, Nat.add_assoc]

theorem sumN_map_add_one (xs : List Nat) :
    sumN (xs.map (fun x => x + 1)) = sumN xs + xs.length := by
  induction xs with
  | nil => simp [sumN]
  | cons x xs ih =>
      simp [sumN, ih, Nat.add_assoc, Nat.add_left_comm, Nat.add_comm]

theorem sumN_map_sub_one (xs : List Nat) (h : ∀ x, x ∈ xs → 0 < x) :
    sumN (xs.map (fun x => x - 1)) + xs.length = sumN xs := by
  induction xs with
  | nil => simp [sumN]
  | cons x xs ih =>
      have hx : 0 < x := h x (by simp)
      have ht : ∀ y, y ∈ xs → 0 < y := by
        intro y hy
        exact h y (by simp [hy])
      have ih' := ih ht
      simp only [List.map_cons, sumN, List.length_cons] at *
      omega

def Shift (A : Nat → Prop) (x : Nat) : Prop :=
  x = 1 ∨ ∃ a, A a ∧ x = a + 1

/-- At-most k summands, represented by exactly k slots with zero padding. -/
def AtMostSum (A : Nat → Prop) (k n : Nat) : Prop :=
  ∃ xs : List Nat, xs.length = k ∧
    (∀ x, x ∈ xs → x = 0 ∨ A x) ∧ sumN xs = n

def ExactSum (S : Nat → Prop) (k n : Nat) : Prop :=
  ∃ xs : List Nat, xs.length = k ∧
    (∀ x, x ∈ xs → S x) ∧ sumN xs = n

/-- Exact-k sums from {1} ∪ (A+1) are precisely at-most-k sums from A,
shifted by k. -/
theorem atMost_iff_exact_shift (A : Nat → Prop) (k n : Nat) :
    AtMostSum A k n ↔ ExactSum (Shift A) k (n + k) := by
  constructor
  · rintro ⟨xs, hlen, hmem, hsum⟩
    refine ⟨xs.map (fun x => x + 1), ?_, ?_, ?_⟩
    · simpa using hlen
    · intro y hy
      rcases List.mem_map.mp hy with ⟨x, hx, rfl⟩
      rcases hmem x hx with hz | ha
      · left
        simp [hz]
      · right
        exact ⟨x, ha, rfl⟩
    · rw [sumN_map_add_one, hsum, hlen]
  · rintro ⟨ys, hlen, hmem, hsum⟩
    let xs := ys.map (fun y => y - 1)
    refine ⟨xs, ?_, ?_, ?_⟩
    · simp [xs, hlen]
    · intro x hx
      rcases List.mem_map.mp hx with ⟨y, hy, rfl⟩
      rcases hmem y hy with h1 | ⟨a, ha, hyEq⟩
      · left
        simp [h1]
      · right
        rw [hyEq]
        simp
    · have hpos : ∀ y, y ∈ ys → 0 < y := by
        intro y hy
        rcases hmem y hy with h1 | ⟨a, ha, hyEq⟩
        · omega
        · omega
      have hsum' := sumN_map_sub_one ys hpos
      simp [xs, hlen] at hsum'
      omega

def IsAsymptoticExactBasis (S : Nat → Prop) (k : Nat) : Prop :=
  ∃ N, ∀ n, N ≤ n → ExactSum S k n

/-- If 1 remains available, an exact-k asymptotic basis is also an
exact-(k+1) asymptotic basis. -/
theorem exact_basis_succ_of_one (S : Nat → Prop) (k : Nat)
    (hOne : S 1) (hBasis : IsAsymptoticExactBasis S k) :
    IsAsymptoticExactBasis S (k + 1) := by
  rcases hBasis with ⟨N, hN⟩
  refine ⟨N + 1, ?_⟩
  intro n hn
  have hn' : N ≤ n - 1 := by omega
  rcases hN (n - 1) hn' with ⟨xs, hlen, hmem, hsum⟩
  refine ⟨xs ++ [1], ?_, ?_, ?_⟩
  · simp [hlen]
  · intro x hx
    have hx' : x ∈ xs ∨ x = 1 := by simpa using hx
    rcases hx' with hxs | h1
    · exact hmem x hxs
    · simpa [h1] using hOne
  · simp [sumN_append, hsum]
    omega

end ShiftTransfer
