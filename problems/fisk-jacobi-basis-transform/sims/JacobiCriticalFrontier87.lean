import Std

namespace JacobiCriticalFrontier87

-- Twice the real coefficient multiplying -i/2 in the first exponential
-- correction for the m-th derivative of 1F2(a;1,1;-t^2/4).
def correction (v m : Int) : Int :=
  3*(v-m)*(v-m-1)+2*(3+4*m)*(v-m)+(1+2*m)*(1+2*m)

theorem shifted_correction (v m : Int) :
    correction v m - correction v 0 = 2*m*v-m*(m-1) := by
  simp [correction]
  grind

-- Use V = (2a-3), i.e. twice the oscillatory exponent, to avoid fractions.
-- The first correction of the normal-ordered operator has cancellation
-- of all quadratic powers of the filter index j.
theorem first_correction_cancel (A B j : Int) :
    2*j*(A-3) - 2*j*(2*j-1) + 2*j*(B+2*j-2) =
      2*j*(A+B-4) := by grind

-- Elementary polynomial-coefficient upper bound after differentiating in
-- each variable at most once: (j+k+1) <= (j+1)(k+1).
theorem separate_majorant (j k : Nat) : j+k+1 ≤ (j+1)*(k+1) := by grind

-- Exact bound for tails with |U| <= 11/10, |V| <= 20.
-- Rational arithmetic only, matching the companion integer certificate.
def fact (n : Nat) : Nat := (List.range n).foldl (fun x k => x*(k+1)) 1
-- Clear the common denominator den^(L+1)*((L+1)!)^2.
def scaledTerm (num den L n : Nat) : Nat :=
  (n+1)^3*num^n*den^(L+1-n)*(fact (L+1)/fact n)^2
def scaledRem (num den L : Nat) : Nat := 2*scaledTerm num den L (L+1)
def scaledSum (num den L : Nat) : Nat :=
  ((List.range (L+1)).foldl (fun r n => r+scaledTerm num den L n) 0) + scaledRem num den L
def scale (den L : Nat) : Nat := den^(L+1)*fact (L+1)^2

theorem geometric_ratio_U : 2*(11 : Nat)*17^3 < 10*16^5 := by decide
theorem geometric_ratio_V : 2*(20 : Nat)*35^3 < 34^5 := by decide

theorem omitted_jet_tail :
    10^14*(scaledRem 11 10 14 * scaledSum 20 1 32 +
      scaledRem 20 1 32 * scaledSum 11 10 14) < scale 10 14 * scale 1 32 := by decide

theorem product_tail_margin :
    10^7*(4*(10 : Nat)^14 + 2) < (10 : Nat)^28 := by decide

-- Values below the certified lower edge b=53/50 already violate ab>1
-- throughout the contiguous a range.
theorem lower_edge_product : (187 : Nat)*53 < 200*50 := by decide

#print axioms shifted_correction
#print axioms first_correction_cancel
#print axioms separate_majorant
#print axioms geometric_ratio_U
#print axioms geometric_ratio_V
#print axioms omitted_jet_tail
#print axioms product_tail_margin
#print axioms lower_edge_product
end JacobiCriticalFrontier87
