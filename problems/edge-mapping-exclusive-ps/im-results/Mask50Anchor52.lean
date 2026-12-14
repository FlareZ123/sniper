import Std

namespace Mask50Anchor52

/-- The mask-50 row pattern forces at least four actual tags at the unit
site with one mutual and no asymmetric incoming site incidence. -/
theorem site_tag_lower_bound
    (u0 u1 u2 D : Nat)
    (h0 : 4 <= u0)
    (h1 : 2 <= u1)
    (h2 : 2 <= u2)
    (h1odd : D = 3 -> 4 <= u1) :
    8 <= u0 + u1 + u2 /\ (D = 3 -> 10 <= u0 + u1 + u2) := by
  constructor <;> omega

/-- One clean marked unit row, two deficient leaves in the q8 row, and one
mutual site pair give the anchor inequality
  S + 1 + (U+4)/2 <= 10.
Together with the site tag lower bounds this rules out O=S+D>=6. -/
theorem mask50_exclusion
    (u0 u1 u2 D S : Nat)
    (h0 : 4 <= u0)
    (h1 : 2 <= u1)
    (h2 : 2 <= u2)
    (h1odd : D = 3 -> 4 <= u1)
    (hD : D <= 3)
    (hAnchor : S + 1 + (u0 + u1 + u2 + 4) / 2 <= 10)
    (hCounterexample : 6 <= S + D) : False := by
  by_cases hd : D = 3
  · have hu : 10 <= u0 + u1 + u2 := (site_tag_lower_bound u0 u1 u2 D h0 h1 h2 h1odd).2 hd
    have hs : S <= 2 := by omega
    omega
  · have hd2 : D <= 2 := by omega
    have hu : 8 <= u0 + u1 + u2 := (site_tag_lower_bound u0 u1 u2 D h0 h1 h2 h1odd).1
    have hs : S <= 3 := by omega
    omega

#print axioms site_tag_lower_bound
#print axioms mask50_exclusion

end Mask50Anchor52
