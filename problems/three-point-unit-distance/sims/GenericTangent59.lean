import Std
open Lean.Grind

/- Scalar and dimension arithmetic for the generic multi-quadric
   tangent-conflict incidence theorem. Algebraic geometry, projection,
   coloring and the incidence bound are proved in prose. -/
namespace GenericTangent59

theorem dependentTangent [Field R] (a b s : R)
    (ha : a ≠ 0) (h1 : a+b*s=0) (h2 : a*s+b=0) :
    s*s=1 := by
  have hz : a*(s*s-1)=0 := by grind
  grind

theorem dependentSign [Field R] (s : R) (h : s*s=1) :
    s=1 ∨ s= -1 := by
  have hz : (s-1)*(s+1)=0 := by grind
  grind

theorem dependentCrossZero [Field R] (a b c : R)
    (hb : b ≠ 0) (h : a*0+b*c=0) : c=0 := by grind

theorem dependentCrossOne [Field R] (a b c s : R)
    (hb : b ≠ 0) (h1 : a+b*s=0) (h2 : a+b*c=0) : c=s := by
  have hz : b*(c-s)=0 := by grind
  grind

theorem normalizeMetric [Field R] (q eta : R) (he : eta ≠ 0)
    (h : q=eta) : q/eta=1 := by grind

theorem independentConflictDimension (r : Int) :
    3*r-5-4*(r-3)=7-r := by omega

theorem dependentConflictDimension (r : Int) :
    2*r-3-3*(r-3)=6-r := by omega

theorem badProjectionDimension (r : Int) :
    2*r-5-2*(r-3)=1 := by omega

theorem physicalSingularityInfinity (r : Int) :
    r-4-(r-3)= -1 := by omega

theorem otherSingularityInfinity (r : Int) :
    r-2-(r-3)-2= -1 := by omega

theorem genericSurfaceDimension (r : Int) :
    r-1-(r-3)=2 := by omega

theorem conflictAtMostTwo (r : Int) (hr : 5 ≤ r) :
    7-r ≤ 2 ∧ 6-r ≤ 1 := by omega

theorem conflictStrictlySmaller (r : Int) (hr : 6 ≤ r) :
    7-r ≤ 1 ∧ 6-r ≤ 0 := by omega

-- The cell exponent at epsilon=0 cancels in dimension four.
theorem fourDimensionalCellBalance : -(4:Int)*2+4+2*2=0 := by decide

#print axioms dependentTangent
#print axioms dependentSign
#print axioms dependentCrossZero
#print axioms dependentCrossOne
#print axioms normalizeMetric
#print axioms independentConflictDimension
#print axioms dependentConflictDimension
#print axioms badProjectionDimension
#print axioms physicalSingularityInfinity
#print axioms otherSingularityInfinity
#print axioms genericSurfaceDimension
#print axioms conflictAtMostTwo
#print axioms conflictStrictlySmaller
#print axioms fourDimensionalCellBalance
end GenericTangent59
