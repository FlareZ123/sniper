import Std

namespace BiregularOrientation61

/-- Exact selected indegree list for an (8,2)-biregular robust orientation,
    after prescribing B selected degree one. -/
theorem indegree_list : ∀ x : Fin 9,
    (Int.gcd 6 ((x.val : Int)-1)=1) ↔
    (x.val=0 ∨ x.val=2 ∨ x.val=6 ∨ x.val=8) := by decide

/-- The imbalance parametrization used in the exhaustive cut checker. -/
theorem profile_primitive (z : Int) (hz : z=-2 ∨ z=-1 ∨ z=1 ∨ z=2) :
    0≤4+2*z ∧ 4+2*z≤8 ∧ Int.gcd 6 (3+2*z)=1 := by
  rcases hz with h|h|h|h <;> subst z <;> decide

/-- Scaled Hakimi cut condition for one subset of an 8-regular multigraph. -/
theorem orientation_cut (v e c z : Int) (h : 8*v=2*e+c) :
    e≤4*v+2*z ↔ -c≤4*z := by omega

/-- The analogous signed difference remains primitive for every r=4k
    with r>=8, when z=±1 or ±2; the number h=r/2-1 is odd. -/
theorem general_primitive (h : Int) (ho : h%2=1) (z : Int)
    (hz : z=-2 ∨ z=-1 ∨ z=1 ∨ z=2) :
    Int.gcd (2*h) (h+2*z)=1 := by
  apply Int.gcd_eq_one_iff.mpr
  intro c hc1 hc2
  have hd := Int.dvd_sub (Int.dvd_mul_of_dvd_right (b:=2) hc2) hc1
  have heq : 2*(h+2*z)-2*h=4*z := by omega
  rw [heq] at hd
  have hodd : ¬ (2:Int) ∣ c := by
    intro h2
    have hb := Int.dvd_iff_emod_eq_zero.mp (Int.dvd_trans h2 hc2)
    omega
  rcases hz with hz|hz|hz|hz <;> subst z <;> simp at hd
  all_goals
    have hcne : c≠0 := by
      intro hzero;subst c;simp at hd
    have hbound : c.natAbs≤8 := by
      have hd' := Int.natAbs_dvd_natAbs.mpr hd
      exact Nat.le_trans (Nat.le_of_dvd (by decide) hd') (by decide)
    have hcsmall : c=-8 ∨ c=-7 ∨ c=-6 ∨ c=-5 ∨ c=-4 ∨ c=-3 ∨ c=-2 ∨ c=-1 ∨ c=1 ∨ c=2 ∨ c=3 ∨ c=4 ∨ c=5 ∨ c=6 ∨ c=7 ∨ c=8 := by omega
    rcases hcsmall with hc|hc|hc|hc|hc|hc|hc|hc|hc|hc|hc|hc|hc|hc|hc|hc <;> subst c <;> first | decide | exact False.elim (hodd (by decide)) | contradiction

#print axioms indegree_list
#print axioms profile_primitive
#print axioms orientation_cut
#print axioms general_primitive
end BiregularOrientation61
