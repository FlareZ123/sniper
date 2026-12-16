import Std

namespace LocalSplitAgent61

/-- Source radii, in order, for the six-vertex path H,a,u,v,b,H. -/
def sixDemand (H a u v b : Nat) : Nat :=
  min (H+a+u+v+b)
    (min (max a (a+u+v+b))
      (min (max (u+a) (u+v+b))
        (min (max (v+u+a) (v+b))
          (min (max (b+v+u+a) b) (H+b+v+u+a)))))

 theorem sixDemand_exact (H a u v b : Nat) (hab : a ≤ b) (hbu : b ≤ u) :
    sixDemand H a u v b = u+v+a := by
  unfold sixDemand
  omega

/-- A three-vertex path has the central delay as its exact radius. -/
def threeDemand (l m r : Nat) : Nat := min (l+m) (min (max m m) (r+m))
 theorem threeDemand_exact (l m r : Nat) : threeDemand l m r = m := by
  unfold threeDemand
  omega

 theorem split_low_high (a b u v n : Nat) (ha : a ≤ n) (hb : b ≤ 2*n)
    (hu : 3*n ≤ u) (hv : 3*n ≤ v) (hn : 0 < n) :
    a < 2*n+1 ∧ b < 2*n+1 ∧ 2*n+1 ≤ min u v := by omega

/-- Any variable gadget costs at least two in count plus high load. -/
 theorem variableMin (q h : Nat) (hq : 0 < q) (hone : q = 1 → 1 ≤ h) :
    2 ≤ q+h := by omega

/-- A noncanonical variable partition pays one additional unit. -/
 theorem variableBad (q h : Nat) (hq : 0 < q) (hnot : q ≠ 1)
    (htwo : q = 2 → 1 ≤ h) : 3 ≤ q+h := by omega

 theorem highFillerBad (q h : Nat) (hq : 2 ≤ q) (htwo : q = 2 → 1 ≤ h) :
    3 ≤ q+h := by omega

/-- The two fractional constraints have total slack one. -/
 theorem budgetDefect (L0 Lh base B r g : Nat)
    (hbase : base+r+1 = 2*B) (hmin : base ≤ L0+Lh)
    (h0 : L0 ≤ B+g) (hh : Lh+r ≤ B+g) :
    L0+Lh-base ≤ 2*g+1 := by omega

 theorem noSmallerFractionalBudget (base B r : Nat)
    (hbase : base+r+1 = 2*B) : ¬ (base+r ≤ 2*(B-1)) := by omega

/-- Six events per group leave at most half the binary variables. -/
 theorem groupCount (n e : Nat) (h : e ≤ 3*n) :
    (e+5)/6 ≤ (n+1)/2 := by omega

/-- Fillers are nonnegative in the reverse recurrence. -/
 theorem fillerStep (q qnext : Nat) (hmono : qnext ≤ q) (hstep : q ≤ qnext+1) :
    1+qnext-q ≤ 1 ∧ (1+qnext-q)+q = 1+qnext := by omega

/-- The three one-sided prefix inequalities and the Newman--Nikolov sum bound. -/
 theorem supportedLower (k g s m1 m2 m3 : Int) (hg : 0 ≤ g)
    (hs : s ≤ -1 ∨ 1 ≤ s) (h0 : s ≤ 2*g+1)
    (h1 : s-2*g-1 ≤ m1) (h2 : -2*g-1 ≤ m2) (h3 : -2*g-1 ≤ m3)
    (neg : s ≤ -1 → m1+m2+m3 ≤ -k+s-2)
    (pos : 1 ≤ s → m1+m2+m3 ≤ -k+2*s-2) : k ≤ 8*g+2 := by omega

/-- Repairing bad gadgets to unsplit increases each suffix by at most m,
    but reduces the total interval count by at least m. -/
 theorem repairedLower (k g m s m1 m2 m3 : Int) (hg : 0 ≤ g)
    (hm0 : 0 ≤ m) (hm : m ≤ 2*g+1) (hs : s ≤ -1 ∨ 1 ≤ s)
    (h0 : s ≤ 2*g+1-2*m)
    (h1 : s-2*(g+m)-1 ≤ m1) (h2 : -2*(g+m)-1 ≤ m2) (h3 : -2*(g+m)-1 ≤ m3)
    (neg : s ≤ -1 → m1+m2+m3 ≤ -k+s-2)
    (pos : 1 ≤ s → m1+m2+m3 ≤ -k+2*s-2) : k ≤ 18*g+7 := by omega

#print axioms sixDemand_exact
#print axioms threeDemand_exact
#print axioms split_low_high
#print axioms variableMin
#print axioms variableBad
#print axioms highFillerBad
#print axioms budgetDefect
#print axioms noSmallerFractionalBudget
#print axioms groupCount
#print axioms fillerStep
#print axioms supportedLower
#print axioms repairedLower
end LocalSplitAgent61
