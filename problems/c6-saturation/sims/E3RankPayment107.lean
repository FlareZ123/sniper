import Lean

/-- If all k ports meet one old component, attachment raises rank by r+k-1. -/
theorem connected_connector_rank_increment
    (r k s : Nat) (hs : 1 <= s) (hsk : s <= k) :
    r + k - 1 = (r + s - 1) + (k - s) := by
  omega

/-- A special-bearing connector is already attached to the anchor; its
    additional uncharged port pays one further cycle-rank unit. -/
theorem extra_port_paid_when_special_present
    (r k s : Nat) (hs : 1 <= s) (hsk : s + 1 <= k) :
    r + k - 1 >= (r + s - 1) + 1 := by
  omega

/-- For a one-port E=1 connector, the excess identity forces rank one. -/
theorem one_port_e1_forces_rank_one
    (b t U r : Nat)
    (hb : 1 <= b) (ht : t + b = 1) (hU : U = 1)
    (he : t + U + 2 * r = 3) :
    b = 1 /\ t = 0 /\ r = 1 := by
  omega

/-- With one B and a unicyclic connected connector, if every C has an
    internal C-C incidence, there are exactly two C vertices: the triangle. -/
theorem one_port_unicyclic_connector_has_two_C
    (c cc : Nat)
    (hedges : c + cc = c + 1)
    (hmin : c <= 2 * cc)
    (hsize : 2 <= c) :
    c = 2 := by
  omega

/-- Large-Y: at most 2+R bare special charges and R<=3. -/
theorem e3_large_y_effective_charge
    (R p Sbare Sunpaid Seff Q : Nat)
    (hR : R <= 3) (hp : 1 <= p) (hp3 : p <= 3)
    (hbare : Sbare <= 2 + R)
    (hunpaid : Sunpaid <= 3 - p)
    (heff : Seff <= Sbare + Sunpaid)
    (hQ : Q <= 21 + Seff) :
    Q <= 29 - p := by
  omega

/-- Small-Y: at most two bare X and two Y connector charges. -/
theorem e3_small_y_effective_charge
    (p Sbare Sunpaid Seff Q : Nat)
    (hp : 1 <= p) (hp3 : p <= 3)
    (hbare : Sbare <= 4)
    (hunpaid : Sunpaid <= 3 - p)
    (heff : Seff <= Sbare + Sunpaid)
    (hQ : Q <= 21 + Seff) :
    Q <= 28 - p := by
  omega

/-- Large-Y seed order with h<=3 and S<=8. -/
theorem e3_large_y_seed_bound
    (p Q nseed : Nat)
    (hp : 1 <= p) (hp3 : p <= 3)
    (hQ : Q <= 29 - p)
    (hseed : nseed <= 46 * Q + 610) :
    nseed <= 1944 - 46 * p := by
  omega

/-- Small-Y seed order with h<=3 and S<=6. -/
theorem e3_small_y_seed_bound
    (p Q nseed : Nat)
    (hp : 1 <= p) (hp3 : p <= 3)
    (hQ : Q <= 28 - p)
    (hseed : nseed <= 46 * Q + 582) :
    nseed <= 1870 - 46 * p := by
  omega

/-- If p_s=0, there are no special charges on positive connectors. -/
theorem e3_no_special_bearing_q_bound
    (Q Sexp : Nat) (hS : Sexp = 0) (hQ : Q <= 21 + Sexp) :
    Q <= 21 := by
  omega
