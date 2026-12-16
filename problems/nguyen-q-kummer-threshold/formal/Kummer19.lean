import Std
namespace Kummer19
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def term (a t : Rat) : Nat → Rat
 | 0 => 1
 | n+1 => term a t n * (-(a*a+1)*t)/(a^(n+1)+1)

def value (a t : Rat) (n : Nat) : Rat := ((List.range (n+1)).map (term a t)).foldl (· + ·) 0

def deriv (a t : Rat) (n : Nat) : Rat := ((List.range (n+1)).map (fun (j : Nat) => (j : Rat)*term a t j/t)).foldl (· + ·) 0

def minLower (a t : Rat) : Prop := let d1:=deriv a t 15; let d2:=deriv a t 16
  value a t 15 > 2*d1*d1 ∧ value a t 15 > 2*d2*d2

def alo : Rat := 3964228020707802795955864863312 / 10^30
def ahi : Rat := 3964228020707802795955864863313 / 10^30
def tc : Rat := 664701939006832196531427218343808 / 10^33

theorem published_bound_false_certificate : minLower (391719/100000) (2/3) := by unfold minLower; decide +kernel
#print axioms published_bound_false_certificate

theorem lower_30_decimal_certificate : minLower alo tc := by unfold minLower; decide +kernel
#print axioms lower_30_decimal_certificate

theorem upper_30_decimal_certificate : value ahi tc 16 < 0 := by decide +kernel
#print axioms upper_30_decimal_certificate

theorem upper_four : value 4 (2/3) 4 < 0 := by decide +kernel
#print axioms upper_four

theorem scalar_bounds :
  (241:Rat)/76 > 3 ∧
  (2809:Rat)/3159 < 9/10 ∧ (289:Rat)/325 < 9/10 ∧
  (241:Rat)/76*2-6*9/10 > 1/2 ∧
  (49:Rat)/1710-((163:Rat)/1140)^2 > 0 ∧
  (241:Rat)/76*2-6-5/114 > 1/4 ∧
  (241:Rat)/76-3-5/456 > 0 ∧
  (2:Rat)-241/76+5/456 < 0 ∧
  ((241:Rat)/225)^2*(300/19)*(4/15)^3 < 31/50 ∧
  (1:Rat)-10/9+32/225-1/75 > 0 ∧
  (1:Rat)-15/14+9/98-1/80 > 0 ∧
  (9:Rat)/5*(9/5) < 13/4 ∧
  (15:Rat)/14*(15/14) > 8/7 ∧
  2/(27*((13:Rat)/4)*(9/5)) < 1/75 ∧
  2/(27*((7:Rat)/2)*(9/5)) < 1/80 := by decide +kernel
#print axioms scalar_bounds
-- Algebraic lower tangent: G >= v+d*x+x^2/8, and v>2*d^2 imply positivity.
theorem convexLowerPositive (v d x : Rat) (h : 2*d*d < v) :
    0 < v+d*x+x*x/8 := by
  have hs : 0 ≤ (x+4*d)*(x+4*d) := by
    by_cases h0 : 0 ≤ x+4*d
    · exact Rat.mul_nonneg h0 h0
    · have h1 : 0 ≤ -(x+4*d) := by grind
      have := Rat.mul_nonneg h1 h1
      grind
  grind
#print axioms convexLowerPositive

theorem clearedRoucheIdentity (a : Rat) :
    (a+1)*(a^3+1)*(a^4-a^2)-(a^2+1)^2*(a^4+1) =
      a^7-3*a^6-a^4-a^3-3*a^2-1 := by grind
#print axioms clearedRoucheIdentity

theorem numeratorB (a : Rat) : (a+1)^2-2*(a+1)+(a^2+1) = a^2+a^2 := by grind
#print axioms numeratorB

theorem published_sixth_section_positive : value (391719/100000) (2/3) 6 > 0 := by decide +kernel
#print axioms published_sixth_section_positive
end Kummer19
