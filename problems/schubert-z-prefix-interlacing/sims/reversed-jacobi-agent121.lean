import Std
import Lean

/- Arithmetic cores of the reversed-Jacobi connection proof.
   These identities are cross-multiplied over the integers and do not
   assert the analytic root/interlacing conclusions. -/

theorem connection_numerator (j d r : Int) :
  (2*d-4*r+5)*j*(2*j+2*r+3)*(d-r+1)*(2*r-3)*(2*(d+j)+8-2*r)
  + (2*d-4*r+5)*2*r*(j+3)*(2*(d+j)+5-2*r)*(j+r)*(2*d+5-2*r)
  - (d-2*r+4)*2*r*(2*j+2*r+3)*(2*(d+j)+5-2*r)*(d-r+1)*(2*j+3)
  = (d-2*r+1)*(j+r)*(2*j+3)*(2*d+5-2*r)*(2*r-3)*(2*(d+j)+8-2*r) := by
  grind

theorem gosper_numerator (d r : Int) :
  -(2*d-4*r+1)*(2*r-1)*(2*d+3-2*r)
    + 4*r*(2*d-4*r+5)*(d-r+1) = (2*d+1)*(2*d+3) := by
  grind

theorem column_factor_comparison (j d a : Int) (h : 2*a <= d) :
  (2*j+2+2*a)*(2*(d+j)+6-2*a)
  <= (2*j+5+2*a)*(2*(d+j)+3-2*a) := by
  grind

theorem terminal_gosper_factor (d m : Int) (_hd : 0 < d)
    (hm : 0 < m) (hlo : 2*m <= d) (hhi : d <= 2*m+1) :
    0 < 2*d-4*(m+1)+5 ∧ 0 < d-(m+1)+1 ∧ m+1 <= d := by
  omega

theorem positive_quadratic_pair (a b : Rat) : 2*a*b <= a*a+b*b := by
  have h : 0 <= (a-b)*(a-b) := by
    by_cases hab : 0 <= a-b
    · exact Rat.mul_nonneg hab hab
    · have hba : 0 <= b-a := by grind
      have hs := Rat.mul_nonneg hba hba
      grind
  grind

#print axioms connection_numerator
#print axioms gosper_numerator
#print axioms column_factor_comparison
#print axioms terminal_gosper_factor
#print axioms positive_quadratic_pair

/-- Exact coefficient DP for a prescribed set of positive cut times. -/
def fixedStep (n : Nat) (cuts : List Nat) (j : Nat) (a : List (List Nat)) : List (List Nat) :=
  (List.range (n+2)).map fun h =>
    (List.range (n/2+1)).map fun k =>
      if h > min j (n-j) || (h == 0 && cuts.contains j) then 0 else
      (a[h]?.getD [])[k]?.getD 0 + (a[h+1]?.getD [])[k]?.getD 0 +
        (if h > 0 && k > 0 then (a[h-1]?.getD [])[k-1]?.getD 0 else 0)

def fixedGamma (n : Nat) (cuts : List Nat) : List Nat :=
  let init := (List.range (n+2)).map (fun h =>
    (List.range (n/2+1)).map (fun k => if h == 0 && k == 0 then 1 else 0))
  let out := (List.range n).foldl (fun a j => fixedStep n cuts (j+1) a) init
  out.head!

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem rank12_fixed_cut_coeffs :
  fixedGamma 12 [1,6,11] = [0,1,65,850,2490,1690,107] ∧
  fixedGamma 12 [6] = [0,36,705,3710,5880,2472,107] ∧
  fixedGamma 12 [] = [1,66,990,4620,6930,2772,132] := by
  decide

def deriv (p : List Int) : List Int :=
  (p.zipIdx).tail.map (fun (c,i) => c * (i : Int))

-- If p has degree d, this is 11^d p(-1/11).
def scaledEval (p : List Int) : Int :=
  p.zipIdx.foldl (fun acc (c,i) => acc + c * (-1 : Int)^i * 11^(p.length-1-i)) 0

-- Mixture including the empty placement with weight 1.
def mixed : List Int := [1,2116,52490,402620,923430,548872,32232]

set_option maxHeartbeats 0 in
theorem mixed_laguerre_violation :
  scaledEval (deriv mixed)^2 - scaledEval mixed * scaledEval (deriv (deriv mixed))
    = -273162578474564 := by decide

#print axioms rank12_fixed_cut_coeffs
#print axioms mixed_laguerre_violation
