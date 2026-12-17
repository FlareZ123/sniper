import Lean
import Lean.Elab.Tactic.Omega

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
  have hc : c - suffixBit h z + suffixBit h z = c := Nat.sub_add_cancel hz
  have hd : d - suffixBit h y + suffixBit h y = d := Nat.sub_add_cancel hy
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
    by_cases hy' : h <= y
    · have hz' : h <= z := Nat.le_trans hy' horder
      simp [suffixBit, hy', hz']
    · simp [suffixBit, hy']
  have hc : c - suffixBit h z + suffixBit h z = c := Nat.sub_add_cancel hz
  have hd : d - suffixBit h y + suffixBit h y = d := Nat.sub_add_cancel hy
  omega

/-- A right departure strictly to the right of z consumes one unit
at cuts z < h <= y, provided positive slack was available. -/
theorem right_departure_consumes_one
    (c d slack h z y : Nat)
    (hdom : c + slack = d)
    (hz : suffixBit h z <= c)
    (hcut : z < h)
    (hright : h <= y)
    (hpositive : 0 < slack) :
    (d - suffixBit h y) - (c - suffixBit h z) = slack - 1 := by
  have hzbit : suffixBit h z = 0 := by
    simp [suffixBit, Nat.not_le.mpr hcut]
  have hybit : suffixBit h y = 1 := by
    simp [suffixBit, hright]
  rw [hzbit, hybit]
  omega

/-- If the available slack is zero, a right departure across the cut
destroys tail domination rather than producing a negative natural slack. -/
theorem zero_slack_departure_breaks
    (c d h y : Nat)
    (hdom : c = d)
    (hy : suffixBit h y <= d)
    (hright : h <= y) :
    ¬ c <= d - suffixBit h y := by
  have hybit : suffixBit h y = 1 := by
    simp [suffixBit, hright]
  rw [hybit, hdom]
  omega

end AsyncDepartureSlack26
