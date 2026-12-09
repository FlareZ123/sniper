import Std

namespace Agent35OffsetTwo

-- The t=1/2 scalar for the odd-cycle derivative comparison.
theorem four_pow_bound (k : Nat) : 3*k+1 ≤ 4^k := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [Nat.pow_succ]
    omega

-- The preliminary C bound from the unweighted E=2 recurrence.
theorem mass_bracket (L : Int) :
    (2*L+6)*(2*L+5)*(2*L+4)*(2*L+3)*(2*L+2)
      -3*(L+1)*(L+2)*(2*L+4)*(2*L+3)*(2*L+2)
      -3*(L+1)*(L+2)*(L+3)*(L+4)*(L+5)
    = (L+1)*(L+2)*(5*L^3+80*L^2+207*L+108) := by grind

theorem degree_gate (q C : Nat) (hq : 4 ≤ q) (hc : C+10<6*q) :
    9*q+C-1 < 16*q-2 := by omega

theorem beta_num (q : Int) :
    (7*q+2)*(7*q+1)*(7*q)*(7*q-1)*(7*q-2)
      -(3*q)*(7*q+1)*(7*q)*(7*q-1)*(7*q-2)
      -3*(3*q)*(3*q+1)*(7*q)*(7*q-1)*(7*q-2)
      -(3*q)*(3*q+1)*(3*q+2)*(3*q+3)*(3*q+4)
    = 2*q*(q-1)*(q+22)*(5*q+1)*(10*q+1) := by grind

-- Beta margin >1/200: clear positive denominators and shift q=4+z.
theorem beta_gap (q : Int) :
    400*q*(q-1)*(q+22)*(5*q+1)*(10*q+1)
      -(7*q+2)*(7*q+1)*(7*q)*(7*q-1)*(7*q-2)
    = q*(3193*q^4+426000*q^3-311885*q^2-123600*q-8828) := by grind
theorem beta_gap_shift (z : Int) :
    3193*(z+4)^4+426000*(z+4)^3-311885*(z+4)^2-123600*(z+4)-8828
    = 3193*z^4+477088*z^3+5106643*z^2+18646728*z+22588020 := by grind

theorem endpoint_left : 101*32^7*16^3 < (100:Nat)*33^7*15^3 := by decide

theorem endpoint_right : 101*16^7*8^3 < (100:Nat)*17^7*7^3 := by decide

-- Numerically large but exact integer tail bound, no floating point.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
set_option exponentiation.threshold 2048 in
theorem tail_bound : (72*250:Nat)*100^1024 < 101^1024 := by decide

theorem reflected_tail_bound : (5*1000:Nat) < 2^3072 := by
  have h : (5*1000:Nat) < 2^13 := by decide
  exact Nat.lt_of_lt_of_le h (Nat.pow_le_pow_right (by decide : 0 < 2) (by decide : 13 ≤ 3072))

#print axioms four_pow_bound
#print axioms mass_bracket
#print axioms degree_gate
#print axioms beta_num
#print axioms beta_gap
#print axioms beta_gap_shift
#print axioms endpoint_left
#print axioms endpoint_right
#print axioms tail_bound
#print axioms reflected_tail_bound

end Agent35OffsetTwo
