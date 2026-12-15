import Std
namespace CRTGap62

theorem sector_sum (X P Q d e : Int) :
    (X-1)*(1+d-e)+(Q-1)*(e+P-d)+(1+P-d)
      = X+P*Q-d+(X-Q)*(d-e) := by grind

theorem adjacent_gap (X P Q d e : Int) (h : Q = X-1) :
    X+P*Q-1 - ((X-1)*(1+d-e)+(Q-1)*(e+P-d)+(1+P-d)) = e-1 := by
  subst Q
  grind

theorem strict_gap (X P Q d e : Int) (h : Q = X-1) (he : 2 ≤ e) :
    (X-1)*(1+d-e)+(Q-1)*(e+P-d)+(1+P-d) < X+P*Q-1 := by
  have t := adjacent_gap X P Q d e h
  omega

theorem less_balanced_split (D C X B : Int) (hd : 0 < D) (hx : D < X)
    (hb : X ≤ B) (hprod : D*C = X*B) : X+B < D+C := by
  have t := Int.mul_pos (show 0 < X-D by omega) (show 0 < B-D by omega)
  have he : D*(D+C-X-B) = (X-D)*(B-D) := by grind
  have hp : 0 < D*(D+C-X-B) := by rw [he]; exact t
  by_cases hn : X+B < D+C
  · exact hn
  · have hnon := Int.mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ D by omega) (show D+C-X-B ≤ 0 by omega)
    omega

#print axioms sector_sum
#print axioms adjacent_gap
#print axioms strict_gap
#print axioms less_balanced_split
end CRTGap62
