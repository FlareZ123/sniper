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

theorem smallest_partition_degree_12 (s t smin : Nat)
    (hs : 43 <= s) (ht : t <= 32) (hdecomp : s = t + smin) :
    11 <= smin := by omega

theorem smallest_partition_degree_13 (s t smin : Nat)
    (hs : 43 <= s) (ht : t <= 31) (hdecomp : s = t + smin) :
    12 <= smin := by omega

theorem smallest_partition_degree_16 (s t smin : Nat)
    (hs : 43 <= s) (ht : t <= 30) (hdecomp : s = t + smin) :
    13 <= smin := by omega

theorem each_partition_repeat_12 (sigma d h2 : Nat)
    (hsigma : sigma <= 21) (hdegree : 25 + h2 = sigma + 2 * d) :
    2 <= d := by omega

theorem each_partition_repeat_13 (sigma d h2 : Nat)
    (hsigma : sigma <= 19) (hdegree : 25 + h2 = sigma + 2 * d) :
    3 <= d := by omega

theorem each_partition_repeat_16 (sigma d h2 : Nat)
    (hsigma : sigma <= 17) (hdegree : 25 + h2 = sigma + 2 * d) :
    4 <= d := by omega

theorem cubic_count_15_bound (n3 : Nat)
    (hdegree : 15 + 2 * n3 <= 19) : n3 <= 2 := by omega

theorem cubic_count_16_bound (n3 : Nat)
    (hdegree : 16 + 2 * n3 <= 17) : n3 = 0 := by omega

theorem two_cubic_parity_conflict (d : Nat)
    (hdegree : 25 = 12 + 2 * d) : False := by omega

theorem line_count_15 (n1 n3 : Nat)
    (hcontact : 15 = n1 + n3) (hcubics : n3 <= 1) :
    14 <= n1 := by omega

theorem line_count_16 (n1 n3 : Nat)
    (hcontact : 16 = n1 + n3) (hcubics : n3 = 0) :
    n1 = 16 := by omega

theorem flex_count_conflict (n1 : Nat)
    (hneeded : 14 <= n1) (hflex : n1 <= 12) : False := by omega

theorem flex_count_conflict_14 (n1 : Nat)
    (hneeded : 12 <= n1) (hflex : n1 <= 11) : False := by omega

theorem no_repeat_14 (n1 n3 : Nat)
    (hcontact : 14 = n1 + n3) (hline : n1 <= 4)
    (hdegree : 14 + 2 * n3 <= 19) : False := by omega

theorem no_repeat_15 (n1 n3 : Nat)
    (hcontact : 15 = n1 + n3) (hline : n1 <= 4)
    (hdegree : 15 + 2 * n3 <= 19) : False := by omega

theorem no_repeat_16 (n1 n3 : Nat)
    (hcontact : 16 = n1 + n3) (hline : n1 <= 4)
    (hdegree : 16 + 2 * n3 <= 17) : False := by omega

theorem k13_cubic_lower (n1 n3 : Nat)
    (hcontact : 13 = n1 + n3) (hline : n1 <= 12) : 1 <= n3 := by omega

theorem k13_cubic_upper (n3 : Nat)
    (hdegree : 13 + 2 * n3 <= 19) : n3 <= 3 := by omega

theorem k13_cubic_after_parity (n3 : Nat)
    (hbound : n3 <= 3) (hparity : Not (n3 = 3)) : n3 <= 2 := by omega

theorem k12_cubic_upper (n3 : Nat)
    (hdegree : 12 + 2 * n3 <= 21) : n3 <= 4 := by omega

theorem k16_repeated_contact_min (n1 repeated : Nat)
    (hcontact : 16 = n1 + repeated) (hline : n1 <= 4) :
    12 <= repeated := by omega

theorem flex_polar_bound (n : Nat)
    (hbezout : 2 + 2 * n <= 12) : n <= 5 := by omega

theorem no_repeat_12 (n1 n3 : Nat)
    (hcontact : 12 = n1 + n3) (hline : n1 <= 5)
    (hdegree : 12 + 2 * n3 <= 21) : False := by omega

theorem no_repeat_13 (n1 n3 : Nat)
    (hcontact : 13 = n1 + n3) (hline : n1 <= 5)
    (hdegree : 13 + 2 * n3 <= 19) : False := by omega

theorem no_all_repeated_transverse_lines (n1 m1 excess : Nat)
    (hcontact : 16 = n1 + m1 + excess)
    (hjoint : n1 + m1 <= 4) (hexcess : excess <= 7) : False := by omega

end PairOnlyDegreeBudget51
