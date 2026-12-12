import Std

namespace Alpha3Belt62

/-- Cross-multiplied maximum-density tie deficit.  All selected sizes are
    bounded by the two full part sizes. -/
theorem upper_tie_deficit (a b x y : Int) :
    a*b*(x+y)-(a+b)*x*y = a*x*(b-y)+b*y*(a-x) := by
  simp only [Int.mul_add, Int.add_mul, Int.mul_sub]
  have h1 : a*b*x = a*x*b := by ac_rfl
  have h2 : a*b*y = b*y*a := by ac_rfl
  have h3 : b*x*y = b*y*x := by ac_rfl
  omega

/-- At the density of a complete bipartite block, the empty and full
    selections are the only maximizers. -/
theorem upper_tie_unique (a b x y : Int)
    (ha : 0 < a) (hb : 0 < b) (hx : 0 ≤ x) (hxa : x ≤ a)
    (hy : 0 ≤ y) (hyb : y ≤ b) :
    a*b*(x+y) = (a+b)*x*y ↔
      (x = 0 ∧ y = 0) ∨ (x = a ∧ y = b) := by
  constructor
  · intro h
    have hsum : a*x*(b-y)+b*y*(a-x) = 0 := by
      rw [← upper_tie_deficit, h, Int.sub_self]
    have h1 : 0 ≤ a*x*(b-y) := Int.mul_nonneg (Int.mul_nonneg (by omega) hx) (by omega)
    have h2 : 0 ≤ b*y*(a-x) := Int.mul_nonneg (Int.mul_nonneg (by omega) hy) (by omega)
    have hzero1 : a*x*(b-y) = 0 := by omega
    have hzero2 : b*y*(a-x) = 0 := by omega
    have hA : x = 0 ∨ y = b := by
      rcases Int.mul_eq_zero.mp hzero1 with hax | hby
      · rcases Int.mul_eq_zero.mp hax with h | h <;> omega
      · omega
    have hB : y = 0 ∨ x = a := by
      rcases Int.mul_eq_zero.mp hzero2 with hby | hax
      · rcases Int.mul_eq_zero.mp hby with h | h <;> omega
      · omega
    rcases hA with hA | hA <;> rcases hB with hB | hB <;> omega
  · intro h
    rcases h with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
    · simp
    · simp [Int.mul_add,Int.add_mul]; ac_rfl

/-- At a left-belt tie d=a, the deficit is the product of the missing
    sizes.  Thus an unbalanced block has its larger part full, and a
    balanced one has at least one full part. -/
theorem lower_tie_deficit (d x y : Int) :
    d*d - (d*(x+y)-x*y) = (d-x)*(d-y) := by
  simp only [Int.mul_add, Int.mul_sub, Int.sub_mul]
  have h : d*x = x*d := by ac_rfl
  omega

theorem lower_tie_unique (d x y : Int) :
    d*(x+y)-x*y = d*d ↔ x=d ∨ y=d := by
  constructor
  · intro h
    have hz : (d-x)*(d-y)=0 := by rw [← lower_tie_deficit,h,Int.sub_self]
    rcases Int.mul_eq_zero.mp hz with h | h <;> omega
  · intro h
    have hz : (d-x)*(d-y)=0 := by rcases h with h | h <;> simp [h]
    rw [← lower_tie_deficit] at hz
    omega

/-- If a common cross-edge fraction has denominator dividing g, the
    strict mass budget g*jump < total forces its numerator to vanish. -/
theorem grid_budget_zero (n g jump total : Nat)
    (_ht : 0 < total) (hgrid : n*total ≤ g*jump)
    (hstrict : g*jump < total) : n=0 := by
  by_cases hn : n=0
  · exact hn
  · have h1 : 1 ≤ n := by omega
    have h2 := Nat.mul_le_mul_right total h1
    simp only [Nat.one_mul] at h2
    omega

/-- Abstract arithmetic at a double tie.  The integer lengths are allowed
    to be all scaled by a common denominator of q. If q>s, K>=A+T,
    A>=T and the new density-group mass is no more than the previous
    mass, the left Newton-valuation obstruction is strict. -/
theorem no_larger_group_forces_strict
    (K A T s q MP MB : Nat)
    (hK : A+T ≤ K) (hT : T ≤ A) (hq : s < q)
    (hMP : 0 < MP) (hMB : MB ≤ 2*MP) :
    T*MB < MP*(K+q-s) := by
  have hlen : 2*T < K+q-s := by omega
  have h1 := Nat.mul_le_mul_left T hMB
  have h2 := Nat.mul_lt_mul_of_pos_right hlen hMP
  have he1 : T*(2*MP) = (2*T)*MP := by ac_rfl
  have he2 : (K+q-s)*MP = MP*(K+q-s) := by ac_rfl
  rw [he1] at h1
  rw [he2] at h2
  exact Nat.lt_of_le_of_lt h1 h2

/-- Clearing the common denominator of the allocation fraction and
    cancelling a nonzero numerator in the valuation-mass inequality. -/
theorem local_mass_forces_zero (n MP MB X T : Nat)
    (hlocal : n*(MP*X) ≤ n*(MB*T))
    (hstrict : MB*T < MP*X) : n=0 := by
  by_cases hn : n=0
  · exact hn
  · have hnpos : 0 < n := by omega
    have hc := Nat.mul_lt_mul_of_pos_left hstrict hnpos
    omega

/-- A nonzero edge-degree fraction cannot have both endpoint
    coefficient valuations zero when the binomial has unequal endpoint
    valuations. -/
theorem nonzero_valuation_gap (e m : Nat) (he : 0 < e)
    (h : e*m=0) : m=0 := by
  rcases Nat.mul_eq_zero.mp h with h | h <;> omega

#print axioms upper_tie_deficit
#print axioms upper_tie_unique
#print axioms lower_tie_deficit
#print axioms lower_tie_unique
#print axioms grid_budget_zero
#print axioms no_larger_group_forces_strict
#print axioms local_mass_forces_zero
#print axioms nonzero_valuation_gap

end Alpha3Belt62
