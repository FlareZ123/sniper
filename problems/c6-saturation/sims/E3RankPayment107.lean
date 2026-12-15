import Lean

/-- The connector attachment formula when all ports meet one old component. -/
theorem connected_connector_rank_increment
    (r k : Nat) (hk : 1 <= k) :
    r + k - 1 = r + (k - 1) := by omega

/-- With s>=1 charged special incidences, an additional port is beyond the
    A36 baseline and pays one further cycle-rank unit. -/
theorem extra_port_paid_when_special_present
    (r k s : Nat) (hs : 1 <= s) (hsk : s + 1 <= k) :
    r + k - 1 >= (r + s - 1) + 1 := by omega

/-- If s=0, k>=2 still makes an extra port a cycle edge beyond the first. -/
theorem extra_port_paid_without_special_present
    (r k : Nat) (hk : 2 <= k) :
    r + k - 1 >= r + 1 := by omega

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
theorem e3_large_y_charge_bound
    (R Sbare Q : Nat)
    (hR : R <= 3) (hbare : Sbare <= 2 + R)
    (hQ : Q <= 21 + Sbare) :
    Q <= 26 := by
  omega

/-- Small-Y: at most two bare X and two Y connector charges. -/
theorem e3_small_y_charge_bound
    (Sbare Q : Nat)
    (hbare : Sbare <= 4) (hQ : Q <= 21 + Sbare) :
    Q <= 25 := by
  omega

/-- Large-Y seed order with h<=3 and S<=8. -/
theorem e3_large_y_seed_bound
    (Q nseed : Nat)
    (hQ : Q <= 26)
    (hseed : nseed <= 46 * Q + 610) :
    nseed <= 1806 := by
  omega

/-- Small-Y seed order with h<=3 and S<=6. -/
theorem e3_small_y_seed_bound
    (Q nseed : Nat)
    (hQ : Q <= 25)
    (hseed : nseed <= 46 * Q + 582) :
    nseed <= 1732 := by
  omega

/-- With no special charges on positive connectors, S_exp=0 and Q<=21. -/
theorem e3_no_special_bearing_q_bound
    (Q Sexp : Nat) (hS : Sexp = 0) (hQ : Q <= 21 + Sexp) :
    Q <= 21 := by
  omega
