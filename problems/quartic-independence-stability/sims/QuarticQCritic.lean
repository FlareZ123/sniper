import Lean

/- Integer core of the fixed-four-clique-count nonstability extremum.
   Graph interpretation and Routh-Hurwitz/Fisher-Ryan bridges are analytic. -/

theorem lower_triangle_determinant (n e t T q : Nat)
    (hT : T <= t) (hc : 6*t <= n*e)
    (h : n*e*t < t*t+n*n*q) : n*e*T < T*T+n*n*q := by
  obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le hT
  have hsum : t+T <= n*e := by omega
  have hm := Nat.mul_le_mul_right d hsum
  have hA : t*t = T*T+(t+T)*d := by rw [hd]; grind
  have hB : n*e*t = n*e*T+n*e*d := by rw [hd]; grind
  omega

theorem perfect_fourth_edge_cap (m n e t : Nat)
    (hT : 4*m^3 <= t) (hc : 6*t <= n*e)
    (h : n*e*t < t*t+n*n*m^4) : 4*n*e < 16*m^3+n*n*m := by
  have h1 := lower_triangle_determinant n e t (4*m^3) (m^4) hT hc h
  have h2 : (4*n*e)*m^3 < (16*m^3+n*n*m)*m^3 := by grind
  exact Nat.lt_of_mul_lt_mul_right h2

/-- Necessary and sufficient numerical condition for a balanced core to be
    nonstable (not the general statement about all graphs). -/
theorem core_nonstable_iff (m n : Nat) (hm : 0 < m) :
    n*(6*m^2)*(4*m^3) < (4*m^3)*(4*m^3)+n*n*m^4 ↔
    24*n*m < 16*m*m+n*n := by
  have hp : 0 < m^4 := Nat.pow_pos hm
  constructor
  · intro h
    have h1 : (24*n*m)*m^4 < (16*m*m+n*n)*m^4 := by grind
    exact Nat.lt_of_mul_lt_mul_right h1
  · intro h
    have h1 := Nat.mul_lt_mul_of_pos_right h hp
    grind

/-- The lower quadratic root is excluded on the actual graph order range. -/
theorem order_exceeds_23m (m n : Nat) (_hm : 0 < m)
    (hn : 4*m <= n) (h : 24*n*m < 16*m*m+n*n) : 23*m < n := by
  by_cases h23 : n <= 23*m
  · obtain ⟨a, ha⟩ := Nat.exists_eq_add_of_le hn
    obtain ⟨b, hb⟩ := Nat.exists_eq_add_of_le h23
    have heq : a*b+n*n+92*m*m = 27*n*m := by grind
    have h2 := Nat.mul_le_mul_right (3*m) h23
    have h3 : 3*(n*m) <= 69*(m*m) := by simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h2
    have heq' : a*b+n*n+92*(m*m) = 27*(n*m) := by simpa [Nat.mul_assoc] using heq
    have h' : 24*(n*m) < 16*(m*m)+n*n := by simpa [Nat.mul_assoc] using h
    omega
  · omega

/-- Converse of the determinant edge cap for the explicit balanced core,
    whose triangle and four-clique counts are unchanged by triangle-free filler. -/
theorem core_with_filler_nonstable (m n e : Nat) (hm : 0 < m)
    (h : 4*n*e < 16*m^3+n*n*m) :
    n*e*(4*m^3) < (4*m^3)*(4*m^3)+n*n*m^4 := by
  have h1 := Nat.mul_lt_mul_of_pos_right h (Nat.pow_pos hm : 0 < m^3)
  grind

/-- For the complete four-partite core, adding enough disjoint triangle-free
    edges to saturate the strict cap is possible in the spare vertex set.
    The available bipartite sides have sizes m and n-5m. -/
