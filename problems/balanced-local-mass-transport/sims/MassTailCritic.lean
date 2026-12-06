import Std
namespace CriticMass

def positive (a : Rat) : Rat := max a 0
def negative (a : Rat) : Rat := max (-a) 0

theorem positive_nonneg (a : Rat) : 0 ≤ positive a := by
  unfold positive
  grind
theorem negative_nonneg (a : Rat) : 0 ≤ negative a := by
  unfold negative
  grind
theorem parts (a : Rat) : positive a - negative a = a := by
  unfold positive negative
  grind

def incoming (a b c : Rat) : Rat :=
  positive a + 2 * negative b + positive c

def outgoing (a b c : Rat) : Rat :=
  negative a + 2 * positive b + negative c

theorem local_net (a b c : Rat) :
    incoming a b c - outgoing a b c = a - 2*b + c := by
  have ha := parts a
  have hb := parts b
  have hc := parts c
  unfold incoming outgoing
  grind

theorem outgoing_nonneg (a b c : Rat) : 0 ≤ outgoing a b c := by
  have ha := negative_nonneg a
  have hb := positive_nonneg b
  have hc := negative_nonneg c
  unfold outgoing
  grind

theorem incoming_nonneg (a b c : Rat) : 0 ≤ incoming a b c := by
  have ha := positive_nonneg a
  have hb := negative_nonneg b
  have hc := positive_nonneg c
  unfold incoming
  grind

theorem exact_local_step (mass a b c : Rat) (h : outgoing a b c ≤ mass) :
    0 ≤ mass - outgoing a b c ∧
    0 ≤ mass - outgoing a b c + incoming a b c ∧
    mass - outgoing a b c + incoming a b c = mass + (a - 2*b + c) := by
  have hn := incoming_nonneg a b c
  have he := local_net a b c
  grind

-- The oriented triple has equal mass and first moment in both orientations.
theorem triple_balance (z c : Int) :
    c + c = 2*c ∧ c*z + c*(z+2) = 2*c*(z+1) := by
  grind

-- Affine shifts leave the second difference unchanged.
theorem affine_shift (u v w s t : Int) :
    (u+s+2*t) - 2*(v+s+t) + (w+s) = u-2*v+w := by
  omega

-- The two limiting slopes cannot both vanish when the total defect is nonzero.
theorem slope_obstruction (left right defect : Rat) (h : right - left = defect)
    (hne : defect ≠ 0) : left ≠ 0 ∨ right ≠ 0 := by
  grind

#print axioms parts
#print axioms local_net
#print axioms exact_local_step
#print axioms triple_balance
#print axioms affine_shift
#print axioms slope_obstruction
end CriticMass
