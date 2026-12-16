import Std

namespace ProjectedSeed99

-- The combinatorial certificate layer: each step records an integral projected
-- vector, an omitted-coordinate cost difference, and the number of occurrences
-- on the two sides. A generator pair has (1,1); a slack step (1,0) or (0,1).
structure Step (ι : Type) where
  proj : ι → Int
  cost : Int
  left : Nat
  right : Nat

def projSum (xs : List (Step ι)) (i : ι) : Int := (xs.map (fun x => x.proj i)).sum
def costSum (xs : List (Step ι)) : Int := (xs.map Step.cost).sum
def leftSum (xs : List (Step ι)) : Nat := (xs.map Step.left).sum
def rightSum (xs : List (Step ι)) : Nat := (xs.map Step.right).sum

def Zero (xs : List (Step ι)) : Prop := ∀ i, projSum xs i = 0

def Bad (xs : List (Step ι)) : Prop := Zero xs ∧ 0 < costSum xs

def Shift (d : ι → Int) (xs : List (Step ι)) : Prop :=
  (∀ i, projSum xs i = d i) ∧ 0 < costSum xs

theorem sum_map_int_perm {α : Type} {xs ys : List α} (hp : xs.Perm ys)
    (f : α → Int) : (xs.map f).sum = (ys.map f).sum := by
  induction hp with
  | nil => rfl
  | cons x h ih => simp [ih]
  | swap x y l => simp; omega
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

theorem sum_map_nat_perm {α : Type} {xs ys : List α} (hp : xs.Perm ys)
    (f : α → Nat) : (xs.map f).sum = (ys.map f).sum := by
  induction hp with
  | nil => rfl
  | cons x h ih => simp [ih]
  | swap x y l => simp; omega
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

-- Every proper decomposition of a minimal bad certificate is excluded from
-- containing a positive-cost zero-sum part. This is the exact combinatorial
-- implication of componentwise minimal b and minimum-size witness c.
theorem bad_primitive {xs : List (Step ι)} (h : Bad xs)
    (minimal : ∀ a b, xs.Perm (a ++ b) → a ≠ [] → b ≠ [] → ¬ Bad a ∧ ¬ Bad b) :
    ∀ a b, xs.Perm (a ++ b) → a ≠ [] → b ≠ [] → ¬ Zero a := by
  intro a b hp ha hb hz
  have hproj (i : ι) : projSum xs i = projSum a i + projSum b i := by
    simpa [projSum, List.map_append, List.sum_append] using sum_map_int_perm hp (fun x => x.proj i)
  have hcost : costSum xs = costSum a + costSum b := by
    simpa [costSum, List.map_append, List.sum_append] using sum_map_int_perm hp Step.cost
  have hbz : Zero b := by
    intro i
    have h₁ := h.1 i
    have h₂ := hz i
    have h₃ := hproj i
    omega
  have hpos := h.2
  have hm := minimal a b hp ha hb
  by_cases hc : 0 < costSum a
  · exact hm.1 ⟨hz, hc⟩
  · exact hm.2 ⟨hbz, by omega⟩

-- A shifted certificate lies outside the bad upward set: any zero-sum
-- ordinary subcertificate of positive cost would contradict optimality;
-- otherwise its removal preserves the strict positive total cost.
theorem shifted_primitive {xs : List (Step ι)} {d : ι → Int}
    (h : Shift d xs)
    (optimal : ∀ a b, xs.Perm (a ++ b) → ¬ Bad a)
    (minimal : ∀ a b, xs.Perm (a ++ b) → a ≠ [] → ¬ Shift d b) :
    ∀ a b, xs.Perm (a ++ b) → a ≠ [] → ¬ Zero a := by
  intro a b hp ha hz
  have hcost : costSum xs = costSum a + costSum b := by
    simpa [costSum, List.map_append, List.sum_append] using sum_map_int_perm hp Step.cost
  have hpos := h.2
  have hca : costSum a ≤ 0 := by
    by_cases hc : costSum a ≤ 0
    · exact hc
    · exact False.elim (optimal a b hp ⟨hz, by omega⟩)
  have hs : ∀ i, projSum b i = d i := by
    intro i
    have hproj : projSum xs i = projSum a i + projSum b i := by
      simpa [projSum, List.map_append, List.sum_append] using sum_map_int_perm hp (fun x => x.proj i)
    have h₁ := h.1 i
    have h₂ := hz i
    omega
  exact minimal a b hp ha ⟨hs, by omega⟩

