import Std

namespace InnerAiry20

abbrev Coeffs := List Rat

-- Ascending rational coefficient vectors. All comparisons below are exact.
def padd : Coeffs → Coeffs → Coeffs
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::padd p q

def pscale (a : Rat) (p : Coeffs) : Coeffs := p.map (a * ·)
def psub (p q : Coeffs) : Coeffs := padd p (pscale (-1) q)
def pmul : Coeffs → Coeffs → Coeffs
  | [], _ => []
  | a::p, q => padd (pscale a q) (0::pmul p q)

def weighted (j : Nat) : Coeffs → Coeffs
  | [] => []
  | a::p => ((1 - 3 * (j : Rat))*a)::weighted (j+1) p

def normAt (b : Rat) : Coeffs → Rat
  | [] => 0
  | a::p => (if a < 0 then -a else a) + b*normAt b p

def A : Coeffs := [1,-1/2,-5/8,-15/8,-1105/128,-1695/32,-414125/1024]
def R : Coeffs := psub (padd (pmul A A) (0::weighted 0 A)) [1]
def N1 : Coeffs := psub [1] (pmul A A)
def U1 : Coeffs := pscale (1/2) (N1.drop 1)
def N2 : Coeffs := padd (psub [0,1] A) (pmul A (pmul A A))
def U2 : Coeffs := pscale (1/2) (N2.drop 2)
def N3 : Coeffs := pscale (-1) (padd (pmul U1 U1) (pmul A U2))
def U3 : Coeffs := N3.drop 1
def N4 : Coeffs := pscale (-1) (padd (pscale 3 (pmul U1 U2)) (pmul A U3))
def U4 : Coeffs := N4.drop 1

-- `take` certifies that division by the displayed monomials is exact.
theorem residualLeading : R.take 7 = List.replicate 7 0 := by decide +kernel
theorem residualNorm : normAt (1/80) (R.drop 7) < 8000 := by decide +kernel
theorem approximateA : normAt (1/80) A.tail / 80 < 1/100 := by decide +kernel
theorem nonpositiveTail : A.tail.all (fun a => decide (a ≤ 0)) = true := by decide +kernel
theorem derivativeDivisions : N1.take 1 = [0] ∧ N2.take 2 = [0,0] ∧ N3.take 1 = [0] ∧ N4.take 1 = [0] := by decide +kernel
theorem derivativeConstants : U1.head? = some (1/2) ∧ U2.head? = some (-1/4) ∧ U3.head? = some (3/8) ∧ U4.head? = some (-15/16) := by decide +kernel
theorem derivativeNorms : normAt (1/250) U1.tail / 250 < 1/300 ∧ normAt (1/250) U2.tail / 250 < 1/200 ∧ normAt (1/250) U3.tail / 250 < 1/60 ∧ normAt (1/250) U4.tail / 250 < 1/18 := by decide +kernel

-- Scaled Riccati derivative identities, with denominators cleared.
theorem u2Numerator (t a u1 u2 : Int) (h1 : 2*t*u1 = 1-a^2) (h2 : 2*t^2*u2 = t-a+a^3) : 2*t^2*u2 = t - 2*t*a*u1 := by grind

-- Barrier and initial transient inequalities.
theorem squareBounds : (20 : Nat)^3 > 80^2 ∧ (20 : Nat)^3 < 90^2 ∧ (40 : Nat)^3 > 250^2 := by decide +kernel
theorem barrier : (12000 : Rat)*(99/200-10/80) > 4000 := by decide +kernel
theorem transient : (11 : Rat) / 2^70 < 1000 / 40^10 ∧ (99 : Rat)/300*(250-90) > 50 := by decide +kernel

-- Exact Lipschitz-error propagation constants for |t| <= 1/250.
theorem errorBounds : (13000 : Rat)/250^7 < 1/100 ∧ (26000 : Rat)/250^6 < 1/1000 ∧ (52000 : Rat)/250^5 < 1/1000 ∧ (105000 : Rat)/250^4 < 1/1000 ∧ (211000 : Rat)/250^3 < 1/50 := by decide +kernel
theorem propagateBounds : (52000 : Rat)/250 + 104000 + 13000/250^2 < 105000 ∧ (156000 : Rat)/250 + 78000/250^2 + 210000 + 13000/250^3 < 211000 := by decide +kernel
theorem finalBounds : (1/2 : Rat)-1/300-1/1000 > 1/3 ∧ (1/2 : Rat)+1/300+1/1000 < 1 ∧ (1/4 : Rat)-1/200-1/1000 > 1/5 ∧ (1/4 : Rat)+1/200+1/1000 < 1 ∧ (3/8 : Rat)+1/60+1/1000 < 1/2 ∧ (15/16 : Rat)+1/18+1/50 < 2 ∧ 2*(2/(1/5 : Rat)+((1/2)/(1/5 : Rat))^2) < 250 := by decide +kernel

#print axioms residualLeading
#print axioms residualNorm
#print axioms approximateA
#print axioms nonpositiveTail
#print axioms derivativeDivisions
#print axioms derivativeConstants
#print axioms derivativeNorms
#print axioms u2Numerator
#print axioms squareBounds
#print axioms barrier
#print axioms transient
#print axioms errorBounds
#print axioms propagateBounds
#print axioms finalBounds

-- Interior saddle and low-frequency contour scalar gates.
theorem saddleCancellation (a : Int) : a^2*(1-a^2) - (1-a^2)*(1+a^2) = -(1-a^2) := by grind
theorem saddleMargins : (7/10 : Rat)*(5/4) < 1 ∧ 1-(9/10 : Rat)^2 > 1/20 ∧ (11/10 : Rat)^2-1 > 1/20 ∧ (23/20 : Rat)^2-1-1/20 > 1/4 := by decide +kernel
theorem lowContourExp : (510973 : Nat) < 5*103125 := by decide +kernel
theorem lowContourRoot : (7 : Rat)/16 > (3/5)^2 ∧ (8/5 : Rat) < 2 := by decide +kernel
#print axioms saddleCancellation
#print axioms saddleMargins
#print axioms lowContourExp
#print axioms lowContourRoot

end InnerAiry20
