import Std

namespace NearHookResidues3

-- The degree-preserving single-factor replacement.
theorem pair_identity (t k i j : Int) :
    (t+i)*(t+j) = (t+k)*(t+(i+j-k))+(i-k)*(j-k) := by grind

-- The two Euclidean remainder words have exactly the desired residues.
theorem pair_quotient (k a : Int) :
    (0-k)*(k-a-k)=k*a := by grind

theorem pair_remainder (k b : Int) :
    (k-b-k)*(k-1-k)=b := by grind

theorem carry_identity (k q a b : Int) :
    q*(0-k)*(0-k)+(0-k)*(k-a-k)+(k-b-k)*(k-1-k) =
      q*k*k+a*k+b := by grind

-- Clearing the denominator k, the rounding loss is between 0 and k-1.
theorem carry_loss (k b : Int) (hk : 1 ≤ k) (hb : 1 ≤ b) (hbk : b < k) :
    0 ≤ b+k*(k-b-1) ∧ b+k*(k-b-1) ≤ k*(k-1) := by
  have h1 : 0 ≤ k*(k-b-1) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ b*(k-1) := Int.mul_nonneg (by omega) (by omega)
  grind

-- Two cases of residue zero (there is no forbidden shift r).
theorem zero_asymmetric (r s : Int) : (r-1)*s+1*s=r*s := by grind

theorem zero_symmetric (r : Int) : (r-1)*(r-1)+2*(r-1)+1=r*r := by grind

-- The leading two coefficient equations of the exact rising-word sum.
theorem high_recurrence (r s : Int) :
    r*r-(r+s)*(r+s+1)-(s+1)*(s+1) = -(2*s+1)*(r+s+1) := by grind

theorem mean_ratio (r s : Int) (hr : 2 ≤ r) (hs : 2 ≤ s) :
    (r-1)*(s-1)*(r+s-1) ≤ r*s*(r+s-2) := by
  have h1 : 0 ≤ (s-1)*((r-1)*(r+s-1)) := Int.mul_nonneg (by omega)
    (Int.mul_nonneg (by omega) (by omega))
  have h2 : 0 ≤ (s-1)*(s-1) := Int.mul_nonneg (by omega) (by omega)
  have h3 : 0 ≤ r*(r+s-2) := Int.mul_nonneg (by omega) (by omega)
  grind

-- The lower constant-budget polynomial after r=x+3.
theorem lower_margin_identity (x : Int) :
    5*(x+6)*(x+5)*(x+4)-144*(x+3)-6*(x+2)*(x+1) =
      5*x*x*x+69*x*x+208*x+156 := by grind

theorem lower_margin (x : Int) (hx : 0 ≤ x) :
    0 < 5*(x+6)*(x+5)*(x+4)-144*(x+3)-6*(x+2)*(x+1) := by
  rw [lower_margin_identity]
  have h2 : 0 ≤ x*x := Int.mul_nonneg hx hx
  have h3 : 0 ≤ x*x*x := Int.mul_nonneg h2 hx
  grind

-- The upper cap budget after r=x+6, s=y+3.
theorem upper_margin_identity (x y : Int) :
    (x+5)*(3*(x+6)+4*(y+3)-20)-4*(y+3)-16-(x+6)-16 =
      3*x*x+4*x*y+24*x+16*y := by grind

theorem upper_margin (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    16 ≤ (x+5)*(3*(x+6)+4*(y+3)-20)-4*(y+3)-16-(x+6) := by
  have h := upper_margin_identity x y
  have h2 : 0 ≤ x*x := Int.mul_nonneg hx hx
  have h3 : 0 ≤ x*y := Int.mul_nonneg hx hy
  grind

-- Closed s=2 residual: the last scalar factor has nonnegative slack.
theorem two_tail_slack (r : Int) (hr : 3 ≤ r) :
    0 < (r-1)*(2*r*r*r-r*r+15*r-18) := by
  have h1 : 0 < r*r := Int.mul_pos (by omega) (by omega)
  have h2 : 0 < r*r*(2*r-1) := Int.mul_pos h1 (by omega)
  have h3 : 0 < (r-1)*(2*r*r*r-r*r+15*r-18) := Int.mul_pos (by omega) (by grind)
  exact h3

end NearHookResidues3

#print axioms NearHookResidues3.pair_identity
#print axioms NearHookResidues3.carry_identity
#print axioms NearHookResidues3.carry_loss
#print axioms NearHookResidues3.high_recurrence
#print axioms NearHookResidues3.mean_ratio
#print axioms NearHookResidues3.lower_margin
#print axioms NearHookResidues3.upper_margin
#print axioms NearHookResidues3.two_tail_slack
