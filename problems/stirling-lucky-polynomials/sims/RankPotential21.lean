import Std

/-! Exact local arithmetic for the rank-denominator potential.
The zero-based rank of a high at physical position p is r.
Its pre-step rational coordinate is p/(q+2*r), with q=2m+1.
No division or floating point enters these lemmas. -/
namespace RankPotential21

theorem oldBefore (q r : Nat) (hr : 1 ≤ r) :
    q + 2 + 2*(r-1) = q+2*r := by omega

theorem oldAfterDen (q r : Nat) :
    q+2+2*(r+1) = (q+2*r)+4 := by omega

-- A surviving high after the insertion point (or any old high on A)
-- moves by +2 in its numerator and +4 in its denominator.
theorem shiftedNondecreasing (p d : Nat) (h : 2*p ≤ d) :
    p*(d+4) ≤ (p+2)*d := by
  simp only [Nat.mul_add, Nat.add_mul]
  omega

theorem shiftedStaysAboveHalf (p d : Nat) (h : d ≤ 2*p) :
    d+4 ≤ 2*(p+2) := by omega

-- A new A high has p=g+2, denominator q+2.  Either its ratio
-- dominates the right endpoint (g+1)/q or it is above 1/2.
theorem aRight (q g : Nat) (h : 2*(g+1) ≤ q) :
    (g+1)*(q+2) ≤ (g+2)*q := by
  simp only [Nat.mul_add, Nat.add_mul]
  omega

theorem aAboveHalf (q g : Nat) (h : q ≤ 2*(g+1)) :
    q+2 ≤ 2*(g+2) := by omega

-- q is the old gap count; C is the number of old highs in [1,g].
-- A B step clears the first old high, so the two inserted highs
-- have zero-based ranks C-1 and C.  Their denominators are q+2*C
-- and q+2*C+2, respectively.
theorem bFirstDen (q C : Nat) (h : 1 ≤ C) :
    q+2+2*(C-1)=q+2*C := by omega

theorem bSecondDen (q C : Nat) : q+2+2*C=q+2*C+2 := by omega

-- Compare to y/(1+y) at y=(g+1/2)/q and y=(g+1)/q.
theorem bFirstBranch1 (q g C : Nat) (h : 2*C ≤ g) :
    (2*g+1)*(q+2*C) ≤ (g+1)*(2*q+2*g+1) := by
  have t := Nat.mul_le_mul_left (2*g+1) (show q+2*C ≤ q+g by omega)
  calc
    _ ≤ (2*g+1)*(q+g) := t
    _ ≤ _ := by
      simp only [Nat.mul_add, Nat.add_mul]
      -- Normalize products of factors 2 to common atoms.
      grind

theorem bSecondBranch1 (q g C : Nat) (h : 2*C ≤ g) :
    (g+1)*(q+2*C+2) ≤ (g+2)*(q+g+1) := by
  calc
    _ ≤ (g+1)*(q+g+2) := Nat.mul_le_mul_left _ (by omega)
    _ ≤ _ := by
      simp only [Nat.mul_add, Nat.add_mul]
      grind

-- Write g=h+d, q=2*h+e, where d and e are nonnegative.
-- The B branch y/(1+2(y-x)) at midpoint and right endpoint.
theorem bFirstBranch2 (h d e C : Nat) (hc : C ≤ d+1) :
    (2*(h+d)+1)*(2*h+e+2*C) ≤
      (h+d+1)*(2*(2*h+e)+4*d+2) := by
  calc
    _ ≤ (2*(h+d)+1)*(2*h+e+2*(d+1)) := Nat.mul_le_mul_left _ (by omega)
    _ ≤ _ := by grind

theorem bSecondBranch2 (h d e C : Nat) (hc : C ≤ d+1) :
    (h+d+1)*(2*h+e+2*C+2) ≤
      (h+d+2)*(2*h+e+2*d+2) := by
  calc
    _ ≤ (h+d+1)*(2*h+e+2*(d+1)+2) := Nat.mul_le_mul_left _ (by omega)
    _ ≤ _ := by grind

-- When x=h/q>1/2 the new B highs are both above 1/4,
-- even under the weakest Dyck bound C<=g/2.
theorem bFirstAboveQuarter (q g C : Nat) (hg : q ≤ 2*g) (hc : 2*C ≤ g) :
    q+2*C ≤ 4*(g+1) := by omega

theorem bSecondAboveQuarter (q g C : Nat) (hg : q ≤ 2*g) (hc : 2*C ≤ g) :
    q+2*C+2 ≤ 4*(g+2) := by omega

-- Rational arithmetic behind monotonicity of the two lower envelopes.
-- The first comparison y/(1+y) is increasing.
theorem envelope1Monotone (q g b : Nat) (h : g ≤ b) :
    g*(q+b) ≤ b*(q+g) := by
  have t := Nat.mul_le_mul_right q h
  simp only [Nat.mul_add]
  rw [Nat.mul_comm g b]
  omega

-- In the second comparison, use gap offsets a<=b and q=2h+e.
theorem envelope2Monotone (h e a b : Nat) (hab : a ≤ b) :
    (h+a)*(2*h+e+2*b) ≤ (h+b)*(2*h+e+2*a) := by
  have t := Nat.mul_le_mul_right e hab
  grind

-- For y<=2x (gap g<=2h) the second branch is the larger.
theorem branch2Dominates (q g h : Nat) (hg : h ≤ g) (ht : g ≤ 2*h) :
    g*(q+2*(g-h)) ≤ g*(q+g) := by
  apply Nat.mul_le_mul_left
  omega

-- Elementary AM-GM in nonnegative integer/rational numerators.
theorem amgm (a b : Nat) : 2*a*b ≤ a*a+b*b := by
  rcases Nat.le_total a b with h | h
  · obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le h
    grind
  · obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le h
    grind

-- Cumulative-to-adjacent conversion: F_{k+1}=F_k+a_{k+1},
-- and a_k<=F_k.  Strict 2F_k expansion implies strict increase.
theorem cumulativeStrict (F ak an : Nat) (ha : ak ≤ F)
    (hg : 2*F < F+an) : ak < an := by omega

theorem cumulativeDouble (F ak an : Nat) (ha : ak ≤ F)
    (hg : 3*F < F+an) : 2*ak < an := by omega

#print axioms oldBefore
#print axioms oldAfterDen
#print axioms shiftedNondecreasing
#print axioms shiftedStaysAboveHalf
#print axioms aRight
#print axioms aAboveHalf
#print axioms bFirstDen
#print axioms bSecondDen
#print axioms bFirstBranch1
#print axioms bSecondBranch1
#print axioms bFirstBranch2
#print axioms bSecondBranch2
#print axioms bFirstAboveQuarter
#print axioms bSecondAboveQuarter
#print axioms envelope1Monotone
#print axioms envelope2Monotone
#print axioms branch2Dominates
#print axioms amgm
#print axioms cumulativeStrict
#print axioms cumulativeDouble
end RankPotential21
