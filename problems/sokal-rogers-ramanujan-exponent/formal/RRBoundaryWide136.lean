import Std
namespace RRBoundaryWide136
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
def massScaled (R L H U sn a : Frac) (n j : Nat) : Frac := ((H-L)/4)*a*(L/U)*sn/(4*H)*(R/(L+F j*((H-L)/4)))^n
def scaledTotal (R L H U sn a : Frac) (n : Nat) : Frac := massScaled R L H U sn a n 1+massScaled R L H U sn a n 2+massScaled R L H U sn a n 3+massScaled R L H U sn a n 4
def q3 : Frac := 3/4
def R3 : Frac := 49/100
def U3 : Frac := 5
def L3 : Frac := 447/1000
def H3 : Frac := 457/1000
def M3 : Frac := 7/2
def sn3 : Frac := 3/35
def Rt3 : Frac := R3+1/1000
theorem g3_cBound : cn q3 30 < (10 : Frac)^90 := by decide
theorem g3_decay : (1+q3)*Rt3 < 1 := by decide
theorem g3_ratio0 : ratioTail q3 Rt3 U3 30 0 < 1 := by decide
theorem g3_ratio1 : ratioTail q3 Rt3 U3 30 1 < 1 := by decide
theorem g3_tail0 : tailBound q3 Rt3 U3 30 0 ((10 : Frac)^90) < eps := by decide
theorem g3_tail1 : tailBound q3 Rt3 U3 30 1 ((10 : Frac)^90) < eps := by decide
theorem g3_outerRatio : outerRatio q3 R3 v < 1 := by decide
theorem g3_outerSmall : outerSmall q3 R3 v < R3 := by decide
theorem g3_outerPower : (R3/v)^3 < 4 := by decide
theorem g3_massNorm : M3 <= U3 := by decide
theorem g3_sin1 : sn3 <= (3/10 : Frac)/M3 := by decide
theorem g3_sin2 : sn3 <= 1/2 := by decide
theorem g3_cutoffGrowth : H3 < R3 := by decide
theorem g3_massRatio : L3/M3 < 1 := by decide
theorem g3_massCutoff : 2 < massTotal R3 L3 H3 M3 sn3 155 := by decide
def q4 : Frac := 79/100
def R4 : Frac := 1/2
def U4 : Frac := 13/2
def L4 : Frac := 452/1000
def H4 : Frac := 457/1000
def M4 : Frac := 4
def sn4 : Frac := 1/20
def Rt4 : Frac := R4+1/1000
theorem g4_cBound : cn q4 39 < (10 : Frac)^164 := by decide
theorem g4_decay : (1+q4)*Rt4 < 1 := by decide
theorem g4_ratio0 : ratioTail q4 Rt4 U4 39 0 < 1 := by decide
theorem g4_ratio1 : ratioTail q4 Rt4 U4 39 1 < 1 := by decide
theorem g4_tail0 : tailBound q4 Rt4 U4 39 0 ((10 : Frac)^164) < eps := by decide
theorem g4_tail1 : tailBound q4 Rt4 U4 39 1 ((10 : Frac)^164) < eps := by decide
theorem g4_outerRatio : outerRatio q4 R4 v < 1 := by decide
theorem g4_outerSmall : outerSmall q4 R4 v < R4 := by decide
theorem g4_outerPower : (R4/v)^3 < 4 := by decide
theorem g4_massNorm : M4 <= U4 := by decide
theorem g4_sin1 : sn4 <= (1/5 : Frac)/M4 := by decide
theorem g4_sin2 : sn4 <= 1/2 := by decide
theorem g4_cutoffGrowth : H4 < R4 := by decide
theorem g4_massRatio : L4/M4 < 1 := by decide
theorem g4_massCutoff : 2 < massTotal R4 L4 H4 M4 sn4 148 := by decide
def q5 : Frac := 81/100
def R5 : Frac := 1/2
def U5 : Frac := 7
def L5 : Frac := 456/1000
def H5 : Frac := 460/1000
def M5 : Frac := 4
def sn5 : Frac := 1/20
def Rt5 : Frac := R5+1/1000
theorem g5_cBound : cn q5 39 < (10 : Frac)^166 := by decide
theorem g5_decay : (1+q5)*Rt5 < 1 := by decide
theorem g5_ratio0 : ratioTail q5 Rt5 U5 39 0 < 1 := by decide
theorem g5_ratio1 : ratioTail q5 Rt5 U5 39 1 < 1 := by decide
theorem g5_tail0 : tailBound q5 Rt5 U5 39 0 ((10 : Frac)^166) < eps := by decide
theorem g5_tail1 : tailBound q5 Rt5 U5 39 1 ((10 : Frac)^166) < eps := by decide
theorem g5_outerRatio : outerRatio q5 R5 v < 1 := by decide
theorem g5_outerSmall : outerSmall q5 R5 v < R5 := by decide
theorem g5_outerPower : (R5/v)^3 < 4 := by decide
theorem g5_massNorm : M5 <= U5 := by decide
theorem g5_sin1 : sn5 <= (1/5 : Frac)/M5 := by decide
theorem g5_sin2 : sn5 <= 1/2 := by decide
theorem g5_cutoffGrowth : H5 < R5 := by decide
theorem g5_massRatio : L5/M5 < 1 := by decide
theorem g5_massCutoff : 2 < massTotal R5 L5 H5 M5 sn5 163 := by decide
theorem g5_massPower : (2/5 : Frac)^3 <= L5/M5 := by decide
theorem p5_at_two_thirds : (3*49+1 : Int)*8+(54*49+18)*12+(81*49+107)*18+(210-90*49)*27 < 0 := by decide

-- Group 6: q in [808/1000,820/1000], with the shifted mass window.
-- The exact geometric replay uses R=1/2, U=8, [L,H]=[.458,.462],
-- first omitted coefficient j=42, and a 56-bit interval checker.
set_option maxRecDepth 1000000
set_option maxHeartbeats 1000000000
def q6 : Frac := 41/50
def R6 : Frac := 1/2
def U6 : Frac := 8
def L6 : Frac := 458/1000
def H6 : Frac := 462/1000
def M6 : Frac := 4
def sn6 : Frac := 1/20
def Rt6 : Frac := 501/1000
theorem g6_cBound : cn q6 42 < (10 : Frac)^196 := by decide
theorem g6_decay : (1+q6)*Rt6 < 1 := by decide
theorem g6_ratio0 : ratioTail q6 Rt6 U6 42 0 < 1 := by decide
theorem g6_ratio1 : ratioTail q6 Rt6 U6 42 1 < 1 := by decide
theorem g6_tail0 : tailBound q6 Rt6 U6 42 0 ((10 : Frac)^196) < eps := by decide
theorem g6_tail1 : tailBound q6 Rt6 U6 42 1 ((10 : Frac)^196) < eps := by decide
theorem g6_outerRatio : outerRatio q6 R6 v < 1 := by decide
theorem g6_outerSmall : outerSmall q6 R6 v < R6 := by decide
theorem g6_outerPower : (R6/v)^3 < 4 := by decide
theorem g6_massNorm : M6 <= U6 := by decide
theorem g6_sin1 : sn6 <= (1/5 : Frac)/M6 := by decide
theorem g6_sin2 : sn6 <= 1/2 := by decide
theorem g6_cutoffGrowth : H6 < R6 := by decide
theorem g6_massRatio : L6/M6 < 1 := by decide
theorem g6_massCutoff : 2 < massTotal R6 L6 H6 M6 sn6 172 := by decide
theorem g6_massPower : (2/5 : Frac)^3 <= L6/M6 := by decide

end RRBoundaryWide136
