import Lean

namespace AsyncDepartureSlack26

/-- Indicator that a site contributes to the suffix beginning at h. -/
def suffixBit (h x : Nat) : Nat := if h <= x then 1 else 0

/-- Exact bookkeeping identity for deleting one site from each suffix count.
If c + slack = d before deletion, then after deleting z from the left and y
from the right, the same slack equation holds after adding their indicators. -/
theorem deletion_slack_identity
    (c d slack h z y : Nat)
    (hdom : c + slack = d)
    (hz : suffixBit h z <= c)
    (hy : suffixBit h y <= d) :
    (c - suffixBit h z) + slack + suffixBit h z =
      (d - suffixBit h y) + suffixBit h y := by
  simp [suffixBit]
  omega

/-- If the right-hand departure is no farther right than the left-hand
departure, deletion cannot consume suffix slack. -/
theorem deletion_preserves_slack
    (c d slack h z y : Nat)
    (hdom : c + slack = d)
    (hz : suffixBit h z <= c)
    (hy : suffixBit h y <= d)
    (horder : y <= z) :
    c - suffixBit h z <= d - suffixBit h y := by
  have hbits : suffixBit h y <= suffixBit h z := by
    simp [suffixBit]
    split <;> omega
  omega

/-- A right departure strictly to the right of z consumes exactly one unit
at cuts z < h <= y. In particular zero slack is lost at that cut. -/
theorem right_departure_consumes_one
    (c d slack h z y : Nat)
    (hdom : c + slack = d)
    (hz : suffixBit h z <= c)
    (hy : suffixBit h y <= d)
    (hcut : z < h)
    (hright : h <= y) :
    (d - suffixBit h y) - (c - suffixBit h z) = slack - 1 := by
  simp [suffixBit, Nat.not_le.mpr hcut, Nat.le_of_lt hcut, hright]
  omega

end AsyncDepartureSlack26
