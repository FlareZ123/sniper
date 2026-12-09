import Std

namespace RectangleOverlap78

-- At the next-to-last potential descent failure, the two overrun
-- deficits spend at most three units of the remainder budget.
theorem near_top (Q D du dv deltaU deltaV C : Int)
    (_hQ : 4 ≤ Q) (hD : Q-3 ≤ D)
    (hdu : 1 ≤ deltaU ∧ deltaU ≤ du)
    (hdv : 1 ≤ deltaV ∧ deltaV ≤ dv)
    (hC : 0 ≤ C) (hEq : D = Q-C-du-dv) :
    (D=Q-3 ∨ D=Q-2) ∧ (deltaU=1 ∨ deltaV=1) ∧
    (D=Q-2 → du=1 ∧ dv=1 ∧ deltaU=1 ∧ deltaV=1 ∧ C=0) := by
  omega

theorem double_move (S T s t X Y delta : Int)
    (hX : X=S-s+delta) (hY : Y=T-t+1) (hd : 1≤delta)
    (hgap : s≤S-2) :
    S-X≤S-2 ∧ t+Y=T+1 := by omega

theorem strict_rectangle (S T S' T' : Int)
    (hS : S'≤S-2) (hT : T'≤T+1) : S'+T'<S+T := by omega

-- A two-factor deletion, retaining the witness hit, suffices whenever
-- at least two ordinary cap units drop.
theorem two_delete_gain (l c c' gamma : Int)
    (h : l-c=gamma) (hdrop : c'≤c-2) : gamma≤l-2-c' := by omega

-- Disjoint nonnegative cap increments identify the exact degree overlap.
theorem overlap_row (Xu Yv A B d : Int)
    (hd : 0≤d) (hA : 0≤A) (hB : 0≤B)
    (hzero : A=0 ∨ B=0) (h : Xu-Yv=d*(A-B)) :
    min Xu Yv = Xu-d*A ∧ min Xu Yv=Yv-d*B := by
  rcases hzero with ha|hb
  · subst A
    have hb' := Int.mul_nonneg hd hB
    simp only [Int.zero_sub, Int.mul_neg] at h
    have hxy : Xu≤Yv := by omega
    rw [Int.min_eq_left hxy]
    simp only [Int.mul_zero, Int.sub_zero]
    constructor <;> first | trivial | omega
  · subst B
    have ha' := Int.mul_nonneg hd hA
    simp only [Int.sub_zero] at h
    have hyx : Yv≤Xu := by omega
    rw [Int.min_eq_right hyx]
    simp only [Int.mul_zero, Int.sub_zero]
    constructor <;> first | trivial | omega

-- The high-g clone obstruction: private residuals are at least m-1;
-- a shared hit would require d-1 in that row. The total residual sum
-- fixed by gain is strictly smaller than this lower bound.
theorem shared_hit_impossible (d m C rho : Int)
    (hC : C≤m-2) (hrho : rho=d+m-2+C) : rho<d+2*m-3 := by omega

-- Complementary shared cyclic shifts cannot both avoid wrap if the
-- first residual is at least the subgroup step.
theorem two_row_wrap (d step r1 r2 : Int)
    (hs : 0<step ∧ step<d) (hr : step≤r1 ∧ r1<d)
    (hr2 : 0≤r2 ∧ r2<d) :
    (r1+d-step)%d+(r2+step)%d ≤ r1+r2 := by
  have h1 : (r1+d-step)%d=r1-step := by
    rw [show r1+d-step=r1-step+d by omega, Int.add_emod_right]
    exact Int.emod_eq_of_lt (by omega) (by omega)
  rw [h1]
  by_cases h : r2+step<d
  · have h2 : (r2+step)%d=r2+step := Int.emod_eq_of_lt (by omega) h
    rw [h2]; omega
  · have h2 : (r2+step)%d=r2+step-d := by
      rw [show r2+step=r2+step-d+d by omega, Int.add_emod_right]
      have hh0 : 0 ≤ r2+step-d := by omega
      have hh1 : r2+step-d < d := by omega
      rw [Int.emod_eq_of_lt hh0 hh1]; omega
    rw [h2]; omega

end RectangleOverlap78

#print axioms RectangleOverlap78.near_top
#print axioms RectangleOverlap78.double_move
#print axioms RectangleOverlap78.strict_rectangle
#print axioms RectangleOverlap78.two_delete_gain
#print axioms RectangleOverlap78.overlap_row
#print axioms RectangleOverlap78.shared_hit_impossible
#print axioms RectangleOverlap78.two_row_wrap
