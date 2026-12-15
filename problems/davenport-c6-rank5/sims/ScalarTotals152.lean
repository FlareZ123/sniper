import Std

namespace ScalarTotals152

theorem five_block_scalar_total
    (a0 a1 a2 a3 a4 p0 p1 p2 p3 p4 : Nat)
    (hp0 : p0 = 1) (hp1 : p1 = 1) (hp2 : p2 = 1)
    (hp3 : p3 = 1) (hp4 : p4 = 1)
    (hlocal : (a0*p0 + a1*p1 + a2*p2 + a3*p3 + a4*p4) % 3 = 2) :
    (a0 + a1 + a2 + a3 + a4) % 3 = 2 := by
  simp [hp0, hp1, hp2, hp3, hp4] at hlocal ⊢
  omega

theorem two_six_block_totals_forced_one
    (s2 s3 : Nat)
    (hs2 : s2 = 0 \/ s2 = 1)
    (hs3 : s3 = 0 \/ s3 = 1)
    (hglobal : (2 + s2 + s3) % 3 = 1) :
    s2 = 1 /\ s3 = 1 := by
  omega

theorem pairfree_322_scalar_filter
    (s2 s3 : Nat)
    (hs2 : s2 = 0 \/ s2 = 1)
    (hs3 : s3 = 0 \/ s3 = 1)
    (hglobal : (2 + s2 + s3) % 3 = 1) :
    (s2, s3) = (1, 1) := by
  have h := two_six_block_totals_forced_one s2 s3 hs2 hs3 hglobal
  exact Prod.ext h.1 h.2

end ScalarTotals152
