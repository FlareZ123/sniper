import Std
set_option autoImplicit false
set_option warningAsError true

namespace Agent99Triple

theorem refund_expansion
    (q rem b0 c0 b c B C D gamma Rv Rw Bp Cp Cpp : Int) :
    (q*b*c+rem)*Rv*Rw - B*Bp*Rw - C*Rv*Cp + D*Bp*Cpp =
    rem*Rv*Rw + (b0*c-B)*Bp*Rw + (c0*b-C)*Rv*Cp +
      (q-b0-c0+gamma)*Bp*Cp + (q-c0)*(b*Rv-Bp)*Cp +
      Bp*((q-b0)*(c*Rw-Cp)-(gamma*Cp-D*Cpp)) +
      q*(b*Rv-Bp)*(c*Rw-Cp) := by
  grind

theorem refund_comparison (M d t F G e c : Int) :
    M*d*t*F - (e*t-c)*G =
    t*(M*d*F-(e+1)*G)+(t+c)*G := by
  grind

theorem floor_remainder (N H L : Nat) (h : 0 < L) :
    N*H = ((N*H)/L)*L+(N*H)%L ∧ (N*H)%L < L := by
  have he := Nat.div_add_mod (N*H) L
  rw [Nat.mul_comm L ((N*H)/L)] at he
  exact ⟨he.symm, Nat.mod_lt _ h⟩

theorem imbalanced_margin : 17*1001*100 < 95*18*1000 := by decide
theorem reserve_margin (Q : Nat) (hQ : 1000 ≤ Q) :
    4*1000 ≤ 19*Q ∧ 3*1000 ≤ 9*Q := by omega
theorem comparison_margin : 9168*100 < 45*26*1000 := by decide
theorem packet_gap_margin : 2*225*4500 < 2999999-4500 := by decide
theorem ltwo_margin : 108*101*10 < 9*125*100 := by decide

theorem dense_obstruction (m : Nat) (hm : 6 ≤ m) :
    22*m+12 < m*m*m := by
  have he : m = 6+(m-6) := by omega
  let d := m-6
  have he' : m = 6+d := he
  rw [he']
  have hpoly :
      (6+d)*(6+d)*(6+d) = 216 + 108*d + 18*d*d + d*d*d := by
    grind
  rw [hpoly]
  rw [Nat.mul_add]
  omega

#print axioms refund_expansion
#print axioms refund_comparison
#print axioms floor_remainder
#print axioms imbalanced_margin
#print axioms reserve_margin
#print axioms comparison_margin
#print axioms packet_gap_margin
#print axioms ltwo_margin
#print axioms dense_obstruction

end Agent99Triple
