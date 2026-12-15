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
  unfold suffixBit
  split_ifs <;> omega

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
    unfold suffixBit
    split_ifs <;> omega
  omega

/-- A right departure strictly to the right of z consumes one unit
at cuts z < h <= y, provided positive slack was available. -/
theorem right_departure_consumes_one
    (c d slack h z y : Nat)
    (hdom : c + slack = d)
    (hz : suffixBit h z <= c)
    (hy : suffixBit h y <= d)
    (hcut : z < h)
    (hright : h <= y)
    (hpositive : 0 < slack) :
    (d - suffixBit h y) - (c - suffixBit h z) = slack - 1 := by
  have hzbit : suffixBit h z = 0 := by
    unfold suffixBit
    split_ifs <;> omega
  have hybit : suffixBit h y = 1 := by
    unfold suffixBit
    split_ifs <;> omega
  rw [hzbit, hybit]
  omega

/-- If the available slack is zero, a right departure across the cut
destroys tail domination rather than producing a negative natural slack. -/
theorem zero_slack_departure_breaks
    (c d h z y : Nat)
    (hdom : c = d)
    (hy : suffixBit h y <= d)
    (hcut : z < h)
    (hright : h <= y) :
    ¬ c <= d - suffixBit h y := by
  have hybit : suffixBit h y = 1 := by
    unfold suffixBit
    split_ifs <;> omega
  rw [hybit, hdom]
  omega

end AsyncDepartureSlack26
