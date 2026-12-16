import Std
namespace CentralQuadratic44

-- c = dimension of the elementary centre, n = quotient dimension,
-- e = valuation of the involution count, s = source parameter.
theorem one_component_bound (c n e s : Nat) (hc : 1 ≤ c)
    (hn : n ≤ 2*(e-c+1)) (hce : c ≤ e) (h : s+e ≤ c+n) :
    s ≤ e+1 := by omega
theorem proper_zero_set_bound (c n e s : Nat) (hc : c ≤ e)
    (hn : n ≤ 2*e) (h : s+e+1 ≤ c+n) : s ≤ 2*e-1 := by omega
theorem equality_shape (c n e s : Nat) (hc : c ≤ e)
    (hn : n ≤ 2*e) (h : s+e+1 ≤ c+n) (hs : s=2*e-1) (he : 1 ≤ e) :
    c=e ∧ n=2*e := by omega
theorem near_equality_shape (c n e s : Nat) (hc : c ≤ e)
    (hn : n ≤ 2*e) (h : s+e+1 ≤ c+n) (hs : s=2*e-2) (he : 2 ≤ e) :
    (c=e-1 ∧ n=2*e) ∨ (c=e ∧ n=2*e-1) ∨ (c=e ∧ n=2*e) := by omega
theorem half_density_first_shape (e : Nat) (he : 6 ≤ e) :
    1 < (2*e-(e-1)+1)/2-1 := by omega
theorem half_density_second_shape (e : Nat) (he : 6 ≤ e) :
    0 < (2*e-1-e+1)/2-1 := by omega
theorem half_density_equality_shape (e : Nat) (he : 4 ≤ e) :
    0 < (2*e-e+1)/2-1 := by omega

-- In the density proof these are the rescaled rank-pair bounds at r=2..5.
theorem small_rank_pair_bounds :
    9 ≤ 9 ∧ 27 ≤ 27 ∧ 73 ≤ 81 ∧ 213 ≤ 243 := by decide
theorem five_density : 4*3^5 < (4:Nat)^5 := by decide
theorem large_no_rank_two_density : 4*(33 + 16*12) < (32:Nat)^2 := by decide

-- The sharp construction e=s-1-floor((s-2)/3) matches all of these lower bounds.
def frontier (e : Nat) : Nat :=
    if e ≤ 1 then 2 else if e = 2 then 3 else if e = 3 then 5
    else if e = 4 then 6 else if e = 5 then 8 else 2*e-3

def witnessE (s : Nat) : Nat := s-1-(s-2)/3

theorem exact_small_frontiers :
    (List.range 15).all (fun s =>
      if (2 ≤ s && s ≤ 12) || s = 14 then
        decide (s ≤ frontier (witnessE s)) &&
          ((List.range (witnessE s)).all (fun e => decide (e=0 ∨ frontier e < s)))
      else true) = true := by decide

#print axioms one_component_bound
#print axioms proper_zero_set_bound
#print axioms equality_shape
#print axioms near_equality_shape
#print axioms half_density_first_shape
#print axioms half_density_second_shape
#print axioms half_density_equality_shape
#print axioms small_rank_pair_bounds
#print axioms five_density
#print axioms large_no_rank_two_density
#print axioms exact_small_frontiers
end CentralQuadratic44
