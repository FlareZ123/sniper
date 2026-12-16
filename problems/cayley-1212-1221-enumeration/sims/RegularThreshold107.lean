import Std.Tactic

namespace RegularThreshold107

-- Use signed integers for the gap arithmetic (no truncated subtraction).
theorem binary_slot_delta (m l s r eL eR qL qR : Int)
    (hL : qL = (m-4)*l+3-eL)
    (hR : qR = (m-4)*s+3-eR) :
    (m-4)*(l+s+r)+3-(eL+eR+r-1) = qL+qR+(m-5)*r-2 := by
  simp [Int.mul_add, Int.sub_mul] at *
  omega

theorem unary_slot_delta (m k e : Int) :
    (m-4)*(k+1)+3-e = ((m-4)*k+3-e)+(m-4) := by
  simp [Int.mul_add]
  omega

theorem six_slot_floor (m k e q : Int) (hm : 6 ≤ m) (hk : 0 ≤ k)
    (he : e ≤ k-1) (hq : q = (m-4)*k+3-e) : m*k ≤ 6*q := by
  have h : 0 ≤ (5*m-30)*k := Int.mul_nonneg (by omega) hk
  simp [Int.sub_mul, Int.mul_sub, Int.mul_assoc] at *
  omega

theorem six_has_two_r (m l r q : Int) (hm : 6 ≤ m) (hl : 2*r ≤ l)
    (hn : 0 ≤ l) (hq : m*l ≤ 6*q) : 2*r ≤ q := by
  have h : 0 ≤ (m-6)*l := Int.mul_nonneg (by omega) hn
  simp [Int.sub_mul] at h
  omega

theorem reserve_merge (bL bR tL tR qL qR : Int)
    (hL : qL=bL+tL+2) (hR : qR=bR+tR+2) :
    qL+qR-2=(bL+bR)+(tL+tR)+2 := by omega

theorem anomaly_exponent (kL kH eL eH : Nat) :
    min eL kL + min eH kH ≤ min (eL+eH) (kL+kH) := by omega

theorem five_primitive_deficit (k e F M Q : Int)
    (hF : F=3*k-2) (hM : M=k-1) (hQ : Q=5*k-(F+M+e)) :
    Q=k+3-e := by omega

end RegularThreshold107

#print axioms RegularThreshold107.binary_slot_delta
#print axioms RegularThreshold107.unary_slot_delta
#print axioms RegularThreshold107.six_slot_floor
#print axioms RegularThreshold107.six_has_two_r
#print axioms RegularThreshold107.reserve_merge
#print axioms RegularThreshold107.anomaly_exponent
#print axioms RegularThreshold107.five_primitive_deficit
