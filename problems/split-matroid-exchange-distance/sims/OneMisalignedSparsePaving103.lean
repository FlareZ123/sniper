import Std

namespace OneMisaligned103

theorem high_discrepancy (r k W T : Nat) (hk : 1 ≤ k)
    (h : W+T=r*k) (hW : r*(k-1)<W) : T<r := by
  have hsplit : r*k = r*(k-1)+r := by
    have he : k = (k-1)+1 := by omega
    calc
      r*k = r*((k-1)+1) := by rw [← he]
      _ = r*(k-1)+r := by rw [Nat.mul_add, Nat.mul_one]
  omega

theorem low_row_bound (r q f e : Nat) (h : q+f+e=r) (hq : q≤2) (he : e≤1) : r-3≤f := by omega

theorem no_two_low_large (r a b T : Nat) (hr : 6≤r) (ha : r-3≤a)
    (hb : r-3≤b) (h : a+b≤T) (ht : T<r) : False := by omega

theorem rank_five_two_low (a b T : Nat) (ha : 2≤a) (hb : 2≤b)
    (h : a+b≤T) (ht : T<5) : a=2 ∧ b=2 ∧ T=4 := by omega

theorem rank_four_low_intersection (m a b c T : Nat) (hm : 2≤m ∧ m≤3)
    (ha : 2≤a) (hb : 2≤b) (h : a+b≤m+c) (ht : m+c≤T) (hT : T<4) : False := by omega

theorem three_row_unchanged_low_impossible (r f total : Nat) (hr : 4≤r)
    (hf : r-2≤f) (h : 2*f≤total) (ht : total≤r-2) : False := by omega

theorem three_row_two_low_exception (r a b p T : Nat) (hr : 4≤r)
    (ha : r-3≤a) (hb : r-3≤b) (h : a+b+p+1≤T) (ht : T<r) :
    r=4 ∧ a=1 ∧ b=1 ∧ p=0 ∧ T=3 := by omega

theorem third_buffer_available (k low : Nat) (hk : 4≤k) (hl : low≤1) : low<k-2 := by omega

theorem direct_choice_budget (r b : Nat) (hr : 4≤r) (hb : b≤3) : b<r := by omega

theorem first_repeat_and_remainder (d c : Nat) (hd : 1≤d) (hc : c≤d) : 1+c≤d+1 := by omega

theorem eliminate_row_budget (r k c rem : Nat) (hk : 2≤k) (hc : c≤r)
    (hrem : rem≤r*(k-2)) : c+rem≤r*(k-1) := by
  have he : k-1=(k-2)+1 := by omega
  rw [he, Nat.mul_add, Nat.mul_one]
  omega

end OneMisaligned103
#print axioms OneMisaligned103.high_discrepancy
#print axioms OneMisaligned103.low_row_bound
#print axioms OneMisaligned103.no_two_low_large
#print axioms OneMisaligned103.rank_five_two_low
#print axioms OneMisaligned103.rank_four_low_intersection
#print axioms OneMisaligned103.three_row_unchanged_low_impossible
#print axioms OneMisaligned103.three_row_two_low_exception
#print axioms OneMisaligned103.third_buffer_available
#print axioms OneMisaligned103.direct_choice_budget
#print axioms OneMisaligned103.first_repeat_and_remainder
#print axioms OneMisaligned103.eliminate_row_budget