theorem filler_capacity (m n e : Nat) (hm : 0 < m) (hn : 23*m < n)
    (he : 6*m*m <= e) (h : 4*n*e < 16*m^3+n*n*m) :
    e-6*m*m <= m*(n-5*m) := by
  have h5 : 5*m <= n := by omega
  obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le h5
  have h16 : 16*m*m <= n*n := by
    have h4 : 4*m <= n := by omega
    have h4sq := Nat.mul_le_mul h4 h4
    grind
  have h16m := Nat.mul_le_mul_right m h16
  have h2 : 16*m^3+n*n*m <= 2*n*n*m := by grind
  have h3 : (4*e)*n < (2*n*m)*n := by grind
  have h4 := Nat.lt_of_mul_lt_mul_right h3
  have h4' : 4*e < 2*(n*m) := by simpa [Nat.mul_assoc] using h4
  have h5' : e <= n*m := by omega
  have hs : n-5*m=d := by omega
  rw [hs]
  have hnm : n*m = 5*m*m+m*d := by rw [hd]; grind
  have h56 : 5*m*m <= 6*m*m := Nat.mul_le_mul_right m (by omega)
  have he' : e <= 6*m*m+m*d := by omega
  omega

#print axioms lower_triangle_determinant
#print axioms perfect_fourth_edge_cap
#print axioms core_nonstable_iff
#print axioms order_exceeds_23m
#print axioms core_with_filler_nonstable
#print axioms filler_capacity

/-- Integer strict upper bound: no rounding ambiguity at a rational threshold. -/
def edgeCap (m n : Nat) : Nat := (16*m^3+n*n*m-1)/(4*n)

theorem edge_cap_iff (m n e : Nat) (hm : 0 < m) (hn : 0 < n) :
    e <= edgeCap m n ↔ 4*n*e < 16*m^3+n*n*m := by
  have hd : 0 < 4*n := by omega
  have hb : 0 < 16*m^3+n*n*m := by
    have := Nat.pow_pos hm (n := 3)
    omega
  unfold edgeCap
  rw [Nat.le_div_iff_mul_le hd]
  rw [Nat.mul_comm e (4*n)]
  omega

/-- Full numerical existence at every permitted order, including a realizable
    number of filler edges, given the normalized clique-count lower bounds. -/
theorem exact_cap_attainable (m n : Nat) (hm : 0 < m)
    (hn : 4*m <= n) (h : 24*n*m < 16*m*m+n*n) :
    6*m^2 <= edgeCap m n ∧
    edgeCap m n-6*m^2 <= m*(n-5*m) ∧
    n*(edgeCap m n)*(4*m^3) < (4*m^3)*(4*m^3)+n*n*m^4 := by
  have hn0 : 0 < n := by omega
  have hn23 := order_exceeds_23m m n hm hn h
  have hbase := (core_nonstable_iff m n hm).2 h
  have hcapbase := perfect_fourth_edge_cap m n (6*m^2) (4*m^3) (Nat.le_refl _) (by
    have hmul := Nat.mul_le_mul_right (6*m^2) hn
    grind) hbase
  have hbasele := (edge_cap_iff m n (6*m^2) hm hn0).2 hcapbase
  have hcap := (edge_cap_iff m n (edgeCap m n) hm hn0).1 (Nat.le_refl _)
  have he : 6*m*m <= edgeCap m n := by simpa [Nat.pow_succ, Nat.mul_assoc] using hbasele
  have hfill := filler_capacity m n (edgeCap m n) hm hn23 he hcap
  exact ⟨hbasele, by simpa [Nat.pow_succ, Nat.mul_assoc] using hfill, core_with_filler_nonstable m n (edgeCap m n) hm hcap⟩

/-- If an admissible graph coefficient vector is nonstable, its order is in
    the permitted quadratic range, and it obeys the sharp edge cap. -/
theorem necessary_order_and_cap (m n e t : Nat) (hm : 0 < m)
    (hn : 4*m <= n) (he : 6*m^2 <= e) (ht : 4*m^3 <= t)
    (hc : 6*t <= n*e) (h : n*e*t < t*t+n*n*m^4) :
    24*n*m < 16*m*m+n*n ∧ e <= edgeCap m n := by
  have hn0 : 0 < n := by omega
  have hcap := perfect_fourth_edge_cap m n e t ht hc h
  have hmul := Nat.mul_le_mul_left (4*n) he
  have h1 : (24*n*m)*m < (16*m*m+n*n)*m := by grind
  exact ⟨Nat.lt_of_mul_lt_mul_right h1, (edge_cap_iff m n e hm hn0).2 hcap⟩

#print axioms edge_cap_iff
#print axioms exact_cap_attainable
#print axioms necessary_order_and_cap
