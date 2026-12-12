import Std
/-! Exact positive coefficient certificate for the mixed-slope kernel
comparison. For t=q/(1-q), the coefficients of
(1+t)^352 P_0(t/(1+t)) are nonnegative. P_0 is the sparse polynomial
listed in `terms`. All integer computations use kernel reduction. -/
namespace MixedSlope51
def terms : List (Nat × Int) :=
  [(0,1),(8,-1),(25,1),(30,-2),(50,1),(75,1),(85,-2),
   (100,1),(125,1),(140,-2),(150,1),(175,1),(195,-2),
   (200,1),(225,1),(250,-2),(283,1)]
def choose (n k : Nat) : Nat :=
  if n < k then 0 else
    (List.range (min k (n-k))).foldl (fun c i => c*(n-i)/(i+1)) 1
def coeff (k : Nat) : Int :=
  terms.foldl (fun s (j,c) =>
    if j ≤ k then s + c * Int.ofNat (choose (352-j) (k-j)) else s) 0
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem coefficient_nonnegative :
    (List.range 353).all (fun k => decide (0 ≤ coeff k)) = true := by decide
theorem constant_coefficient : coeff 0=1 := by decide
-- sqrt(2)/pi is between 11/25 and 23/50 using 157/50<pi<22/7.
theorem sqrt_ratio_lower : (2:Nat)*25^2*7^2 > 11^2*22^2 := by decide
theorem sqrt_ratio_upper : (2:Nat)*50^4 < 23^2*157^2 := by decide
-- First J0 node: |U|^2 > 3/2, I_+=1.
theorem first_lobe_margin : (2:Nat)*36 < 3*25 := by decide
-- (14/25)^2/(3/2)+(23/25)^2/(21/11) < (5/6)^2.
theorem later_lobe_margin :
  (36:Nat)*(14^2*2*21+23^2*11*3) < 25*25^2*3*21 := by decide
-- B >= 2*pi/sqrt(11) > 5/3, since pi>3.
theorem normalization_margin : (36:Nat)*9 > 25*11 := by decide
#print axioms sqrt_ratio_lower
#print axioms sqrt_ratio_upper
#print axioms first_lobe_margin
#print axioms later_lobe_margin
#print axioms normalization_margin
#print axioms coefficient_nonnegative
#print axioms constant_coefficient
end MixedSlope51
