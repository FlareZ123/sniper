import Std

namespace SubcubicAmple152

def oddCount : List Nat → Nat
  | [] => 0
  | a :: xs => a % 2 + oddCount xs

def heavyOdd (xs : List Nat) : Prop := ∃ a ∈ xs, 3 ≤ a ∧ a % 2 = 1

def typeI (xs : List Nat) : Prop :=
  oddCount xs = 0 ∧ ∃ a ∈ xs, 4 ≤ a ∧ a % 2 = 0

def typeII (xs : List Nat) : Prop := oddCount xs = 2 ∧ heavyOdd xs

def extension (d k : Nat) : Nat := d - k + (k + 3) % 2

theorem absorbed_odd_component (d : Nat) (_hd : 1 <= d) :
    extension d 1 = d - 1 := by
  simp [extension]

theorem unabsorbed_odd_component (d : Nat) :
    extension d 0 = d + 1 := by
  simp [extension]

theorem oneface_extension_cases (k : Nat) (hk : k <= 1) :
    (k = 0 -> extension 1 k = 2) /\
    (k = 1 -> extension 1 k = 0) := by
  cases k with
  | zero =>
    constructor
    · intro _
      simp [extension]
    · intro h
      omega
  | succ k =>
    have hk0 : k = 0 := by omega
    subst k
    constructor
    · intro h
      omega
    · intro _
      simp [extension]

theorem oddCount_append (xs ys : List Nat) :
    oddCount (xs ++ ys) = oddCount xs + oddCount ys := by
  induction xs with
  | nil => simp [oddCount]
  | cons a xs ih => simp [oddCount, ih, Nat.add_assoc]

theorem sum_parity (xs : List Nat) : xs.sum % 2 = oddCount xs % 2 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [List.sum_cons, oddCount]
    omega

theorem attach_pair (absorbed rest : List Nat)
    (h : oddCount (absorbed ++ rest) = 1) :
    typeI ((absorbed.sum + 3) :: rest) ∨
    typeII ((absorbed.sum + 3) :: rest) := by
  rw [oddCount_append] at h
  have hp := sum_parity absorbed
  by_cases ha : oddCount absorbed = 0
  · right
    have ho : (absorbed.sum + 3) % 2 = 1 := by omega
    constructor
    · simp [oddCount, ho] at *
      omega
    · exact ⟨absorbed.sum + 3, by simp, by omega, ho⟩
  · left
    have ho : (absorbed.sum + 3) % 2 = 0 := by omega
    constructor
    · simp [oddCount, ho]
      omega
    · exact ⟨absorbed.sum + 3, by simp, by omega, ho⟩

/-- In a subcubic graph, cotree degree two forces tree degree one. -/
theorem cotree_degree_two_is_tree_leaf
    (treeDegree cotreeDegree totalDegree : Nat)
    (hpositive : 1 <= treeDegree)
    (hsubcubic : totalDegree <= 3)
    (hpartition : treeDegree + cotreeDegree = totalDegree)
    (hcotree : cotreeDegree = 2) :
    treeDegree = 1 := by
  omega

theorem residual_parity (size : Nat) (hsize : 3 <= size) :
    (size - 3) % 2 = 1 - size % 2 := by
  omega

theorem remove_typeII (a : Nat) (rest : List Nat)
    (ha : 3 <= a) (he : a % 2 = 1) (hr : oddCount (a :: rest) = 2) :
    oddCount ((a - 3) :: rest) = 1 := by
  simp only [oddCount] at hr ⊢
  omega

theorem path_parent_elsewhere (L b : Nat) (rest : List Nat)
    (hL : 4 <= L) (he : L % 2 = 0) (hb : b % 2 = 0)
    (hr : oddCount rest = 0) :
    typeII (1 :: (L - 2 + b + 1) :: rest) := by
  have hodd : (L - 2 + b + 1) % 2 = 1 := by omega
  constructor
  · simp [oddCount, hodd, hr]
  · exact ⟨L - 2 + b + 1, by simp, by omega, hodd⟩

theorem path_parent_first (L : Nat) (rest : List Nat)
    (hL : 4 <= L) (he : L % 2 = 0) (hr : oddCount rest = 0) :
    typeII (3 :: (L - 3) :: rest) := by
  have hodd : (L - 3) % 2 = 1 := by omega
  constructor
  · simp [oddCount, hodd, hr]
  · exact ⟨3, by simp, by omega, by decide⟩

theorem cycle_exchange (L b : Nat) (rest : List Nat)
    (hL : 4 <= L) (he : L % 2 = 0) (hb : b % 2 = 0)
    (hr : oddCount rest = 0) :
    typeII ((L - 1) :: (b + 1) :: rest) := by
  have hodd : (L - 1) % 2 = 1 := by omega
  have hodd' : (b + 1) % 2 = 1 := by omega
  constructor
  · simp [oddCount, hodd, hodd', hr]
  · exact ⟨L - 1, by simp, by omega, hodd⟩

theorem different_adjacent_parent (p0 p1 p2 p3 : Nat)
    (hcap : ¬ (p0 = p1 ∧ p0 = p2 ∧ p0 = p3)) :
    p0 ≠ p1 ∨ p1 ≠ p2 ∨ p2 ≠ p3 := by
  by_cases h01 : p0 = p1
  · by_cases h12 : p1 = p2
    · by_cases h23 : p2 = p3
      · exact False.elim (hcap ⟨h01, h01.trans h12, h01.trans (h12.trans h23)⟩)
      · exact Or.inr (Or.inr h23)
    · exact Or.inr (Or.inl h12)
  · exact Or.inl h01

#print axioms cotree_degree_two_is_tree_leaf
#print axioms residual_parity
#print axioms remove_typeII
#print axioms attach_pair
#print axioms path_parent_elsewhere
#print axioms path_parent_first
#print axioms cycle_exchange
#print axioms different_adjacent_parent

end SubcubicAmple152
