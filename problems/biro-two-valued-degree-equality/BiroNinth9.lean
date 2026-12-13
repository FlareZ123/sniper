import Std
namespace BiroNinth9
theorem parameterRanges (e w h t i : Int)
    (hw : 0 ≤ w) (he : 4*w+6 < e)
    (hh : h=2*e-w) (ht : t=4*h+e)
    (hi : 0 ≤ i) (hie : i < e) :
    t+1 < 5*h+i ∧ 5*h+i < 2*t ∧
    t+1 < 6*h+i ∧ 6*h+i < 2*t ∧
    t+1 < 9*h+i ∧ 9*h+i < 3*t ∧
    t+1 < 5*h+3*e ∧ 5*h+3*e < 2*t := by omega
theorem ninthResonance (e w h t p g i j : Int)
    (hw : 0 ≤ w) (he : 4*w+6 < e)
    (hh : h=2*e-w) (ht : t=4*h+e)
    (hg : 1 ≤ g) (hp : p=g*t+1)
    (hi : 0 ≤ i) (hie : i < e) (hj : 1 ≤ j)
    (hm : 9*h+i=j*p) : i=w+1 ∨ i=w+2 := by
  have hr := parameterRanges e w h t i hw he hh ht hi hie
  have htpos : 0 < t := by omega
  have heq0 : j*p = (g*j)*t+j := by
    rw [hp, Int.mul_add, Int.mul_one, ← Int.mul_assoc, Int.mul_comm j g]
  have hgj : 1 ≤ g*j := by
    have := Int.mul_le_mul_of_nonneg_right hg (show 0 ≤ j by omega)
    omega
  have hlow : 1 < g*j := by
    by_cases hz : g*j ≤ 1
    · have hJ : j ≤ g*j := by
        have := Int.mul_le_mul_of_nonneg_right hg (show 0 ≤ j by omega)
        omega
      have heq : g*j=1 := by omega
      have hjs : j=1 := by omega
      rw [heq, Int.one_mul] at heq0
      omega
    · omega
  have hhigh : g*j < 3 := by
    by_cases hz : 3 ≤ g*j
    · have hm1 := Int.mul_le_mul_of_nonneg_right hz (show 0 ≤ t by omega)
      omega
    · omega
  have hgje : g*j=2 := by omega
  have hJ : j ≤ g*j := by
    have := Int.mul_le_mul_of_nonneg_right hg (show 0 ≤ j by omega)
    omega
  have hjv : j=1 ∨ j=2 := by omega
  rw [hgje] at heq0
  have hi' : i=w+j := by omega
  omega
theorem lowSplit (e w k qA d : Int)
    (hw : 0 ≤ w) (he : 4*w+6 < e)
    (_hk : 0 ≤ k) (_hke : k < e) (hq : 2*qA=4*e+w-3*k)
    (hqe : e ≤ qA) (hd : 0 ≤ d) (hdw : d ≤ w+2) :
    3*k ≤ 2*e+w ∧ k+d < e ∧ 9*k < 9*e-4*w+1 ∧ 5*d < 9*e-4*w+1 := by omega
theorem highSplit (e w k qA qR d : Int)
    (hw : 0 ≤ w) (he : 4*w+6 < e)
    (hke : e ≤ k) (hqA : 2*qA=4*e+w-3*k)
    (hqR : 2*qR=2*e+w-k) (ha : 0 ≤ qA) (_hr : 0 ≤ qR)
    (hd : 0 ≤ d) (hdw : d ≤ w+2) :
    qA+d < e ∧ qR+d < e ∧
    9*qA < 9*e-4*w+1 ∧ 9*qR < 9*e-4*w+1 ∧
    6*d < 9*e-4*w+1 := by omega
theorem highImpossible (e w k qA qR d : Int)
    (hw : 0 ≤ w) (he : 4*w+6 < e)
    (hqA : 2*qA=4*e+w-3*k) (hqR : 2*qR=2*e+w-k)
    (hd : d ≤ w+2) (ha : 9*qA=5*d) (hr : 9*qR=6*d) : False := by omega
theorem lowSmall (e w k d eps : Int)
    (hw : 0 ≤ w) (he : 4*w+6 < e)
    (hk : 0 ≤ k) (hd : d ≤ w+2) (hdeg : 9*k=5*d)
    (heps : 0 ≤ eps) (heps1 : eps ≤ 1) :
    k+w+2 < e-w ∧ w+2 < e-w ∧ 0 < 4*e+w-5*k+4*eps := by omega
theorem zeroDegree (e w eps m r v : Int)
    (hw : 0 ≤ w) (he : 4*w+6 < e) (heps : 0 ≤ eps) (heps1 : eps ≤ 1)
    (hm : m=e-w-eps) (hr : 2*r=2*e-w) (hv : v=r-m) :
    0 < m ∧ 0 ≤ v ∧ v < m ∧ 2*v=w+2*eps := by omega
theorem ratioBound (e w t d : Int)
    (ht : t=9*e-4*w) (hd : d=7*e-3*w) (he : e≤4*w+6) :
    25*t-6 ≤ 32*d := by omega
end BiroNinth9
#print axioms BiroNinth9.parameterRanges
#print axioms BiroNinth9.ninthResonance
#print axioms BiroNinth9.lowSplit
#print axioms BiroNinth9.highSplit
#print axioms BiroNinth9.highImpossible
#print axioms BiroNinth9.lowSmall
#print axioms BiroNinth9.zeroDegree
#print axioms BiroNinth9.ratioBound
