import Std

/-- A no-duplicate host enumeration containing the residual row and four
    distinct reserve vertices forces both the source list and four added
    vertices to be duplicate-free. This closes the list-representation
    condition needed when translating the set argument to list lengths. -/
theorem reserve_list_nodup {α : Type} {R W : List α} (y i a b : α)
    (hW : W.Nodup)
    (h : List.Sublist (R ++ [y, i, a, b]) W) :
    (R ++ [y, i, a, b]).Nodup ∧ R.Nodup ∧ R.length + 4 ≤ W.length := by
  have hsource : (R ++ [y, i, a, b]).Nodup := h.nodup hW
  have hparts := List.nodup_append.mp hsource
  exact ⟨hsource, hparts.1, by simpa using h.length_le⟩

/-- Cardinality arithmetic behind the asymmetric-support reserve. -/
theorem support_reserve_arithmetic
    (n s q z inside outside : Nat)
    (hW : n + s = inside + outside)
    (hzero : q - z <= inside)
    (hfour : 4 <= outside) :
    n + s >= q + 4 - z := by omega

/-- Hall's 14z <= 4+12m estimate: no zero membership at m=0. -/
theorem hall_zero_m0 (z : Nat) (h : 14*z ≤ 4 + 12*0) : z = 0 := by omega

/-- Hall's estimate permits at most one zero membership at m<=1. -/
theorem hall_zero_m1 (z m : Nat) (hm : m ≤ 1)
    (h : 14*z ≤ 4 + 12*m) : z ≤ 1 := by omega

/-- q=8, s=3, m=0: the reserve needs n>=9, excluding n<=8. -/
theorem q8_b0_asymmetric_impossible
    (n : Nat) (hn : n ≤ 8) (hreserve : n + 3 ≥ 8 + 4 - 0) : False := by omega

/-- q=8, s=3, m<=1: the reserve needs n>=8, excluding n=7. -/
theorem q8_b1_asymmetric_impossible
    (n z : Nat) (hn : n = 7) (hz : z ≤ 1)
    (hreserve : n + 3 ≥ 8 + 4 - z) : False := by omega

/-- A one-path saturated recipient has u=2; three nonzero row memberships
    would require three distinct actual tags. -/
theorem one_path_three_exposures
    (u r : Nat) (hu : u = 2) (hr : 3 ≤ r) (hcapacity : r ≤ u) : False := by omega

/-- In the zero-arc q8 row, each even one-path recipient has three nonzero
    memberships and therefore contradicts its two-tag path capacity. -/
theorem q8_zero_arc_even_recipient
    (u : Nat) (hu : u = 2) (hthreeRows : 3 ≤ u) : False := by omega
