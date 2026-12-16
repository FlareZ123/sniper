import Std.Tactic

/- Rational scalar checks for arbitrary endpoint caps. The group-counting,
exchangeable-pair, convexity and asymptotic arguments are in the note. -/
namespace BoundedOverlap62
set_option maxHeartbeats 0
set_option maxRecDepth 10000

/-- The gap at the full-overlap vertex, independent of all hole deficits. -/
theorem driftGap (k m n u iB delta : Rat)
    (h : n*u-iB=(k-n)*delta) :
    (k*(m+n)-m*n)*u-((k-n)*m*u+k*iB)=k*(k-n)*delta := by
  grind

/-- Composition of the two one-sided regressions. -/
theorem regression (k m n z u W zNext iB : Rat) (hk : 0 <= k)
    (hn : n <= k)
    (hW : k*W <= (k-m)*z+m*u)
    (hN : k*zNext <= (k-n)*W+iB) :
    k^2*zNext <= (k-n)*(k-m)*z+(k-n)*m*u+k*iB := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hN hk
  have h2 := Rat.mul_le_mul_of_nonneg_left hW (show 0 <= k-n by grind)
  grind

/-- Multiplicity saturation on the two endpoint classes. -/
theorem tightSizes (a b k e m n p q R : Rat)
    (hm : 0 < m) (hn : 0 < n)
    (hA : R <= m*a) (hB : R <= n*b) (hR : k*e <= R)
    (hp : m*p=k) (hq : n*q=k) (hs : a+b=(p+q)*e) :
    a=p*e /\ b=q*e /\ R=k*e := by
  have hp' : m*(p*e)=k*e := by rw [← Rat.mul_assoc, hp]
  have hq' : n*(q*e)=k*e := by rw [← Rat.mul_assoc, hq]
  have ha : p*e <= a := Rat.le_of_mul_le_mul_left (by rw [hp']; exact Rat.le_trans hR hA) hm
  have hb : q*e <= b := Rat.le_of_mul_le_mul_left (by rw [hq']; exact Rat.le_trans hR hB) hn
  have ha' : a=p*e := by grind
  have hb' : b=q*e := by grind
  refine ⟨ha', hb', Rat.le_antisymm ?_ hR⟩
  rw [ha',hp'] at hA
  exact hA

/-- Eliminate the upper-class moment L from the two convexity bounds. -/
theorem factorialRecurrence (k m n r q M L P : Rat)
    (hk : 0 <= k) (_hm : 0 <= m) (hn : 0 <= n)
    (_hr : 1 <= r) (hrq : r <= q+1) (hq : k=n*q)
    (h1 : n*(r-1)*L <= k*(L-M))
    (h2 : k*(L-M) <= m*((q-r+1)*P-r*M)) :
    (k*n*(r-1)+m*n*r*(q-r+1))*M <= m*n*(q-r+1)^2*P := by
  have hc : 0 <= k-n*(r-1) := by
    have hp := Rat.mul_nonneg hn (show 0 <= q-r+1 by grind)
    grind
  have h3 := Rat.mul_le_mul_of_nonneg_left h2 hc
  have h4 := Rat.mul_le_mul_of_nonneg_left h1 hk
  have h5 : n*(r-1)*k*M <= (k-n*(r-1))*(k*(L-M)) := by grind
  have h6 := Rat.le_trans h5 h3
  have hc' : k-n*(r-1)=n*(q-r+1) := by grind
  rw [hc'] at h6
  have h7 : n*(r-1)*k*M + m*n*r*(q-r+1)*M <=
      m*n*(q-r+1)*(q-r+1)*P := by grind
  have h8 : (q-r+1)^2=(q-r+1)*(q-r+1) := by grind
  rw [h8]
  grind

/-- The gap when the left hole multiplicity is truncated at c. -/
theorem truncatedGap (k M n u iB T tau delta : Rat)
    (h : iB = n*(u+delta)-k*delta) :
    (k*(M+n)-M*n)*u -
      ((k-n)*(M*u-T+k*delta+tau)+k*iB) = (k-n)*(T-tau) := by
  grind

/-- Denominator rounding to the binomial-entropy product. -/
theorem factorialDenominator (p q j : Rat) (h : j <= q) :
    j*(p+q-j) <= p*j+(j+1)*(q-j) := by grind

#print axioms driftGap
#print axioms regression
#print axioms tightSizes
#print axioms factorialRecurrence
#print axioms factorialDenominator
#print axioms truncatedGap
end BoundedOverlap62
