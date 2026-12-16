import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace ShiftedAux18

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def fall (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => (n-k)*fall n k

def choose (n k : Nat) : Nat := fall n k / fac k

def sign (n : Nat) : Int := if n%2=0 then 1 else -1

def p (t d n : Nat) : Int := Int.ofNat (choose (choose n t) d)

def A (t d k : Nat) : Int := ((List.range (k+1)).map fun j =>
  sign (k-j) * Int.ofNat (choose k j) * p t d j).sum

def hcoef (t d j : Nat) : Int := ((List.range (t*d+1)).map fun k =>
  if j ≤ t*d-k then A t d k * Int.ofNat (choose (t*d-k) j) * sign (t*d-k-j) else 0).sum

theorem exact_A42 : (List.range 9).map (A 4 2) = [0,0,0,0,0,10,45,70,35] := by decide

theorem exact_A32 : (List.range 7).map (A 3 2) = [0,0,0,0,6,15,10] := by decide

theorem exact_h32 : (List.range 7).map (hcoef 3 2) = [1,3,6,0,0,0,0] := by decide

theorem exact_h38 : (List.range 3).map (hcoef 3 8) = [1,140,20485] := by decide

theorem exact_lc_failure : hcoef 3 8 1 ^ 2 < hcoef 3 8 0 * hcoef 3 8 2 := by decide

theorem exact_f_factor (x : Int) : 10*x^3+45*x^2+70*x+35 = 5*(x+1)*(2*x^2+7*x+7) := by grind

theorem completed_square (x : Int) : 8*(2*x^2+7*x+7) = (4*x+7)^2+7 := by grind

theorem ratio_difference (t d M : Int) (h : 2*M = (t+1)*(t+2)) :
  2*((M+d)*(d+1)-(t+d+1)^2) = t*((t-1)*d-(t+1)) := by grind

theorem ratio_nonnegative (t d : Int) (ht : 3 ≤ t) (hd : 2 ≤ d) :
    0 ≤ t*((t-1)*d-(t+1)) := by
  have h : 0 ≤ (t-1)*(d-2) := Int.mul_nonneg (by omega) (by omega)
  have h1 : (t-1)*d-(t+1) = (t-1)*(d-2)+t-3 := by grind
  apply Int.mul_nonneg (by omega)
  omega

theorem defect_identity (x y w : Int) :
    2*(y-w*x) + w*(w-1) - 2*(x-w)^2 = 2*(y-x^2)+2*w*x-w*(w+1) := by grind

theorem pair_lc_margin (b c : Int) :
    (2*b*c+b+c)^2 - 4*b*c*(b+1)*(c+1) = (b-c)^2 := by grind

-- Exact integer scalar signs for the remaining threshold points.
def X (t d : Nat) : Int := Int.ofNat (choose (t+d) d)
def Y (t d : Nat) : Int := Int.ofNat (choose (choose (t+2) 2+d-1) d)
def W (t d : Nat) : Int := Int.ofNat (t*d+1)
def delta (t d : Nat) : Int := 2*(Y t d-(X t d)^2)+2*W t d*X t d-W t d*(W t d+1)

theorem finite_thresholds :
    (List.range 9).map (fun d => decide (delta 3 (d+1)>0)) =
      [false,false,false,false,false,false,false,true,true] ∧
    (List.range 6).map (fun d => decide (delta 5 (d+1)>0)) =
      [false,false,false,false,false,true] ∧
    ([7,9,11,13].map fun t => decide (delta t 4<0))=[true,true,true,true] ∧
    Y 3 9 > (X 3 9)^2 ∧ Y 5 6 > (X 5 6)^2 := by decide

def F3 (t : Int) : Int := 6*(((t+1)*(t+2)+0)*((t+1)*(t+2)+2)*((t+1)*(t+2)+4))-8*((t+1)*(t+2)*(t+3))^2
def G3 (t : Int) : Int := F3 t + 48*(3*t+1)*((t+1)*(t+2)*(t+3))-144*(3*t+1)*(3*t+2)

def F4 (t : Int) : Int := 24*(((t+1)*(t+2)+0)*((t+1)*(t+2)+2)*((t+1)*(t+2)+4)*((t+1)*(t+2)+6))-16*((t+1)*(t+2)*(t+3)*(t+4))^2
def G4 (t : Int) : Int := F4 t + 384*(4*t+1)*((t+1)*(t+2)*(t+3)*(t+4))-4608*(4*t+1)*(4*t+2)

def F5 (t : Int) : Int := 120*(((t+1)*(t+2)+0)*((t+1)*(t+2)+2)*((t+1)*(t+2)+4)*((t+1)*(t+2)+6)*((t+1)*(t+2)+8))-32*((t+1)*(t+2)*(t+3)*(t+4)*(t+5))^2
def G5 (t : Int) : Int := F5 t + 3840*(5*t+1)*((t+1)*(t+2)*(t+3)*(t+4)*(t+5))-230400*(5*t+1)*(5*t+2)

theorem G3_shift3_sign (u : Int) (hu : 0 ≤ u) : 0 < -(G3 (u+3)) := by
  have hpoly : -(G3 (u+3)) = 10080 + 20160*u^1 + 15284*u^2 + 5538*u^3 + 986*u^4 + 78*u^5 + 2*u^6 := by
    simp only [G3, F3]
    grind
  have h1 : 0 ≤ 20160*u^1 := Int.mul_nonneg (by decide) (Int.pow_nonneg hu)
  have h2 : 0 ≤ 15284*u^2 := Int.mul_nonneg (by decide) (Int.pow_nonneg hu)
  have h3 : 0 ≤ 5538*u^3 := Int.mul_nonneg (by decide) (Int.pow_nonneg hu)
  have h4 : 0 ≤ 986*u^4 := Int.mul_nonneg (by decide) (Int.pow_nonneg hu)
  have h5 : 0 ≤ 78*u^5 := Int.mul_nonneg (by decide) (Int.pow_nonneg hu)
  have h6 : 0 ≤ 2*u^6 := Int.mul_nonneg (by decide) (Int.pow_nonneg hu)
  omega

theorem G4_shift15_sign (u : Int) (hu : 0 ≤ u) : 0 < G4 (u+15) := by
  have hpoly : G4 (u+15) = 947358720 + 2966867328*u^1 + 1175490272*u^2 + 209873440*u^3 + 21055240*u^4 + 1271488*u^5 + 46096*u^6 + 928*u^7 + 8*u^8 := by
    simp only [G4, F4]
    grind
  have h1 : 0 ≤ 2966867328*u^1 := Int.mul_nonneg (by decide) (Int.pow_nonneg hu)
  have h2 : 0 ≤ 1175490272*u^2 := Int.mul_nonneg (by decide) (Int.pow_nonneg hu)
  have h3 : 0 ≤ 209873440*u^3 := Int.mul_nonneg (by decide) (Int.pow_nonneg hu)
  have h4 : 0 ≤ 21055240*u^4 := Int.mul_nonneg (by decide) (Int.pow_nonneg hu)
  have h5 : 0 ≤ 1271488*u^5 := Int.mul_nonneg (by decide) (Int.pow_nonneg hu)
  have h6 : 0 ≤ 46096*u^6 := Int.mul_nonneg (by decide) (Int.pow_nonneg hu)
  have h7 : 0 ≤ 928*u^7 := Int.mul_nonneg (by decide) (Int.pow_nonneg hu)
  have h8 : 0 ≤ 8*u^8 := Int.mul_nonneg (by decide) (Int.pow_nonneg hu)
  omega

theorem F4_shift17_sign (u : Int) (hu : 0 ≤ u) : 0 < F4 (u+17) := by
  have hpoly : F4 (u+17) = 9859055616 + 9970727040*u^1 + 2947758816*u^2 + 431517024*u^3 + 36658376*u^4 + 1904640*u^5 + 59984*u^6 + 1056*u^7 + 8*u^8 := by
    simp only [F4]
    grind
  have h1 : 0 ≤ 9970727040*u^1 := Int.mul_nonneg (by decide) (Int.pow_nonneg hu)
  have h2 : 0 ≤ 2947758816*u^2 := Int.mul_nonneg (by decide) (Int.pow_nonneg hu)
  have h3 : 0 ≤ 431517024*u^3 := Int.mul_nonneg (by decide) (Int.pow_nonneg hu)
  have h4 : 0 ≤ 36658376*u^4 := Int.mul_nonneg (by decide) (Int.pow_nonneg hu)
  have h5 : 0 ≤ 1904640*u^5 := Int.mul_nonneg (by decide) (Int.pow_nonneg hu)
  have h6 : 0 ≤ 59984*u^6 := Int.mul_nonneg (by decide) (Int.pow_nonneg hu)
  have h7 : 0 ≤ 1056*u^7 := Int.mul_nonneg (by decide) (Int.pow_nonneg hu)
  have h8 : 0 ≤ 8*u^8 := Int.mul_nonneg (by decide) (Int.pow_nonneg hu)
  omega

theorem F5_shift7_sign (u : Int) (hu : 0 ≤ u) : 0 < F5 (u+7) := by
  have hpoly : F5 (u+7) = 14166835200 + 44558853120*u^1 + 36856829568*u^2 + 15303741600*u^3 + 3844468480*u^4 + 631339480*u^5 + 69806744*u^6 + 5182000*u^7 + 248720*u^8 + 7000*u^9 + 88*u^10 := by
    simp only [F5]
    grind
  have h1 : 0 ≤ 44558853120*u^1 := Int.mul_nonneg (by decide) (Int.pow_nonneg hu)
  have h2 : 0 ≤ 36856829568*u^2 := Int.mul_nonneg (by decide) (Int.pow_nonneg hu)
  have h3 : 0 ≤ 15303741600*u^3 := Int.mul_nonneg (by decide) (Int.pow_nonneg hu)
  have h4 : 0 ≤ 3844468480*u^4 := Int.mul_nonneg (by decide) (Int.pow_nonneg hu)
  have h5 : 0 ≤ 631339480*u^5 := Int.mul_nonneg (by decide) (Int.pow_nonneg hu)
  have h6 : 0 ≤ 69806744*u^6 := Int.mul_nonneg (by decide) (Int.pow_nonneg hu)
  have h7 : 0 ≤ 5182000*u^7 := Int.mul_nonneg (by decide) (Int.pow_nonneg hu)
  have h8 : 0 ≤ 248720*u^8 := Int.mul_nonneg (by decide) (Int.pow_nonneg hu)
  have h9 : 0 ≤ 7000*u^9 := Int.mul_nonneg (by decide) (Int.pow_nonneg hu)
  have h10 : 0 ≤ 88*u^10 := Int.mul_nonneg (by decide) (Int.pow_nonneg hu)
  omega

-- Finite surviving odd-t cases, all coefficients, including zero padding.
def oddh (t d j : Nat) : Int := ((List.range (j+1)).map fun i =>
  sign (j-i) * Int.ofNat (choose (t*d+1) (j-i)) *
  Int.ofNat (choose (choose (i+t) t+d-1) d)).sum

def finitePairs : List (Nat × Nat) := [(3,4),(3,5),(3,6),(3,7),(5,4),(5,5),(7,4),(9,4),(11,4),(13,4)]

def checkPair (td : Nat × Nat) : Bool :=
  let (t,d) := td
  let h := (List.range (t*d+1)).map (oddh t d)
  h.all (fun a => decide (0 ≤ a)) &&
  (List.range (t*d-1)).all (fun i => decide (h[i+1]!^2 ≥ h[i]!*h[i+2]!))

theorem finite_residual_lc : finitePairs.all checkPair = true := by decide

end ShiftedAux18
#print axioms ShiftedAux18.exact_A42
#print axioms ShiftedAux18.exact_A32
#print axioms ShiftedAux18.exact_h32
#print axioms ShiftedAux18.exact_h38
#print axioms ShiftedAux18.exact_lc_failure
#print axioms ShiftedAux18.exact_f_factor
#print axioms ShiftedAux18.completed_square
#print axioms ShiftedAux18.ratio_difference
#print axioms ShiftedAux18.ratio_nonnegative
#print axioms ShiftedAux18.defect_identity
#print axioms ShiftedAux18.pair_lc_margin
#print axioms ShiftedAux18.finite_thresholds

#print axioms ShiftedAux18.G3_shift3_sign
#print axioms ShiftedAux18.G4_shift15_sign
#print axioms ShiftedAux18.F4_shift17_sign
#print axioms ShiftedAux18.F5_shift7_sign

#print axioms ShiftedAux18.finite_residual_lc
