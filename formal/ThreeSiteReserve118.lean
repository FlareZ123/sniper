import Std

/-- If a finite host list contains the residual row and four distinct
    vertices outside it (the asymmetric site and both edge images), then
    the host has at least four more elements than the residual row. -/
theorem reserve_list {α : Type} {R W : List α} (y i a b : α)
    (h : List.Sublist (R ++ [y, i, a, b]) W) :
    R.length + 4 ≤ W.length := by
  have hlen := h.length_le
  simpa using hlen

/-- Hall's 14z <= 4+12m estimate gives no zero memberships when m=0. -/
theorem hall_zero_m0 (z : Nat) (h : 14*z ≤ 4 + 12*0) : z = 0 := by
  omega

/-- With at most one mutual incidence, at most one zero membership remains. -/
theorem hall_zero_m1 (z m : Nat) (hm : m ≤ 1)
    (h : 14*z ≤ 4 + 12*m) : z ≤ 1 := by
  omega

/-- For q=8,k=2,m=0 the support reserve contradicts n=8,s=3. -/
theorem reserve_q8_b0 : 8 + 3 < 8 + 4 - 0 := by decide

/-- For q=8,k=2,m=1 the reserve contradicts n=7,s=3. -/
theorem reserve_q8_b1 : 7 + 3 < 8 + 4 - 1 := by decide

/-- A one-path even recipient has two tags, fewer than three nonzero
    row memberships force distinct tags. -/
theorem one_path_three_exposures : ∀ u r : Nat,
    u = 2 → 3 ≤ r → r ≤ u → False := by omega

/-- Hall and the support-cardinality requirement cannot both hold in the
    B=0, n=8, s=3 maximal q8 case. -/
theorem q8_b0_hall_reserve (z : Nat)
    (hh : 14*z ≤ 4) (hc : 11 ≥ 12-z) : False := by omega

/-- Hall and the support-cardinality requirement cannot both hold in the
    B=1, n=7, s=3 maximal q8 case. -/
theorem q8_b1_hall_reserve (z : Nat)
    (hh : 14*z ≤ 16) (hc : 10 ≥ 12-z) : False := by omega