-- Occurrence counts in a proper split: every omitted ordinary step reduces
-- at least one of the two counts. This discharges the lexicographic reduction
-- used to exclude the two subcertificates above.
theorem positive_count {xs : List (Step ι)} (hne : xs ≠ [])
    (h : ∀ x ∈ xs, 0 < x.left + x.right) : 0 < leftSum xs + rightSum xs := by
  cases xs with
  | nil => contradiction
  | cons x xs =>
    have hx := h x (by simp)
    simp [leftSum, rightSum]
    omega

theorem proper_split_reduces {xs a b : List (Step ι)}
    (hp : xs.Perm (a ++ b)) (hb : b ≠ [])
    (h : ∀ x ∈ b, 0 < x.left + x.right) :
    leftSum a < leftSum xs ∨ (leftSum a = leftSum xs ∧ rightSum a < rightSum xs) := by
  have hleft : leftSum xs = leftSum a + leftSum b := by
    simpa [leftSum, List.map_append, List.sum_append] using sum_map_nat_perm hp Step.left
  have hright : rightSum xs = rightSum a + rightSum b := by
    simpa [rightSum, List.map_append, List.sum_append] using sum_map_nat_perm hp Step.right
  have hpos := positive_count hb h
  omega

-- The distinguished-step block estimate, with integer floors already encoded
-- by the nonnegative h<t residual count and an upper bound R on regular pairs.
theorem outside_bound (R h t J : Nat) (hh : h < t) (hJ : J ≥ 1)
    (hR : R ≤ (h+1)*(J-1)) : R+h ≤ t*J-1 := by
  have hmul := Nat.mul_le_mul_right J (show h+1 ≤ t by omega)
  have heq : (h+1)*(J-1)+h+1 = (h+1)*J := by
    have hp : J-1+1 = J := by omega
    calc
      (h+1)*(J-1)+h+1 = (h+1)*(J-1)+(h+1) := by omega
      _ = (h+1)*(J-1+1) := by rw [Nat.mul_add, Nat.mul_one]
      _ = (h+1)*J := by rw [hp]
  omega

theorem abundant_threshold (K inside outside t r H J : Nat)
    (hH : H ≥ 1) (hJ : J ≥ 1) (ht : 1 ≤ t) (htr : t ≤ r+1)
    (hK : K = inside+outside) (hin : inside ≤ t*(H-1))
    (hout : outside ≤ t*J-1) : K < (r+1)*(H+J-1) := by
  have hp : H+J-1 = (H-1)+J := by omega
  have heq : t*(H+J-1) = t*(H-1)+t*J := by rw [hp, Nat.mul_add]
  have hmul := Nat.mul_le_mul_right (H+J-1) htr
  have hprod : 1 ≤ t*J := by exact Nat.mul_pos ht hJ
  omega

-- No generator-cost factor: the initial ray seed has positive generator count
-- and consists only of minimum-degree generator occurrences plus slack.
theorem initial_ray_cost (gen slack B : Nat) (hg : 1 ≤ gen)
    (hs : gen+slack ≤ B) : slack ≤ B-1 := by omega

theorem minimum_degree_count (k c e Q m : Nat) (hc : c < e)
    (hk : k ≥ Q+e-1) (hm : k ≤ m+c) : m ≥ Q := by omega

theorem global_threshold (B Q e : Nat) (hB : B ≥ 1) (hQ : Q ≥ 2)
    (he : e ≤ B-1) : max B (Q+e-1) ≤ B+Q-2 := by omega

#print axioms bad_primitive
#print axioms shifted_primitive
#print axioms positive_count
#print axioms proper_split_reduces
#print axioms outside_bound
#print axioms abundant_threshold
#print axioms initial_ray_cost
#print axioms minimum_degree_count
#print axioms global_threshold
end ProjectedSeed99
