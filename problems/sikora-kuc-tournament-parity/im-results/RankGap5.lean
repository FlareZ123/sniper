import Std

namespace RankGap5

/-- The selected and discarded counts add to the candidate pool size. -/
theorem pool_lower_bound (r u k n b : Nat)
    (hk : k = r + u) (hr : r = n) (hu : b <= u) : n + b <= k := by
  omega

/-- If the candidate rank is bounded by the support rank, a lower bound
    on the pool size produces a lower bound on the actual affine surplus. -/
theorem central_surplus (r u k n b rank d h : Nat)
    (hk : k = r + u) (hr : r = n) (hu : b <= u)
    (hd : rank <= d) (hg : 2*d + h <= n + b) : 2*rank + h <= k := by
  omega

/-- The same argument applies when the observed rank bound depends on the
    residual sample, provided the selected block has a positive gap. -/
theorem adaptive_surplus (r u k t rank d e h : Nat)
    (hk : k = r + u) (hr : t <= r + e) (hu : t <= u + e)
    (hd : rank <= d) (hg : 2*d + 2*e + h <= 2*t) : 2*rank + h <= k := by
  omega

/-- A useful exact contrapositive: low pool surplus forces a retained
    or a discarded lower-tail event, not a condition on the code word. -/
theorem bad_pool (r u k t rank d e h : Nat)
    (hk : k = r + u) (hd : rank <= d)
    (hg : 2*d + 2*e + h <= 2*t) (hb : k < 2*rank + h) :
    r + e < t ∨ u + e < t := by
  omega

/-- Full-rank affine code surplus equals the number of coordinates minus
    twice the constraint rank. -/
theorem affine_surplus (k rank dim h : Nat)
    (hd : dim + rank = k) (hg : 2*rank + h <= k) : k + h <= 2*dim := by
  omega

/-- A finite mark list with Boolean retention gives exactly the count and
    group XOR in the augmented endpoint; no mark independence is asserted here. -/
def retainedCount : List (Bool × (BitVec d)) → Nat
  | [] => 0
  | (b, _) :: xs => (if b then 1 else 0) + retainedCount xs

def discardedCount : List (Bool × (BitVec d)) → Nat
  | [] => 0
  | (b, _) :: xs => (if b then 0 else 1) + discardedCount xs

def markedXor : List (Bool × (BitVec d)) → BitVec d
  | [] => 0
  | (b, v) :: xs => (if b then v else 0) ^^^ markedXor xs

def parityBit : List (Bool × (BitVec d)) → Bool
  | [] => false
  | (b, _) :: xs => b ^^ parityBit xs

theorem counts_add {d : Nat} (xs : List (Bool × (BitVec d))) :
    retainedCount xs + discardedCount xs = xs.length := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    rcases a with ⟨b,v⟩
    cases b <;> simp [retainedCount, discardedCount] <;> omega

theorem parityBit_correct {d : Nat} (xs : List (Bool × (BitVec d))) :
    parityBit xs = (retainedCount xs % 2 == 1) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    rcases a with ⟨b,v⟩
    cases b <;> simp [parityBit, retainedCount, ih]
    have he : retainedCount xs % 2 = 0 ∨ retainedCount xs % 2 = 1 := by omega
    rcases he with he | he <;> simp [he] <;> omega

theorem actual_marked_pool_surplus {d : Nat} (xs : List (Bool × (BitVec d)))
    (n b rank D h : Nat) (hr : retainedCount xs = n)
    (hu : b <= discardedCount xs) (hd : rank <= D)
    (hg : 2*D + h <= n+b) : 2*rank + h <= xs.length := by
  have hk := counts_add xs
  exact central_surplus (retainedCount xs) (discardedCount xs) xs.length n b rank D h
    hk.symm hr hu hd hg

/-- Literal enumeration of sublists of a pool, retaining multiplicity. -/
def subpools {α : Type} : List α → List (List α)
  | [] => [[]]
  | x :: xs => subpools xs ++ (subpools xs).map (List.cons x)

def maxNat : List Nat → Nat
  | [] => 0
  | x :: xs => max x (maxNat xs)

