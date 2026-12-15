import Std

/-- The private-only incidence bound implies the one-fifth slope ceiling. -/
theorem privateOnlyBound (m h d : Nat)
    (hm : h <= m) (mass : 3 * (m-h) <= 2*h)
    (rank : d+h <= m) : 5*d <= 2*m := by omega

/-- The charged private-path estimate improves the universal rank bound. -/
theorem chargedBound (p u s e h m d : Nat)
    (rows : h=p+u) (charge : p<=3*u+3*e+s)
    (incidence : 4*h=2*m+u+s+e) (rank : d+h<=m) :
    15*d<=7*m := by omega

/-- A heavy column without nonprivate incidences costs at most three units of excess. -/
theorem heavyWithoutU (q : Nat) (heavy : 3<=q) : q<=3*(q-2) := by omega

/-- Doubling charges, a heavy column meeting a nonprivate row pays for weighted incidences. -/
theorem heavyWithU (q b : Nat) (heavy : 3<=q) (missing : b+1<=q) :
    3*b<=6*(q-2) := by omega

/-- At the old boundary only the two highest-rank defect patterns need further work. -/
theorem boundaryHigh (h m u s e : Nat) (boundary : m+1=2*h)
    (incidence : 4*h=2*m+u+s+e) (charge : h<=4*u+3*e+s) (large : 7<=h) :
    h<=8 ∧ ((u=1 ∧ s=0 ∧ e=1 ∧ h=7) ∨ (u=2 ∧ s=0 ∧ e=0)) := by omega

/-- Once the old equality boundary is excluded, the rank obstruction is strict. -/
theorem strictBoundary (m h d : Nat) (rank : h+d<=m)
    (previous : m+1<=2*h) (notBoundary : Not (m+1 = 2*h)) : 2*d+2<=m := by omega

#print axioms privateOnlyBound
#print axioms chargedBound
#print axioms heavyWithoutU
#print axioms heavyWithU
#print axioms boundaryHigh
#print axioms strictBoundary
