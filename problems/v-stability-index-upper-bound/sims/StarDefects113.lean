import Std

-- Scalar cores for the star envelope and terminal swaps.
-- The algebraic capacity bridge and list summation are proved in prose.
set_option maxHeartbeats 0

theorem cap_envelope_bound (H h A B : Int)
    (_hh : h <= H) (hc : A - B <= H - h) : h + A - B <= H := by omega

theorem descent_power (R z p dlt k : Int)
    (hp : p <= R-z) (hd : dlt <= 1) (hk : k = z+p+dlt) : k <= R+1 := by omega

theorem terminal_saturation (R z p dlt gap k : Int)
    (hgap : 0 <= gap) (hp : p+gap <= R-z) (hd : dlt <= 1)
    (hk : k = z+p+dlt) (ht : k=R+1) : gap=0 ∧ dlt=1 := by omega

theorem ascent_bound (R Q n gamma S z p k : Int)
    (h1 : Q+n <= S+p) (h2 : S <= z-gamma-1)
    (h3 : p <= R-z) (hk : k=Q+gamma+1) : k <= R-n := by omega

theorem no_late_block (R n k : Int) (hn : 0<n) (hk : R<=k)
    (h : k <= R-n) : False := by omega

theorem terminal_pure_budget (R k totaleta p0 : Int)
    (hk : k=R+1) (h : k=R-totaleta+p0) : p0=1+totaleta := by omega

theorem marked_budget (eta other p0 : Int) (ho : -1<=other)
    (h : p0=1+eta+other) : eta<=p0 := by omega

theorem inverse_swap_strict (w a c g d v : Int)
    (hg : 0<=g) (hw : g<w) (hac : c<a) (hd : 0<d)
    (hi : w*(a-c)=g + d*v) (hv : 0<=v) : 0<v := by
  have h1 : 1 <= a-c := by omega
  have h2 : w <= w*(a-c) := by
    have hw0 : 0<=w := by omega
    simpa using Int.mul_le_mul_of_nonneg_left h1 hw0
  by_cases hv0 : v=0
  · rw [hv0, Int.mul_zero, Int.add_zero] at hi
    omega
  · omega

theorem terminal_two_budgets (a b p eta p0 other : Int)
    (h : p=b-1) (he : eta=a-b) (ho : 0<=other)
    (hh : p0=1+eta+other) : b-1<=p ∧ a-b<=p0 := by omega

theorem terminal_high_budget (a b eta p0 other v : Int)
    (he : eta=a-b-1) (hv : v<=a-b-1) (ho : -1<=other)
    (hh : p0=1+eta+other) : v<=p0 := by omega

#print axioms cap_envelope_bound
#print axioms descent_power
#print axioms terminal_saturation
#print axioms ascent_bound
#print axioms no_late_block
#print axioms terminal_pure_budget
#print axioms marked_budget
#print axioms inverse_swap_strict
#print axioms terminal_two_budgets
#print axioms terminal_high_budget
