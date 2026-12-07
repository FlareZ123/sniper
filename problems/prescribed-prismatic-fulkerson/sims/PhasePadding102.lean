import Std
namespace PhasePadding102
theorem three_cycle_cut (a b c : Nat) (ha : 2 ≤ a) (hb : 2 ≤ b) (hc : 2 ≤ c) : 4 < a+b+c := by omega
theorem short_interval_bound (l r s : Nat) (hl : l < 12) (hr : r < 12) (hs : s ≤ 5) : l+r+s ≤ 27 := by omega
theorem placement_partner_bound (q n : Nat) (hq : 572 < q) (hn : n ≤ 8*(2*27+1)+2*(2*27+7)+10) : n < q := by omega
theorem neutral_pair_parity (k : Nat) : (k+4)%2 = k%2 := by omega
#print axioms three_cycle_cut
#print axioms short_interval_bound
#print axioms placement_partner_bound
#print axioms neutral_pair_parity
end PhasePadding102
