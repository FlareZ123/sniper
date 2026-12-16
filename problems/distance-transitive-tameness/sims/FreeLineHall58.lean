import Std

namespace FreeLineHall58

-- The graph-to-integer inequalities are established analytically in the
-- manuscript. X is the number of edges in the reverse cut, F the number
-- of regular vertices in the two Hall-cut sides, h the Hall deficiency.
theorem hall_cut_bound (s R f e m u t h F X FL FR : Int)
    (hm : m=s*R+e) (hut : u+t=m+h)
    (hfs : F=FL+FR) (hbalance : X+F=s*f-(R-1)*h)
    (hleft : R*s*f-R*FL-f*t ≤ X)
    (hright : R*s*f-R*FR-f*u ≤ X) :
    R*(R-1)*h+(R-2)*X ≤ f*(e+h) := by
  have hsum : 2*R*s*f-R*(FL+FR)-f*(u+t) ≤ 2*X := by
    calc
      _ = (R*s*f-R*FL-f*t) + (R*s*f-R*FR-f*u) := by grind
      _ ≤ X+X := Int.add_le_add hleft hright
      _ = 2*X := by omega
  rw [← hfs, hut, hm] at hsum
  have hF' : F=s*f-(R-1)*h-X := by omega
  rw [hF'] at hsum
  have hnormalize : 2*R*s*f-R*(s*f-(R-1)*h-X)-f*(s*R+e+h) =
      R*(R-1)*h+R*X-f*(e+h) := by grind
  rw [hnormalize] at hsum
  have hnorm2 : R*(R-1)*h+(R-2)*X = R*(R-1)*h+R*X-2*X := by grind
  rw [hnorm2]
  omega

theorem hall_obstruction (R f e h X : Int)
    (hR : 2 ≤ R) (hf : 0 ≤ f) (hh : 1 ≤ h) (hX : 0 ≤ X)
    (hstrict : f*(e+1) < R*(R-1))
    (hbound : R*(R-1)*h+(R-2)*X ≤ f*(e+h))
    (he : 0 ≤ e) : False := by
  have hpos : 0 ≤ R-2 := by omega
  have hmul := Int.mul_nonneg hpos hX
  have hdiff : 0 ≤ f*e := Int.mul_nonneg hf he
  have hcoef : f < R*(R-1) := by grind
  have hmon := Int.mul_le_mul_of_nonneg_left hh (show 0 ≤ R*(R-1)-f by omega)
  grind

theorem local_clique_near_boundary (R s f e : Int)
    (hR : 2 ≤ R) (hs : 2 ≤ s) (hf : 1 ≤ f) (he : e=s*f-R)
    (he0 : 0 ≤ e) (hnear : s+e ≤ R) : f*(e+1) < R*(R-1) := by
  have hfR : f ≤ R-1 := by
    have hmul := Int.mul_le_mul_of_nonneg_right hs (show 0 ≤ f by omega)
    grind
  have heR : e+1 ≤ R-1 := by omega
  have hmul := Int.mul_le_mul_of_nonneg_right hfR (show 0 ≤ e+1 by omega)
  have hmul2 := Int.mul_le_mul_of_nonneg_left heR (show 0 ≤ R-1 by omega)
  have hgap := Int.mul_pos (show 0 < R-1 by omega) (show (0:Int) < 1 by omega)
  grind

-- General quantitative statement, not just the perfect-matching case.
theorem hall_deficiency_bound (R f e h X : Int)
    (hR : 2 ≤ R) (hX : 0 ≤ X)
    (hbound : R*(R-1)*h+(R-2)*X ≤ f*(e+h)) :
    (R*(R-1)-f)*h ≤ f*e := by
  have hmul := Int.mul_nonneg (show 0 ≤ R-2 by omega) hX
  grind

-- The triangle-free unramified-prime exclusion reduces to these scalar
-- contradictions after comparing Fourier-block multiplicities.
theorem triangle_free_nonswap (k alpha beta R n : Int)
    (hk : 3 ≤ k) (hb : 1 ≤ beta) (ha : alpha < k)
    (hparam : n*R=(k-alpha)*(k+beta))
    (htrace : n*R=2*(k-alpha)) : False := by
  have hpos : 0 < k-alpha := by omega
  have hpos' : 0 < k+beta-2 := by omega
  have hmul := Int.mul_pos hpos hpos'
  grind

theorem triangle_free_swap (k alpha beta R n : Int)
    (hk : 3 ≤ k) (hR : 2 ≤ R) (hb : 0 < k+beta)
    (hparam : n*R=(k-alpha)*(k+beta))
    (htrace : n*R=2*(k+beta))
    (hprod : alpha*beta=k-R) (hsum : beta=alpha+R) : False := by
  have hfac : (k-alpha-2)*(k+beta)=0 := by grind
  have hzero := Int.mul_eq_zero.mp hfac
  have ha : alpha=k-2 := by omega
  have hmul := Int.mul_pos (show 0 < k-1 by omega) (show 0 < k-4+R by omega)
  rw [ha] at hprod hsum
  rw [hsum] at hprod
  have hf : (k-1)*(k-4+R)=(k-2)*(k-2+R)-(k-R) := by grind
  rw [hf] at hmul
  omega

#print axioms hall_cut_bound
#print axioms hall_obstruction
#print axioms local_clique_near_boundary
#print axioms hall_deficiency_bound
#print axioms triangle_free_nonswap
#print axioms triangle_free_swap
end FreeLineHall58
