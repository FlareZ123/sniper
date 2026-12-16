import Std

set_option warningAsError true
set_option maxHeartbeats 0

namespace ThirdBoundary93
open Lean.Grind

def br {R : Type} [CommRing R] (x : Nat → R) (i j : Nat) : R := x i - x j

theorem missing_qx_px {R : Type} [CommRing R] (x : Nat → R) :
    br x 0 1 * br x 2 3 * br x 4 5 * br x 6 7 =
      -(br x 0 4 * br x 1 7 * br x 2 3 * br x 5 6) +
      br x 0 5 * br x 1 7 * br x 2 3 * br x 4 6 +
      br x 0 2 * br x 1 3 * br x 4 5 * br x 6 7 +
      br x 0 2 * br x 1 7 * br x 3 6 * br x 4 5 -
      br x 0 3 * br x 1 6 * br x 2 7 * br x 4 5 := by
  unfold br
  grind

theorem missing_qx_py {R : Type} [CommRing R] (x : Nat → R) :
    br x 0 1 * br x 2 3 * br x 4 5 * br x 6 7 =
      -(br x 0 4 * br x 1 7 * br x 2 3 * br x 5 6) +
      br x 0 5 * br x 1 7 * br x 2 3 * br x 4 6 +
      br x 0 2 * br x 1 6 * br x 3 7 * br x 4 5 -
      br x 0 3 * br x 1 6 * br x 2 7 * br x 4 5 := by
  unfold br
  grind

-- At d=4r or 4r-1, two aligned but opposite-disjoint large bicliques
-- have one minimum opposite shore and the corresponding full shore.
theorem extreme_disjoint_count (d r u v p q : Nat)
    (_hr : 2 ≤ r) (hd : d ≤ 4*r) (hd' : 4*r ≤ d+1)
    (hu : u ≤ d) (_hv : v ≤ d) (hp : p ≤ d) (_hq : q ≤ d)
    (h1 : 2*d ≤ u+v+2*r) (h2 : 2*d ≤ p+q+2*r)
    (hdis : v+q ≤ d) :
    (u = d ∧ v+2*r = d) ∨ (p = d ∧ q+2*r = d) := by omega

theorem opposite_extreme_count (d r p q : Nat)
    (_hr : 2 ≤ r) (hd : d ≤ 4*r) (hd' : 4*r ≤ d+1)
    (hp : p ≤ d) (hq : q ≤ 2*r) (hlarge : 2*d ≤ p+q+2*r) :
    q+1 ≥ 2*r ∧ (p = d ∨ (d+1 = 4*r ∧ p+1 = d ∧ q = 2*r)) := by omega

theorem full_shore_separator (d r K v q : Nat)
    (_hr : 2 ≤ r) (_hd : d ≤ 4*r) (_hd' : 4*r ≤ d+1)
    (hk : K+1+r = 2*d) (hv : v+2*r = d) (hq : q+1 ≥ 2*r) :
    K < d+v+q := by omega

theorem few_missing (r m : Nat) (hr : 2 ≤ r) (h : r*m ≤ 2*r) : m ≤ 2 := by
  have h' : r*m ≤ r*2 := by simpa [Nat.mul_comm] using h
  exact Nat.le_of_mul_le_mul_left h' (by omega)

theorem almost_full_separator (d r K s m : Nat)
    (hr : 2 ≤ r) (hk : K+1+r = 2*d) (hs : s+m = d) (hm : m ≤ 2) :
    K < s+d := by omega

theorem rare_mates_impossible (d r K s f : Nat)
    (hr : 2 ≤ r) (hd : d+1 = 4*r) (hk : K+1+r = 2*d)
    (hs : s+f+1 = d) (hsep : s+d ≤ K) (hf : f ≤ r) (hp : s ≤ f) : False := by omega

theorem ordinary_mates_degree_impossible (d r s f : Nat)
    (hr : 2 ≤ r) (hd : d+1 = 4*r) (hs : s+f+1 = d)
    (hy : f ≤ s) (hdeg : s ≤ r) : False := by omega

theorem triple_overlap_count (d r a b : Nat)
    (hr : 2 ≤ r) (hd : 4*r ≤ d+1) (h : a+b ≤ 6*r) : a<d ∨ b<d := by omega

theorem deeper_band_condition (d K r : Nat)
    (hd : 5 ≤ d) (hr : 4*r ≤ d+1) (hk : K+1+r = 2*d) : 3*d < 2*K := by omega

#print axioms missing_qx_px
#print axioms missing_qx_py
#print axioms extreme_disjoint_count
#print axioms opposite_extreme_count
#print axioms full_shore_separator
#print axioms few_missing
#print axioms almost_full_separator
#print axioms rare_mates_impossible
#print axioms ordinary_mates_degree_impossible
#print axioms triple_overlap_count
#print axioms deeper_band_condition
end ThirdBoundary93
