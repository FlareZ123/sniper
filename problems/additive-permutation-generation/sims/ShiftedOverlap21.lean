import Std

set_option warningAsError true

theorem shifted_two_invalid_positive (r s a b c : Int)
    (_hr : 0 ≤ r) (_hs : 0 < s) (hsr : s ≤ r)
    (ha : a < -r+s) (hb : b < -r+s) (hc : c ≤ r)
    (h : a+b+c=s) : False := by omega

theorem shifted_two_invalid_negative (r s a b c : Int)
    (_hr : 0 ≤ r) (_hs : s < 0) (hsr : -r ≤ s)
    (ha : r+s < a) (hb : r+s < b) (hc : -r ≤ c)
    (h : a+b+c=s) : False := by omega

theorem shifted_new_state (a b c s : Int) (h : a+b+c=0) :
    a+s+b+c=s := by omega

theorem shifted_inserted_literal (a b c s : Int) (h : a+b+c=s) :
    a+b+(c-s)=0 := by omega

theorem shifted_query_not_self (a s : Int) (h : s ≠ 0) : a-s ≠ a := by omega

theorem shifted_cross_root (a b c x y z s : Int)
    (hu : a+b+c=0) (hv : x+y+z=0) (hx : x=a+s)
    (hy : y=b-s) : z=c := by omega

theorem shifted_two_step_third (a b c x y z s : Int)
    (hu : a+b+c=0) (hv : x+y+z=0) (hx : x=a-s)
    (hy : y=b+s) : z=c := by omega

theorem shifted_frozen_sum (a b c d e f : Int)
    (h : a+b+c+d+e+f=0) : f= -(a+b+c+d+e) := by omega

theorem shifted_exponent_witness : (2*51+3*32 < 200) ∧ (51+32+1 < 100) := by decide

#print axioms shifted_two_invalid_positive
#print axioms shifted_two_invalid_negative
#print axioms shifted_new_state
#print axioms shifted_inserted_literal
#print axioms shifted_query_not_self
#print axioms shifted_cross_root
#print axioms shifted_two_step_third
#print axioms shifted_frozen_sum
#print axioms shifted_exponent_witness
