import Std
open Lean.Grind

namespace AUOddLattice81

-- The even/odd decomposition of the numerator and denominator makes the
-- rational-map Wronskian the square of a two-by-two lattice determinant.
theorem wronskianSquare {K : Type} [CommRing K] (hc : (1:K)+1=0)
    (x a b c d : K) :
    (a*a+x*b*b)*(d*d)+(c*c+x*d*d)*(b*b) = (a*d+b*c)^2 := by
  have hz : ∀ z : K, z+z=0 := by
    intro z
    have hh := congrArg (fun y : K => z*y) hc
    grind
  grind

-- If the two residuals have the ratio sqrt(lambda), the even/odd
-- decomposition f=g^2+X*k^2 supplies both generators of the next lattice.
theorem nextLatticeResidues {K : Type} [CommRing K] (hc : (1:K)+1=0)
    (x s g k u v : K) (hs : s*s=x) (hg : g=s*k) (hu : u=s*v) :
    k*u+g*v=0 ∧ g*u+x*k*v=0 := by
  have hz : ∀ z : K, z+z=0 := by
    intro z
    have hh := congrArg (fun y : K => z*y) hc
    grind
  grind

-- The determinant of the basis-change matrix is exactly the defining
-- polynomial; this checks its effect on the interpolation-lattice index.
theorem nextLatticeDeterminant {K : Type} [CommRing K] (hc : (1:K)+1=0)
    (x g k a b c d : K) :
    (k*a+g*b)*(g*c+x*k*d)+(g*a+x*k*b)*(k*c+g*d) =
      (g*g+x*k*k)*(a*d+b*c) := by
  have hz : ∀ z : K, z+z=0 := by
    intro z
    have hh := congrArg (fun y : K => z*y) hc
    grind
  grind

-- A balanced degree after an even-order Frobenius lift must be divisible
-- by the full 2-primary factor p of the order. For odd d and odd residual
-- order s, the purported balanced degree cannot have that divisibility.
theorem oddDegreeBalancedImpossible (d s p q : Nat)
    (hp : 0<p) (hd : d%2=1) (hs : s%2=1)
    (h : 2*(p*q)=d*(p*s)) : False := by
  have hh : p*(2*q)=p*(d*s) := by
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h
  have h2 : 2*q=d*s := Nat.eq_of_mul_eq_mul_left hp hh
  have hmod := congrArg (fun z : Nat => z%2) h2
  simp [Nat.mul_mod, hd, hs] at hmod

-- In the odd-m, odd-d case the original two row-reduced degrees differ
-- by one. The two next-lattice generators have exactly the same degree.
theorem nextLatticeBalance (d m s hi lo R : Nat)
    (hd : d=2*s+1) (hhi : 2*hi=d*m+1)
    (hlo : 2*lo+1=d*m) (hR : 2*R=d*(m+1)) :
    s+hi=R ∧ s+1+lo=R := by
  rw [Nat.mul_succ] at hR
  omega

-- The numerator/denominator degree forced by the dimension of the
-- boundary projection: min(d,dim ker)=d-1 implies dim ker=d-1.
theorem projectedKernelDegree (d e r k : Nat) (hd : 1<d)
    (hk : k+r=d*e) (hproj : min d k=d-1) :
    k=d-1 ∧ r=d*e-(d-1) := by
  have hkd : k<d := by
    by_cases h : k<d
    · exact h
    · have h' : d≤k := by omega
      rw [Nat.min_eq_left h'] at hproj
      omega
  rw [Nat.min_eq_right (by omega)] at hproj
  omega

-- Exact degree budget for the Wronskian. A nonzero polynomial of degree
-- at most 2*r-2 divisible by a monic polynomial of that degree is a
-- scalar multiple; the only nonzero binary scalar is one.
theorem wronskianDegreeBudget (d e r : Nat) (he : 1<e)
    (hr : r=d*(e-1)+1) : 2*r-2=d*(2*e-2) := by
  have h : 2*e-2=2*(e-1) := by omega
  rw [hr,h]
  have heq : d*(2*(e-1))=2*(d*(e-1)) := by
    simp [Nat.mul_assoc, Nat.mul_comm]
  rw [heq]
  omega

#print axioms wronskianSquare
#print axioms nextLatticeResidues
#print axioms nextLatticeDeterminant
#print axioms oddDegreeBalancedImpossible
#print axioms nextLatticeBalance
#print axioms projectedKernelDegree
#print axioms wronskianDegreeBudget
end AUOddLattice81
