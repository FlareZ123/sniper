import Std
namespace CoreStar54

-- The only possible double-coverage budgets for two universal core orders.
theorem evenBudget (q a b s : Nat)
    (ha : q+1 ≤ a) (hb : q+1 ≤ b) (hs : s ≤ 2)
    (hu : a+b ≤ 2*q+s) : a=q+1 ∧ b=q+1 ∧ s=2 := by omega

theorem oddBudget (q a b s : Nat)
    (ha : q+1 ≤ a) (hb : q+1 ≤ b) (hs : s ≤ 2)
    (hu : a+b ≤ 2*q+1+s) :
    (a=q+1 ∧ b=q+1 ∧ 1≤s) ∨
    (a=q+1 ∧ b=q+2 ∧ s=2) ∨
    (a=q+2 ∧ b=q+1 ∧ s=2) := by omega

theorem oddMinimal (q t singles overlap : Nat) (ht : t=q+1)
    (hcover : 2*q+2+singles+overlap ≤ 2*t) : singles=0 ∧ overlap=0 := by omega

theorem evenMinimal (q t singles overlap : Nat) (ht : t=q+1)
    (hcover : 2*q+1+singles+overlap ≤ 2*t) : singles+overlap≤1 := by omega

theorem evenSharedDeficit (s1 s2 o1 o2 : Nat)
    (h1 : s1+o1≤1) (h2 : s2+o2≤1) (hs : 2≤s1+s2) :
    s1=1 ∧ s2=1 ∧ o1=0 ∧ o2=0 := by omega

theorem minimumIntervals (k t : Nat) (h : k+1≤2*t) : (k+2)/2≤t := by omega

theorem adjacentDoubleOverlap (p : Nat) :
    p ∈ [p-1,p] ∧ p ∈ [p,p+1] := by simp

#print axioms evenBudget
#print axioms oddBudget
#print axioms oddMinimal
#print axioms evenMinimal
#print axioms evenSharedDeficit
#print axioms minimumIntervals
#print axioms adjacentDoubleOverlap
end CoreStar54
