import Std

namespace SignedEndpoint71

theorem lowAxisBoxes (m t : Int) (hm : 4 ≤ m) (ht : 0 ≤ t) (hT : t ≤ 2*m-1) :
    (t ≤ m-2 → 0 ≤ m+t ∧ m+t ≤ 2*m-2) ∧
    (m+2 ≤ t → 0 ≤ t-(m+2) ∧ t-(m+2) ≤ m-1 ∧ m+2 ≤ 2*m-1) := by omega

theorem lowAxisResidual (m t : Int) (hlo : m-1 ≤ t) (hhi : t < m+2) (hneq : t ≠ m-1) :
    t = m ∨ t = m+1 := by omega

theorem repairGain (g c : Int) (hc : 1 ≤ c) (hord : g-1+c ≤ g) : c=1 := by omega

theorem etaOrdinary (C du dv : Int) (hc : 1 ≤ C) (hdu : 0 ≤ du) (hdv : 0 ≤ dv)
    (hub : du ≤ C) (hvb : dv ≤ C) (hzero : du=0 ∨ dv=0) :
    0 ≤ C-du-dv := by omega

theorem etaHigh (C du dv : Int) (hdu : 0 ≤ du) (hdv : 1 ≤ dv)
    (hub : du ≤ C) (hvb : dv ≤ C) (hm : du=0 ∨ dv=1) :
    -1 ≤ C-du-dv := by omega

theorem etaBudget (a b ordinary : Int) (ha : -1 ≤ a) (hb : -1 ≤ b) (ho : 0 ≤ ordinary)
    (hs : a+b+ordinary=0) : ordinary ≤ 2 := by omega

theorem shiftOddBudget (j h : Int) (hj : 0 < j) (hh : 0 ≤ h) (hle : h ≤ 2*j)
    (hg : j-h < 0) : j+1 ≤ h := by omega

theorem eventualThirdThreshold (R k n : Int) (hn : 3 ≤ n) (hk : (4*R-10)/3 ≤ k) :
    (4*R-1)/3 ≤ k+n ∧ (4*R-7)/3 ≤ k+1 := by omega

theorem purePeriodResidual (P Q R K : Int) (hq : 4 ≤ Q) (hp : Q ≤ P) (hgap : P-Q ≤ 1)
    (hr : R=2*P+Q-2) (hk : K=(4*R-10)/3) : K=2*P+2*Q-6 := by omega

theorem fourRowEquality (z0 z1 z2 z3 e0 e1 e2 e3 p0 p1 p2 p3 : Int)
    (hz : z0+z1+z2+z3=4) (he : e0+e1+e2+e3=0)
    (hp : 2 ≤ p0+p1+p2+p3)
    (h0 : z0 ≤ 2+e0-p0) (h1 : z1 ≤ 2+e1-p1)
    (h2 : z2 ≤ 1+e2-p2) (h3 : z3 ≤ 1+e3-p3) :
    p0+p1+p2+p3=2 ∧ z0=2+e0-p0 ∧ z1=2+e1-p1 ∧
      z2=1+e2-p2 ∧ z3=1+e3-p3 := by omega

theorem ordinaryTightCases (z e p : Int) (hp : p=0 ∨ p=1) (he : e=0 ∨ e=1)
    (hpe : p ≤ e) (hz : z=1+e-p) :
    (z=1 ∧ e=0 ∧ p=0) ∨ (z=1 ∧ e=1 ∧ p=1) ∨ (z=2 ∧ e=1 ∧ p=0) := by omega

theorem highZeroLimit (z e p : Int) (hp : p=0 ∨ p=1) (he : e=(-1) ∨ e=0)
    (hz : z=2+e-p) (hzero : z=0) : e=(-1) ∧ p=1 := by omega

theorem capDeleteTwo (gamma drop1 drop2 rest : Int) (h1 : 1 ≤ drop1) (h2 : 1 ≤ drop2)
    (hr : 0 ≤ rest) : gamma < gamma-1+drop1+drop2+rest := by omega

theorem balancedHighReplacement (m s t : Int) (hm : 4 ≤ m) (hs : s ≤ m+1) (ht : t ≤ m+1) :
    s < 2*m-1 ∧ t < 2*m-1 := by omega

end SignedEndpoint71
#print axioms SignedEndpoint71.lowAxisBoxes
#print axioms SignedEndpoint71.lowAxisResidual
#print axioms SignedEndpoint71.repairGain
#print axioms SignedEndpoint71.etaOrdinary
#print axioms SignedEndpoint71.etaHigh
#print axioms SignedEndpoint71.etaBudget
#print axioms SignedEndpoint71.shiftOddBudget
#print axioms SignedEndpoint71.eventualThirdThreshold
#print axioms SignedEndpoint71.purePeriodResidual
#print axioms SignedEndpoint71.fourRowEquality
#print axioms SignedEndpoint71.ordinaryTightCases
#print axioms SignedEndpoint71.highZeroLimit
#print axioms SignedEndpoint71.capDeleteTwo
#print axioms SignedEndpoint71.balancedHighReplacement
