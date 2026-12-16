import Std

namespace BlockRounding105

/-- Algebraic relation used to eliminate a fractional coefficient among
three planar atoms. The full R^d rounding argument uses linear dependence. -/
def det (a b : Rat × Rat) : Rat := a.1*b.2-a.2*b.1

theorem det_relation (a b c : Rat × Rat) :
  det b c*a.1 + det c a*b.1 + det a b*c.1 = 0 ∧
  det b c*a.2 + det c a*b.2 + det a b*c.2 = 0 := by
  rcases a with ⟨a1,a2⟩
  rcases b with ⟨b1,b2⟩
  rcases c with ⟨c1,c2⟩
  simp only [det]
  constructor <;> grind

/-- Moving a representation along a null direction preserves the sum. -/
theorem null_move (x y z a b c u v w t : Rat)
    (h : u*a+v*b+w*c=0) :
    (x+t*u)*a+(y+t*v)*b+(z+t*w)*c=x*a+y*b+z*c := by
  grind

/-- Nearest-sign rounding leaves at most one unit of scalar coefficient error. -/
def nearSign (a : Rat) : Rat := if 0 ≤ a then 1 else -1

theorem nearSign_valid (a : Rat) : nearSign a=1 ∨ nearSign a= -1 := by
  unfold nearSign; split <;> simp

theorem nearSign_error (a : Rat) (ha : -1≤a) (hb : a≤1) :
  -1 ≤ a-nearSign a ∧ a-nearSign a ≤ 1 := by
  unfold nearSign; split <;> grind

/-- Elimination via a positive step hits +1 for a positive null coefficient. -/
theorem positive_boundary (a u : Rat) (hu : 0<u) (ha : a<1) :
  0 < (1-a)/u ∧ a+((1-a)/u)*u=1 := by
  have hn : u ≠ 0 := by grind
  have he := @Rat.div_mul_cancel (1-a) u hn
  constructor
  · by_cases h : 0 < (1-a)/u
    · exact h
    · have hl : (1-a)/u ≤ 0 := by grind
      have hm := Rat.mul_le_mul_of_nonneg_right hl (Rat.le_of_lt hu)
      grind
  · grind

theorem negative_boundary (a u : Rat) (hu : u<0) (ha : -1<a) :
  0 < (-1-a)/u ∧ a+((-1-a)/u)*u= -1 := by
  have hn : u ≠ 0 := by grind
  have he := @Rat.div_mul_cancel (-1-a) u hn
  constructor
  · by_cases h : 0 < (-1-a)/u
    · exact h
    · have hl : (-1-a)/u ≤ 0 := by grind
      have hm := Rat.mul_le_mul_of_nonneg_right hl (show 0≤ -u by grind)
      rw [Rat.mul_neg] at hm
      grind
  · grind

/-- For either sign of null coefficient, all smaller nonnegative steps remain
inside the coefficient box. -/
theorem step_positive (a u t : Rat) (hu : 0<u) (ha : -1≤a) (_hb : a≤1)
    (ht : 0≤t) (hs : t≤(1-a)/u) : -1≤a+t*u ∧ a+t*u≤1 := by
  have hn : u ≠ 0 := by grind
  have he := @Rat.div_mul_cancel (1-a) u hn
  have hm := Rat.mul_le_mul_of_nonneg_right hs (Rat.le_of_lt hu)
  have hz := Rat.mul_nonneg ht (Rat.le_of_lt hu)
  grind

theorem step_negative (a u t : Rat) (hu : u<0) (ha : -1≤a) (hb : a≤1)
    (ht : 0≤t) (hs : t≤(-1-a)/u) : -1≤a+t*u ∧ a+t*u≤1 := by
  have hn : u ≠ 0 := by grind
  have he := @Rat.div_mul_cancel (-1-a) u hn
  have hm := Rat.mul_le_mul_of_nonneg_right hs (show 0≤ -u by grind)
  rw [Rat.mul_neg, Rat.mul_neg] at hm
  have hz := Rat.mul_nonneg ht (show 0≤ -u by grind)
  rw [Rat.mul_neg] at hz
  grind

#print axioms det_relation
#print axioms null_move
#print axioms nearSign_valid
#print axioms nearSign_error
#print axioms positive_boundary
#print axioms negative_boundary
#print axioms step_positive
#print axioms step_negative

end BlockRounding105
