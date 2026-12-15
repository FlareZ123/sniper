import Lean

/-- Kernel cycle rank, degree excess, and subdivision/leaf counts give an exact
    defect identity. -/
theorem kernel_defect_identity (b m r s t ell : Int)
    (hr : r = m - b + 1)
    (hs : s = 2*m - 3*b) :
    3*r - (b+t+ell) = r+s+2-t-ell := by
  omega

/-- A graph with defect at most one must have at least r+s+1
    subdivision vertices plus leaves. -/
theorem low_defect_requires_surplus (r s t ell D : Int)
    (hD : D = r+s+2-t-ell)
    (h : D <= 1) :
    t+ell >= r+s+1 := by
  omega

/-- The complementary surplus bound immediately gives defect at least two. -/
theorem surplus_excludes_low_defect (r s t ell D : Int)
    (hD : D = r+s+2-t-ell)
    (h : t+ell <= r+s) :
    D >= 2 := by
  omega
