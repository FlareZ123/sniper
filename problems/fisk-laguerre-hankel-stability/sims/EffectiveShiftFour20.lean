import Std

namespace EffectiveShiftFour20

set_option maxRecDepth 10000
set_option maxHeartbeats 0

-- Exact ascending integer coefficient vectors, first in t, then in beta.
-- Each polynomial has a separate, explicit positive power-of-two scale.
abbrev Uni := List Int
abbrev Bi := List Uni

def ua : Uni → Uni → Uni
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::ua p q

def us (a : Int) (p : Uni) : Uni := p.map (a * ·)
def um : Uni → Uni → Uni
  | [], _ => []
  | a::p, q => ua (us a q) (0::um p q)

def udAux (j : Nat) : Uni → Uni
  | [] => []
  | a::p => ((j : Int)*a)::udAux (j+1) p

def ud (p : Uni) : Uni := udAux 1 p.tail

def ba : Bi → Bi → Bi
  | [], q => q
  | p, [] => p
  | a::p, b::q => ua a b::ba p q

def bs (a : Int) (p : Bi) : Bi := p.map (us a)
def bm : Bi → Bi → Bi
  | [], _ => []
  | a::p, q => ba (q.map (um a)) ([]::bm p q)

def bd (p q : Bi) : Bi := ba p (bs (-1) q)
def beta : Bi := [[0,1]]
def d : Bi := [[1,-1]]
def one : Bi := [[1]]
def wt (j : Nat) : Bi → Bi
  | [] => []
  | a::p => us (1-3*(j : Int)) a::wt (j+1) p

def all0 (p : Uni) : Bool := p.all (fun a => a == 0)
def all0B (p : Bi) : Bool := p.all all0

def divBeta (p : Bi) : Bi := p.map List.tail
def betaDivisible (p : Bi) : Bool := p.all (fun a => a.headD 0 == 0)
def unorm (p : Uni) : Nat := (p.map Int.natAbs).foldl (· + ·) 0
def scaledNorm (T : Nat) : Bi → Nat
  | [] => 0
  | p::q => unorm p*T^q.length+scaledNorm T q
-- normBound checks sum_i ||p_i||_1 T^(-i) / scale < num/den.
def normBound (p : Bi) (T scale num den : Nat) : Bool :=
  decide (den*scaledNorm T p < num*scale*T^(p.length-1))
def trim (p : Uni) : Uni := (p.reverse.dropWhile (· == 0)).reverse

def aScale : Nat := 1024
def z1Scale : Nat := 2*aScale^2
def z2Scale : Nat := aScale*z1Scale
def z3Scale : Nat := z1Scale^2
def z4Scale : Nat := aScale*z3Scale

def A : Bi := [[1024],[0,-512],[0,-512,-128],[0,-512,-1280,-128],
  [0,-512,-4480,-3648,-200], [0,-512,-11776,-29568,-11968,-416],
  [0,-512,-27264,-156416,-184176,-44684,-1073]]

def R : Bi := ba (bd (bm A A) (bs (aScale^2) one))
  ([]::bs aScale (bm beta (bd (wt 0 A) (bs 2 (bm d (A.map ud))))))

theorem residualDivisions : all0B (R.take 7) = true ∧ betaDivisible R = true := by decide +kernel
theorem residualNorm : normBound (divBeta (R.drop 7)) 40 (aScale^2) 7400 1 = true := by decide +kernel
theorem approxBounds : normBound A.tail 40 (40*aScale) 1 50 = true ∧
    A.tail.all (fun p => p.all (fun a => decide (a ≤ 0))) = true := by decide +kernel

def N1 : Bi := bd (bs (aScale^2) one) (bm A A)
def Z1 : Bi := divBeta N1.tail
def N2 : Bi := bd (bs (z2Scale/2) one) (bm A Z1)
def Z2 : Bi := N2.tail
def N3 : Bi := bd (bd (bs (-(Int.ofNat (z3Scale/2))) d) (bm beta (bm Z1 Z1))) (bs 2 (bm A Z2))
def Z3 : Bi := N3.tail
def N4 : Bi := bd (bd (bs (z4Scale/2) (bm d d)) (bs 3 (bm beta (bm Z1 Z2)))) (bm A Z3)
def Z4 : Bi := N4.tail

