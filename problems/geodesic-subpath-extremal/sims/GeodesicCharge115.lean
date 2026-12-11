import Std

namespace Geodesic115

-- All sums are over finite lists of actual occurrences, not merely distinct types.
def total (xs : List A) (f : A → Nat) : Nat := (xs.map f).sum

@[simp] theorem total_nil (f : A → Nat) : total [] f = 0 := rfl
@[simp] theorem total_cons (x : A) (xs : List A) (f : A → Nat) :
    total (x :: xs) f = f x + total xs f := rfl

theorem total_le (xs : List A) (f g : A → Nat)
    (h : ∀ x ∈ xs, f x ≤ g x) : total xs f ≤ total xs g := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [total_cons]
    apply Nat.add_le_add (h x (by simp))
    apply ih
    intro y hy
    exact h y (by simp [hy])

theorem total_add (xs : List A) (f g : A → Nat) :
    total xs (fun x => f x + g x) = total xs f + total xs g := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [total_cons, ih]; omega

theorem total_mul (xs : List A) (f : A → Nat) (a : Nat) :
    total xs (fun x => a * f x) = a * total xs f := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.mul_add]

theorem total_const (xs : List A) (a : Nat) :
    total xs (fun _ => a) = xs.length * a := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.succ_mul, Nat.add_comm]

theorem total_swap (xs : List A) (ys : List B) (f : A → B → Nat) :
    total xs (fun x => total ys (f x)) = total ys (fun y => total xs (fun x => f x y)) := by
  induction xs with
  | nil => simp [total_const]
  | cons x xs ih =>
    simp only [total_cons, total_add, ih]

theorem covered_weight_le (cols : List C) (covers : C → E → Bool)
    (w : E → Nat) (e : E) (h : ∃ c ∈ cols, covers c e = true) :
    w e ≤ total cols (fun c => if covers c e then w e else 0) := by
  induction cols with
  | nil => simp at h
  | cons c cs ih =>
    rcases h with ⟨d, hd, hc⟩
    rw [List.mem_cons] at hd
    rcases hd with rfl | hd
    · simp [hc]
    · have h' := ih ⟨d, hd, hc⟩
      simp only [total_cons]
      omega

-- Weighted set-cover weak duality. Works for repetitions and arbitrary finite
-- edge and column types; the type budgets may be arbitrary nonnegative costs.
theorem weightedCoverDual (edges : List E) (cols : List C)
    (covers : C → E → Bool) (w : E → Nat) (cost : C → Nat)
    (hcover : ∀ e ∈ edges, ∃ c ∈ cols, covers c e = true)
    (hdual : ∀ c ∈ cols, total edges (fun e => if covers c e then w e else 0) ≤ cost c) :
    total edges w ≤ total cols cost := by
  calc
    total edges w ≤ total edges (fun e => total cols (fun c => if covers c e then w e else 0)) :=
      total_le _ _ _ (fun e he => covered_weight_le _ _ _ _ (hcover e he))
    _ = total cols (fun c => total edges (fun e => if covers c e then w e else 0)) := total_swap _ _ _
    _ ≤ total cols cost := total_le _ _ _ hdual

-- Score deficit version, so the cover dual may be applied to rank-averaged or
-- equal-share column charges without changing the graph-counting argument.
theorem chargeDeficitBound (edges : List E) (cols : List C)
    (covers : C → E → Bool) (w : E → Nat) (charge : C → Nat) (top : Nat)
    (hcover : ∀ e ∈ edges, ∃ c ∈ cols, covers c e = true)
    (htop : ∀ c ∈ cols, charge c ≤ top)
    (hdual : ∀ c ∈ cols, total edges (fun e => if covers c e then w e else 0) ≤ top - charge c) :
    total edges w + total cols charge ≤ cols.length * top := by
  have h := weightedCoverDual edges cols covers w (fun c => top - charge c) hcover hdual
  have h' : total cols (fun c => (top - charge c) + charge c) ≤ total cols (fun _ => top) := by
    apply total_le
    intro c hc
    have := htop c hc
    omega
  rw [total_add, total_const] at h'
  omega

-- The actual greedy dual update for one uncovered edge. The residual costs
-- stay nonnegative and equal the original cost less all assigned charges.
theorem dualGreedyStep (used residual cost w : Nat)
    (h : used + residual = cost) (hw : w ≤ residual) :
    (used + w) + (residual - w) = cost := by omega

-- Equal-share charging at the occurrence level: every monomial of degree d
-- pays a/d to each of its d columns. Summing these integer charges is exact.
structure Term (C : Type) where
  columns : List C
  value : Nat

-- We need the weight scale divisible by every nonempty degree. A term with
-- zero columns belongs to the constant part and is omitted from this sum.
def perOccurrence (scale : Nat) (t : Term C) : Nat :=
  (scale / t.columns.length) * t.value

theorem termCharge (scale : Nat) (t : Term C)
    (hd : t.columns.length ∣ scale) :
    total t.columns (fun _ => perOccurrence scale t) = scale * t.value := by
  rw [total_const]
  unfold perOccurrence
  rw [← Nat.mul_assoc, Nat.mul_comm t.columns.length, Nat.div_mul_cancel hd]

theorem allTermCharge (scale : Nat) (terms : List (Term C))
    (hd : ∀ t ∈ terms, t.columns.length ∣ scale) :
    total terms (fun t => total t.columns (fun _ => perOccurrence scale t)) =
      scale * total terms (fun t => t.value) := by
  rw [← total_mul]
  apply Nat.le_antisymm
  · apply total_le
    intro t ht
    rw [termCharge scale t (hd t ht)]
    exact Nat.le_refl _
  · apply total_le
    intro t ht
    rw [termCharge scale t (hd t ht)]
    exact Nat.le_refl _

-- Charge transfer between two intersecting support types that cannot occur
-- together in any monomial. The relaxed objective is affine in their counts.
theorem mergeAffine (a b x y c : Nat) :
    c + a*x + b*y ≤ max (c+a*(x+y)) (c+b*(x+y)) := by
  rcases Nat.le_total a b with h | h
  · apply Nat.le_trans _ (Nat.le_max_right _ _)
    rw [Nat.mul_add]
    have hh := Nat.mul_le_mul_right x h
    omega
  · apply Nat.le_trans _ (Nat.le_max_left _ _)
    rw [Nat.mul_add]
    have hh := Nat.mul_le_mul_right y h
    omega

-- Anchored double arms: the exclusive predecessor sets are disjoint, hence
-- their product is bounded by the balanced split of their combined width.
theorem exclusiveProduct (a b w : Nat) (h : a+b ≤ w) : 4*a*b ≤ w*w := by
  have hh : (a+b)*(a+b) ≤ w*w := Nat.mul_le_mul h h
  rcases Nat.le_total a b with hab | hba
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hab
    simp only [Nat.mul_add, Nat.add_mul, Nat.mul_assoc] at hh ⊢
    rw [Nat.mul_comm d a] at hh
    omega
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hba
    simp only [Nat.mul_add, Nat.add_mul, Nat.mul_assoc] at hh ⊢
    rw [Nat.mul_comm d b] at hh ⊢
    omega

#print axioms weightedCoverDual
#print axioms chargeDeficitBound
#print axioms dualGreedyStep
#print axioms termCharge
#print axioms allTermCharge
#print axioms mergeAffine
#print axioms exclusiveProduct
end Geodesic115
