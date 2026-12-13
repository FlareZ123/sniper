import Std

namespace LayerMonge5

/-- Integer-cost instance of the discrete convex balancing lemma. The paper
uses the same ordered-additive argument for real costs. -/
def slope (f : Nat → Int) (j : Nat) : Int := f (j+1) - f j

def balanced (f : Nat → Int) (k l : Nat) : Int :=
  (k : Int) * f (l / k) + Int.ofNat (l % k) * slope f (l / k)

theorem balanced_step (f : Nat → Int) (k l : Nat) (hk : 0 < k) :
    balanced f k (l+1) - balanced f k l = slope f (l/k) := by
  let r := l % k
  let v := l / k
  have hr : r < k := Nat.mod_lt l hk
  have he : l + 1 = (r+1) + k*v := by
    have := Nat.div_add_mod l k
    dsimp [r,v]
    omega
  have hd : (l+1)/k = (r+1)/k + v := by rw [he, Nat.add_mul_div_left _ _ hk]
  have hm : (l+1)%k = (r+1)%k := by rw [he, Nat.add_mul_mod_self_left]
  by_cases hc : r+1 = k
  · rw [hc, Nat.div_self hk] at hd
    rw [hc, Nat.mod_self] at hm
    have hv : 1 + v = v + 1 := by omega
    rw [hv] at hd
    unfold balanced
    rw [hd, hm]
    have hcast : (r : Int) + 1 = (k : Int) := by omega
    change (k : Int) * f (v+1) + (0 : Int) * slope f (v+1) -
      ((k : Int) * f v + (r : Int) * slope f v) = slope f v
    simp only [Int.zero_mul, Int.add_zero, slope]
    grind
  · have hlt : r+1 < k := by omega
    rw [Nat.div_eq_of_lt hlt, Nat.zero_add] at hd
    rw [Nat.mod_eq_of_lt hlt] at hm
    unfold balanced
    rw [hd, hm]
    change (k : Int) * f v + Int.ofNat (r+1) * slope f v -
      ((k : Int) * f v + (r : Int) * slope f v) = slope f v
    grind

theorem balanced_monge (f : Nat → Int)
    (hf : ∀ i j : Nat, i ≤ j → slope f i ≤ slope f j)
    (k₁ k₂ l₁ l₂ : Nat) (hk : 0 < k₁) (hkk : k₁ ≤ k₂) (hll : l₁ ≤ l₂) :
    balanced f k₁ l₁ + balanced f k₂ l₂ ≤
      balanced f k₁ l₂ + balanced f k₂ l₁ := by
  have hk₂ : 0 < k₂ := by omega
  have hl : l₂ = l₁ + (l₂-l₁) := by omega
  rw [hl]
  generalize l₂-l₁ = d
  induction d with
  | zero => simp
  | succ d ih =>
    have h₁ := balanced_step f k₁ (l₁+d) hk
    have h₂ := balanced_step f k₂ (l₁+d) hk₂
    have h₃ := hf ((l₁+d)/k₂) ((l₁+d)/k₁) (Nat.div_le_div_left hkk hk)
    change balanced f k₁ l₁ + balanced f k₂ (l₁+d+1) ≤ balanced f k₁ (l₁+d+1) + balanced f k₂ l₁
    omega

/-- A strictly convex cost improves every genuine balancing exchange. -/
theorem pair_balance_strict (f : Nat → Int)
    (hf : ∀ i j : Nat, i < j → slope f i < slope f j)
    (x y : Nat) (h : x+2 ≤ y) :
    f (x+1) + f (y-1) < f x + f y := by
  have hxy : x < y-1 := by omega
  have hstep := hf x (y-1) hxy
  unfold slope at hstep
  have hy : y-1+1 = y := by omega
  rw [hy] at hstep
  omega

/-- The row minima are monotone even with missing columns and nested
    prefix feasibility. No assertion about a particular implementation. -/
