import Std

namespace FixedLinkProjection24

/-- Arithmetic core of the fixed-largest-vertex link projection. -/
theorem fixed_link_matching_transfer
    (yE yF yG xEa xFb xGc : Int)
    (hE : yE <= xEa) (hF : yF <= xFb)
    (hM : xEa + xFb + xGc <= 2)
    (hG : yG = xGc) :
    yE + yF + yG <= 2 := by omega

/-- The lower pair row is witnessed by the original P row. -/
theorem fixed_link_pair_transfer
    (yE yF xE xF : Int)
    (hP : xE + xF <= 1)
    (hE : yE = xE)
    (hF : yF = xF) :
    yE + yF <= 1 := by omega

/-- Prefix excess only increases when deleting vertices before the largest c. -/
theorem fixed_link_threshold_prefix
    (excessOriginal removedBefore : Int)
    (hRemoved : 0 <= removedBefore) :
    excessOriginal <= excessOriginal + removedBefore := by omega

/-- Adjoining the same c preserves the shifted order. -/
theorem fixed_link_shift_transfer
    (yEarlier yLater xEarlier xLater : Int)
    (hEarlier : yEarlier = xEarlier)
    (hLater : yLater = xLater)
    (hShift : xEarlier >= xLater) :
    yEarlier >= yLater := by omega

#print axioms fixed_link_matching_transfer
#print axioms fixed_link_pair_transfer
#print axioms fixed_link_threshold_prefix
#print axioms fixed_link_shift_transfer

end FixedLinkProjection24
