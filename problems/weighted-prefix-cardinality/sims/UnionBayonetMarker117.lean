import Std.Tactic

namespace UnionBayonetMarker117

-- All weights above rank one are multiples of four.
theorem spendingParity (s m x y : Nat)
    (h : 2*s+4*x = 2*m+4*y) : s % 2 = m % 2 := by omega

-- A surviving rank at least two implies the greedy rank-one expenditure
-- is a single binary digit; this digit never exceeds the source count.
theorem singleDigitBudget (s m : Nat) (hs : s ≤ 1)
    (hp : s % 2 = m % 2) : s ≤ m := by omega

-- The rank-one stock identity plus the source budget preserves dominance.
theorem preserveDominance (T T' L L' u u' b s m : Nat)
    (hDom : T+L ≥ u) (hBorn : u'=u+b)
    (hStock : T'+s=T+b) (hLow : L'=L+m)
    (hSpend : s ≤ m) : T'+L' ≥ u' := by omega

theorem collapseParity (T T' L L' u u' b s m : Nat)
    (hPar : (T+L)%2=u%2) (hBorn : u'=u+b)
    (hStock : T'+s=T+b) (hLow : L'=L+m)
    (hSpend : s%2=m%2) : (T'+L')%2=u'%2 := by omega

theorem strictLoss (T L u : Nat) (hLoss : T+L < u)
    (hPar : (T+L)%2 = u%2) : T+L+2 ≤ u := by omega

-- After the odd marker, a positive residual and no higher ranks mean T>0.
theorem shortMarkerCasesParity (T L g : Nat) (hg : g ≤ 5) (hT : 0 < T)
    (hLoss : T+L+2 ≤ g) (hp : (T+L)%2=g%2) :
    (g=3 ∧ L=0 ∧ T=1) ∨
    (g=4 ∧ ((L=0 ∧ T=2) ∨ (L=1 ∧ T=1))) ∨
    (g=5 ∧ ((L=0 ∧ (T=1 ∨ T=3)) ∨ (L=1 ∧ T=2) ∨ (L=2 ∧ T=1))) := by omega

theorem exhaustedMeansNoFuture (T L g total : Nat) (hT : T=0)
    (hDom : T+L ≥ g) (hPrefix : L ≤ total) (hBudget : total ≤ g) :
    L=total := by omega

theorem twoPowerDivides (r k : Nat) (h : r ≤ k-1) :
    2^r ∣ 2^(k-1) := by exact Nat.pow_dvd_pow 2 h

-- Strict integer contradictions used by the finite cutoff.
theorem cutoff3 : 3^8 > 2*2916 := by decide
theorem cutoff45zero : 3^9 > 6*2916 := by decide
theorem cutoff45one : 3^12 > 4*(6*3^9) := by decide
theorem cutoff5two : 3^15 > 2*(6*3^12) := by decide

#print axioms spendingParity
#print axioms singleDigitBudget
#print axioms preserveDominance
#print axioms collapseParity
#print axioms strictLoss
#print axioms shortMarkerCasesParity
#print axioms exhaustedMeansNoFuture
#print axioms twoPowerDivides
#print axioms cutoff3
#print axioms cutoff45zero
#print axioms cutoff45one
#print axioms cutoff5two
end UnionBayonetMarker117
