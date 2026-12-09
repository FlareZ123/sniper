import Std

/- Arithmetic interfaces in the small-intersection exchange proof.
   These do not formalize matroid union or the exchange-path construction. -/

theorem unique_dangerous_deletion (r t : Nat) (h : r ≥ 3*t+3) :
    r-2 > t := by omega

theorem multiple_charge_bound (r t d s q : Nat)
    (h : r ≥ 3*t+3) (hd : d ≤ r) (hs : s ≤ d)
    (hq : q ≥ d-s+1) (hq2 : q = 2) (hout : d ≥ r-t) :
    s > 2*t := by omega

theorem single_charge_forces_full_subset (d s q : Nat)
    (hs : s ≤ d) (hq : q ≥ d-s+1) (h1 : q = 1) : s = d := by omega

theorem three_charges_impossible (r t a b c : Nat)
    (hr : r ≥ 3*t+3) (h1 : a+b ≥ r-t) (h2 : a+c ≥ r-t)
    (h3 : b+c ≥ r-t) (hs : a+b+c ≤ r) : False := by omega

theorem distinct_hyperplane_identification (s t a b : Nat)
    (hs : s > 2*t) (ha : a ≤ t) (hb : b ≤ t) (h : s ≤ a+b) : False := by omega

theorem unique_outside_token (d s u : Nat)
    (hs : s ≥ d-1) (h : s+u ≤ d) (hu : u ≥ 1) : u = 1 := by omega

theorem large_charge_unique_destination (r t a b : Nat)
    (hr : r ≥ 3*t+3) (ha : a ≥ r-1-t) (hb : b ≥ r-1-t)
    (h : a+b ≤ r) : False := by omega

theorem small_buffer_budget (r t d : Nat) (hr : r ≥ 3*t+3)
    (hd : d ≤ t+1) : d+2 ≤ r := by omega

theorem large_buffer_anchor (d t : Nat) (hd : d ≥ t+2) : d-1 > t := by omega

theorem main_layer_anchor (r t q a b : Nat) (hr : r ≥ 3*t+3)
    (hq : q = r-1-t) (hab : a+b ≥ q-1) : a > t ∨ b > t := by omega

theorem exceptional_layer_anchor (r t : Nat) (hr : r ≥ 3*t+3) :
    r-1-t > t := by omega

theorem layer_count (r t q : Nat) (hr : r ≥ 3*t+3) (hq : q = r-1-t) :
    1+t+q = r := by omega

#print axioms unique_dangerous_deletion
#print axioms multiple_charge_bound
#print axioms single_charge_forces_full_subset
#print axioms three_charges_impossible
#print axioms distinct_hyperplane_identification
#print axioms unique_outside_token
#print axioms large_charge_unique_destination
#print axioms small_buffer_budget
#print axioms large_buffer_anchor
#print axioms main_layer_anchor
#print axioms exceptional_layer_anchor
#print axioms layer_count
