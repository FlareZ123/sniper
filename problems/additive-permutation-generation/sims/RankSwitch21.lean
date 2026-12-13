import Std

namespace RankSwitch21

-- A row-space dependence on the two free coordinates has equal
-- coefficients on the three zero-sum coordinates.
theorem dependence (a b c : Int) (h1 : a-c=0) (h2 : b-c=0) :
    a=b ∧ b=c := by omega

-- Summing the three rows of a twin pair yields the outsider row.
theorem twin_sum (u0 u1 u2 v0 v1 v2 w0 w1 w2 : Int)
    (hu : u0+u1+u2=0) (hv : v0+v1+v2=0)
    (h0 : u0+v1+w2=0) (h1 : v0+w1+u2=0)
    (h2 : w0+u1+v2=0) : w0+w1+w2=0 := by omega

-- All completed rows in a seed block use at least two block variables;
-- only the f=1 case needs the explicit exclusion of triple twins.
theorem block_bound (f h : Nat) (inc : 2*h ≤ 3*(f+1))
    (zero : f=0 → h=0) (one : f=1 → h≤2) : h≤2*f := by omega

-- For f>=4 the excess of checks over forced variables fits the budget
-- f-1 without any local discount.
theorem large_block (f h : Nat) (hf : 4≤f) (inc : 2*h≤3*(f+1)) :
    h≤2*f-1 := by omega

-- The classified small blocks supply a discount bit when the excess
-- would exceed f-1; this is the arithmetic form of the budget.
theorem small_block (f h d : Nat) (hf : 1≤f) (hl : f≤3)
    (hd : d≤1) (inc : 2*h≤3*(f+1))
    (h1 : f=1 ∧ 2≤h → d=1) (h2 : f=2 ∧ 3≤h → d=1)
    (h3 : f=3 ∧ 5≤h → d=1) (noTwin : f=1 → h≤2) :
    h≤2*f-1+d := by omega

-- For a connected core with one first seed block of size one,
-- the number of completed checks and discount blocks imply this bound.
theorem discount_budget (a l s f h x d : Nat)
    (hl : l=a+h) (hs : l=s+f) (hx : x+s=f+1)
    (hc : h≤f+x+d) : 3*s≤a+l+1+d := by omega

-- A discount costing at most 2/3 of a full seed suffices. Twin recovery
-- has the same cost, while compression removes two checks and variables.
theorem compressed_cost (a h t hcore l s d : Nat)
    (hh : h=hcore+2*t) (hl : l=a+hcore)
    (hb : 3*s≤a+l+1+d) : 3*s+2*t≤2*a+h+1+d := by omega

-- Bounded-pattern all-system discount (cost 51/100 per hit as example).
theorem bounded_cost (a h p s f : Nat)
    (hp : p≤a) (hl : p+s+f=a+h) (hf : h≤2*f) :
    200*p+102*s≤200*a+51*h := by omega

-- Example fixed quantitative gap: h<=15a/4, a>=8 gives a saving >=a/24
-- in the large-pattern exponent (2a+h+1)/3.
theorem gap_example (a h : Nat) (ha : 8≤a) (hh : 4*h≤15*a) :
    8*(2*a+h+1)≤47*a := by omega

end RankSwitch21

#print axioms RankSwitch21.dependence
#print axioms RankSwitch21.twin_sum
#print axioms RankSwitch21.block_bound
#print axioms RankSwitch21.large_block
#print axioms RankSwitch21.small_block
#print axioms RankSwitch21.discount_budget
#print axioms RankSwitch21.compressed_cost
#print axioms RankSwitch21.bounded_cost
#print axioms RankSwitch21.gap_example
