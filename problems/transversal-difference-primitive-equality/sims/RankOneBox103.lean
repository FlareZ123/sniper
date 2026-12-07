import Std

namespace RankOneBox103

/-! Core certificates for rank-one perturbations of residue boxes.
The ambient group/Kneser argument is supplied in the manuscript. -/

theorem pair_intervals (n v m k d : Int)
    (_hn : 0 ≤ n) (_hm : 0 ≤ m*v) (_hk : 0 ≤ k*v)
    (hmn : m*v ≤ n) (hkn : k*v ≤ n)
    (hlo : -n ≤ d) (hhi : d + (m+k)*v ≤ n) :
    ∃ x y : Int, 0 ≤ x ∧ x+m*v ≤ n ∧ k*v ≤ y ∧ y ≤ n ∧ x-y=d := by
  rw [Int.add_mul] at hhi
  by_cases h : k*v ≤ -d
  · refine ⟨0, -d, ?_, ?_, ?_, ?_, ?_⟩ <;> omega
  · refine ⟨k*v+d, k*v, ?_, ?_, ?_, ?_, ?_⟩ <;> omega

-- A difference between two coordinate differences in a residue interval is
-- strictly smaller than 2n in absolute value. If it is a multiple of n, the
-- multiplier can only be -1, 0 or 1.
theorem small_multiple (n k : Int) (hn : 0 < n)
    (hl : -(2*n) < n*k) (hu : n*k < 2*n) : -1 ≤ k ∧ k ≤ 1 := by
  constructor
  · by_cases h : -1 ≤ k
    · exact h
    have h' : k ≤ -2 := by omega
    have z := Int.mul_le_mul_of_nonneg_left h' (Int.le_of_lt hn)
    omega
  · by_cases h : k ≤ 1
    · exact h
    have h' : 2 ≤ k := by omega
    have z := Int.mul_le_mul_of_nonneg_left h' (Int.le_of_lt hn)
    omega

-- For p>=3, congruent signed carry multipliers are equal. This is precisely
-- what fails in characteristic two and necessitates the separate cube proof.
theorem signed_congruence (p a b t : Int) (hp : 3 ≤ p)
    (ha : -1 ≤ a ∧ a ≤ 1) (hb : -1 ≤ b ∧ b ≤ 1)
    (h : a-b=p*t) : a=b := by
  by_cases ht : t=0
  · subst t; simp at h; omega
  · by_cases ht' : 0<t
    · have h1 : 1 ≤ t := by omega
      have z := Int.mul_le_mul_of_nonneg_left h1 (show 0 ≤ p by omega)
      simp at z
      omega
    · have h1 : t ≤ -1 := by omega
      have z := Int.mul_le_mul_of_nonneg_left h1 (show 0 ≤ p by omega)
      simp at z
      omega

-- When a nontrivial cyclic p-power stabilizer is present, the order-p
-- subgroup is included. This is the numerical branch of the Kneser bound.
theorem periodic_cross_bound (p m n d : Nat) (hp : 2 ≤ p)
    (hm : 1 ≤ m) (hn : 1 ≤ n) (hd : p * max m n ≤ d) : m+n-1 ≤ d := by
  have h := Nat.mul_le_mul_right (max m n) hp
  have h1 : m ≤ max m n := Nat.le_max_left _ _
  have h2 : n ≤ max m n := Nat.le_max_right _ _
  omega

/-! Binary cube boundary: disagreement count satisfies triangle inequality
under translations that permute the finite vertex list. -/

def indicator (b : Bool) : Nat := if b then 1 else 0

theorem indicator_triangle (a b c : Bool) :
    indicator (a != c) ≤ indicator (a != b) + indicator (b != c) := by
  cases a <;> cases b <;> cases c <;> decide

def dis {α : Type} (xs : List α) (K : α → Bool) (s : α → α) : Nat :=
  (xs.map (fun x => indicator (K x != K (s x)))).sum

theorem perm_sum {xs ys : List Nat} (h : xs.Perm ys) : xs.sum = ys.sum := by
  induction h with
  | nil => rfl
  | cons a _ ih => simp [ih]
  | swap a b l => simp [Nat.add_left_comm]
  | trans _ _ h1 h2 => exact h1.trans h2

theorem raw_triangle {α : Type} (xs : List α) (K : α → Bool) (s t : α → α) :
    dis xs K (t ∘ s) ≤ dis xs K s + dis (xs.map s) K t := by
  induction xs with
  | nil => simp [dis]
  | cons x xs ih =>
    have h := indicator_triangle (K x) (K (s x)) (K (t (s x)))
    simp [dis, Function.comp_def] at ih ⊢
    omega

theorem dis_triangle {α : Type} (xs : List α) (K : α → Bool) (s t : α → α)
    (hs : (xs.map s).Perm xs) : dis xs K (t ∘ s) ≤ dis xs K s + dis xs K t := by
  have hp := perm_sum (hs.map (fun x => indicator (K x != K (t x))))
  have h := raw_triangle xs K s t
  unfold dis at h ⊢
  omega

def composeAll {α : Type} : List (α → α) → α → α
  | [] => id
  | s::ss => composeAll ss ∘ s

theorem dis_path {α : Type} (xs : List α) (K : α → Bool) (ss : List (α → α))
    (h : ∀ s ∈ ss, (xs.map s).Perm xs) :
    dis xs K (composeAll ss) ≤ (ss.map (dis xs K)).sum := by
  induction ss with
  | nil =>
    simp [composeAll, dis, indicator]
    induction xs with
    | nil => rfl
    | cons x xs ih => simp [ih]
  | cons s ss ih =>
    have h1 := dis_triangle xs K s (composeAll ss) (h s (by simp))
    have h2 := ih (fun t ht => h t (by simp [ht]))
    simp [composeAll]
    omega

-- A two-point opposite pair contributes a single image iff the Boolean
-- labels disagree. This identifies the loss counted by antipodal edges.
theorem paired_loss (a b : Bool) :
    (xor false a == xor true b) = (a != b) := by
  cases a <;> cases b <;> decide

#print axioms pair_intervals
#print axioms small_multiple
#print axioms signed_congruence
#print axioms periodic_cross_bound
#print axioms dis_path
#print axioms paired_loss
end RankOneBox103
