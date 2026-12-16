import Std

namespace Mask50MarkAnchor50

/-- A35's equality case gives u=2 at an even saturated q8-row recipient
    and u=4 at an odd one. A36's marked-slot charge forces both occurrences
    of the unique mutual site edge to target that recipient. -/
theorem marked_recipient_forces_mutual_image_endpoint
    (odd : Bool) (u w : Nat) (hit : Bool)
    (hu : if odd then u = 4 else u = 2)
    (hcharge : if odd then 6 <= u + w else 4 <= u + w)
    (hslots : w = if hit then 2 else 0) :
    hit = true ∧ w = 2 := by
  cases odd <;> cases hit <;> simp_all <;> omega

/-- A clean-center mark supplies at least two actual tags at its recipient.
    If all saturated vertices outside the q8 row have zero tags, the
    distinguished recipient must lie in the q8 row. -/
theorem marked_recipient_lies_in_q8_row
    (inQ8 : Prop) (u : Nat)
    (hOutside : ¬ inQ8 -> u = 0)
    (hMark : 2 <= u) : inQ8 := by
  by_cases h : inQ8
  · exact h
  · have hu := hOutside h
    omega

#print axioms marked_recipient_forces_mutual_image_endpoint
#print axioms marked_recipient_lies_in_q8_row

end Mask50MarkAnchor50