def B0 : Bi := ba (bs aScale (bm d Z1)) (bs 2 Z2)
def B1 : Bi := ba (bs (2*aScale) (bm d Z2)) (bs 2 Z3)
def B2 : Bi := ba (bs aScale (bm d Z3)) (bs 2 Z4)

theorem derivativeDivisions : all0 (N1.headD []) = true ∧ betaDivisible N1 = true ∧
    all0 (N2.headD []) = true ∧ all0 (N3.headD []) = true ∧ all0 (N4.headD []) = true := by decide +kernel
theorem leadingCoefficients : trim (Z1.headD []) = us (z1Scale/2) [1] ∧
    trim (Z2.headD []) = us (z2Scale/4) [-2,1] ∧ trim (Z3.headD []) = us (z3Scale/8) [4,-2,1] ∧
    trim (Z4.headD []) = us (z4Scale/16) [-8,-4,-4,1] ∧
    trim (B0.headD []) = us (z2Scale/2) [-1] ∧ trim (B1.headD []) = us (z3Scale/4) [2,1] ∧
    trim (B2.headD []) = us (z4Scale/8) [-4,-10,-1] := by decide +kernel
theorem derivativeTails : normBound Z1.tail 150 (150*z1Scale) 1 250 = true ∧
    normBound Z2.tail 150 (150*z2Scale) 7 1000 = true ∧
    normBound Z3.tail 150 (150*z3Scale) 11 500 = true ∧
    normBound B0.tail 150 (150*z2Scale) 14 1000 = true ∧
    normBound B1.tail 150 (150*z3Scale) 43 1000 = true ∧
    normBound B2.tail 150 (150*z4Scale) 174 1000 = true := by decide +kernel

-- Universal denominator-cleared Riccati identities.
theorem centeredRiccati (g x N : Int) :
    4*g^2+4*(1-x)*g-4*N*(N+1)-2*x = (2*g-x+1)^2-(2*N+1)^2-x^2 := by grind

theorem derivativeCancellation (d b : Int) (h : d+b=1) : d-(1+d) = -1 ∧ d+b=1 := by omega

theorem startMass : (23 : Nat)^2 > 12^2*3 ∧ (40 : Nat)>3^3 ∧
    (1 : Rat)+2*(4/3)^2<9 := by decide +kernel
theorem innerBarrier : (16000 : Rat)*(98/300-20/(3*40))>7400/3 ∧
    (98 : Rat)/100 >20/40 ∧ (1/4 : Rat)^2 < (2/5)^3 ∧
    (98 : Rat)/300*(150-40)>35 ∧ (4 : Rat)/2^50 < 1000*(3/5)/150^7 := by decide +kernel
theorem innerPropagation : (17000 : Rat)/150^7 < 1/1000 ∧
    (1001/1000+1 : Rat)*17000/2 < 26000 ∧
    (1001/1000 : Rat)*26000+17000/150 < 27000 ∧
    (52000 : Rat)/150+(1001/1000)*27000+17000/150^2 < 28000 ∧
    (81000 : Rat)/150+78000/150^2+(1001/1000)*28000+17000/150^3 < 29000 := by decide +kernel
theorem innerFinal : (26000 : Rat)/150^6 < 1/1000 ∧
    (27000 : Rat)/150^5 < 1/1000 ∧ (28000 : Rat)/150^4 < 1/1000 ∧
    (26000 : Rat)/150^6+2*27000/150^5<1/1000 ∧
    (27000 : Rat)/150^5+2*28000/150^4<1/1000 ∧
    (28000 : Rat)/150^4+2*29000/150^3<18/1000 ∧
    (1/2 : Rat)-1/250-1/1000>49/100 ∧
    (1/2 : Rat)+1/250+1/1000<51/100 ∧
    (1/2 : Rat)+7/1000+1/1000<51/100 ∧
    (1/2 : Rat)+11/500+1/1000<53/100 ∧
    (1/2 : Rat)-14/1000-1/1000>12/25 ∧
    (3/4 : Rat)+43/1000+1/1000<4/5 ∧
    (15/8 : Rat)+174/1000+18/1000<21/10 ∧
    3*150*(1/10 : Rat)*(49/100)>2*((21/10)/(12/25)+((4/5)/(12/25))^2) := by decide +kernel

