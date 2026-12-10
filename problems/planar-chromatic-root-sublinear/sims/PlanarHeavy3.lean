import Std
namespace PlanarHeavy3

/-- The non-neighbor part of the heavy-pair graph is bounded by the
    bipartite planar edge budget. If T >= 4, its size is <= 4 k/T. -/
theorem heavyOutside (T k u e : Nat) (ht : 4 ≤ T)
    (hl : T*u ≤ e) (hu : e ≤ 2*(k+u)) : T*u ≤ 4*k := by
  have h4 : 4*u ≤ T*u := Nat.mul_le_mul_right u ht
  omega

/-- Neighbor part: sum of codegrees counts neighborhood edges twice. -/
theorem heavyInside (T k u e : Nat) (hl : T*u ≤ 2*e)
    (hu : e ≤ 3*k) : T*u ≤ 6*k := by omega

theorem heavyTotal (T k u v : Nat) (h1 : T*u ≤ 4*k) (h2 : T*v ≤ 6*k) :
    T*(u+v) ≤ 10*k := by rw [Nat.mul_add]; omega

/-- Outside vertices having three or more incidences are few in a
    simple bipartite planar graph. -/
theorem highAttachmentBudget (s t e : Nat) (hl : 3*t ≤ e)
    (hu : e ≤ 2*(s+t)) : t ≤ 2*s ∧ e ≤ 6*s := by omega

/-- Every heavy-pair attachment spends two incidences on active core vertices. -/
theorem heavyAttachmentBudget (k p n e : Nat) (hl : 2*n ≤ e)
    (hu : e ≤ k*p) : 2*n ≤ k*p := by omega

/-- If all active components have at least two vertices, a spanning forest
    of their union supplies at least half the active-vertex count as edges. -/
theorem heavyForestBudget (cs : List Nat) (h : ∀ c ∈ cs, 2 ≤ c) :
    cs.sum ≤ 2 * (cs.map fun c => c-1).sum := by
  induction cs with
  | nil => simp
  | cons c cs ih =>
    have hc : 2 ≤ c := h c (by simp)
    have hh : ∀ x ∈ cs, 2 ≤ x := fun x hx => h x (by simp [hx])
    have hh' := ih hh
    simp only [List.sum_cons, List.map_cons]
    omega

/-- Ear traversal length >= 3, at most floor(length/2) reverse arcs:
    the reverse-arc exponent per introduced vertex is at most 2/3. -/
theorem earReverseBudget (l r : Nat) (hl : 3 ≤ l) (hr : r ≤ l/2) :
    3*r ≤ 2*(l-1) := by omega

/-- Two counting bounds: if active vertices are at most a third of the
    introduced vertices, the long-ear bound saves at least one sixth.
    Otherwise the heavy-forest bound saves at least delta/6. All exponents
    here are rational after clearing a denominator six times den. -/
theorem combineExponents (n p den delta : Nat) (_hd : delta ≤ den) :
    (3*p ≤ n ∧ 4*n*den + 3*p*den + n*den ≤ 6*n*den) ∨
    (n < 3*p ∧ delta*n ≤ 3*delta*p) := by
  by_cases h : 3*p ≤ n
  · left
    refine ⟨h, ?_⟩
    simp only [← Nat.add_mul]
    exact Nat.mul_le_mul_right den (by omega)
  · right
    have h' : n < 3*p := by omega
    refine ⟨h', ?_⟩
    have a := Nat.mul_le_mul_left delta (Nat.le_of_lt h')
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using a

#print axioms heavyOutside
#print axioms heavyInside
#print axioms heavyTotal
#print axioms highAttachmentBudget
#print axioms heavyAttachmentBudget
#print axioms heavyForestBudget
#print axioms earReverseBudget
#print axioms combineExponents
end PlanarHeavy3
