import Std

set_option warningAsError true
set_option linter.unusedVariables false

-- All arithmetic in the packing argument, with floor division by constants.
theorem triple_pair_parameters (p kap lam k N M t u : Int)
    (hp : 5 ≤ p) (hkap : 0 ≤ kap) (hkl : kap ≤ lam)
    (hl : 2*lam ≤ p-3) (hk : k = p-1-kap)
    (hN : 2*p-2-lam ≤ N) (hM : M ≤ k-2)
    (ht : t = max 0 (kap+1-p/3))
    (hu : u = (k-3*t)/2) :
    0 ≤ t ∧ 0 ≤ u ∧ 3*t+2*u ≤ k ∧ kap+1 ≤ 3*t+u ∧
    (0 < t → 3*t ≤ N ∧ 2*t ≤ N-M ∧ t ≤ N-2*M) ∧
    2*u ≤ N-3*t ∧ u ≤ N-3*t-M := by
  omega

theorem cap_majority_weights (p kap k j : Int)
    (hp : 5 ≤ p) (hkap : 0 ≤ kap) (hc : 2*kap ≤ p-3)
    (hk : k = p-1-kap) (hj : 1 ≤ j) (hj2 : j ≤ kap+1) :
    kap+2 ≤ k ∧ j-1 ≤ k-1 ∧ 2*k > p := by omega

theorem cyclic_shift_cost (p kap k ord dist : Int)
    (hp : 5 ≤ p) (hc : 0 ≤ kap ∧ 2*kap ≤ p-3)
    (hk : k = p-1-kap) (ho : ord > p)
    (hd : 0 ≤ dist)
    (hs : k + min dist (min k (ord-k)) ≤ p) : dist ≤ kap+1 := by
  omega

theorem weighted_witness_length (p kap k j t : Int)
    (hp : 5 ≤ p) (hc : 0 ≤ kap ∧ 2*kap ≤ p-3)
    (hk : k = p-1-kap) (ht : 2 ≤ t)
    (hj : 2 ≤ j) (hbefore : j-1+(t-2) ≤ kap) :
    j-1+t ≤ k := by omega

theorem common_direction_majority (p d e kap lam eta r0 s : Int)
    (hp : 5 ≤ p) (hd : 1 ≤ d ∧ 2*d ≤ p-1)
    (he : 0 ≤ e ∧ e ≤ d-1) (hl : lam = d-1-e)
    (hk : 0 ≤ kap ∧ kap ≤ lam) (heta : eta = lam-kap)
    (hr : r0 = p-2-kap) (hs : 0 ≤ s ∧ s ≤ eta) :
    0 ≤ lam ∧ 2*lam ≤ p-3 ∧ 2*(r0-s) > r0 ∧
    p+r0-s ≥ 2*p-2-lam ∧ r0+1 ≥ kap+2 := by omega

theorem units_after_operations (p d cap cost deletion mixed pure : Int)
    (hp : 5 ≤ p) (hd : 1 ≤ d ∧ 2*d ≤ p-1)
    (hcap : cap ≥ 2*p-2) (hcost : cost ≤ d-1)
    (hn : 0 ≤ deletion ∧ 0 ≤ mixed ∧ 0 ≤ pure)
    (hs : deletion+mixed+pure ≤ cost) :
    cap-deletion-mixed-2*pure ≥ p+1 := by omega

-- Strengthened margins needed in the inherited long-interval counting argument.
theorem long_interval_margins (p d E : Int)
    (hp : 5 ≤ p) (hd : 1 ≤ d ∧ 2*d ≤ p-1)
    (hE : E = p*p-3*p+1+d) :
    2*(p*p)-6*p > 2*E-2*p+1+d ∧
    2*(p*p-2*p+2) > 2*E+2-2*p+d ∧
    p*p-2*p+2 ≥ E+1 := by omega

#print axioms triple_pair_parameters
#print axioms cap_majority_weights
#print axioms cyclic_shift_cost
#print axioms weighted_witness_length
#print axioms common_direction_majority
#print axioms units_after_operations
#print axioms long_interval_margins