theorem smallBetaDecay : (9/10 : Rat)^3 > 1/4 ∧ (1/2 : Rat)^2 < (2/3)^3 ∧
    (2 : Rat)*(97/100)/3*(300-150)>96 ∧ (130 : Rat)*7/10 < 96-7/10 ∧
    (1 : Rat)/2^130 < (1/3)^2/300^8 ∧ (2 : Rat)*(97/100)>23/300 := by decide +kernel

theorem imaginaryPropagation : (4 : Rat)+1/300<5 ∧
    (10 : Rat)+4/300+1/300^2<12 ∧
    (24 : Rat)+15/300+6/300^2+1/300^3<30 ∧
    (10 : Rat)+2/300<11 ∧ (24 : Rat)+5/300<25 ∧
    (60 : Rat)+12/300<61 ∧
    (61 : Rat)/(12/25)+(21/10)*11/(12/25)^2/300^2<128 ∧
    (25 : Rat)/(12/25)+(4/5)*11/(12/25)^2/300<53 ∧
    2*(4/5 : Rat)/(12/25)*53<177 ∧ (128 : Rat)+177/300<130 ∧
    (260 : Rat)/(600*(9/10)^2*300^4)<1 := by decide +kernel

-- Effective far-field Cauchy and coverage arithmetic.
theorem farOuter : (3/4 : Rat)^2*(7/4)<1 ∧
    ((3/4 : Rat)^3*(15/8)*128+3*(3/4)^2*(3/4)*32)/3=189/4 ∧
    (189/4 : Rat)/(3/4)=63 ∧
    (126 : Rat)/(3/20)=840 ∧ 2*(126 : Rat)/(3/20)^2=11200 ∧
    6*(126 : Rat)/(3/20)^3=224000 ∧
    (840 : Rat)/600^2<1/400 ∧ (840+(3/5 : Rat)*11200)/600^2<1/45 ∧
    (840+3*(3/5 : Rat)*11200+(3/5)^2*224000)/600^2<3/10 ∧
    (1/400 : Rat)*(1+2*(3/5)*(5/2+1/400))+2/45<3/50 ∧
    3*(3/50 : Rat)<25/128 ∧ (1+63/(600 : Rat)^2)^2/(2/5)<(8/5)^2 ∧
    (1/45+6/10 : Rat)/(25/128)<4 ∧ (8/5 : Rat)*(3/2)*13<32 ∧
    (4/5 : Rat)*32/600<1/20 ∧ (71/100 : Rat)^2>1/2 ∧
    (71/100+1/16 : Rat)^2<3/5 ∧
    52*((71/100 : Rat)/4*16+(1/2)/4*2*16^2)<3500 ∧
    (7000 : Rat)/600^2<1/2 := by decide +kernel

theorem coverage : (600 : Nat)^2>70^3 ∧ (150 : Nat)^2<29^3 ∧
    (1 : Rat)+6/7+(6/7)^2/2+(6/7)^3/6+(6/7)^4/24>7/3 ∧
    (1 : Rat)+4/7+(4/7)^2/2>70/41 ∧
    (1-1/(4*(70 : Rat)^3))*40^3>60000 := by decide +kernel

#print axioms residualDivisions
#print axioms residualNorm
#print axioms approxBounds
#print axioms derivativeDivisions
#print axioms leadingCoefficients
#print axioms derivativeTails
#print axioms centeredRiccati
#print axioms derivativeCancellation
#print axioms startMass
#print axioms innerBarrier
#print axioms innerPropagation
#print axioms innerFinal
#print axioms smallBetaDecay
#print axioms imaginaryPropagation
#print axioms farOuter
#print axioms coverage

end EffectiveShiftFour20
