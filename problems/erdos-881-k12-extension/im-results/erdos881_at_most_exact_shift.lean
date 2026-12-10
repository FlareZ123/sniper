import Std.Tactic.Omega

namespace Erdos881

/-- An at-most-j sum, represented by exactly j slots with zero padding. -/
def AtMostSum (A : Nat -> Prop) (j n : Nat) : Prop :=
  Exists fun xs : List Nat =>
    xs.length = j /\ xs.sum = n /\ (forall x, x ∈ xs -> x = 0 \/ A x)

/-- A sum of exactly j elements; repetitions are allowed. -/
def ExactSum (S : Nat -> Prop) (j n : Nat) : Prop :=
  Exists fun xs : List Nat =>
    xs.length = j /\ xs.sum = n /\ (forall x, x ∈ xs -> S x)

/-- Shift A minus D by one and adjoin 1 as the padding element. -/
def Shifted (A D : Nat -> Prop) (x : Nat) : Prop :=
  x = 1 \/ Exists fun a => A a /\ Not (D a) /\ x = a + 1

theorem sum_map_add_one (xs : List Nat) :
    (xs.map (fun x => x + 1)).sum = xs.sum + xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
      simp [ih, Nat.add_assoc, Nat.add_left_comm, Nat.add_comm]

theorem sum_map_sub_one (xs : List Nat) (hpos : forall x, x ∈ xs -> 0 < x) :
    (xs.map (fun x => x - 1)).sum + xs.length = xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
      have hx : 0 < x := hpos x (by simp)
      have htail : forall y, y ∈ xs -> 0 < y := by
        intro y hy
        exact hpos y (by simp [hy])
      have hi := ih htail
      simp only [List.map_cons, List.sum_cons, List.length_cons]
      omega

/--
The exact-sum translation used in Yan, Lemma 2.1:
n is a sum of at most j elements of A minus D iff n+j is an exact
j-sum from {1} union ((A minus D)+1).
-/
theorem atMost_iff_exact_shift (A D : Nat -> Prop) (j n : Nat) :
    AtMostSum (fun a => A a /\ Not (D a)) j n <->
    ExactSum (Shifted A D) j (n + j) := by
  constructor
  · rintro ⟨xs, hlen, hsum, hmem⟩
    refine ⟨xs.map (fun x => x + 1), ?_, ?_, ?_⟩
    · simp [hlen]
    · rw [sum_map_add_one, hsum, hlen]
    · intro y hy
      rcases List.mem_map.mp hy with ⟨x, hx, rfl⟩
      rcases hmem x hx with hx0 | hA
      · left
        simp [hx0]
      · right
        exact ⟨x, hA.1, hA.2, rfl⟩
  · rintro ⟨ys, hlen, hsum, hmem⟩
    have hpos : forall y, y ∈ ys -> 0 < y := by
      intro y hy
      rcases hmem y hy with h1 | ⟨a, ha, hnd, hyEq⟩
      · simpa [h1]
      · rw [hyEq]
        exact Nat.zero_lt_succ a
    refine ⟨ys.map (fun y => y - 1), ?_, ?_, ?_⟩
    · simp [hlen]
    · have hh := sum_map_sub_one ys hpos
      rw [hlen, hsum] at hh
      exact Nat.add_right_cancel hh
    · intro x hx
      rcases List.mem_map.mp hx with ⟨y, hy, rfl⟩
      rcases hmem y hy with h1 | ⟨a, ha, hnd, hyEq⟩
      · left
        simp [h1]
      · right
        have hsub : y - 1 = a := by rw [hyEq]; omega
        rw [hsub]
        exact ⟨ha, hnd⟩

end Erdos881
