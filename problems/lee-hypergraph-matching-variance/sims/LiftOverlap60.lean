import Std

namespace LiftOverlap60

-- The exact off-diagonal covariance numerator, before division by N-1.
theorem covariance_cross_cleared (n a b c d : Rat) :
    n*n*n*a*b*c*d - (n-1)*n*n*a*b*c*d = n*n*a*b*c*d := by grind

-- After incorporating the diagonal finite-population correction, the local
-- standardized off-diagonal covariance squared is the product of two odds products.
theorem overlap_corr_cleared (x y u v : Rat) :
    (x*y*u*v)^2 * ((1-x)*(1-y)*(1-u)*(1-v)) =
      (x*(1-x)*y*(1-y)) * (u*(1-u)*v*(1-v)) * (x*y*u*v) := by grind

-- Categorical covariance times the precision matrix, represented by
-- the i=j and i!=j scalar cases, with sum_j p_j=1-p0.
theorem categorical_inverse_diag (p p0 : Rat) :
    p0*(1-p)+p*(1-(1-p0)) = p0 := by grind
theorem categorical_inverse_offdiag (p p0 : Rat) :
    -p0*p+p*(1-(1-p0)) = 0 := by grind

-- Sherman--Morrison determinant factorization for two nonzero categories.
theorem categorical_det2 (p q : Rat) :
    (p-p^2)*(q-q^2)-(p*q)^2 = p*q*(1-p-q) := by grind

-- The incidence multiplicity removes exactly (k-1) copies of the shared
-- edge overlap coordinates from the product of local table dimensions.
theorem dimension_identity (m v d k : Int) (h : v*d=k*m) :
    v*d*d-(k-1)*m=m+v*d*(d-1) := by grind

-- Exact entropy coefficient: the local mutual-information loss factor
-- (k-1)(1+eta)/k leaves at least 1/(2k) if eta<=1/(2(k-1)).
theorem entropy_gap_cleared (k eta : Rat) (h : 2*(k-1)*eta <= 1) :
    1 <= 2*(k-(k-1)*(1+eta)) := by grind

-- Uniform edge tangent curvature on [0, 1/(2k)], denominator cleared.
theorem curvature_cleared (k x : Rat) (h : 2*k*x<=1) :
    2*(k*x-1) <= -4*x*(1-x) := by
  have hs : 0 <= (2*x-1)^2 := by
    by_cases hx : 0 <= 2*x-1
    · exact Rat.pow_nonneg hx
    · have h' : 0 <= -(2*x-1) := by grind
      have hh : 0 <= (-(2*x-1))^2 := Rat.pow_nonneg h'
      have he : (-(2*x-1))^2=(2*x-1)^2 := by grind
      rwa [he] at hh
  grind

-- A finite literal permutation lift of a triangle: base edge e contains
-- base vertices e and (e+1)%3; N=2.  Six independent incidence swaps.
def image (bits e port j : Nat) : Nat :=
  let v := if port=0 then e else (e+1)%3
  2*v+((j+(bits/2^(2*e+port))%2)%2)

def lifted (bits t : Nat) : List Nat :=
  [image bits (t/2) 0 (t%2), image bits (t/2) 1 (t%2)]

def selected (mask : Nat) : List Nat := (List.range 6).filter fun t => (mask/2^t)%2=1

def disjoint (a b : List Nat) : Bool := !a.any (fun x => b.contains x)

def isMatching (bits mask : Nat) : Bool :=
  (selected mask).all fun a => (selected mask).all fun b => a==b || disjoint (lifted bits a) (lifted bits b)

def countVec (mask : Nat) : List Nat :=
  (List.range 3).map fun e => ((mask/2^(2*e))%2)+((mask/2^(2*e+1))%2)

def count (bits : Nat) (m : List Nat) : Nat :=
  ((List.range 64).filter fun mask => isMatching bits mask && countVec mask == m).length

def allCounts (m : List Nat) : List Nat := (List.range 64).map fun bits => count bits m

def sumCross (m n : List Nat) : Nat :=
  ((allCounts m).zip (allCounts n)).foldl (fun a z => a+z.1*z.2) 0

-- There are two isomorphism types of lifts; the all-one matching count
-- fluctuates. The second moment is not incorrectly set equal to the first squared.
theorem triangle_lift_first : (allCounts [1,1,1]).sum = 64 := by decide
theorem triangle_lift_second : sumCross [1,1,1] [1,1,1] = 128 := by decide
theorem triangle_lift_cross : sumCross [1,1,1] [1,1,0] = 128 := by decide

end LiftOverlap60
#print axioms LiftOverlap60.covariance_cross_cleared
#print axioms LiftOverlap60.overlap_corr_cleared
#print axioms LiftOverlap60.categorical_inverse_diag
#print axioms LiftOverlap60.categorical_inverse_offdiag
#print axioms LiftOverlap60.categorical_det2
#print axioms LiftOverlap60.dimension_identity
#print axioms LiftOverlap60.entropy_gap_cleared
#print axioms LiftOverlap60.curvature_cleared
#print axioms LiftOverlap60.triangle_lift_first
#print axioms LiftOverlap60.triangle_lift_second
#print axioms LiftOverlap60.triangle_lift_cross
