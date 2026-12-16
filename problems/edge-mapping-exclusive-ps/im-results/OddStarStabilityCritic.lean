import Std

namespace OddStarStabilityCritic

theorem one_empty (t empty pairs : Nat)
    (ht : t % 2 = 1) (hpartition : t = empty + 2*pairs)
    (he : empty <= 2) : empty = 1 := by omega

theorem even_path_balance (l x y : Nat) (hx : x <= 1) (hy : y <= 1) :
    l+x <= l+y+1 ∧ l+y <= l+x+1 := by omega

theorem odd_path_balance (l x : Nat) (hl : 1 <= l) (hx : x <= 2) :
    l <= l-1+x+1 ∧ l-1+x <= l+1 := by omega

theorem no_one_full_pair (a b p q : Nat)
    (ha : 4 <= a) (hb : b <= 5) (hp : p = a)
    (hq : q+3 <= b) (hbalance : p <= q+1) : False := by omega

-- A62 incoming-capacity charge: c dominates u and r+x.
theorem saturated_charge (r u x c : Nat)
    (hcu : u <= c) (hcr : r+x <= c)
    (hsmall : r <= 1 → 4 <= u)
    (h2 : r = 2 → u < 4 → 2 <= x)
    (h3 : r = 3 → u < 4 → 1 <= x) : 4 <= c := by
  by_cases hu : 4 <= u
  · omega
  by_cases hr : r <= 1
  · have := hsmall hr
    omega
  by_cases hr2 : r = 2
  · have := h2 hr2 (by omega)
    omega
  by_cases hr3 : r = 3
  · have := h3 hr3 (by omega)
    omega
  omega

-- At k>=2 the incoming budget has at least 2(k-1) integer slack.
theorem deficit_slack (k q h : Nat) (hk : 2 <= k)
    (hbudget : 5*(2*q+h) <= 47*k) :
    2*q+h+4+2*(k-1) <= 12*k := by omega

-- Local bound for the number j of internal bad-pair tags. z counts
-- residual leaves that are unsaturated; sources are saturated.
theorem internal_bad_slots (k q z j : Nat)
    (hq : q <= 4*k) (hz : z <= q)
    (hin : j <= (q-1)*z) (hout : j <= 2*(q-z)) :
    j <= 3*z+8*(k-1) := by
  by_cases hk : k <= 1
  · have hsmall : q-1 <= 3 := by omega
    have hprod := Nat.mul_le_mul_right z hsmall
    omega
  by_cases hz0 : z = 0
  · simp [hz0] at hin
    omega
  by_cases hz1 : z = 1
  · simp [hz1] at hin ⊢
    omega
  omega

-- S saturated, N unsaturated, E=K-N. A total residual charge budget,
-- C actual charge, I excess C-4S; Y uncharged slots to unsaturated
-- endpoints; J number of unsaturated residual occurrences.
theorem stability_budget (S N K E A C I Y J B n : Nat)
    (hn : n = S+N) (hk : K = N+E)
    (hlocal : A+4*N+2*E <= 12*K)
    (hc : C = 4*S+I) (hy : C+Y <= A)
    (hj : C+J <= A) (hb : B <= Y) :
    4*n+2*E+I+Y <= 12*K ∧
    4*n+2*E+I+J <= 12*K ∧
    4*n+2*E+I+B <= 12*K := by omega

-- A saturated vertex with u!=4 is either bad-pair positive or has
-- c>4. The union of these two exceptional classes costs B+I.
theorem exceptional_vertices (n K E I Y B V : Nat)
    (hbudget : 4*n+2*E+I+Y <= 12*K)
    (hb : B <= Y) (hv : V <= B+I) :
    4*n+2*E+V <= 12*K := by omega

theorem high_defect_residual (k q : Nat) (hk : 2 <= k)
    (hq : q <= 4*k) : q <= 8*(k-1) := by omega

theorem two_bad_bundle_sizes (j1 j2 : Nat)
    (h1 : 1 <= j1 ∧ j1 <= 3) (_h2 : 1 <= j2 ∧ j2 <= 3)
    (hs : j1+j2 = 4) :
    (j1 = 1 ∧ j2 = 3) ∨ (j1 = 2 ∧ j2 = 2) ∨ (j1 = 3 ∧ j2 = 1) := by omega

-- One odd path contributes two endpoint slots in one group, whereas
-- one even path contributes one each in distinct groups. A partition
-- into two same-group bundles would give even counts in every group.
theorem odd_endpoint_parity (a b : Nat) (h : a = 2*b+1) : a % 2 = 1 := by omega

theorem clean_event_bound (V N K E J : Nat)
    (hn : N <= K) (hv : V <= N+8*E+4*J) :
    V <= K+8*E+4*J := by omega

-- Stronger conditional gap: K=5tn-2m and 4n+2E+I+Y<=12K.
theorem edge_stability (t n m K E I Y : Nat)
    (hd : 2*m+K = 5*t*n) (hs : 4*n+2*E+I+Y <= 12*K) :
    24*m+4*n+2*E+I+Y <= 60*t*n := by
  simp only [Nat.mul_assoc] at hd ⊢
  omega

#print axioms one_empty
#print axioms even_path_balance
#print axioms odd_path_balance
#print axioms no_one_full_pair
#print axioms saturated_charge
#print axioms deficit_slack
#print axioms internal_bad_slots
#print axioms stability_budget
#print axioms exceptional_vertices
#print axioms high_defect_residual
#print axioms two_bad_bundle_sizes
#print axioms odd_endpoint_parity
#print axioms clean_event_bound
#print axioms edge_stability
end OddStarStabilityCritic
