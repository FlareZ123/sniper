import Std

/-! Arithmetic kernel for the refined mixed-parity sieve. The common-step
    argument, inverse-theorem premises and geometric overlap estimate are
    proved in the accompanying note. -/
namespace MixedParitySharpAgent43

-- The worst-case exceptional Lev bound uses 1+phi > 34/13.
-- Precisely three small profiles need the one-sided inverse/census branch.
theorem exceptionalLevCases (t h s : Int)
    (ht : 11<=t) (hh : 0<=h) (hs : 1<=s ∧ s<=h+1)
    (hcut : 7*h+7<2*t) :
    13*(2*t-4-h+6)<=34*(t-s) ∨
    (h=2 ∧ s=3 ∧ (t=11 ∨ t=12)) ∨
    (h=3 ∧ s=4 ∧ t=15) := by
  by_cases hlarge : 5<=h
  · omega
  · have hsmall : h=0 ∨ h=1 ∨ h=2 ∨ h=3 ∨ h=4 := by omega
    rcases hsmall with h0 | h1 | h2 | h3 | h4 <;> subst h <;> omega

-- A normal large fiber has at least h+4 vertices; equality of normal
-- sizes at the smaller inverse-theorem cutoff cannot occur.
theorem normalSizes (t h m s : Int)
    (ht : 11<=t) (hh : 0<=h) (hcut : 7*h+7<2*t)
    (hs : h+2<=s ∧ s<=m) (htot : t=m+s) :
    h+4<=m ∧ (s=h+2 → s<m) := by
  omega

-- Exceptional dense large fiber: cap controls its holes and probe length.
theorem exceptionalContribution (t h s k : Int)
    (hs : 1<=s ∧ s<=h+1) (hk : 0<=k)
    (hcap : 2*(t-s)-3+k<=2*t-4-h) :
    k<=2*s-h-1 ∧ t-s+k<=t ∧
    2*t-3*h-6<=2*(t-s)-3-k := by
  omega

-- Different even steps with odd half-step give an lcm ratio >=3.
-- Ceiling upper bounds for intersections of the two kinds of probe.
theorem stepOverlap (t h : Int)
    (hh : 0<=h) (hcut : 7*h+7<2*t) :
    t+1+2*h < 3*(t-1-h) ∧
    t+2 < 3*(t-2*h-1) ∧ t-1+h<2*(t-h-1) := by
  omega

-- All three cliques contribute the same worst-case hole-corrected amount.
-- A nonempty hull-overlap pattern saves three more palette incidences.
theorem overlapContradiction (t h p v : Int)
    (hcut : 7*h+7<2*t) (hcap : p<=2*t-4-h)
    (hv : 3*(2*t-3*h-6)+3<=v) (hp : v<=2*p) : False := by
  omega

theorem noOverlapContradiction (t h p v : Int)
    (ht : 11<=t) (hh : 0<=h) (hcut : 7*h+7<2*t)
    (hcap : p<=2*t-4-h)
    (hv : 3*(2*t-2*h-6)<=v) (hp : v<=2*p) : False := by
  omega

-- Small exceptional profiles: two components, both ordinary equality.
-- If their self/cross intervals were all disjoint, too many colors.
theorem twoComponentCap (r h : Int)
    (hh : 2<=h ∧ h<=3) (hr : h+6<=r) :
    2*r+h-2<3*r-7 ∧ r+h-1<2*r-6 := by
  omega

#print axioms exceptionalLevCases
#print axioms normalSizes
#print axioms exceptionalContribution
#print axioms stepOverlap
#print axioms overlapContradiction
#print axioms noOverlapContradiction
#print axioms twoComponentCap
end MixedParitySharpAgent43
