import Std

/-! Partition Möbius cancellation for the component-partition reliability expansion.
The recursive encoding inserts a fresh vertex into each existing block or into a
new singleton block. Block order is fixed by reverse order of creation. -/
namespace ReliabilityMobius98

abbrev Partition := List (List Nat)

def insertExisting (x : Nat) : Partition → List Partition
  | [] => []
  | b :: bs => ((x :: b) :: bs) :: (insertExisting x bs).map (fun p => b :: p)

def extend (x : Nat) (p : Partition) : List Partition :=
  ([x] :: p) :: insertExisting x p

def partitions : Nat → List Partition
  | 0 => [[]]
  | n+1 => (partitions n).flatMap (extend n)

/-- Signed Möbius weight for a nonempty partition; weight 0 is unused. -/
def weight : Nat → Int
  | 0 => 0
  | 1 => 1
  | k+2 => -((k+1 : Nat) : Int) * weight (k+1)

theorem weight_succ (k : Nat) (hk : k > 0) :
    weight (k+1) = -(k : Int) * weight k := by
  cases k with
  | zero => omega
  | succ k => rfl

def factorial : Nat → Int
  | 0 => 1
  | k+1 => ((k+1 : Nat) : Int) * factorial k

/-- The recursive weight is precisely the signed factorial used in the paper. -/
theorem weight_signed_factorial (k : Nat) :
    weight (k+1) = (-1 : Int)^k * factorial k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [weight_succ (k+1) (by omega), ih, factorial, Int.pow_succ]
    simp only [Int.neg_mul, Int.mul_neg, Int.mul_one]
    ac_rfl

/-- Adding a fresh label to an existing block preserves block count. -/
theorem existing_length (x : Nat) (p : Partition) (q : Partition)
    (hq : q ∈ insertExisting x p) : q.length = p.length := by
  induction p generalizing q with
  | nil => simp [insertExisting] at hq
  | cons b bs ih =>
    simp [insertExisting] at hq
    rcases hq with h | ⟨p', hp', h⟩
    · subst q; rfl
    · subst q; simp [ih p' hp']

theorem existing_count (x : Nat) (p : Partition) :
    (insertExisting x p).length = p.length := by
  induction p with
  | nil => rfl
  | cons b bs ih => simp [insertExisting, ih]

theorem sum_constant {α : Type} (l : List α) (c : Int) :
    (l.map (fun _ => c)).sum = (l.length : Int) * c := by
  induction l with
  | nil => simp
  | cons a l ih => simp [ih, Int.add_mul, Int.add_comm]

theorem sum_congr_mem {α : Type} (l : List α) (f g : α → Int)
    (h : ∀ a ∈ l, f a = g a) : (l.map f).sum = (l.map g).sum := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [h a (by simp), ih (fun b hb => h b (by simp [hb]))]

theorem existing_weight (x : Nat) (p : Partition) :
    ((insertExisting x p).map (fun q => weight q.length)).sum =
      (p.length : Int) * weight p.length := by
  rw [sum_congr_mem _ _ (fun _ => weight p.length) (fun q hq => by rw [existing_length x p q hq]), sum_constant, existing_count]

/-- Each nonempty partition's possible extensions cancel exactly. -/
theorem extension_cancel (x : Nat) (p : Partition) (h : p.length > 0) :
    ((extend x p).map (fun q => weight q.length)).sum = 0 := by
  simp only [extend, List.map_cons, List.sum_cons, List.length_cons]
  rw [existing_weight, weight_succ _ h]
  simp only [Int.neg_mul]
  omega

/-- Every extension, including those from an empty parent, has a block. -/
theorem extension_nonempty (x : Nat) (p q : Partition) (hq : q ∈ extend x p) : q.length > 0 := by
  simp [extend] at hq
  rcases hq with h | h
  · subst q; simp
  · rw [existing_length x p q h]
    cases p with
    | nil => simp [insertExisting] at h
    | cons b bs => simp

theorem partitions_nonempty (n : Nat) (p : Partition) (hp : p ∈ partitions (n+1)) : p.length > 0 := by
  simp only [partitions, List.mem_flatMap] at hp
  obtain ⟨q, _, hq⟩ := hp
  exact extension_nonempty n q p hq

theorem sum_flatMap_zero {α β : Type} (l : List α) (f : α → List β) (g : β → Int)
    (h : ∀ a ∈ l, ((f a).map g).sum = 0) : ((l.flatMap f).map g).sum = 0 := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [List.flatMap_cons, List.map_append, List.sum_append]
    rw [h a (by simp), ih (fun b hb => h b (by simp [hb]))]
    simp

/-- Sum of partition Möbius weights for j components is 1 iff j=1. -/
theorem partition_mobius (j : Nat) (hj : j > 0) :
    ((partitions j).map (fun p => weight p.length)).sum = if j = 1 then 1 else 0 := by
  cases j with
  | zero => omega
  | succ j =>
    cases j with
    | zero => rfl
    | succ k =>
      have hne : k+1+1 ≠ 1 := by omega
      simp only [if_neg hne, partitions]
      apply sum_flatMap_zero
      intro p hp
      exact extension_cancel (k+1) p (partitions_nonempty k p hp)

/-- Exact lower-level sign recurrence for the signed factorial. -/
theorem weight_add_one_cancel (k : Nat) (hk : k > 0) :
    (k : Int) * weight k + weight (k+1) = 0 := by
  rw [weight_succ k hk]
  simp only [Int.neg_mul]
  omega

#print axioms weight_succ
#print axioms weight_signed_factorial
#print axioms existing_length
#print axioms existing_count
#print axioms extension_cancel
#print axioms partitions_nonempty
#print axioms partition_mobius
#print axioms weight_add_one_cancel
end ReliabilityMobius98
