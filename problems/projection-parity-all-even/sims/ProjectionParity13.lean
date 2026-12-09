import Std
namespace ProjectionParity13

theorem one_collision_obstruction (pairedLines centralFlag unpaired occupied centerFlag : Nat)
    (hcentral : centralFlag = centerFlag)
    (hpar : (unpaired + centerFlag) % 2 = 0)
    (hcount : occupied + 1 = 2 * pairedLines + centralFlag + unpaired) :
    occupied % 2 = 1 := by omega

theorem strict_maximum (a m w b L : Int)
    (hw : 0 < w) (ha : a < m) (hb : b + w*m ≤ L) :
    b + w*a < L := by
  have hh : w*a < w*m := Int.mul_lt_mul_of_pos_left ha hw
  omega

theorem beyond_central (b m w L : Int)
    (hw : 0 < w) (hm : 0 < m) (hL : b+w*m ≤ L) :
    b < L := by
  have hp : 0 < w*m := Int.mul_pos hw hm
  omega

theorem line_collapse_parity (k : Nat) :
    (k - 1) % 2 = (if k > 0 ∧ k % 2 = 0 then 1 else 0) := by
  split <;> omega

theorem reciprocal_num (a k x y : Int) :
    a*k*y - a*a*x = -a*(a*x-k*y) := by grind

theorem reciprocal_den (a k : Int) :
    a*k - a*a = -a*(a-k) := by grind

theorem const_const_nonidentity (c d p q : Int)
    (hc : c ≠ 0) (hd : d ≠ 0) (hq : q ≠ 0) (hcd : c ≠ d)
    (h1 : q*c = p*d) (h0 : q*c*d = p*d*c) : False := by
  have hpq : q = p := by
    have hh : (q-p)*(c*d) = 0 := by grind
    have hcd0 : c*d ≠ 0 := Int.mul_ne_zero hc hd
    have : q-p = 0 := (Int.mul_eq_zero.mp hh).resolve_right hcd0
    omega
  rw [←hpq] at h1
  have hh : q*(c-d) = 0 := by grind
  have : c-d = 0 := (Int.mul_eq_zero.mp hh).resolve_left hq
  omega

theorem inverse_inverse_nonidentity (c d p q : Int)
    (hq : q ≠ 0) (hcd : c ≠ d)
    (h1 : q = p) (h0 : q*d = p*c) : False := by
  rw [←h1] at h0
  have hh : q*(d-c) = 0 := by grind
  have : d-c = 0 := (Int.mul_eq_zero.mp hh).resolve_left hq
  omega

theorem mixed_nonidentity (c d q : Int) (hc : c ≠ 0)
    (hd : d ≠ 0) (hq : q ≠ 0) : q*c*d ≠ 0 :=
  Int.mul_ne_zero (Int.mul_ne_zero hq hc) hd

theorem mixed_parity (pairedLines radialFlag baseSize hits occupied : Nat)
    (hbase : baseSize % 2 = 0) (hhits : hits % 2 = radialFlag % 2)
    (hcount : occupied + hits = 2*pairedLines + radialFlag + baseSize) :
    occupied % 2 = 0 := by omega

theorem completion_bound (n m layers total : Nat)
    (hm : m ≤ 14*n+8) (hl : layers ≤ 4*n+1) (ht : total = layers*m) :
    total ≤ (4*n+1)*(14*n+8) := by
  rw [ht]
  exact Nat.mul_le_mul hl hm

#print axioms one_collision_obstruction
#print axioms strict_maximum
#print axioms beyond_central
#print axioms line_collapse_parity
#print axioms reciprocal_num
#print axioms reciprocal_den
#print axioms const_const_nonidentity
#print axioms inverse_inverse_nonidentity
#print axioms mixed_nonidentity
#print axioms mixed_parity
#print axioms completion_bound
end ProjectionParity13
