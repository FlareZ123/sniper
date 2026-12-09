import Std.Tactic

/-- The HH-cut injection leaves at most one uncharged cut per cut interior run. -/
theorem run_defect (B k x y u ell D z s : Int)
    (hk : k<=B) (hinj : x+y<=k+u)
    (hD : D>=2*B-2+ell-x-y+z+s) :
    D>=B-2+ell-u+z+s := by omega

theorem run_envelope (B S D ell u q z s : Int)
    (hD : D=B*B+2*B-1-S)
    (h : D>=B-2+ell-u+z+s)
    (hu : u<=q) (hz : 0<=z) (hs : 0<=s) (he : D>=ell) :
    S<=B*B+B+1-ell+min q (B-2) := by
  omega

/-- Real or rational arguments may be scaled to integer units. -/
theorem cluster_pay (p s u K : Int) (hp : 1<=p) (hs : 0<=s)
    (h : p*(u-K)<=s) : u-K<=s := by
  by_cases hu : 0<=u-K
  · have h' := Int.mul_le_mul_of_nonneg_right hp hu
    simp at h'
    omega
  · omega

theorem run_cluster_envelope (B S D ell u K z s : Int)
    (hD : D=B*B+2*B-1-S)
    (h : D>=B-2+ell-u+z+s) (hc : u-K<=s)
    (hz : 0<=z) (he : D>=ell) :
    S<=B*B+B+1-ell+min K (B-2) := by
  omega

/-- Defect of the explicit light-singleton construction. -/
theorem extremizer_light_zero (B q ell S : Int)
    (h : S=B*B+2*B-1-(ell+B-2-q)) (hq : q<=B-2) :
    S=B*B+B+1-ell+min q (B-2) := by omega

theorem extremizer_heavy_zero (B q ell S : Int)
    (h : S=B*B+2*B-1-ell) (hq : B-2<=q) :
    S=B*B+B+1-ell+min q (B-2) := by omega

theorem run_additive_one (B S ell K f : Int)
    (hS : S<=B*B+B+1-ell+K) (hK : K<=B+ell-f) :
    S<=(B+1)*(B+1)-f := by
  rw [Int.add_mul,Int.mul_add,Int.mul_add]; simp; omega

#print axioms run_defect
#print axioms run_envelope
#print axioms cluster_pay
#print axioms run_cluster_envelope
#print axioms extremizer_light_zero
#print axioms extremizer_heavy_zero
#print axioms run_additive_one
