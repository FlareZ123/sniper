import Std

namespace ConductanceCore7

-- All declarations below check only arithmetic; the graph and rounding
-- arguments are in the companion manuscripts.
theorem singleton_balance (m W w : Int) (hw : 5*w <= 2*m) (hW : w <= W) :
    4*(2*w-W) <= 2*m-W := by omega

theorem many_balance (m W d : Int) (h : 5*d <= W) (hW : 9*W <= 10*m) :
    4*d <= 2*m-W := by omega

theorem pair_balance (m W T d : Int) (h : W+3*d <= 2*T)
    (hT : T <= W) (hM : 7*T <= 6*m) : 4*d <= 2*m-W := by omega

theorem top_three_min_five (m n T : Int) (hm : 35 <= m)
    (h1 : T <= 3*n-3) (h2 : T+5*(n-3) <= 2*m) : 7*T <= 6*m := by omega

theorem clique_penalty (q : Int) : 8*q-(q-1)*(q-2) <= 28 := by
  have h : 0 <= (q-5)*(q-6) := by
    by_cases hq : q <= 5
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
    · exact Int.mul_nonneg (by omega) (by omega)
  simp only [Int.sub_mul, Int.mul_sub] at h ⊢
  omega

theorem core_margin (m g : Int) (hm : 177 <= m) (hg : m-144 <= 4*g) : 9 <= g := by omega

def threshold (t : Nat) : Int :=
  if t=0 then 9 else if t=1 then 5 else if t=2 then 3 else if t=3 then 2 else if t=4 then 1 else 0

def placementOK (t x y : Nat) : Bool :=
  decide (threshold t + 10*(min t x : Nat) - 3*(y : Int) >= threshold (if t>=x then t-x else x-t) ∨
    threshold t - 3*(x : Int) >= threshold (t+y))

theorem small_lifts : (List.range 9).all (fun t => (List.range 5).all (fun x =>
  (List.range (5-x)).all (fun y => placementOK t x y))) = true := by decide +kernel

-- These exact rational calculations support the global effective cutoff.
def tau : Rat := 1/250
def eps : Rat := 1/3000
def r0 : Rat := 1/3-tau
def kappa : Rat := 9/503

theorem imbalance_gap : eps + 19/9000 + 1/800000000 < 1/9-r0*r0 := by decide +kernel

theorem singleton_coeff : 2-(1+r0)/(1-r0)=kappa := by decide +kernel

theorem singleton_low : 49/100 <= 2*r0/(1+r0) := by decide +kernel

theorem singleton_tree_gap :
    ((1-35*kappa)/12-9*151/49900)*400000000 > 9+(5-7*kappa)*7/12 := by decide +kernel

theorem many_impossible : (1+eps)/(5*(1-eps)) < r0 := by decide +kernel

theorem heavy_degree_lower : r0*(1-eps) >= 1/3-(11/10)*tau := by decide +kernel

theorem heavy_volume_lower : 2*r0/(r0+1/3) >= 1-2*tau := by decide +kernel

theorem outside_edge_bound : (3/2+3*tau)*tau+3/400000000 <= (8/5)*tau := by decide +kernel

theorem dirty_volume_bound : 3/400000000+(64/5)*tau <= 13*tau := by decide +kernel

theorem hub_residue_bound : 6/400000000+(48/5)*tau <= 10*tau := by decide +kernel

theorem p_range : (1/4 : Rat) <= (2/3-(23/10)*tau)/(1+2*tau) ∧
  (2/3+(11/10)*tau)/(1-13*tau) <= 3/4 := by decide +kernel

theorem quadratic_bound : (57 : Rat)/(1-13*tau) <= 61 := by decide +kernel

theorem mean_bound : (29/3 : Rat)/(1-13*tau) <= 11 := by decide +kernel

theorem mean_variance_bound : (1+2*tau)*363 <= 366 := by decide +kernel

theorem near_hub_cutoff : 57/400000000+(56/5)*tau+3660*tau*tau <= 1/4 := by decide +kernel

-- Upper-interval cutoff using the five largest degrees.
theorem five_head_penalty (q : Int) : 48*q-5*(q-1)*(q-2) <= 188 := by
  have h : 0 <= (q-6)*(5*q-33) := by
    by_cases hq : q <= 6
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
    · exact Int.mul_nonneg (by omega) (by omega)
  simp only [Int.sub_mul, Int.mul_sub] at h ⊢
  rw [← Int.mul_assoc q 5 q, Int.mul_comm q 5, Int.mul_assoc 5 q q] at h
  simp only [Int.mul_assoc] at h ⊢
  omega

theorem upper_singleton_gap : ((9/7 : Rat)-16*3/40)*187 > 16 := by decide +kernel

theorem upper_margin_523 :
  (1-4*(533/1539 : Rat)*(533/1539)-5/12)*523-649/12 > 0 := by decide +kernel

theorem upper_prep : (533/1539 : Rat) < 1 := by decide +kernel

#print axioms singleton_balance
#print axioms many_balance
#print axioms pair_balance
#print axioms top_three_min_five
#print axioms clique_penalty
#print axioms core_margin
#print axioms small_lifts
#print axioms imbalance_gap
#print axioms singleton_coeff
#print axioms singleton_low
#print axioms singleton_tree_gap
#print axioms many_impossible
#print axioms heavy_degree_lower
#print axioms heavy_volume_lower
#print axioms outside_edge_bound
#print axioms dirty_volume_bound
#print axioms hub_residue_bound
#print axioms p_range
#print axioms quadratic_bound
#print axioms mean_bound
#print axioms mean_variance_bound
#print axioms near_hub_cutoff
#print axioms five_head_penalty
#print axioms upper_singleton_gap
#print axioms upper_margin_523
#print axioms upper_prep

end ConductanceCore7
