import Std

/-! A scalar verification of the antipodal-projection rank argument.
The geometric input is the explicitly proved trace/Frobenius inequality
in the accompanying manuscript, not a purported formalization of linear algebra. -/
namespace AntipodalRank40

-- All variables are integer counts, except `frobenius`, which is an integer
-- upper bound obtained by using the Gram matrix at squared norm 4.
theorem matchingFrobeniusBound (n z r p y t a b f : Int)
    (hr : r = n - 2*z)
    (hsum : y + 2*z ≤ n+p)
    (hp : p = 2*t+a+b)
    (hb : 2*b ≤ r-a)
    (hf : f ≤ 16*r+8*(p+y)-32*t-22*a) :
    f ≤ 32*r-14*a := by
  omega

theorem gapIdentity (q r a delta : Int) (hr : r = 2*q+delta) :
    (4*r-a)*(4*r-a)-q*(32*r-14*a) =
      (a-q-4*delta)*(a-q-4*delta)+q*(24*delta-q) := by
  subst r
  grind

theorem gapPositive (q r a delta : Int)
    (hq0 : 0 ≤ q) (hq23 : q ≤ 23) (hd : 1 ≤ delta)
    (hr : r = 2*q+delta) (ha : a ≤ r) :
    q*(32*r-14*a) < (4*r-a)*(4*r-a) := by
  have hsq : 0 ≤ (a-q-4*delta)*(a-q-4*delta) := by
    by_cases h : 0 ≤ a-q-4*delta
    · exact Int.mul_nonneg h h
    · have h' : a-q-4*delta ≤ 0 := by omega
      exact Int.mul_nonneg_of_nonpos_of_nonpos h' h'
  have hi := gapIdentity q r a delta hr
  by_cases hq : q = 0
  · subst q
    have hpos : 0 < 4*r-a := by omega
    have hp := Int.mul_pos hpos hpos
    simp at *
    omega
  · have hpos : 0 < q := by omega
    have hpos' : 0 < 24*delta-q := by omega
    have hm := Int.mul_pos hpos hpos'
    omega

theorem scalarMatchingRankBound (d n z r p y t a b f : Int)
    (hd : d ≤ 23) (hz : 0 ≤ z) (hzd : z ≤ d)
    (hr : r = n-2*z) (ha : a ≤ r)
    (hsum : y+2*z ≤ n+p) (hp : p = 2*t+a+b)
    (hb : 2*b ≤ r-a) (hf : f ≤ 16*r+8*(p+y)-32*t-22*a)
    (hrank : (4*r-a)*(4*r-a) ≤ (d-z)*f) :
    n ≤ 2*d := by
  by_cases hn : n ≤ 2*d
  · exact hn
  · have hdlt : 1 ≤ n-2*d := by omega
    have hq0 : 0 ≤ d-z := by omega
    have hq23 : d-z ≤ 23 := by omega
    have hrr : r = 2*(d-z)+(n-2*d) := by omega
    have hf' := matchingFrobeniusBound n z r p y t a b f hr hsum hp hb hf
    have hm := Int.mul_le_mul_of_nonneg_left hf' hq0
    have hgap := gapPositive (d-z) r a (n-2*d) hq0 hq23 hdlt hrr ha
    omega

-- Squared projection entries for the only special kind of singleton pair.
theorem attachedOppositeResidual (v : Int) (hv : v = 0 ∨ v = -2) :
    (v+1)*(v+1)=1 := by
  rcases hv with h|h <;> subst v <;> decide

theorem residualDiagonal (attached : Bool) :
    (if attached then (3:Int) else 4) * (if attached then 3 else 4) =
      16 - (if attached then 7 else 0) := by cases attached <;> decide

#print axioms matchingFrobeniusBound
#print axioms gapIdentity
#print axioms gapPositive
#print axioms scalarMatchingRankBound
#print axioms attachedOppositeResidual
#print axioms residualDiagonal
end AntipodalRank40
