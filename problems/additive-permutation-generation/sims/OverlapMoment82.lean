import Std

namespace OverlapMoment82

-- Full residual components consume at least one unit of three pinned slots.
theorem fullCount (r h0 c : Nat) (h : 3*h0+3*c≤3*r) : c+h0≤r := by omega

-- q unknowns, a global gain, g overlap gain, c full components,
-- vf variables in full components; nonfull components satisfy v<=2b.
theorem residualBound (q a g c vf b : Nat)
    (hrow : b+a=q+g) (hinc : q+vf+2*c≤2*b) (hfull : c≤vf) :
    2*a+3*c≤q+2*g := by omega

-- Exact quarter exponent before a small moment-scale margin.
-- d=q-R is allowed to be negative.  s is the number of overlap seeds.
theorem overlapExponent (a h r q g c s : Int)
    (hl : r+q=a+h) (hs : 2*s≤r+g) (hc : c≤g)
    (hq : 2*a+3*c≤q+2*g) :
    4*(a-g+c)+2*s≤3*a+h := by omega

-- A full singleton uses three residual rows, hence two extra rows.
theorem refinedResidual (q a g c c1 vf b : Nat)
    (hrow : b+a=q+g) (hinc : q+vf+2*c+2*c1≤2*b)
    (hfull : 2*c≤vf+c1) : 2*a+4*c+c1≤q+2*g := by omega

-- A73's deterministic forcing gain: s <= (r+g)/2-(r-2g)/10000.
-- The signed last term is valid also when r<2g.
theorem refinedExponent (a h r q g c c1 s : Int)
    (hl : r+q=a+h) (hs : 10000*s≤4999*r+5002*g)
    (hc : c≤g) (hg : 0≤g) (hc1 : 0≤c1)
    (hq : 2*a+4*c+c1≤q+2*g) :
    20000*(a-g+c)+10000*s≤20000*a+4999*(h-a) := by omega

-- For a connected component, a<=h+1. If h<a it contributes exactly
-- one missing unit to (3a+h)/4; the incidence graph is a tree in that case.
theorem treeCorrection (a h : Nat) (ha : a≤h+1) :
    4*a≤3*a+h+(if h<a then 1 else 0) := by split <;> omega

theorem treeIdentity (a h : Nat) (ha : a≤h+1) (hlt : h<a) :
    a=h+1 ∧ a+h+h=3*h+1 := by omega

-- Threshold 24999/4999: the main exponent is strictly below 2a.
theorem refinedMargin (a h : Int) (hh : 4999*h<24999*a) :
    20000*a+4999*(h-a)<40000*a := by omega

-- Coefficient correction for the forest component at the improved rate.
theorem refinedTreeCorrection (a h : Int) (ha : a≤h+1) :
    20000*a≤20000*a+4999*(h-a)+4999 := by omega

end OverlapMoment82
#print axioms OverlapMoment82.fullCount
#print axioms OverlapMoment82.residualBound
#print axioms OverlapMoment82.overlapExponent
#print axioms OverlapMoment82.refinedResidual
#print axioms OverlapMoment82.refinedExponent
#print axioms OverlapMoment82.treeCorrection
#print axioms OverlapMoment82.treeIdentity
#print axioms OverlapMoment82.refinedMargin
#print axioms OverlapMoment82.refinedTreeCorrection
