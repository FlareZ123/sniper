import Std
namespace TimeOrdered72

-- A single oriented involution edge, with phase c+i*s.
-- The real energy loss is the squared complex mismatch, in rational coordinates.
theorem edge_energy (x y u v c s : Rat) (h : c*c+s*s=1) :
    (x-(c*u-s*v))*(x-(c*u-s*v)) + (y-(s*u+c*v))*(y-(s*u+c*v)) =
      x*x+y*y+u*u+v*v-2*(x*(c*u-s*v)+y*(s*u+c*v)) := by
  have h1 : (c*u-s*v)*(c*u-s*v)+(s*u+c*v)*(s*u+c*v) =
      (c*c+s*s)*(u*u+v*v) := by grind
  rw [h] at h1
  grind

-- Uniform edge weights on a fixed-point-free involution give half the energy
-- of both directions.  This scalar identity is the local dissipation formula.
theorem weighted_edge (w x y : Rat) :
    w*(x*x+y*y)-2*w*x*y = w*(x-y)*(x-y) := by grind

theorem weighted_average_square (a b x y : Rat) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hs : a+b ≤ 1) : (a*x+b*y)*(a*x+b*y) ≤ a*x*x+b*y*y := by
  have h1 : 0 ≤ a*b*(x-y)*(x-y) := by
    have h2 : 0 ≤ (x-y)*(x-y) := by
      rcases (Rat.le_total : x ≤ y ∨ y ≤ x) with h | h
      · have h3 := Rat.mul_nonneg (show 0 ≤ y-x by grind) (show 0 ≤ y-x by grind)
        grind
      · exact Rat.mul_nonneg (by grind) (by grind)
    have h3 := Rat.mul_nonneg (Rat.mul_nonneg ha hb) h2
    grind
  have hx : 0 ≤ x*x := by
    rcases (Rat.le_total : x ≤ 0 ∨ 0 ≤ x) with h | h
    · have h2 := Rat.mul_nonneg (show 0 ≤ -x by grind) (show 0 ≤ -x by grind)
      grind
    · exact Rat.mul_nonneg h h
  have hy : 0 ≤ y*y := by
    rcases (Rat.le_total : y ≤ 0 ∨ 0 ≤ y) with h | h
    · have h2 := Rat.mul_nonneg (show 0 ≤ -y by grind) (show 0 ≤ -y by grind)
      grind
    · exact Rat.mul_nonneg h h
  have hz : 0 ≤ (1-a-b)*(a*x*x+b*y*y) := by
    have h2 : 0 ≤ a*x*x := by have h3 := Rat.mul_nonneg ha hx; grind
    have h3 : 0 ≤ b*y*y := by have h4 := Rat.mul_nonneg hb hy; grind
    exact Rat.mul_nonneg (by grind) (by grind)
  grind

-- Forward and reverse directions of an allowed cube edge are complementary.
def allowed (rowBit target : Bool) : Bool := rowBit == target

theorem allowed_reverse (rowBit target : Bool) :
    allowed (!rowBit) target = !(allowed rowBit target) := by
  cases rowBit <;> cases target <;> decide

-- In the identical-row, opposite-target case, moving either coordinate flips
-- the same two row bits.  The four-cycle g,h,g,h is literally allowed.
theorem opposite_row_four_cycle (b : Bool) :
    allowed b b = true ∧ allowed (!b) (!b) = true ∧
    allowed (!(!b)) b = true ∧ allowed (!(!(!b))) (!b) = true := by
  cases b <;> decide

-- General online decoder state update: when the newly selected vertex has type g,
-- incoming parity from the past is d, and b is the contribution of the g count
-- to d.  Adding the vertex flips d by b and the future requirement v by 1+b.
-- Thus precisely one direction of the state-pair can accept it.
theorem online_reverse (d v b target : Bool) :
    ((v ^^ true ^^ b) == (target ^^ d)) =
      !(((v ^^ true ^^ b ^^ true ^^ b) == (target ^^ d ^^ b))) := by
  cases d <;> cases v <;> cases b <;> cases target <;> decide

-- The real semigroup estimate's final scalar reduction.  The proof of
-- observability supplies Z^2 >= beta^2/144; dissipation then gives this bound.
theorem hypocoercive_scalar (delta gamma beta2 z2 : Rat)
    (hg : 0 ≤ gamma) (hd : 2*gamma*z2 ≤ delta)
    (hz : beta2/144 ≤ z2) : gamma*beta2/72 ≤ delta := by
  have h : 0 ≤ gamma*(z2-beta2/144) := Rat.mul_nonneg hg (by grind)
  grind

#print axioms edge_energy
#print axioms weighted_edge
#print axioms weighted_average_square
#print axioms allowed_reverse
#print axioms opposite_row_four_cycle
#print axioms online_reverse
#print axioms hypocoercive_scalar
end TimeOrdered72
