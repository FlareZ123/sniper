import Std

namespace DiscreteE46

set_option maxHeartbeats 0

set_option maxRecDepth 8192



def pos3 (q e : Nat) : Nat :=
    2*q^1*e^1 +
    1*q^2*e^1 +
    2*q^4 +
    3*q^4*e^1 +
    1*q^4*e^4

def neg3 (q e : Nat) : Nat :=
    1 +
    1*q^1 +
    1*q^2*e^2 +
    4*q^3*e^2 +
    2*q^3*e^3

def shifted3 (q e : Nat) : Nat :=
    125 +
    232*e^1 +
    252*e^2 +
    112*e^3 +
    16*e^4 +
    379*q^1 +
    630*q^1*e^1 +
    572*q^1*e^2 +
    232*q^1*e^3 +
    32*q^1*e^4 +
    382*q^2 +
    597*q^2*e^1 +
    479*q^2*e^2 +
    180*q^2*e^3 +
    24*q^2*e^4 +
    160*q^3 +
    240*q^3*e^1 +
    176*q^3*e^2 +
    62*q^3*e^3 +
    8*q^3*e^4 +
    24*q^4 +
    35*q^4*e^1 +
    24*q^4*e^2 +
    8*q^4*e^3 +
    1*q^4*e^4

theorem shift3 (q e : Nat) :
    pos3 (q+2) (e+2) = neg3 (q+2) (e+2) + shifted3 q e := by
  simp only [pos3,neg3,shifted3]
  grind

theorem positive3 (q e : Nat) : neg3 (q+2) (e+2) < pos3 (q+2) (e+2) := by
  rw [shift3]
  have h : 0 < shifted3 q e := by
    unfold shifted3
    omega
  omega



def pos4 (q e : Nat) : Nat :=
    1*e^1 +
    3*q^1*e^1 +
    7*q^2*e^1 +
    2*q^2*e^3 +
    7*q^3*e^1 +
    4*q^3*e^3 +
    3*q^4*e^1 +
    4*q^4*e^3 +
    2*q^5*e^1 +
    6*q^5*e^3 +
    4*q^6*e^3 +
    1*q^7*e^1 +
    4*q^7*e^2 +
    4*q^7*e^3 +
    1*q^8*e^5 +
    1*q^8*e^6

def neg4 (q e : Nat) : Nat :=
    1*e^2 +
    3*q^1*e^2 +
    5*q^2*e^2 +
    7*q^3*e^2 +
    2*q^4 +
    10*q^4*e^2 +
    1*q^4*e^4 +
    3*q^5*e^2 +
    1*q^5*e^4 +
    2*q^6 +
    1*q^6*e^1 +
    1*q^6*e^2 +
    4*q^6*e^4 +
    2*q^6*e^5 +
    3*q^7*e^4 +
    2*q^7*e^5 +
    2*q^8 +
    5*q^8*e^1 +
    4*q^8*e^2 +
    1*q^8*e^3

def shifted4 (q e : Nat) : Nat :=
    1386 +
    21919*e^1 +
    38621*e^2 +
    31144*e^3 +
    13392*e^4 +
    2944*e^5 +
    256*e^6 +
    15226*q^1 +
    114215*q^1*e^1 +
    181941*q^1*e^2 +
    138008*q^1*e^3 +
    56656*q^1*e^4 +
    12032*q^1*e^5 +
    1024*q^1*e^6 +
    42454*q^2 +
    243205*q^2*e^1 +
    363101*q^2*e^2 +
    263258*q^2*e^3 +
    104120*q^2*e^4 +
    21472*q^2*e^5 +
    1792*q^2*e^6 +
    56978*q^3 +
    283187*q^3*e^1 +
    404297*q^3*e^2 +
    283220*q^3*e^3 +
    108672*q^3*e^4 +
    21856*q^3*e^5 +
    1792*q^3*e^6 +
    43820*q^4 +
    199779*q^4*e^1 +
    276180*q^4*e^2 +
    188376*q^4*e^3 +
    70509*q^4*e^4 +
    13880*q^4*e^5 +
    1120*q^4*e^6 +
    20448*q^5 +
    88118*q^5*e^1 +
    118957*q^5*e^2 +
    79454*q^5*e^3 +
    29139*q^5*e^4 +
    5632*q^5*e^5 +
    448*q^5*e^6 +
    5748*q^6 +
    23849*q^6*e^1 +
    31631*q^6*e^2 +
    20780*q^6*e^3 +
    7494*q^6*e^4 +
    1426*q^6*e^5 +
    112*q^6*e^6 +
    898*q^7 +
    3633*q^7*e^1 +
    4756*q^7*e^2 +
    3084*q^7*e^3 +
    1097*q^7*e^4 +
    206*q^7*e^5 +
    16*q^7*e^6 +
    60*q^8 +
    239*q^8*e^1 +
    310*q^8*e^2 +
    199*q^8*e^3 +
    70*q^8*e^4 +
    13*q^8*e^5 +
    1*q^8*e^6

theorem shift4 (q e : Nat) :
    pos4 (q+2) (e+2) = neg4 (q+2) (e+2) + shifted4 q e := by
  simp only [pos4,neg4,shifted4]
  grind

theorem positive4 (q e : Nat) : neg4 (q+2) (e+2) < pos4 (q+2) (e+2) := by
  rw [shift4]
  have h : 0 < shifted4 q e := by
    unfold shifted4
    omega
  omega



-- All displayed rational constants are checked after cross multiplication.
theorem tail_q2 : 277465*16 < 15*296352 := by decide
-- 285/448 + (9/128)/(1-3/676) < 97/124
theorem tail_qge3 : (285*128*673+9*676*448)*124 < 97*448*128*673 := by decide
-- 6880/7857 >=7/8 and 594/557 <=16/15
theorem interval_four : 7*7857 ≤ 8*6880 ∧ 15*594 ≤ 16*557 := by decide
-- The invariant interval's lower endpoint, (1-3^-5)/(1+1/30)>7/8.
theorem interval_invariant : 7*243*31 < 8*242*30 := by decide
-- 97/124 = (7/8-1/15)/(1+1/30).
theorem ratio_lower : 97*120*31 = 97*30*124 := by decide
-- 224/129 = (1+54/86)/(1-1/16).
theorem ratio_upper : 224*86*15 = 129*140*16 := by decide
-- 157/192 = 1 - (3/4)(7/8)(15/16)/(3/2)^3.
theorem q2_pair_tail : 157*4*8*16*27 = 192*(4*8*16*27-3*7*15*8) := by decide


#print axioms shift3

#print axioms shift4

#print axioms positive3

#print axioms positive4

#print axioms tail_q2

#print axioms tail_qge3

#print axioms interval_four

#print axioms interval_invariant

#print axioms ratio_lower

#print axioms ratio_upper

#print axioms q2_pair_tail

end DiscreteE46
