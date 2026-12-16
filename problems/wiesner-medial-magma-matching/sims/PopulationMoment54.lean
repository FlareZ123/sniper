import Std

namespace PopulationMoment54

def chooseTwo : Nat → Nat
  | 0 => 0
  | n+1 => chooseTwo n + n

def unorderedPairs : List α → List (α × α)
  | [] => []
  | x :: xs => xs.map (fun y => (x,y)) ++ unorderedPairs xs

theorem pairs_length (xs : List α) : (unorderedPairs xs).length = chooseTwo xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [unorderedPairs, chooseTwo, ih, Nat.add_comm]

def countBoth (p : α → Bool) (x : α × α) : Bool := p x.1 && p x.2

theorem count_map_pair (p : α → Bool) (x : α) (xs : List α) :
    (xs.map (fun y => (x,y))).countP (countBoth p) = if p x then xs.countP p else 0 := by
  induction xs with
  | nil => simp
  | cons y ys ih =>
    cases hx : p x <;> cases hy : p y <;>
      simp [countBoth, hx, hy, ih]

theorem count_pairs (p : α → Bool) (xs : List α) :
    (unorderedPairs xs).countP (countBoth p) = chooseTwo (xs.countP p) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [unorderedPairs, List.countP_append, count_map_pair, ih]
    cases hx : p x <;> simp [hx, chooseTwo, Nat.add_comm]

-- A finite sum bound, requiring no distinctness assumption on the row list.
theorem sum_map_bound (xs : List α) (f : α → Nat) (B : Nat)
    (h : ∀ x ∈ xs, f x ≤ B) : (xs.map f).sum ≤ xs.length * B := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : f x ≤ B := h x (by simp)
    have ht : (xs.map f).sum ≤ xs.length * B := ih (fun y hy => h y (by simp [hy]))
    simp [Nat.succ_mul]
    omega

theorem sum_map_zero (xs : List α) : (xs.map (fun _ => (0 : Nat))).sum = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [ih]

theorem sum_map_add (xs : List α) (f g : α → Nat) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [ih, Nat.add_assoc, Nat.add_left_comm]

theorem sum_map_swap (xs : List α) (ys : List β) (f : α → β → Nat) :
    (xs.map (fun x => (ys.map (f x)).sum)).sum =
      (ys.map (fun y => (xs.map (fun x => f x y)).sum)).sum := by
  induction xs with
  | nil => simp [sum_map_zero]
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [ih, sum_map_add]

theorem countP_as_sum (xs : List α) (p : α → Bool) :
    xs.countP p = (xs.map (fun x => if p x then 1 else 0)).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih => cases h : p x <;> simp [h, ih, Nat.add_comm]

-- Features may themselves be j-subsets of an underlying threshold-feature set.
-- The interface obligation is the bound B on common feature objects for each pair.
theorem feature_moment (rows : List α) (features : List β) (has : α → β → Bool)
    (B : Nat)
    (h : ∀ q ∈ unorderedPairs rows,
      features.countP (fun t => has q.1 t && has q.2 t) ≤ B) :
    (features.map (fun t => chooseTwo (rows.countP (fun x => has x t)))).sum ≤
      chooseTwo rows.length * B := by
  have heq : (features.map (fun t => chooseTwo (rows.countP (fun x => has x t)))).sum =
      ((unorderedPairs rows).map (fun q => features.countP (fun t => has q.1 t && has q.2 t))).sum := by
    calc
      _ = (features.map (fun t => (unorderedPairs rows).countP (countBoth (fun x => has x t)))).sum := by
        congr 1
        apply List.map_congr_left
        intro t ht
        exact (count_pairs (fun x => has x t) rows).symm
      _ = _ := by
        simp only [countP_as_sum, countBoth]
        exact sum_map_swap features (unorderedPairs rows) (fun t q => if has q.1 t && has q.2 t then 1 else 0)

  rw [heq, ← pairs_length rows]
  exact sum_map_bound _ _ B h

-- Twice the binomial tangent inequality over integers.  The adjacent-integer
-- product is nonnegative, so no convexity/rounding premise is needed.
theorem tangent_twice (n k : Int) : 2*k*n - k*(k+1) ≤ n*(n-1) := by
  have h : 0 ≤ (n-k)*(n-k-1) := by
    by_cases h0 : n-k ≤ 0
    · exact Int.mul_nonneg_of_nonpos_of_nonpos h0 (by omega)
    · exact Int.mul_nonneg (by omega) (by omega)
  simp only [Int.sub_mul, Int.mul_sub, Int.mul_add, Int.mul_assoc] at h ⊢
  have hnk : n*k = k*n := Int.mul_comm n k
  omega

inductive CoordLE : List Nat → List Nat → Prop
  | nil : CoordLE [] []
  | cons {x u : Nat} {xs us : List Nat} : x ≤ u → CoordLE xs us → CoordLE (x::xs) (u::us)

def overlap (x y : List Nat) : Nat := (List.zipWith Nat.min x y).sum

theorem min_mono (a b c d : Nat) (h : a ≤ c) (k : b ≤ d) : min a b ≤ min c d := by
  have h1 : min a b ≤ c := Nat.le_trans (Nat.min_le_left a b) h
  have h2 : min a b ≤ d := Nat.le_trans (Nat.min_le_right a b) k
  omega

theorem overlap_mono (x y u v : List Nat)
    (hx : CoordLE x u) (hy : CoordLE y v) :
    overlap x y ≤ overlap u v := by
  induction hx generalizing y v with
  | nil => simp [overlap]
  | cons h ht ih =>
    cases hy with
    | nil => simp [overlap]
    | cons h' ht' =>
      simp only [overlap, List.zipWith_cons_cons, List.sum_cons]
      have hm := min_mono _ _ _ _ h h'
      have htail := ih _ _ ht'
      exact Nat.add_le_add hm htail

-- Union of upward orthants with pairwise incompatible anchors.
theorem union_anticode (anchors : List (List Nat)) (R : Nat)
    (hp : ∀ u ∈ anchors, ∀ v ∈ anchors, R < overlap u v)
    (x y : List Nat)
    (hx : ∃ u ∈ anchors, CoordLE u x)
    (hy : ∃ v ∈ anchors, CoordLE v y) :
    R < overlap x y := by
  obtain ⟨u,hu,ux⟩ := hx
  obtain ⟨v,hv,vy⟩ := hy
  exact Nat.lt_of_lt_of_le (hp u hu v hv) (overlap_mono u v x y ux vy)

#print axioms pairs_length
#print axioms count_pairs
#print axioms sum_map_bound
#print axioms sum_map_swap
#print axioms feature_moment
#print axioms tangent_twice
#print axioms overlap_mono
#print axioms union_anticode
end PopulationMoment54
