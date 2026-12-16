import Std

namespace ForestInwardTie57

/-- The gap below the private-leaf sum is smaller than either leaf. -/
theorem lowerTieGap (a b P : Nat) (ha : a < P) (hb : b < P)
    (hp : P < a+b) : a+b-P < a ∧ a+b-P < b := by omega

/-- Two inward chains of length at least two cannot both have sum a+b. -/
theorem tripleTie (a b : Nat) (hA : 2*a+3 ≤ a+b)
    (hB : 2*b+3 ≤ a+b) : False := by omega

/-- If the sum of two or more distinct inward suffixes is a+b,
    the first suffix is before both private-pair poles. -/
theorem firstSuffix (a b d s : Nat) (ha : a < s) (h : 2*s+1 ≤ a+b) :
    s < a+b ∧ s < b+d ∧ a < b := by omega

/-- The second tie has a strictly highest-degree monomial, below the
    first possible high correction and below the first p-adic carry. -/
theorem longTieDegree (a b d s M carry : Nat)
    (ha : 0 < a) (hb : 0 < b) (hd : 0 < d)
    (hs : 2*s+1 ≤ a+b)
    (hm : 9*(a+b+d) ≤ 2*M) (hc : 7*(a+b+d) ≤ 2*carry) :
    (a+b+s)+(a+b+d)+a < (a+b+s)+2*(a+b+d) ∧
    (a+b+s)+(a+b+d)+b < (a+b+s)+2*(a+b+d) ∧
    (a+b+s)+2*(a+b+d) < M-a ∧
    (a+b+s)+2*(a+b+d) < M-b ∧
    (a+b+s)+2*(a+b+d) < M-d+(a+b+s) ∧
    (a+b+s)+2*(a+b+d) < carry := by omega

/-- The short inward chain leads to a monic degree-2S witness. -/
theorem shortTieDegree (a b d M carry : Nat)
    (ha : 0 < a) (hd : 0 < d)
    (hm : 3*(a+b+d) < M) (hc : 2*(a+b+d) < carry) :
    (a+b+d)+b < 2*(a+b+d) ∧
    2*(a+b+d) < M-(a+b+d) ∧
    2*(a+b+d) < carry := by omega

/-- The binary order-six exceptional leaf ratio lies in the long-tie bound. -/
theorem exceptionalRatio (S M : Nat) (h : M=5*S) :
    9*S ≤ 2*M ∧ 7*S ≤ 2*M := by omega

#print axioms lowerTieGap
#print axioms tripleTie
#print axioms firstSuffix
#print axioms longTieDegree
#print axioms shortTieDegree
#print axioms exceptionalRatio

end ForestInwardTie57
