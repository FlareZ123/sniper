import Std

namespace PrescribedEndpointsDirector

theorem narrow_interval (lo hi x y : Int)
    (hx : lo ≤ x ∧ x ≤ hi) (hy : lo ≤ y ∧ y ≤ hi)
    (hw : hi - lo ≤ 1) : x = y ∨ x = y + 1 ∨ y = x + 1 := by
  omega

theorem zero_offset (lx ux ly uy j : Int)
    (hx : 0 ≤ ux - lx ∧ ux - lx ≤ 1)
    (hy : 0 ≤ uy - ly ∧ uy - ly ≤ 1)
    (hu : ux = uy + j) (hl : lx = ly - j) : j = 0 := by
  omega

theorem no_positive_offset (lx ux ly uy j : Int)
    (hx : ux - lx ≤ 1) (hy : 0 ≤ uy - ly)
    (hu : ux = uy + j) (hl : lx = ly - j) : j ≤ 0 := by
  omega

theorem right_slack_high (x y r dx dy lo : Int)
    (hxy : x = y + 1) (hd : dx = dy)
    (hs : r - x ≤ dx ∧ dx ≤ r - x + 1)
    (hl : r - dx ≤ lo ∧ lo ≤ y) :
    dx = r - x + 1 ∧ dy = r - y := by
  omega

theorem right_slack_low (x y r dx dy hi : Int)
    (hxy : y = x + 1) (hd : dx = dy)
    (hs : x - r ≤ dx ∧ dx ≤ x - r + 1)
    (hu : y ≤ hi ∧ hi ≤ r + dx) :
    dx = x - r + 1 ∧ dy = y - r := by
  omega

theorem impossible_order (x rx y ry : Nat)
    (h₁ : x < rx) (h₂ : rx < y) (h₃ : y < ry) (h₄ : ry < x) : False := by
  omega

end PrescribedEndpointsDirector

#print axioms PrescribedEndpointsDirector.narrow_interval
#print axioms PrescribedEndpointsDirector.zero_offset
#print axioms PrescribedEndpointsDirector.no_positive_offset
#print axioms PrescribedEndpointsDirector.right_slack_high
#print axioms PrescribedEndpointsDirector.right_slack_low
#print axioms PrescribedEndpointsDirector.impossible_order
