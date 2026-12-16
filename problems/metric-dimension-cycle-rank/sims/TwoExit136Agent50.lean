import Std
namespace TwoExit136Agent50
/-- Exact two-exit identity for a closed region with two boundary edges. -/
theorem two_exit_eq_iff (ell x y : Nat) (hell : 0 < ell) :
    min (1+x) (ell+1+y) = min (ell+1+x) (1+y) ↔ x=y := by
  constructor
  · intro h
    by_cases hxy : x < y
    · have hleft : min (1+x) (ell+1+y) = 1+x := Nat.min_eq_left (by omega)
      rcases Nat.le_total (ell+1+x) (1+y) with hle | hle
      · have hright : min (ell+1+x) (1+y) = ell+1+x := Nat.min_eq_left hle
        rw [hleft, hright] at h
        omega
      · have hright : min (ell+1+x) (1+y) = 1+y := Nat.min_eq_right hle
        rw [hleft, hright] at h
        omega
    · have hyx : y < x := by omega
      have hleft : min (1+x) (ell+1+y) = ell+1+y := Nat.min_eq_right (by omega)
      rcases Nat.le_total (ell+1+x) (1+y) with hle | hle
      · have hright : min (ell+1+x) (1+y) = ell+1+x := Nat.min_eq_left hle
        rw [hleft, hright] at h
        omega
      · have hright : min (ell+1+x) (1+y) = 1+y := Nat.min_eq_right hle
        rw [hleft, hright] at h
        omega
  · intro h
    subst y
    simp
end TwoExit136Agent50
#print axioms TwoExit136Agent50.two_exit_eq_iff
