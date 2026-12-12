import Std
namespace DDILight24

/-- Capacity tradeoff: a nonzero exceptional count forces both a small
    opposite-side degree and the absence of all p cross-connector edges. -/
theorem connector_cost (r p a z f : Nat)
    (ha : a ≤ r) (hz : z+1 ≤ r) (hf : f ≤ r)
    (he : 0 < f → a ≤ p ∧ z+p+1 ≤ r) :
    a+z+f+1 ≤ 2*r := by
  by_cases h : f=0
  · omega
  · obtain ⟨h1,h2⟩ := he (by omega)
    omega

theorem exclusive_cost (r z : Nat) (hz : z+1 ≤ r) : z+1 ≤ r := hz

/-- Sum of the costs plus one per connector, retaining one exclusive saving. -/
theorem sum_cost (r : Nat) (xs : List Nat)
    (h : ∀ x ∈ xs, x+1 ≤ 2*r) :
    xs.sum+xs.length ≤ 2*r*xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons, List.length_cons, Nat.mul_succ]
    omega

theorem sum_saving (r e : Nat) (xs : List Nat)
    (he : e+1 ≤ r) (h : ∀ x ∈ xs, x+1 ≤ 2*r) :
    (e::xs).sum+(e::xs).length+r ≤ 2*r*(e::xs).length := by
  have ht := sum_cost r xs h
  simp only [List.sum_cons, List.length_cons, Nat.mul_succ]
  omega

/-- Long-vertex accounting: at least d+2 long vertices; at most two
    ordinary side signatures, r+2 connector/center vertices, and the costs. -/
theorem aggregate (d r l cost : Nat) (hr : 0 < r) (hl : l ≤ r)
    (hc : cost+l+r ≤ 2*r*l)
    (hn : d+2 ≤ cost+2+r+2) : d+r ≤ 2*r*r+2 := by
  have hmul : r-l ≤ (2*r)*(r-l) := by
    have h := Nat.mul_le_mul_right (r-l) (show 1 ≤ 2*r by omega)
    simpa using h
  have heq : 2*r*l+2*r*(r-l) = 2*r*r := by
    rw [← Nat.mul_add]
    congr 1
    omega
  omega

theorem small_case (d r : Nat) (hr : 0 < r) (hd : d+1 ≤ 3*r) :
    d+r ≤ 2*r*r+2 := by
  have h : 2*r ≤ 2*r*r := by
    have hh := Nat.mul_le_mul_left (2*r) (show 1≤r by omega)
    simpa using hh
  by_cases h1 : r=1
  · subst r; omega
  · have hh : 4*r ≤ 2*r*r := by
      have hh := Nat.mul_le_mul_left (2*r) (show 2≤r by omega)
      simpa [Nat.mul_comm, Nat.mul_assoc, Nat.mul_left_comm] using hh
    omega

end DDILight24
#print axioms DDILight24.connector_cost
#print axioms DDILight24.exclusive_cost
#print axioms DDILight24.sum_cost
#print axioms DDILight24.sum_saving
#print axioms DDILight24.aggregate
#print axioms DDILight24.small_case
