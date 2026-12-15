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

/-- Integer-valued suffix indicator and the exact departure contribution. -/
def suffixBitInt (h x : Nat) : Int := if h <= x then 1 else 0

def departureDelta (h z y : Nat) : Int := suffixBitInt h z - suffixBitInt h y

/-- The entire post-departure domination test reduces to the interval
(z,y]: either y<=z, or every cut in that interval had at least one unit
of pre-existing slack. -/
theorem departure_safety_iff
    (slack : Nat → Int) (z y : Nat)
    (hdom : ∀ h, 0 <= slack h) :
    (∀ h, 0 <= slack h + departureDelta h z y) ↔
      (y <= z ∨ ∀ h, z < h → h <= y → 1 <= slack h) := by
  constructor
  · intro hsafe
    by_cases hyz : y <= z
    · exact Or.inl hyz
    · right
      intro h hzh hhy
      have hzbit : suffixBitInt h z = 0 := by
        simp [suffixBitInt, Nat.not_le.mpr hzh]
      have hybit : suffixBitInt h y = 1 := by
        simp [suffixBitInt, hhy]
      have hh := hsafe h
      simp [departureDelta, hzbit, hybit] at hh
      omega
  · intro hs h
    rcases hs with hyz | hpos
    · have hbits : 0 <= departureDelta h z y := by
        unfold departureDelta suffixBitInt
        by_cases hy : h <= y
        · have hz : h <= z := Nat.le_trans hy hyz
          simp [hy, hz]
        · simp [hy]
      have hs := hdom h
      omega
    · by_cases hcut : z < h ∧ h <= y
      · have hp := hpos h hcut.1 hcut.2
        have hzbit : suffixBitInt h z = 0 := by
          simp [suffixBitInt, Nat.not_le.mpr hcut.1]
        have hybit : suffixBitInt h y = 1 := by
          simp [suffixBitInt, hcut.2]
        simp [departureDelta, hzbit, hybit]
        omega
      · have hbits : 0 <= departureDelta h z y := by
          unfold departureDelta suffixBitInt
          by_cases hy : h <= y
          · have hz : h <= z := by
              by_contra hn
              exact hcut ⟨Nat.lt_of_not_ge hn, hy⟩
            simp [hy, hz]
          · simp [hy]
        have hs0 := hdom h
        omega

end AsyncDepartureSlack26
