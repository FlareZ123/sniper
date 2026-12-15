import Std

namespace MaximumPort136

-- A strict deepest-port advantage survives the shared terminal alternative.
theorem minimum_separates (j H ga gb : Int)
    (hj : j < H) (hg : ga < gb) :
    min (j + ga) (H - j + (H + ga)) <
      min (j + gb) (H - j + (H + ga)) := by
  have h : j + ga < H - j + (H + ga) := by omega
  rw [Int.min_eq_left (Int.le_of_lt h)]
  exact Int.lt_min.mpr ⟨by omega, h⟩

theorem deeper_port (hs L lb db : Int)
    (hl : lb < L) (hb : hs - lb <= db) :
    hs - 2*L < db - lb := by omega

theorem equal_port (hs L db : Int)
    (hb : hs - L < db) : hs - 2*L < db - L := by omega

theorem critical_unequal (hs hx hy dy : Int)
    (hxy : hy < hx) (hb : hs - hy <= dy) :
    (hs - hx) - hx < dy - hy := by omega

theorem critical_depth (j d D L : Nat)
    (hj : j <= d+1) (hd : d <= D) (hL : D < L) : j <= L := by omega

#print axioms minimum_separates
#print axioms deeper_port
#print axioms equal_port
#print axioms critical_unequal
#print axioms critical_depth
end MaximumPort136
