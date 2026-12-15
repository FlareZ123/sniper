import Std

namespace Visibility15

theorem highSlope : (-1 : Int)*8 + 19*7 - 80 = 45 := by decide

theorem lengthSquare : (4 : Int)^2 * (25+11^2) < 10^2*25 := by decide

theorem probability : (25 : Nat)*(8*27) = 5400 := by decide

theorem strictSeparation : (4 : Nat)*540000 < 100000000 := by decide

theorem derivativeDeviation : (80000 : Nat)*10^8 < 10^14 := by decide

theorem positiveSign (b e d : Rat) (hgap : e < b - 1) (herr : -e ≤ d) : 0 < b+d-1 := by grind

theorem negativeSign (b e d : Rat) (hgap : b - 1 < -e) (herr : d ≤ e) : b+d-1 < 0 := by grind

-- The exact one-period blocking lemma, expressed in an ordered additive
-- scalar model. `cross` is an explicit intermediate-value hypothesis;
-- it is not asserted for arbitrary rational-valued functions.
theorem reduceLaterWitness (f : Rat → Rat) (x p u d : Rat)
    (hu : x < u) (hu' : u ≤ x+p)
    (hlarge : f x ≤ f u) (hend : f (x+p) = f x - d) (hd : 0 < d)
    (cross : ∀ a b v : Rat, a ≤ b → f b ≤ v → v ≤ f a →
       ∃ z, a ≤ z ∧ z ≤ b ∧ f z = v) :
    ∃ z, x < z ∧ z < x+p ∧ f z = f x := by
  obtain ⟨z, hz, hz', hval⟩ := cross u (x+p) (f x) hu' (by grind) hlarge
  refine ⟨z, by grind, ?_, hval⟩
  by_cases hn : z < x+p
  · exact hn
  · have he : z = x+p := by grind
    rw [he, hend] at hval
    grind

-- Abstract exact finite-window normalized error, using division-free
-- cross-products. r is the residual denominator, s residual numerator,
-- and a is a target fraction. This avoids any positivity ambiguity.
theorem remainderError (a r s i : Rat) (ha : 0 ≤ a) (ha' : a ≤ 1)
    (hr : 0 ≤ r) (hr' : r ≤ i) (hs : 0 ≤ s) (hs' : s ≤ r) :
    -i ≤ s - a*r ∧ s - a*r ≤ i := by
  have h0 : 0 ≤ a*r := Rat.mul_nonneg ha hr
  have h1 : a*r ≤ r := by
    have h := Rat.mul_le_mul_of_nonneg_right ha' hr
    simpa using h
  constructor <;> grind

-- If a late witness can be shifted into the first period without lowering
-- its function value, the intermediate-value argument gives a first-period witness.
theorem onePeriodEquiv (f : Rat → Rat) (x p d : Rat)
    (hd : 0 < d) (hend : f (x+p) = f x - d)
    (shift : ∀ y, x < y → ∃ u, x < u ∧ u ≤ x+p ∧ f y ≤ f u)
    (cross : ∀ a b v : Rat, a ≤ b → f b ≤ v → v ≤ f a →
       ∃ z, a ≤ z ∧ z ≤ b ∧ f z = v) :
    (∃ y, x < y ∧ f y = f x) ↔
    (∃ z, x < z ∧ z < x+p ∧ f z = f x) := by
  constructor
  · intro ⟨y, hy, hv⟩
    obtain ⟨u, hu, hu', hval⟩ := shift y hy
    exact reduceLaterWitness f x p u d hu hu' (hv ▸ hval) hend hd cross
  · intro ⟨z, hz, _, hv⟩
    exact ⟨z, hz, hv⟩

-- Cross-multiplied monotonicity of J/I + C/(m I). Positive C is the
-- finite terminal-period visibility correction, I the full-period weight.
theorem periodCrossProduct (m i j c : Rat) :
    ((m+1)*i)*(m*j+c) - (m*i)*((m+1)*j+c) = i*c := by grind
theorem periodStrict (m i j c : Rat) (hi : 0 < i) (hc : 0 < c) :
    (m*i)*((m+1)*j+c) < ((m+1)*i)*(m*j+c) := by
  have h := periodCrossProduct m i j c
  have hpos := Rat.mul_pos hi hc
  grind

#print axioms onePeriodEquiv
#print axioms periodCrossProduct
#print axioms periodStrict
#print axioms highSlope
#print axioms lengthSquare
#print axioms probability
#print axioms strictSeparation
#print axioms derivativeDeviation
#print axioms positiveSign
#print axioms negativeSign
#print axioms reduceLaterWitness
#print axioms remainderError
end Visibility15
