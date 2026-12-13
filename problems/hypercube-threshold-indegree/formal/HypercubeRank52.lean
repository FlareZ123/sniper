import Std

namespace HypercubeRank52

-- Twice the Gram trace is 3*a+4*b, and twice its squared
-- Frobenius norm is at most 9*a+16*b, with a attached and b unattached
-- projected roots. This exact arithmetic rules out rank (s-1)/2
-- for s=a+b odd <= 17.
theorem rankGap (a b : Rat) (ha : 0 <= a) (hb : 0 <= b)
    (hs : 0 < a+b) (hm : a+b <= 17) :
    (3*a+4*b)*(3*a+4*b) > (a+b-1)*(9*a+16*b) := by
  have h1 : 0 <= a*(17-a-b) := Rat.mul_nonneg ha (by grind)
  have h2 : 0 <= b*(17-a-b) := Rat.mul_nonneg hb (by grind)
  have h3 : 0 <= (a-b)*(a-b) := by
    rcases (Rat.le_total : (0 : Rat) <= a-b \/ a-b <= 0) with h | h
    . exact Rat.mul_nonneg h h
    . have hh : 0 <= b-a := by grind
      have hh' := Rat.mul_nonneg hh hh
      grind
  grind

-- Gram trace estimate from positive and negative weight sums.
theorem frobeniusBound (a b p p2 q q2 : Rat)
    (hp : p <= a/4+b/2) (hp2 : p2 <= a/8+b/2)
    (hq : q <= (3*a/2+2*b)/2+p) (hq2 : q2 <= q) :
    9*a/4+4*b+2*(p2+q2) <= 9*a/2+8*b := by grind

-- The three groups have ranks 2 for four-root blocks, 1 for full
-- antipodal pairs, and the residual singles force the extra rank.
theorem residualCount (blocks axes singles : Nat)
    (hm : 4*blocks+2*axes+singles = 17) :
    0 < singles /\ singles <= 17 /\
    2*(2*blocks+axes)+singles = 17 := by omega

-- If the residual rank were at most (singles-1)/2, total rank 8
-- is possible; exceeding that value contradicts the ambient rank.
theorem totalRankImpossible (blocks axes singles rank : Nat)
    (hm : 4*blocks+2*axes+singles = 17)
    (hr : 2*rank > singles-1) : 2*blocks+axes+rank > 8 := by omega

-- Harper shadow arithmetic for a 2-uniform partial layer of Q7.
-- For t=2..7 use pairwise intersections <= 1.
theorem shadowSmall (t : Nat) (hl : 2 <= t) (hu : t <= 7) :
    2*(5*t) - t*(t-1) >= 2*t+14 := by
  have h : t=2 \/ t=3 \/ t=4 \/ t=5 \/ t=6 \/ t=7 := by omega
  rcases h with h | h | h | h | h | h <;> subst t <;> decide

-- For t >= 8 use the degree-count shadow bound 3*U >= 5*t.
theorem shadowLarge (t u : Nat) (ht : 8 <= t) (hu : 5*t <= 3*u) :
    27+t <= 21+u := by omega

-- One-hole averaging excludes every 2 <= m <= 9.
theorem parityLocal (m : Nat) (hm : 2 <= m) (hm' : m <= 9) :
    let h := 8-9/m
    h*(h-1)/2 > h+(m-1) := by
  have h : m=2 \/ m=3 \/ m=4 \/ m=5 \/ m=6 \/ m=7 \/ m=8 \/ m=9 := by omega
  rcases h with h | h | h | h | h | h | h | h <;> subst m <;> decide

-- Original rounded-bound case: 6 high neighbors, at most 3 of
-- their 15 pair vertices low.
theorem originalLocal : 15-3 > (6 : Nat) := by decide

-- Normalized Gram argument removes the dimension restriction entirely.
-- Positives after projection are +1/2 on attached pairs (norm^2=3/2)
-- and +1 on unattached pairs (norm^2=2). The weighted square-sum
-- bound uses the vector sum with weights 1/norm^2.
theorem attachedWeight : (2 : Rat)*((1/2)+(1/2)*(1/2))/((3/2)*(3/2)) = 2/3 := by grind

theorem unattachedWeight : (2 : Rat)*(1+1)/(2*2) = 1 := by grind

theorem normalizedFrob (a b pa pb : Rat)
    (ha : 2*pa <= a) (hb : 2*pb <= b) :
    a+b+2*a/3+b/2+2*pa/3+pb <= 2*(a+b) := by grind

-- The Cauchy bound s^2 <= rank * Frobenius^2 with Frobenius^2 <= 2*s
-- forces 2*rank >= s for any positive s.
theorem normalizedRank (s r f : Rat) (hs : 0 < s) (hr : 0 <= r)
    (hf : f <= 2*s) (hc : s*s <= r*f) : s <= 2*r := by
  have h := Rat.mul_le_mul_of_nonneg_left hf hr
  by_cases hgood : s <= 2*r
  . exact hgood
  . have hstrict : 2*r*s < s*s := Rat.mul_lt_mul_of_pos_right (by grind) hs
    grind

-- General total rank bound, allowing arbitrarily many roots.
theorem totalRankBound (blocks axes singles rank : Nat)
    (hr : singles <= 2*rank) :
    4*blocks+2*axes+singles <= 2*(2*blocks+axes+rank) := by omega

#print axioms attachedWeight
#print axioms unattachedWeight
#print axioms normalizedFrob
#print axioms normalizedRank
#print axioms totalRankBound
#print axioms rankGap
#print axioms frobeniusBound
#print axioms residualCount
#print axioms totalRankImpossible
#print axioms shadowSmall
#print axioms shadowLarge
#print axioms parityLocal
#print axioms originalLocal
end HypercubeRank52
