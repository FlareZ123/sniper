import Lean

namespace PaletteRetainedPairs36

-- All corrections are signed integers; outside the Lovasz test set they are 0.
theorem pairPartial (a b : Int) (ha : -1 <= a) (hb : -1 <= b) :
    -1 <= a + b + (if a = -1 ∧ b = -1 then 2 else 0) := by
  split <;> omega

theorem pairFull (a b : Int) (ha : a = -1 ∨ a = 1)
    (hb : b = -1 ∨ b = 1) :
    0 <= a + b + (if a = -1 ∧ b = -1 then 2 else 0) := by
  rcases ha with h | h <;> rcases hb with i | i <;> simp [h, i]

theorem baselineParity (p d s r eps units a m j : Int)
    (hd : d = s + r) (hr : r = 2*m + units)
    (he : eps = 2*p - d + 4*j) (ha : 2*a = s - eps - units) :
    p - s + a = m - 2*j := by omega

theorem restoredSpin (s r eps units a b z : Int)
    (ha : 2*a = s - eps - units) :
    s - 2*(a+b+z) + (2*(b+z)-units) = eps := by omega

theorem redDegree (r m units b z : Int) (hr : r = 2*m + units) :
    2*(m+b+z)-r = 2*(b+z)-units := by omega

theorem inheritedBound (r m units h b z fixed : Int)
    (hr : r = 2*m + units) (hs : 0 <= units)
    (hb : 0 <= b ∧ b <= units) (hh : 0 <= h)
    (hz : -(m-h) <= z ∧ z <= m-h)
    (hf : -h <= fixed ∧ fixed <= h) :
    -(r-h) <= 2*(b+z)-units-fixed ∧
      2*(b+z)-units-fixed <= r-h := by omega

theorem tokenDegree (a t units b x y degree : Int)
    (he : degree + x + t-y + units-b = a+t+units) :
    degree = a+b+y-x := by omega

theorem tokenBound (x y : Int) (hx : 0 <= x) (hy : 0 <= y) :
    -(x+y) <= y-x ∧ y-x <= x+y := by omega

theorem hubParity (K x y u paired : Int) :
    (K-(x+y)+u) % 2 = (K + (y-x+u+2*paired)) % 2 := by omega

theorem partialBudget (o m k b lambda eta : Int)
    (h : o-m+2*k+b <= lambda+1)
    (hd : 2*eta >= lambda-2-(o-m+2*k+b))
    (he : eta % 2 = 0) : 0 <= eta := by omega

theorem fullBudget (o m k b eta : Int)
    (h : o-2*m+2*k+b <= 3)
    (hd : 2*eta >= -(o-2*m+2*k+b))
    (he : eta % 2 = 0) : 0 <= eta := by omega

theorem bicliqueBudget (q : Int) (hq : 3 <= q) :
    2*q-q <= q+1 ∧ 2*q-2*q <= 3 := by omega

-- Virtual sign and subtree parity are coupled, not frozen.
theorem adaptiveHub (K z spare bpair qW x other child parent : Int)
    (hp : (bpair + x) % 2 = qW % 2)
    (hd : (parent + child) % 2 = (z + spare + bpair + other) % 2)
    (hc : child = x + other) :
    (K + z + spare + parent) % 2 = (K + qW) % 2 := by omega

theorem adaptiveRoot (K z spare bpair qW x other child bC : Int)
    (hp : (bpair + x) % 2 = qW % 2)
    (hd : (bC + child) % 2 = (z + spare + bpair + other) % 2)
    (hc : child = x + other) :
    (K + z + spare) % 2 = (K + qW + bC) % 2 := by omega

theorem singletonRoot (P J A z : Int)
    (hj : 0 <= J ∧ J <= P) (ha : -J <= A ∧ A <= J)
    (hpar : A % 2 = J % 2) (hz : -1 <= z ∧ z <= 1)
    (hp : (A+z) % 2 = P % 2) :
    -P <= A+z ∧ A+z <= P := by omega

theorem singletonInheritedPositive (P J A fixed : Int)
    (hj : 0 <= J ∧ J <= P-1) (ha : -J <= A ∧ A <= J)
    (hpar : A % 2 = J % 2) (hp : A % 2 = P % 2)
    (hf : fixed = -1 ∨ fixed = 1) :
    -(P-1) <= A-fixed ∧ A-fixed <= P-1 ∧
      (A-fixed) % 2 = (P-1) % 2 := by omega

theorem singletonInheritedNegative (P J A : Int)
    (hj : 0 <= J ∧ J <= P) (ha : -J <= A ∧ A <= J)
    (hp : A % 2 = P % 2) :
    -P <= A ∧ A <= P ∧ A % 2 = P % 2 := by omega

theorem generalBudget (u cut k b lam eta : Int)
    (h : u+cut+2*k+b <= lam+1)
    (hd : 2*eta >= lam-2-(u+cut+2*k+b))
    (he : eta % 2 = 0) : 0 <= eta := by omega

theorem singletonRedChoice (P A : Int) (h : -P <= A ∧ A <= P)
    (hp : A % 2 = P % 2) : ∃ t : Int, 0 <= t ∧ t <= P ∧ 2*t-P = A := by
  refine ⟨(P+A)/2, ?_⟩
  omega

#print axioms pairPartial
#print axioms pairFull
#print axioms baselineParity
#print axioms restoredSpin
#print axioms redDegree
#print axioms inheritedBound
#print axioms tokenDegree
#print axioms tokenBound
#print axioms hubParity
#print axioms partialBudget
#print axioms fullBudget
#print axioms bicliqueBudget
#print axioms adaptiveHub
#print axioms adaptiveRoot
#print axioms singletonRoot
#print axioms singletonInheritedPositive
#print axioms singletonInheritedNegative
#print axioms generalBudget
#print axioms singletonRedChoice
end PaletteRetainedPairs36