theorem leftmost_minimum_monotone
    (cost : Nat → Nat → Int) (valid : Nat → Prop)
    (i₁ i₂ j₁ j₂ b₁ b₂ : Nat) (hi : i₁ ≤ i₂) (hb : b₁ ≤ b₂)
    (monge : ∀ i i' j j', i ≤ i' → j ≤ j' →
       cost i j + cost i' j' ≤ cost i j' + cost i' j)
    (hj₁ : valid j₁) (hj₂ : valid j₂) (h₁ : j₁ ≤ b₁) (_h₂ : j₂ ≤ b₂)
    (min₁ : ∀ j, valid j → j ≤ b₁ → cost i₁ j₁ ≤ cost i₁ j)
    (min₂ : ∀ j, valid j → j ≤ b₂ → cost i₂ j₂ ≤ cost i₂ j)
    (left₁ : ∀ j, valid j → j ≤ b₁ → cost i₁ j₁ = cost i₁ j → j₁ ≤ j) :
    j₁ ≤ j₂ := by
  apply Nat.le_of_not_gt
  intro hj
  have h₂₁ : j₂ ≤ b₁ := by omega
  have h₁₂ : j₁ ≤ b₂ := by omega
  have hA := min₁ j₂ hj₂ h₂₁
  have hB := min₂ j₁ hj₁ h₁₂
  have hM := monge i₁ i₂ j₂ j₁ hi (by omega)
  have heq : cost i₁ j₁ = cost i₁ j₂ := by omega
  have hh := left₁ j₂ hj₂ h₂₁ heq
  omega

/-- Child-parent block encoding: label each child by its parent index. -/
def labels : List Nat → List Nat
  | [] => []
  | n :: ns => List.replicate n 0 ++ (labels ns).map Nat.succ

theorem labels_length (ns : List Nat) : (labels ns).length = ns.sum := by
  induction ns with
  | nil => rfl
  | cons n ns ih => simp [labels, ih]

theorem labels_bound (ns : List Nat) (i : Nat) (h : i ∈ labels ns) :
    i < ns.length := by
  induction ns generalizing i with
  | nil => simp [labels] at h
  | cons n ns ih =>
    simp only [labels, List.mem_append, List.mem_replicate, List.mem_map] at h
    rcases h with ⟨_, hi⟩ | ⟨j, hj, he⟩
    · simp [hi]
    · have hlt := ih j hj
      simp only [List.length_cons]
      omega

theorem map_succ_count_zero (xs : List Nat) : ((xs.map Nat.succ).count 0) = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [ih]

theorem map_succ_count_succ (xs : List Nat) (i : Nat) :
    ((xs.map Nat.succ).count (i+1)) = xs.count i := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, List.count_cons, ih]
    by_cases h : x = i
    · subst x
      simp
    ·
      simp [h]

theorem labels_count (ns : List Nat) (i : Nat) :
    (labels ns).count i = ns.getD i 0 := by
  induction ns generalizing i with
  | nil => cases i <;> rfl
  | cons n ns ih =>
    cases i with
    | zero => simp [labels, List.count_append, map_succ_count_zero]
    | succ i =>
      simp [labels, List.count_append, List.count_replicate, map_succ_count_succ, ih]

/-- A rooted layer can reserve children 0 and 1 for parents 0 and 1,
    preserving every child count and the entire layer size. -/
def markedLabels (a b : Nat) (rest : List Nat) : List Nat :=
  0 :: 1 :: labels ((a-1) :: (b-1) :: rest)

theorem marked_length (a b : Nat) (rest : List Nat) (ha : 0 < a) (hb : 0 < b) :
    (markedLabels a b rest).length = (a::b::rest).sum := by
  simp [markedLabels, labels_length]
  omega

theorem marked_bound (a b : Nat) (rest : List Nat) (i : Nat)
    (h : i ∈ markedLabels a b rest) : i < (a::b::rest).length := by
  simp only [markedLabels, List.mem_cons] at h
  rcases h with h | h | h
  · simp [h]
  · simp [h]
  · have hlt := labels_bound _ i h
    simpa using hlt

theorem marked_count (a b : Nat) (rest : List Nat) (ha : 0 < a) (hb : 0 < b)
    (i : Nat) : (markedLabels a b rest).count i = (a::b::rest).getD i 0 := by
  cases i with
  | zero => simp [markedLabels, labels_count]; omega
  | succ i =>
    cases i with
    | zero => simp [markedLabels, labels_count]; omega
    | succ i => simp [markedLabels, labels_count]

theorem marked_first (a b : Nat) (rest : List Nat) :
    (markedLabels a b rest).getD 0 0 = 0 ∧
    (markedLabels a b rest).getD 1 0 = 1 := by
  simp [markedLabels]

#print axioms balanced_step
#print axioms balanced_monge
#print axioms pair_balance_strict
#print axioms leftmost_minimum_monotone
#print axioms labels_length
#print axioms labels_bound
#print axioms labels_count
#print axioms marked_length
#print axioms marked_bound
#print axioms marked_count
#print axioms marked_first

end LayerMonge5
