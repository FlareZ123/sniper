import Lean

namespace PaletteTwoRootParityAgent47

/-- The half-degree parity at a root with 2*r+1 cross incidences
and 2*l loop incidences. -/
theorem root_half_degree (r l : Nat) :
    (2 * r + 1 + 2 * l) / 2 = r + l := by
  omega

/--
Arithmetic core of the two-root rigid-reserve exclusion.
There are 2*r+1 cross normals and lu+lv loop normals. Every normal
has degree two and negative prescribed parity in the original gauge.
cRoot and cOutside sum the elementary proper-colouring bits on the
roots and all normal components; bOutside sums floor(deg/2) on the
normal components. The global elementary colouring has even total
parity, while delta is the parity of the colour difference between
the two roots.
-/
theorem rigid_two_root_degree_parity
    (r lu lv delta cRoot cOutside bOutside : Nat)
    (hRootColor : cRoot % 2 = delta % 2)
    (hTotalColor : (cRoot + cOutside) % 2 = 0)
    (hAllNormalsNegative : (cOutside + bOutside) % 2 =
      (2 * r + 1 + lu + lv) % 2) :
    ((r + lu) + (r + lv) + bOutside) % 2 = (delta + 1) % 2 := by
  omega

/-- A genuine root edge makes the root colours differ, so the rigid
reserve forces even total half-degree parity, contradicting parity-bad. -/
theorem rigid_two_root_excludes_genuine_parity_bad
    (r lu lv cRoot cOutside bOutside : Nat)
    (hRootColorsDiffer : cRoot % 2 = 1)
    (hTotalColor : (cRoot + cOutside) % 2 = 0)
    (hAllNormalsNegative : (cOutside + bOutside) % 2 =
      (2 * r + 1 + lu + lv) % 2)
    (hParityBad : ((r + lu) + (r + lv) + bOutside) % 2 = 1) :
    False := by
  have h := rigid_two_root_degree_parity r lu lv 1 cRoot cOutside bOutside
    hRootColorsDiffer hTotalColor hAllNormalsNegative
  omega

#print axioms root_half_degree
#print axioms rigid_two_root_degree_parity
#print axioms rigid_two_root_excludes_genuine_parity_bad

end PaletteTwoRootParityAgent47
