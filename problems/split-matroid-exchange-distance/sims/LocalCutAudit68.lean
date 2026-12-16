import Std

namespace LocalCutAudit68

-- Arithmetic consequences used in the five-row subcut and local-count arguments.
-- This does not formalize the matroid donor lemmas or the finite profile census.

theorem subcut_common_cap (s common : Nat)
    (h : common + 3 <= 3*s) : common <= 3*s - 3 := by omega

theorem internal_edges_cap (internal matched common cap : Nat)
    (h1 : internal <= matched) (h2 : matched <= common) (h3 : common <= cap) :
    internal <= cap := by omega

theorem five_row_four_subcut_cap (common internal : Nat)
    (hdef : common + 3 <= 12) (hmatched : internal <= common) :
    internal <= 9 := by omega

theorem local_target_count (n p : Nat)
    (h : 4*(n-p) <= 3*n) : n <= 4*p := by omega

theorem balanced_mass_identity (n B slack : Nat)
    (h : 3*n + B = 4*n + slack + 2) : B = n + 2 + slack := by omega

end LocalCutAudit68
