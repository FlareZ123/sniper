import Std

namespace ForestThinStarTransfer8

-- All masses are integral; C and O are the pure-ternary cost masses.
 theorem incoming_cost_gt_third (M C O : Nat)
    (hbudget : 2*M ≤ 3*(C+O)) (hmass : C+2*O < M) : M < 3*C := by omega

 theorem outgoing_cost_lt_third (M C O : Nat)
    (hbudget : 2*M ≤ 3*(C+O)) (hmass : C+2*O < M) : 3*O < M := by omega

-- With a distinguished M/3 source, every other cost and all uncharged mass
-- obey a strict residual budget (the positive center is uncharged).
 theorem residual_budget (M A W O excess rest center : Nat)
    (hM : M=3*A) (hcenter : 0<center)
    (hbudget : 2*M ≤ 3*(A+W+O))
    (hmass : A+W+2*O+excess+rest+center ≤ M) : excess+rest < W := by omega

 theorem two_cost_exact (d a rest : Nat) (hd : 0<d)
    (ha : d≤a) (hgap : a=d ∨ 3*d≤a) (hrest : a+rest<2*d) : a=d := by omega

 theorem distinct_cost_exact (d e a rest : Nat) (hd : 0<d)
    (he : e≤d) (ha : d≤a) (hgap : a=d ∨ 3*d≤a)
    (hrest : a+rest<2*d+e) : a=d := by omega

 theorem odd_multiple_gap (d p q : Nat) (hd : 0<d)
    (hp : p%2=1) (hq : q%2=1) (hne : p≠q) :
    p*d < q*d ∨ q*d+2*d ≤ p*d := by
  by_cases h : p<q
  · exact Or.inl (Nat.mul_lt_mul_of_pos_right h hd)
  · have h' : q+2≤p := by omega
    right
    have H := Nat.mul_le_mul_right d h'
    simpa [Nat.add_mul] using H

 theorem smaller_distinct_source (d e a : Nat)
    (hgap : a<d ∨ d+2*e≤a) (hrest : a<d+2*e) : a<d := by omega

-- At most one uncharged source can exceed a largest finer cost d.
 theorem unique_uncharged (d e a b : Nat) (he : e≤d)
    (ha : d<a) (hb : d≤b) (h : a+b<d+e) : False := by omega

 theorem dominant_large_pair (M A b c : Nat)
    (hM : M=3*A) (hb : b+c<A) : A+b < 2*A ∧ c<2*A := by omega

 theorem fine_pair_dominance (A d e a b : Nat)
    (hA : 3*d≤A) (he : e≤d) (hrest : a+b<2*(d+e))
    (hstrict : e<d) : a+b<A+d := by omega

-- When b_1=d consumes the larger cost in a two-finer-cost tie,
-- the next eligible source is strictly above every uncharged source.
 theorem remaining_after_tie (d e a b : Nat)
    (ha : e≤a) (hrest : d+b<d+e) : b<a := by omega

 theorem exact_pair_single_exponents (M a b c d : Nat) (h : b=c) :
    a+b=a+c ∧ M-b=M-c ∧ c+d=b+d := by omega

 theorem pair_max_after_tie (A d e a b : Nat)
    (hA : 3*d≤A) (he : e<d) (ha : a<d) (hb : b<e) (hpos : 0<a) :
    d+b<A+a ∧ a+b<A+a ∧ d+a<A+a := by omega

end ForestThinStarTransfer8

#print axioms ForestThinStarTransfer8.incoming_cost_gt_third
#print axioms ForestThinStarTransfer8.outgoing_cost_lt_third
#print axioms ForestThinStarTransfer8.residual_budget
#print axioms ForestThinStarTransfer8.two_cost_exact
#print axioms ForestThinStarTransfer8.distinct_cost_exact
#print axioms ForestThinStarTransfer8.odd_multiple_gap
#print axioms ForestThinStarTransfer8.smaller_distinct_source
#print axioms ForestThinStarTransfer8.unique_uncharged
#print axioms ForestThinStarTransfer8.dominant_large_pair
#print axioms ForestThinStarTransfer8.fine_pair_dominance
#print axioms ForestThinStarTransfer8.remaining_after_tie
#print axioms ForestThinStarTransfer8.exact_pair_single_exponents
#print axioms ForestThinStarTransfer8.pair_max_after_tie
