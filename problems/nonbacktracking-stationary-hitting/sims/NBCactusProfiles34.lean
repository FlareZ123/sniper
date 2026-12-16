import Std
namespace NBCactusProfiles34
theorem leaf_pair_rank (j r a b : Nat)
    (h : r >= 2) (hj : a + b + (r-2) <= j) : a+b-2 <= j-r := by omega
theorem chord_slack (A c l w h : Rat)
    (ha : 0 <= A) (hc : 0 <= c) (hl : l <= w) (hh : w <= h) :
    (A*(1-h)+c)*(w-l) <= (A*(1-w)+c)*(w-l) := by
  have p := Rat.mul_nonneg (Rat.mul_nonneg ha (show 0 <= h-w by grind)) (show 0 <= w-l by grind)
  grind
theorem weighted_deficits (j u b x y S : Rat)
    (hx : 0 <= x) (hy : 0 <= y) (hd : x+y=b+2)
    (hS : S <= (2/5)*(4*(j-u)-x)/2+(11/35)*(5*u-y)/2) :
    S <= 4*(j-u)/5+11*u/14-11*(b+2)/70 := by grind
theorem virtual_leverage_cleared (r R w : Rat)
    (hr : 0 <= r) (hR : 1 <= R) (hw : 0 <= w)
    (h : w*(r+R)=r) : w*(1+r)<=r := by
  have p := Rat.mul_nonneg hw (show 0 <= R-1 by grind)
  grind
theorem singleton_constraint (N L s ss : Rat)
    (hL : L=2*(N-1)-s) (h0 : 0<=L) (hss : ss<=N-1+L) :
    2*N-s>=2 ∧ 3*N-s-ss>=3 := by grind
theorem ell_mix : (73:Rat)/205 <= ((2:Rat)/5+11/35)/2 := by decide +kernel
#print axioms leaf_pair_rank
#print axioms chord_slack
#print axioms weighted_deficits
#print axioms virtual_leverage_cleared
#print axioms singleton_constraint
#print axioms ell_mix
end NBCactusProfiles34
