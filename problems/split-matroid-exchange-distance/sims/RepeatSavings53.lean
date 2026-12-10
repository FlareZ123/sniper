import Std
namespace RepeatSavings53

theorem eligible_pairs (s b p : Nat)
    (hs : 6 <= s) (hb : 3*b <= s)
    (hp : 2*p + 6*b = s*(s-1)) : s < p := by
  have h : 5 <= s-1 := by omega
  have hm := Nat.mul_le_mul_left s h
  have hc : s*5 = 5*s := Nat.mul_comm s 5
  omega

theorem bad_pairs_bound (s q o : Nat)
    (hbad : 4*q <= o) (hrow : o <= 4*s) : q <= s := by omega

theorem t2_failure_bound (k2 g f u h mass : Nat)
    (hlower : k2 <= mass) (hupper : mass <= 2*u + 2*h)
    (hu : u <= 4*f) (hh : h <= 2*g + 4*f) : k2 <= 4*g+16*f := by omega

theorem paired_deficit (m : Nat) (hm : 2 <= m) :
    2*m <= 2*(2*m-2)+2 := by omega

theorem short_threshold (k2 k3 g f : Nat)
    (h : g+f < 3) (hk3 : 6*g <= k3) (hrest : k3 < 6*g+6)
    (hzero : k3 = 0 ∨ 6 <= k3)
    (hfail : k2 <= 4*g+16*f) : k2+k3 < 34 := by omega

theorem total_saving (k w steps saved : Nat)
    (hW : w + saved = 3*k) (hgain : steps + 3 <= saved) :
    steps + w <= 3*k-3 := by omega

#print axioms eligible_pairs
#print axioms bad_pairs_bound
#print axioms t2_failure_bound
#print axioms paired_deficit
#print axioms short_threshold
#print axioms total_saving
end RepeatSavings53