theorem maxNat_ge_mem {xs : List Nat} {n : Nat} (h : n ∈ xs) :
    n ≤ maxNat xs := by
  induction xs with
  | nil => simp at h
  | cons a xs ih =>
    simp only [List.mem_cons] at h
    rcases h with h | h
    · subst n; exact Nat.le_max_left _ _
    · exact Nat.le_trans (ih h) (Nat.le_max_right _ _)

theorem maxNat_le {xs : List Nat} {n : Nat}
    (h : ∀ a ∈ xs, a ≤ n) : maxNat xs ≤ n := by
  induction xs with
  | nil => simp [maxNat]
  | cons a xs ih =>
    apply Nat.max_le.mpr
    exact ⟨h a (by simp), ih (fun b hb => h b (by simp [hb]))⟩

/-- The subpool maximum includes every actual sublist, not merely sets
    of distinct mark values. -/
theorem mem_subpools_of_sublist {α : Type} {xs ys : List α}
    (h : ys.Sublist xs) : ys ∈ subpools xs := by
  induction h with
  | slnil => simp [subpools]
  | cons a h ih => exact List.mem_append.mpr (Or.inl ih)
  | cons_cons a h ih =>
    exact List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨_, ih, rfl⟩))

def poolSurplus {α : Type} (rank : List α → Nat) (xs : List α) : Nat :=
  maxNat ((subpools xs).map (fun ys => ys.length - 2*rank ys))

theorem surplus_ge_subpool {α : Type} (rank : List α → Nat)
    {xs ys : List α} (hy : ys ∈ subpools xs) :
    ys.length - 2*rank ys ≤ poolSurplus rank xs := by
  apply maxNat_ge_mem
  exact List.mem_map.mpr ⟨ys,hy,rfl⟩

/-- Insertion monotonicity needs no assumption on rank because old
    subpools are still available. -/
theorem surplus_insert_mono {α : Type} (rank : List α → Nat)
    (x : α) (xs : List α) : poolSurplus rank xs ≤ poolSurplus rank (x::xs) := by
  apply maxNat_le
  intro a ha
  rcases List.mem_map.mp ha with ⟨ys,hy,rfl⟩
  apply surplus_ge_subpool
  exact List.mem_append.mpr (Or.inl hy)

/-- Adding a single mark increases the maximal surplus by at most one,
    using only rank monotonicity under insertion. -/
theorem surplus_insert_lipschitz {α : Type} (rank : List α → Nat)
    (hr : ∀ (x : α) (xs : List α), rank xs ≤ rank (x::xs))
    (x : α) (xs : List α) : poolSurplus rank (x::xs) ≤ poolSurplus rank xs + 1 := by
  apply maxNat_le
  intro a ha
  rcases List.mem_map.mp ha with ⟨ys,hy,rfl⟩
  rcases List.mem_append.mp hy with hy | hy
  · have h := surplus_ge_subpool rank hy
    omega
  · rcases List.mem_map.mp hy with ⟨zs,hz,rfl⟩
    have h := surplus_ge_subpool rank hz
    have hmon := hr x zs
    simp only [List.length_cons]
    omega

theorem surplus_replace_first {α : Type} (rank : List α → Nat)
    (hr : ∀ (x : α) (xs : List α), rank xs ≤ rank (x::xs))
    (x y : α) (xs : List α) :
    poolSurplus rank (x::xs) ≤ poolSurplus rank (y::xs) + 1 := by
  have h := surplus_insert_lipschitz rank hr x xs
  have h' := surplus_insert_mono rank y xs
  omega

#print axioms pool_lower_bound
#print axioms central_surplus
#print axioms adaptive_surplus
#print axioms bad_pool
#print axioms affine_surplus
#print axioms counts_add
#print axioms parityBit_correct
#print axioms actual_marked_pool_surplus

#print axioms mem_subpools_of_sublist
#print axioms surplus_ge_subpool
#print axioms surplus_insert_mono
#print axioms surplus_insert_lipschitz
#print axioms surplus_replace_first

end RankGap5
