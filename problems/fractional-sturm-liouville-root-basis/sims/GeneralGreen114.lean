import Std
set_option warningAsError true
namespace GeneralGreen114

/-- Write u=1/p. The two completeness thresholds sum to 2a+1. -/
theorem thresholdSum (a g d u z : Rat)
    (hz : z=g+d-a) (hg : g≤a+1-u) (hd : d≤a+u) :
    z≤a+1 := by grind

/-- The neutral first-order exponential regime with neither defect forces
    both endpoint thresholds, not a new subcritical basis regime. -/
theorem neutralBothCritical (a g d u z : Rat)
    (hz : z=g+d-a) (hg : g≤a+1-u) (hd : d≤a+u) (hn : z=a+1) :
    g=a+1-u ∧ d=a+u := by grind

/-- When both kernel defects occur, the endpoint-growing exponential
    dominates the algebraic term in the order-less-than-two argument. -/
theorem bothDefects (a g d u z k : Rat)
    (hu : 0<u) (_hu' : u<1) (hz : z=g+d-a)
    (hg : a+1-u<g) (hd : a+u<d) (hk : k=z-a-1) :
    0<k ∧ a+1-g+k=d-a ∧ 0<d-a ∧ a<z := by grind

/-- A positive-degree quotient term satisfying the strict ray growth
    exponent has an admissible beta-integral exponent. Its leading
    correction coefficient has a positive gamma argument. -/
theorem momentParameters (a g d u z j : Rat)
    (ha : 0<a) (hg : 1-u<g) (hj : 1≤j)
    (hz : z=g+d-a) (hdeg : a*j<d-a-u) :
    u<d-a-a*j ∧ 1<z-a*j ∧ 1<z-a := by
  have h : a≤a*j := by
    have hh := Rat.mul_le_mul_of_nonneg_left hj (Rat.le_of_lt ha)
    simpa using hh
  grind

/-- For a second-order subcritical pair, both Mellin integrals converge
    and the characteristic parameter lies below 3. -/
theorem unrestrictedMellin (g d u z : Rat)
    (_hu : 0<u) (_hu' : u<1) (hg0 : 1-u<g) (hd0 : u<d)
    (hg : g<3-u) (hd : d<2+u) (hz : z=g+d-2) (hz0 : 0<z) :
    0<z ∧ z<3 ∧ g-1+u>0 ∧ g-3+u<0 ∧ d-u>0 ∧ d-2-u<0 := by grind

/-- The zero-free exceptional parameters force both kernel defects to be absent. -/
theorem exceptionalNoKernel (g d u : Rat)
    (hg : 1-u<g) (hd : u<d) (hz : g+d=2) :
    g<2-u ∧ d<1+u := by grind

/-- Leading coefficient of the correction from shifted Mittag-Leffler
    series: all indices j>m except j=m+1 are outside the degree cutoff. -/
theorem topCorrection (m : Nat) (q c : Nat → Rat)
    (hq : q (m+1) ≠ 0) (hc : c 1 ≠ 0) :
    (((List.range (m+2)).filter (fun j => m<j)).map
      (fun j => q j*c (j-m))).sum ≠ 0 := by
  have hnil : (List.range (m+1)).filter (fun j => m<j) = [] := by
    apply List.filter_eq_nil_iff.mpr
    intro j hj
    have hh := List.mem_range.mp hj
    have hn : ¬ m < j := by omega
    simpa using hn
  rw [List.range_succ, List.filter_append, hnil]
  simp only [List.filter_cons, List.filter_nil, List.nil_append]
  grind

#print axioms thresholdSum
#print axioms neutralBothCritical
#print axioms bothDefects
#print axioms momentParameters
#print axioms unrestrictedMellin
#print axioms exceptionalNoKernel
#print axioms topCorrection
end GeneralGreen114
