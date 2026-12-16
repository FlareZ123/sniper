import Std

namespace PairOnlyDegreeBudget51

theorem long_contact_global_slack (k h2 lambda : Nat)
    (hk : 12 <= k) (hpenalty : 54 * (h2 + lambda) + 33 * k <= 690) :
    h2 + lambda <= 5 := by omega

theorem very_long_contact_global_slack (k h2 lambda : Nat)
    (hk : 15 <= k) (hpenalty : 54 * (h2 + lambda) + 33 * k <= 690) :
    h2 + lambda <= 3 := by omega

theorem repeated_part_degree_lower (d lambda : Nat)
    (hidentity : 2 * d + lambda = 32) (hlambda : lambda <= 5) :
    14 <= d := by omega

theorem very_long_repeated_part_degree (d lambda : Nat)
    (hidentity : 2 * d + lambda = 32) (hlambda : lambda <= 3) :
    15 <= d := by omega

theorem transverse_component_budget (k w : Nat)
    (hcontact : k <= w) (hrestriction : 4 * w <= 37) : k <= 9 := by omega

theorem penalty_floor_at_12 (h2 lambda : Nat)
    (h : 54 * (h2 + lambda) + 33 * 12 <= 690) : h2 + lambda <= 5 := by omega

theorem penalty_floor_at_13 (h2 lambda : Nat)
    (h : 54 * (h2 + lambda) + 33 * 13 <= 690) : h2 + lambda <= 4 := by omega

theorem penalty_floor_at_14 (h2 lambda : Nat)
    (h : 54 * (h2 + lambda) + 33 * 14 <= 690) : h2 + lambda <= 4 := by omega

theorem penalty_floor_at_15 (h2 lambda : Nat)
    (h : 54 * (h2 + lambda) + 33 * 15 <= 690) : h2 + lambda <= 3 := by omega

theorem penalty_floor_at_16 (h2 lambda : Nat)
    (h : 54 * (h2 + lambda) + 33 * 16 <= 690) : h2 + lambda <= 3 := by omega

end PairOnlyDegreeBudget51
