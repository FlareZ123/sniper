import Std

/-! Supporting algebra and rational arithmetic for the periodic three-node
rigidity theorem. The cyclotomic conjugacy, complex triangle geometry, and
coprime-residue inclusion-exclusion are supplied by the accompanying proof;
this file does not claim to formalize them. -/
namespace OrivePeriodic34
open Lean.Grind

theorem discriminantHeron {K : Type} [CommRing K] (a b c u v w : K) :
  let A := u+v+w
  let B := -(u*(b+c)+v*(c+a)+w*(a+b))
  let C := u*b*c+v*c*a+w*a*b
  let x := u*(b-c)
  let y := v*(c-a)
  let z := w*(a-b)
  B^2-4*A*C = x^2+y^2+z^2-2*x*y-2*y*z-2*z*x := by
  dsimp
  grind

theorem heronSquare {K : Type} [CommRing K] (x y z : K) :
  x^2+y^2+z^2-2*x*y-2*y*z-2*z*x = (z-x-y)^2-4*x*y := by grind

-- The square-root relation is derived without assuming real variables.
theorem squareRootTriangle {K : Type} [Field K] (x y z X Y : K)
    (h2 : (2 : K) ≠ 0) (hx : x ≠ 0)
    (hX : X*X = x) (hY : 2*X*Y = z-x-y)
    (hD : (z-x-y)^2-4*x*y=0) :
    Y*Y = y ∧ (X+Y)*(X+Y) = z := by
  have h4x : 4*x ≠ 0 := by
    have hfour : (4 : K) = 2*2 := by grind
    rw [hfour]
    intro h
    rcases Field.of_mul_eq_zero h with h | h
    · rcases Field.of_mul_eq_zero h with h | h <;> contradiction
    · contradiction
  have hrel : (4*x)*(Y*Y-y)=0 := by grind
  have hy : Y*Y=y := by
    rcases Field.of_mul_eq_zero hrel with h | h
    · contradiction
    · grind
  exact ⟨hy, by grind⟩

-- Primitive odd-denominator mean uses 4*n^2*a = n^2+e, |e|<=rad(n)<=n.
-- For n>=5 this puts the mean strictly between 1/6 and 1/3.
theorem oddMeanBounds (n r e a : Rat) (hn : 5 ≤ n)
    (hr : 0 ≤ r) (hrn : r ≤ n) (he1 : -r ≤ e) (he2 : e ≤ r)
    (hmean : 4*n*n*a = n*n+e) : 1 < 6*a ∧ 3*a < 1 := by
  have hn0 : 0 < n := by grind
  have hnn : 0 < n*n := Rat.mul_pos hn0 hn0
  have hmargin : 3*r < n*n := by
    have hpos : 0 < n*(n-3) := Rat.mul_pos hn0 (by grind)
    have heq : n*(n-3) = n*n-3*n := by grind
    rw [heq] at hpos
    grind
  have h1 : 2*(n*n)*(6*a-1) = n*n+3*e := by grind
  have h2 : 4*(n*n)*(1-3*a) = n*n-3*e := by grind
  have hp1 : 0 < 2*(n*n)*(6*a-1) := by rw [h1]; grind
  have hp2 : 0 < 4*(n*n)*(1-3*a) := by rw [h2]; grind
  have hh1 := (Rat.mul_pos_iff_of_pos_left (Rat.mul_pos (by decide : (0:Rat)<2) hnn)).mp hp1
  have hh2 := (Rat.mul_pos_iff_of_pos_left (Rat.mul_pos (by decide : (0:Rat)<4) hnn)).mp hp2
  exact ⟨by grind, by grind⟩

-- The denominator-2m transformation reflects the distance by 1/2.
theorem evenMeanBound (a b : Rat) (h : 2*(a+b)=1) (ha : 1 < 6*a) : 3*b < 1 := by grind

-- Equality of an acute three-angle mean forces each of the three maxima.
theorem averageRigidity (a b c : Rat) (ha : 3*a ≤ 1) (hb : 3*b ≤ 1)
    (hc : 3*c ≤ 1) (hs : a+b+c=1) : 3*a=1 ∧ 3*b=1 ∧ 3*c=1 := by grind

-- For arbitrary rational coordinate angle x in [0,1/2], doubling
-- cannot make the mean exceed 1/3 when doubling permutes the residues.
theorem doublingDistance (x : Rat) (h0 : 0 ≤ x) (h1 : x ≤ 1/2) :
    2*x + min (2*x) (1-2*x) ≤ 1 := by
  by_cases h : 2*x ≤ 1-2*x
  · rw [Rat.min_def, if_pos h]
    grind
  · have h' : 1-2*x ≤ 2*x := by grind
    rw [Rat.min_def, if_neg h]
    grind

-- From the elementary divisor sum (for odd n), where d divides n,
-- the sum of d,2d,...,((n/d-1)/2)d is (n^2/d-d)/8.
theorem oddDivisorTerm (d m n : Rat) (h : n=d*m) (hd : d ≠ 0) :
    8*d*((m-1)/2)*((m+1)/2)/2 = n*n/d-d := by
  rw [h]
  grind

#print axioms discriminantHeron
#print axioms heronSquare
#print axioms squareRootTriangle
#print axioms oddMeanBounds
#print axioms evenMeanBound
#print axioms averageRigidity
#print axioms doublingDistance
#print axioms oddDivisorTerm
end OrivePeriodic34
