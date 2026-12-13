import Std

namespace ToughAttachment22

-- All declarations below are scalar consequences of the graph/counting
-- identities proved in the manuscript, not end-to-end graph formalization.

theorem bridgeLocalizes (a b c r doubles : Int)
    (hr : 1 <= r) (hd : 0 <= doubles)
    (h : c <= a*b-(r-1)-doubles) (w : a*b < c+1) : r = 1 := by
  omega

theorem rootGluing (k size hit rcomp detached : Int)
    (hdet : detached <= k*size-hit) (hcomp : rcomp <= hit) :
    detached+rcomp <= k*size := by omega

theorem effectiveRoot (k s u c ext j : Int)
    (h : c+ext = k*(s+u)) (hj : ext-k*u <= j)
    (hc : c <= k*s-j) : c = k*s-j := by
  simp only [Int.mul_add] at h
  omega

theorem attachmentBound (m d D neighbors s r hdeg p gap : Int)
    (hp : p <= d*(2*m-D)-neighbors)
    (hg : gap <= p-d) (hr : r <= gap+s) (hD : hdeg+s = D-d) :
    hdeg+r <= D+d*(2*m-2-D)-neighbors := by
  simp only [Int.mul_sub] at *
  omega

theorem degreeQuadratic (m d D : Int)
    (hd : 1 <= d) (hD : d <= D) :
    D+d*(2*m-2-2*D) <= d*(2*m-1-2*d) := by
  have h : 0 <= (2*d-1)*(D-d) := Int.mul_nonneg (by omega) (by omega)
  simp only [Int.mul_sub, Int.sub_mul, Int.mul_one, Int.one_mul] at *
  have h1 : d*(2*D)=2*(d*D) := by rw [Int.mul_left_comm]
  have h2 : d*(2*d)=2*(d*d) := by rw [Int.mul_left_comm]
  have h3 : 2*d*D=2*(d*D) := by rw [Int.mul_assoc]
  have h4 : 2*d*d=2*(d*d) := by rw [Int.mul_assoc]
  omega

theorem quadraticMaximum (x d : Int) :
    8*(d*(x-2*d)) <= x*x := by
  have h : 0 <= (x-4*d)*(x-4*d) := by
    by_cases h0 : 0 <= x-4*d
    · exact Int.mul_nonneg h0 h0
    · have h1 : x-4*d <= 0 := by omega
      exact Int.mul_nonneg_of_nonpos_of_nonpos h1 h1
  simp only [Int.mul_sub, Int.sub_mul, Int.mul_one, Int.one_mul] at *
  have h1 : x*(4*d)=4*(x*d) := Int.mul_left_comm x 4 d
  have h2 : (4*d)*x=4*(d*x) := Int.mul_assoc 4 d x
  have h3 : (4*d)*(4*d)=16*(d*d) := by
    rw [Int.mul_assoc, Int.mul_left_comm d 4 d, ← Int.mul_assoc, ← Int.mul_assoc]
    rw [Int.mul_assoc]
    rfl
  have h4 : d*(2*d)=2*(d*d) := Int.mul_left_comm d 2 d
  have h5 : d*x=x*d := Int.mul_comm d x
  omega

theorem omittedVertex (B bv M r d ell : Int)
    (hM : M<=B-1) (ht : M-r+1=B-bv) (hd : d+r>=bv+ell) :
    r<=bv ∧ d>=ell := by omega

theorem fourCore (bw bi r : Int)
    (hw : 1<=bw) (hr : r<=bi) (ht : r+1=bw+bi) :
    bw=1 ∧ r=bi := by omega

theorem nearTightPeeling (a n c merged c' : Int)
    (h : c = a*n) (hc : c'<=a*(n-1))
    (hr : c'=c-merged+1) (hm : merged<=a+1) :
    merged=a+1 ∧ c'=a*(n-1) := by
  simp only [Int.mul_sub, Int.mul_one] at *
  omega

end ToughAttachment22
#print axioms ToughAttachment22.bridgeLocalizes
#print axioms ToughAttachment22.rootGluing
#print axioms ToughAttachment22.effectiveRoot
#print axioms ToughAttachment22.attachmentBound
#print axioms ToughAttachment22.degreeQuadratic
#print axioms ToughAttachment22.quadraticMaximum
#print axioms ToughAttachment22.omittedVertex
#print axioms ToughAttachment22.fourCore
#print axioms ToughAttachment22.nearTightPeeling
