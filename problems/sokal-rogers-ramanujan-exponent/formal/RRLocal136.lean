import Std
namespace RRLocal136
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
structure Frac where
  num : Nat
  den : Nat
instance (n : Nat) : OfNat Frac n := ⟨⟨n,1⟩⟩
instance : Add Frac := ⟨fun a b => ⟨a.num*b.den+b.num*a.den,a.den*b.den⟩⟩
instance : Sub Frac := ⟨fun a b => ⟨a.num*b.den-b.num*a.den,a.den*b.den⟩⟩
instance : Mul Frac := ⟨fun a b => ⟨a.num*b.num,a.den*b.den⟩⟩
instance : Div Frac := ⟨fun a b => ⟨a.num*b.den,a.den*b.num⟩⟩
instance : Pow Frac Nat := ⟨fun a k => ⟨a.num^k,a.den^k⟩⟩
instance : LT Frac := ⟨fun a b => a.num*b.den < b.num*a.den⟩
instance : LE Frac := ⟨fun a b => a.num*b.den <= b.num*a.den⟩
instance (a b : Frac) : Decidable (a < b) := inferInstanceAs (Decidable (a.num*b.den < b.num*a.den))
instance (a b : Frac) : Decidable (a <= b) := inferInstanceAs (Decidable (a.num*b.den <= b.num*a.den))
def F (n : Nat) : Frac := ⟨n,1⟩
def qint (q : Frac) (j : Nat) : Frac := ((List.range j).map (fun i => q^i)).foldl (· + ·) 0
def cn (q : Frac) (n : Nat) : Frac := ((List.range (n-2)).map (fun i => (1+q)^(i+2)/qint q (i+3))).foldl (· * ·) 1
def ratioTail (q R U : Frac) (n k : Nat) : Frac := (1+q)^n*R^(n-1)*U*F (n+1)/F (n+1-k)
def tailBound (q R U : Frac) (n k : Nat) (c : Frac) : Frac := (if k=0 then 1 else F n)*c*R^((n-1)*(n-2)/2)*U^(n-k)/(1-ratioTail q R U n k)
def outerRatio (q R v : Frac) : Frac := (1+q)^3*R^2*v
def outerSmall (q R v : Frac) : Frac := v+v^2+(4/3 : Frac)*R*v^3/(1-outerRatio q R v)
def v : Frac := 8/25
def eps : Frac := 1/100000000000
def mass (R L H U sn : Frac) (n j : Nat) : Frac := ((H-L)/4)*(L/U)^2*sn/(4*H)*(R/(L+F j*((H-L)/4)))^n
def massTotal (R L H U sn : Frac) (n : Nat) : Frac := mass R L H U sn n 1+mass R L H U sn n 2+mass R L H U sn n 3+mass R L H U sn n 4
def q0 : Frac := 3/5
def R0 : Frac := 47/100
def U0 : Frac := 3
def L0 : Frac := 415/1000
def H0 : Frac := 425/1000
def M0 : Frac := 2
def sn0 : Frac := 1/10
def Rt0 : Frac := R0+1/1000
theorem g0_cBound : cn q0 21 < (10 : Frac)^36 := by decide
theorem g0_decay : (1+q0)*Rt0 < 1 := by decide
theorem g0_ratio0 : ratioTail q0 Rt0 U0 21 0 < 1 := by decide
theorem g0_ratio1 : ratioTail q0 Rt0 U0 21 1 < 1 := by decide
theorem g0_tail0 : tailBound q0 Rt0 U0 21 0 ((10 : Frac)^36) < eps := by decide
theorem g0_tail1 : tailBound q0 Rt0 U0 21 1 ((10 : Frac)^36) < eps := by decide
theorem g0_outerRatio : outerRatio q0 R0 v < 1 := by decide
theorem g0_outerSmall : outerSmall q0 R0 v < R0 := by decide
theorem g0_outerPower : (R0/v)^2 < 3 := by decide
theorem g0_massNorm : M0 <= U0 := by decide
theorem g0_sin1 : sn0 <= (1/5 : Frac)/M0 := by decide
theorem g0_sin2 : sn0 <= (2/5 : Frac)/M0^2 := by decide
theorem g0_cutoffGrowth : H0 < R0 := by decide
theorem g0_massCutoff : 3 < massTotal R0 L0 H0 M0 sn0 105 := by decide
def q1 : Frac := 13/20
def R1 : Frac := 48/100
def U1 : Frac := 7/2
def L1 : Frac := 425/1000
def H1 : Frac := 435/1000
def M1 : Frac := 9/4
def sn1 : Frac := 32/405
def Rt1 : Frac := R1+1/1000
theorem g1_cBound : cn q1 24 < (10 : Frac)^51 := by decide
theorem g1_decay : (1+q1)*Rt1 < 1 := by decide
theorem g1_ratio0 : ratioTail q1 Rt1 U1 24 0 < 1 := by decide
theorem g1_ratio1 : ratioTail q1 Rt1 U1 24 1 < 1 := by decide
theorem g1_tail0 : tailBound q1 Rt1 U1 24 0 ((10 : Frac)^51) < eps := by decide
theorem g1_tail1 : tailBound q1 Rt1 U1 24 1 ((10 : Frac)^51) < eps := by decide
theorem g1_outerRatio : outerRatio q1 R1 v < 1 := by decide
theorem g1_outerSmall : outerSmall q1 R1 v < R1 := by decide
theorem g1_outerPower : (R1/v)^2 < 3 := by decide
theorem g1_massNorm : M1 <= U1 := by decide
theorem g1_sin1 : sn1 <= (1/5 : Frac)/M1 := by decide
theorem g1_sin2 : sn1 <= (2/5 : Frac)/M1^2 := by decide
theorem g1_cutoffGrowth : H1 < R1 := by decide
theorem g1_massCutoff : 3 < massTotal R1 L1 H1 M1 sn1 111 := by decide
def q2 : Frac := 7/10
def R2 : Frac := 49/100
def U2 : Frac := 21/5
def L2 : Frac := 436/1000
def H2 : Frac := 446/1000
def M2 : Frac := 21/5
def sn2 : Frac := 10/441
def Rt2 : Frac := R2+1/1000
theorem g2_cBound : cn q2 27 < (10 : Frac)^69 := by decide
theorem g2_decay : (1+q2)*Rt2 < 1 := by decide
theorem g2_ratio0 : ratioTail q2 Rt2 U2 27 0 < 1 := by decide
theorem g2_ratio1 : ratioTail q2 Rt2 U2 27 1 < 1 := by decide
theorem g2_tail0 : tailBound q2 Rt2 U2 27 0 ((10 : Frac)^69) < eps := by decide
theorem g2_tail1 : tailBound q2 Rt2 U2 27 1 ((10 : Frac)^69) < eps := by decide
theorem g2_outerRatio : outerRatio q2 R2 v < 1 := by decide
theorem g2_outerSmall : outerSmall q2 R2 v < R2 := by decide
theorem g2_outerPower : (R2/v)^2 < 3 := by decide
theorem g2_massNorm : M2 <= U2 := by decide
theorem g2_sin1 : sn2 <= (1/5 : Frac)/M2 := by decide
theorem g2_sin2 : sn2 <= (2/5 : Frac)/M2^2 := by decide
theorem g2_cutoffGrowth : H2 < R2 := by decide
theorem g2_massCutoff : 3 < massTotal R2 L2 H2 M2 sn2 139 := by decide
def q3 : Frac := 3/4
def R3 : Frac := 49/100
def U3 : Frac := 5
def L3 : Frac := 447/1000
def H3 : Frac := 457/1000
def M3 : Frac := 5
def sn3 : Frac := 2/125
def Rt3 : Frac := R3+1/1000
theorem g3_cBound : cn q3 30 < (10 : Frac)^90 := by decide
theorem g3_decay : (1+q3)*Rt3 < 1 := by decide
theorem g3_ratio0 : ratioTail q3 Rt3 U3 30 0 < 1 := by decide
theorem g3_ratio1 : ratioTail q3 Rt3 U3 30 1 < 1 := by decide
theorem g3_tail0 : tailBound q3 Rt3 U3 30 0 ((10 : Frac)^90) < eps := by decide
theorem g3_tail1 : tailBound q3 Rt3 U3 30 1 ((10 : Frac)^90) < eps := by decide
theorem g3_outerRatio : outerRatio q3 R3 v < 1 := by decide
theorem g3_outerSmall : outerSmall q3 R3 v < R3 := by decide
theorem g3_outerPower : (R3/v)^2 < 3 := by decide
theorem g3_massNorm : M3 <= U3 := by decide
theorem g3_sin1 : sn3 <= (1/5 : Frac)/M3 := by decide
theorem g3_sin2 : sn3 <= (2/5 : Frac)/M3^2 := by decide
theorem g3_cutoffGrowth : H3 < R3 := by decide
theorem g3_massCutoff : 3 < massTotal R3 L3 H3 M3 sn3 189 := by decide
theorem g0_massBound : (33632809865939 : Frac)/17592186044416 < M0 := by decide
theorem g0_criticalBound : (7206540981010 : Frac)/17592186044416 < L0 := by decide
theorem g1_massBound : (38592542835122 : Frac)/17592186044416 < M1 := by decide
theorem g1_criticalBound : (7387234797041 : Frac)/17592186044416 < L1 := by decide
#print axioms g0_cBound
#print axioms g0_decay
#print axioms g0_ratio0
#print axioms g0_ratio1
#print axioms g0_tail0
#print axioms g0_tail1
#print axioms g0_outerRatio
#print axioms g0_outerSmall
#print axioms g0_outerPower
#print axioms g0_massNorm
#print axioms g0_sin1
#print axioms g0_sin2
#print axioms g0_cutoffGrowth
#print axioms g0_massCutoff
#print axioms g1_cBound
#print axioms g1_decay
#print axioms g1_ratio0
#print axioms g1_ratio1
#print axioms g1_tail0
#print axioms g1_tail1
#print axioms g1_outerRatio
#print axioms g1_outerSmall
#print axioms g1_outerPower
#print axioms g1_massNorm
#print axioms g1_sin1
#print axioms g1_sin2
#print axioms g1_cutoffGrowth
#print axioms g1_massCutoff
#print axioms g2_cBound
#print axioms g2_decay
#print axioms g2_ratio0
#print axioms g2_ratio1
#print axioms g2_tail0
#print axioms g2_tail1
#print axioms g2_outerRatio
#print axioms g2_outerSmall
#print axioms g2_outerPower
#print axioms g2_massNorm
#print axioms g2_sin1
#print axioms g2_sin2
#print axioms g2_cutoffGrowth
#print axioms g2_massCutoff
#print axioms g3_cBound
#print axioms g3_decay
#print axioms g3_ratio0
#print axioms g3_ratio1
#print axioms g3_tail0
#print axioms g3_tail1
#print axioms g3_outerRatio
#print axioms g3_outerSmall
#print axioms g3_outerPower
#print axioms g3_massNorm
#print axioms g3_sin1
#print axioms g3_sin2
#print axioms g3_cutoffGrowth
#print axioms g3_massCutoff
#print axioms g0_massBound
#print axioms g0_criticalBound
#print axioms g1_massBound
#print axioms g1_criticalBound
end RRLocal136
