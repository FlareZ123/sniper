import Std

namespace PurePower57

/-- The number of entries whose q-fold value exceeds a column budget. -/
def highCount (q c : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => (if c < q * x then 1 else 0) + highCount q c xs

/-- A high entry consumes at least c+1 units of q-scaled budget. -/
theorem highCount_budget (q c : Nat) (xs : List Nat) :
    highCount q c xs * (c + 1) ≤ q * xs.sum := by
  induction xs with
  | nil => simp [highCount]
  | cons x xs ih =>
    simp only [highCount, List.sum_cons]
    rw [Nat.add_mul, Nat.mul_add q x xs.sum]
    split
    · rename_i h
      simp only [Nat.one_mul]
      omega
    · simp only [Nat.zero_mul, Nat.zero_add]
      omega

/-- No column of budget c can be selected by q offending monomials. -/
theorem highCount_lt (q c : Nat) (xs : List Nat) (hq : 0 < q)
    (hc : xs.sum ≤ c) : highCount q c xs < q := by
  have h := highCount_budget q c xs
  by_cases hn : highCount q c xs < q
  · exact hn
  · have hle : q ≤ highCount q c xs := by omega
    have h1 := Nat.mul_le_mul_right (c + 1) hle
    have h2 := Nat.mul_le_mul_left q hc
    have h3 : q * (c + 1) ≤ q * c := Nat.le_trans h1 (Nat.le_trans h h2)
    rw [Nat.mul_add, Nat.mul_one] at h3
    omega

/-- Sum of column counts is at most k(q-1) when each count is <q. -/
theorem sum_counts (q : Nat) (cs : List Nat)
    (h : ∀ x ∈ cs, x < q) : cs.sum ≤ cs.length * (q - 1) := by
  induction cs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, y < q := fun y hy => h y (by simp [hy])
    have hrest := ih ht
    simp only [List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

/-- Abstract certificate: one assigned offender per factor and each column
    bounded by q-1 forces the global k(q-1) bound. -/
theorem monomial_bound (q n : Nat) (columns : List (List Nat))
    (hq : 0 < q)
    (hcover : n ≤ (columns.map (fun xs => highCount q xs.sum xs)).sum) :
    n ≤ columns.length * (q - 1) := by
  have h : ∀ x ∈ columns.map (fun xs => highCount q xs.sum xs), x < q := by
    intro x hx
    obtain ⟨xs, _, rfl⟩ := List.mem_map.mp hx
    exact highCount_lt q xs.sum xs hq (Nat.le_refl _)
  have hs := sum_counts q (columns.map (fun xs => highCount q xs.sum xs)) h
  simp only [List.length_map] at hs
  omega

#print axioms highCount_budget
#print axioms highCount_lt
#print axioms sum_counts
#print axioms monomial_bound

/-- A natural-valued sum is positive if one summand is positive. -/
theorem sum_pos_of_mem {α : Type} (xs : List α) (f : α → Nat)
    (a : α) (ha : a ∈ xs) (hp : 0 < f a) : 0 < (xs.map f).sum := by
  induction xs with
  | nil => simp at ha
  | cons x xs ih =>
    simp only [List.mem_cons] at ha
    simp only [List.map_cons, List.sum_cons]
    rcases ha with h | h
    · subst x; omega
    · have hpos := ih h; omega

/-- Lower bound by the number of summands when each is positive. -/
theorem length_le_sum_map {α : Type} (xs : List α) (f : α → Nat)
    (h : ∀ a ∈ xs, 0 < f a) : xs.length ≤ (xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun a ha => h a (by simp [ha]))
    simp only [List.map_cons, List.length_cons, List.sum_cons]
    omega

/-- Additivity of finite natural-valued sums. -/
theorem sum_map_add {α : Type} (xs : List α) (f g : α → Nat) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih]; omega

/-- Interchange finite sums, including empty index lists. -/
theorem sum_swap {α β : Type} (xs : List α) (ys : List β) (f : α → β → Nat) :
    (xs.map (fun x => (ys.map (f x)).sum)).sum =
      (ys.map (fun y => (xs.map (fun x => f x y)).sum)).sum := by
  induction xs with
  | nil =>
    simp only [List.map_nil, List.sum_nil]
    induction ys with
    | nil => simp
    | cons y ys ih => simp only [List.map_cons, List.sum_cons, Nat.zero_add]; exact ih
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [ih]
    exact (sum_map_add ys (f x) (fun y => (xs.map (fun a => f a y)).sum)).symm

/-- highCount is the sum of its literal indicators. -/
theorem highCount_eq {α : Type} (q c : Nat) (xs : List α) (f : α → Nat) :
    highCount q c (xs.map f) = (xs.map (fun x => if c < q * f x then 1 else 0)).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [highCount, ih]

/-- Full exponent-matrix theorem: if each row has a coordinate where q times
    its entry exceeds the sum of that column, at most k(q-1) rows exist. -/
theorem exponent_matrix (q n k : Nat) (a : Fin n → Fin k → Nat) (hq : 0 < q)
    (h : ∀ i, ∃ j, (List.ofFn (fun l : Fin n => a l j)).sum < q * a i j) :
    n ≤ k * (q - 1) := by
  let rs := List.ofFn (fun i : Fin n => i)
  let cs := List.ofFn (fun j : Fin k => j)
  let col := fun j => (rs.map (fun i => a i j)).sum
  let b := fun i j => if col j < q * a i j then 1 else 0
  have hrow : ∀ i ∈ rs, 0 < (cs.map (b i)).sum := by
    intro i _
    obtain ⟨j, hj⟩ := h i
    apply sum_pos_of_mem cs (b i) j
    · exact List.mem_ofFn.mpr ⟨j, rfl⟩
    · have hj' : col j < q * a i j := by simpa only [col, rs, List.map_ofFn, Function.comp_def] using hj
      simp [b, hj']
  have hn := length_le_sum_map rs (fun i => (cs.map (b i)).sum) hrow
  rw [sum_swap rs cs b] at hn
  have hcol : ∀ j ∈ cs, (rs.map (fun i => b i j)).sum < q := by
    intro j _
    rw [← highCount_eq q (col j) rs (fun i => a i j)]
    exact highCount_lt q (col j) (rs.map (fun i => a i j)) hq (Nat.le_refl _)
  have hcs : ∀ x ∈ cs.map (fun j => (rs.map (fun i => b i j)).sum), x < q := by
    intro x hx
    obtain ⟨j, hj, rfl⟩ := List.mem_map.mp hx
    exact hcol j hj
  have ht := sum_counts q (cs.map (fun j => (rs.map (fun i => b i j)).sum)) hcs
  simpa [rs, cs, List.length_ofFn] using Nat.le_trans hn ht

#print axioms exponent_matrix

end PurePower57
