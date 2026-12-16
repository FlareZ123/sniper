import Std

namespace MedialClique106

/-- The arithmetic certificate behind the mixed-column excess cap E <= 21.
The input t is a count of the five off-heavy rows. -/
theorem triangleLinear : ∀ t : Fin 6, 2 * t.val ≤ t.val * (t.val+1) / 2 + 1 := by decide

/-- Generic summation of a pointwise threshold charging inequality. -/
theorem thresholdCharge (xs : List Nat) (L : Nat) :
    L * xs.length ≤ xs.sum + (xs.map (fun x => L-x)).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.length_cons, List.sum_cons, List.map_cons, Nat.mul_succ]
    omega

/-- The sum of a sublist of nonnegative costs cannot exceed the full sum. -/
theorem sublistSumLe {xs ys : List Nat} (h : xs.Sublist ys) : xs.sum ≤ ys.sum := by
  induction h with
  | slnil => simp
  | cons a _ ih => simp only [List.sum_cons]; omega
  | cons_cons a _ ih => simp only [List.sum_cons]; omega

/-- A threshold charge for a selection of distinct independent-class minima.
After ordering selected vertices by class, their class minima form a sublist.
Taking L equal to the kth smallest minimum recovers the k-cheapest bound. -/
theorem classMinCharge {selected all : List Nat} (h : selected.Sublist all) (L : Nat) :
    L * selected.length ≤ selected.sum + (all.map (fun x => L-x)).sum := by
  have h1 := thresholdCharge selected L
  have h2 := sublistSumLe (h.map (fun x => L-x))
  omega

/-- If actual costs dominate minima coordinatewise, the actual sum dominates
those minima. This is used with the class-minimum charging inequality. -/
theorem mapSumMono {α : Type} (xs : List α) (f g : α → Nat)
    (h : ∀ x ∈ xs, f x ≤ g x) :
    (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, f y ≤ g y := by intro y hy; exact h y (by simp [hy])
    have hi := ih ht
    simp only [List.map_cons, List.sum_cons]
    omega

/-- Pair-overlap deficits exactly equal the slack of the total overlap bound. -/
theorem deficitSum (R : Nat) (xs : List Nat) (h : ∀ x ∈ xs, x ≤ R) :
    (xs.map (fun x => R-x)).sum + xs.sum = R * xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, y ≤ R := by intro y hy; exact h y (by simp [hy])
    have hi := ih ht
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.mul_succ]
    omega

/-- If a selected rectangle row has q matching cells in k columns and q≤H,
then its histogram deficit never exceeds the actual rectangle deficit. -/
theorem rectangleDeficit (k H q : Nat) (hq : q ≤ k) (hh : q ≤ H) :
    k-H ≤ k-q := by omega

/-- Nonnegative selected class costs charged to at most one class each.
The finite search uses this as a necessary condition, not a sufficiency claim. -/
theorem budgetExclusion {selected all : List Nat} (h : selected.Sublist all)
    (L budget actual : Nat) (ha : selected.sum ≤ actual) (hb : actual ≤ budget)
    (bad : budget + (all.map (fun x => L-x)).sum < L * selected.length) : False := by
  have h0 := classMinCharge h L
  omega

#print axioms triangleLinear
#print axioms thresholdCharge
#print axioms sublistSumLe
#print axioms classMinCharge
#print axioms mapSumMono
#print axioms deficitSum
#print axioms rectangleDeficit
#print axioms budgetExclusion

end MedialClique106
