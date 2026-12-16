import Std

namespace PairOnlyDegreeBudget51

theorem long_contact_global_slack (s t k x : Nat)
    (hs : s = 43 + x) (horder : 2 * s <= 3 * t)
    (hk : 12 <= k) (hpenalty : 81 * t + 33 * k <= 3012) : x <= 5 := by omega

theorem very_long_contact_global_slack (s t k x : Nat)
    (hs : s = 43 + x) (horder : 2 * s <= 3 * t)
    (hk : 13 <= k) (hpenalty : 81 * t + 33 * k <= 3012) : x <= 3 := by omega

theorem maximal_chain_global_slack (s t k x : Nat)
    (hs : s = 43 + x) (horder : 2 * s <= 3 * t)
    (hk : 16 <= k) (hpenalty : 81 * t + 33 * k <= 3012) : x <= 2 := by omega

theorem repeated_support_12 (d h2 lambda : Nat)
    (hidentity : 2 * d + lambda = 32) (hbudget : h2 + lambda <= 5) :
    11 <= d - h2 := by omega

theorem repeated_support_13 (d h2 lambda : Nat)
    (hidentity : 2 * d + lambda = 32) (hbudget : h2 + lambda <= 3) :
    13 <= d - h2 := by omega

theorem repeated_support_16 (d h2 lambda : Nat)
    (hidentity : 2 * d + lambda = 32) (hbudget : h2 + lambda <= 2) :
    14 <= d - h2 := by omega

end PairOnlyDegreeBudget51
