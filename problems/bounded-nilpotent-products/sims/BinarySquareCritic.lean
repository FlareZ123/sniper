import Std

namespace BinarySquareCritic

theorem pairCost (s r t : Nat) (hs : 0 < s) (h : r+t+1 ≤ 2*s) :
    (r-1)+(t-1) ≤ 2*(s-1) := by omega

theorem pairCostStrict (s r t : Nat) (hr : 0 < r) (ht : 0 < t)
    (h : r+t+1 ≤ 2*s) : (r-1)+(t-1) < 2*(s-1) := by omega

theorem supportUpper (n u v r e : Nat) (hu : u ≤ r) (hv : n ≤ u+v)
    (he : v < e) : n ≤ r+e-1 := by omega

theorem boundaryUpper (b n r e : Nat) (h : b*n+r+1 < b*(2*r)+e)
    (he : e = r+1) : n ≤ 2*r-1 := by
  apply Nat.le_of_not_gt
  intro hne
  have hn : 2*r ≤ n := by omega
  have hm := Nat.mul_le_mul_left b hn
  omega

theorem middleUpper (b n r e : Nat) (h : b*n+r+1 < b*(2*r)+e)
    (hb : e ≤ 2*b) (hb' : 2*b ≤ e+1) (he : e ≤ 2*r+3) : n ≤ 2*r := by
  apply Nat.le_of_not_gt
  intro hne
  have hn : 2*r+1 ≤ n := by omega
  have hm := Nat.mul_le_mul_left b hn
  rw [Nat.mul_add, Nat.mul_one] at hm
  omega

theorem finalUpper (b n r e : Nat) (h : b*n+r+1 < b*(2*r)+e)
    (hb : e ≤ 2*b) : n ≤ 2*r+1 := by
  apply Nat.le_of_not_gt
  intro hne
  have hn : 2*r+2 ≤ n := by omega
  have hm := Nat.mul_le_mul_left b hn
  rw [Nat.mul_add] at hm
  omega

theorem finalLowerMargin (b r e : Nat) (hb : 2*b ≤ e+1)
    (he : 2*r+4 ≤ e) : b+r+1 < e := by omega

theorem sharedShift (d l : Nat) (h : 2*l ≤ d) : d+1+2*l < 2*(d+1) := by omega

theorem reservoirShift (a l delta : Nat) (h : delta = 2*l+1)
    (ha : delta ≤ a) : a+2*l+(a-delta) = 2*a-1 := by omega

#print axioms pairCost
#print axioms pairCostStrict
#print axioms supportUpper
#print axioms boundaryUpper
#print axioms middleUpper
#print axioms finalUpper
#print axioms finalLowerMargin
#print axioms sharedShift
#print axioms reservoirShift

end BinarySquareCritic
