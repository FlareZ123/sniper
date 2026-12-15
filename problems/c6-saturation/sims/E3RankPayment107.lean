import Lean

/-- Adding a connected connector of internal cycle rank r by k port edges
    to one existing connected anchor raises cycle rank by r+k-1. -/
theorem connected_connector_rank_increment
    (r k s : Nat) (hs : 1 <= s) (hsk : s <= k) :
    r + k - 1 = (r + s - 1) + (k - s) := by
  omega

/-- Every port beyond the s charged special incidences contributes one
    additional rank unit above the A36 baseline. -/
theorem extra_ports_are_extra_rank_payment
    (r k s m : Nat) (hs : 1 <= s) (hsk : s + m <= k) :
    r + k - 1 >= (r + s - 1) + m := by
  omega

/-- Large-Y (l>=3): bare special charges are bounded by 2+R. -/
theorem e3_large_y_effective_charge
    (R p Sbare Sunpaid Seff Q : Nat)
    (hR : R <= 3) (hp : 1 <= p) (hp3 : p <= 3)
    (hbare : Sbare <= 2 + R)
    (hunpaid : Sunpaid <= 3 - p)
    (heff : Seff <= Sbare + Sunpaid)
    (hQ : Q <= 21 + Seff) :
    Q <= 29 - p := by
  omega

/-- Small-Y (l<=2): use the separate bound of at most two bare X and two
    Y connector charges; do not import the large-Y 2+R estimate. -/
theorem e3_small_y_effective_charge
    (p Sbare Sunpaid Seff Q : Nat)
    (hp : 1 <= p) (hp3 : p <= 3)
    (hbare : Sbare <= 4)
    (hunpaid : Sunpaid <= 3 - p)
    (heff : Seff <= Sbare + Sunpaid)
    (hQ : Q <= 21 + Seff) :
    Q <= 28 - p := by
  omega

/-- Large-Y seed bound after substituting h<=3 and S<=8. -/
theorem e3_large_y_seed_bound
    (p Q nseed : Nat)
    (hp : 1 <= p) (hp3 : p <= 3)
    (hQ : Q <= 29 - p)
    (hseed : nseed <= 46 * Q + 610) :
    nseed <= 1944 - 46 * p := by
  omega

/-- Small-Y seed bound after substituting h<=3 and S<=6. -/
theorem e3_small_y_seed_bound
    (p Q nseed : Nat)
    (hp : 1 <= p) (hp3 : p <= 3)
    (hQ : Q <= 28 - p)
    (hseed : nseed <= 46 * Q + 582) :
    nseed <= 1870 - 46 * p := by
  omega

/-- With no special-bearing positive connector, S_exp=0 by definition,
    and A36's badness inequality gives Q<=21. -/
theorem e3_no_special_bearing_q_bound
    (Q Sexp : Nat) (hS : Sexp = 0) (hQ : Q <= 21 + Sexp) :
    Q <= 21 := by
  omega
