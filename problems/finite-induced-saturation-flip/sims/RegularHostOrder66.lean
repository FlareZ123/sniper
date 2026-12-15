import Lean

/-- Cross-edge balance for an h-vertex H-minus-edge witness and its r-vertex
complement.  The excesses are measured above the forced minimum degree k+1. -/
theorem regular_host_excess_profile_bound
    (h k r excessU excessW internalEdges : Nat)
    (r_ge_three : 3 <= r)
    (cross_balance : h + 2 + excessW + 2 * internalEdges =
      r * (k + 1) + excessU)
    (excessU_bound : excessU <= r * (r - 2)) :
    h + 2 <= r * (k + r - 1) := by
  have h_le : h + 2 <= r * (k + 1) + excessU := by omega
  calc
    h + 2 <= r * (k + 1) + excessU := h_le
    _ <= r * (k + 1) + r * (r - 2) :=
      Nat.add_le_add_left excessU_bound _
    _ = r * (k + r - 1) := by
      rw [← Nat.mul_add]
      congr 1
      omega

/-- If the equality case of the cross-edge bound is impossible, integrality
improves the weak inequality by one. -/
theorem regular_host_excess_strict_bound
    (h cap nonedges : Nat)
    (weak_bound : h + 2 <= cap)
    (at_least_two_nonedges : 2 <= nonedges)
    (equality_exclusion : h + 2 = cap -> nonedges <= 1) :
    h + 3 <= cap := by
  omega

/-- In a fixed graph with exactly two degree-defect vertices, any nonedge
whose addition makes the graph regular must be that unique pair. -/
theorem fixed_defect_pair_unique
    {n k : Nat} (degree : Fin n -> Nat)
    (nonedge : Fin n -> Fin n -> Prop)
    (x y : Fin n) (hxy : Ne x y)
    (hother : forall z, Ne z x -> Ne z y -> degree z = k)
    (hpair : forall u v, Ne u v -> nonedge u v ->
      degree u + 1 = k /\ degree v + 1 = k) :
    forall u v, Ne u v -> nonedge u v ->
      (u = x /\ v = y) \/ (u = y /\ v = x) := by
  intro u v huv hnon
  have hu : u = x \/ u = y := by
    by_cases hux : u = x
    · exact Or.inl hux
    by_cases huy : u = y
    · exact Or.inr huy
    have du := hother u hux huy
    have hp := (hpair u v huv hnon).1
    omega
  have hv : v = x \/ v = y := by
    by_cases hvx : v = x
    · exact Or.inl hvx
    by_cases hvy : v = y
    · exact Or.inr hvy
    have dv := hother v hvx hvy
    have hp := (hpair u v huv hnon).2
    omega
  rcases hu with hux | huy
  · subst u
    rcases hv with hvx | hvy
    · subst v
      exact False.elim (huv rfl)
    · exact Or.inl ⟨rfl, hvy⟩
  · subst u
    rcases hv with hvx | hvy
    · exact Or.inr ⟨rfl, hvx⟩
    · subst v
      exact False.elim (huv rfl)

/-- Nonregular degree-sum inequality: the only graph-specific input is the
cross-edge balance for an H-minus-edge witness and the maximum excess degree
outside the witness. -/
theorem general_host_degree_sum_bound
    (h r delta m maxExcess excessU excessW internalEdges upperDegree : Nat)
    (excessU_bound : excessU <= r * maxExcess)
    (cross_balance :
      h * (delta + 1) + excessW + 2 * internalEdges + 2 =
        2 * m + r * (delta + 1) + excessU)
    (upper_degree : delta + 1 + maxExcess = upperDegree) :
    h * (delta + 1) + 2 <= 2 * m + r * upperDegree := by
  have h_le : h * (delta + 1) + 2 <=
      2 * m + r * (delta + 1) + excessU := by omega
  calc
    h * (delta + 1) + 2 <=
        2 * m + r * (delta + 1) + excessU := h_le
    _ <= 2 * m + r * (delta + 1) + r * maxExcess := by omega
    _ = 2 * m + (r * (delta + 1) + r * maxExcess) := by omega
    _ = 2 * m + r * ((delta + 1) + maxExcess) := by
      congr 1
      rw [← Nat.mul_add]
    _ = 2 * m + r * upperDegree := by rw [upper_degree]

#print axioms regular_host_excess_profile_bound
#print axioms regular_host_excess_strict_bound
#print axioms fixed_defect_pair_unique
#print axioms general_host_degree_sum_bound
