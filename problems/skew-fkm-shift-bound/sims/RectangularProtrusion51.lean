import Std

namespace RectangularProtrusion51

-- Exact grouped difference after clearing denominators of the small quotient.
theorem group_linear (D C L t : Int) :
    (t+L-1)*(D*t+C) - (t-1)*(D*(t-1)+C) =
      (L+1)*D*t+L*C-D := by grind

theorem group_quadratic (D U V L t : Int) :
    (t+L-1)*(D*t*t+U*t+V) - (t-1)*(D*(t-1)*(t-1)+U*(t-1)+V) =
      (L+2)*D*t*t+((L+1)*U-3*D)*t+L*V+D-U := by grind

theorem middle_endpoint (D U V L K : Int) :
    ((L+1)*U-3*D)*K-2*(L*V+D-U) =
      L*(U*K-2*V)+(U-3*D)*K+2*U-2*D := by grind

theorem high_endpoint (D U V L K : Int) :
    (L+2)*D*K*K-((L+1)*U-3*D)*K+L*V+D-U =
      L*(D*K*K-U*K+V)+(2*D*K-U)*(K+1)+D*(K+1) := by grind

theorem product_excess (a b : Int) (ha : 1 ≤ a) (hb : 1 ≤ b) :
    a+b ≤ a*b+1 := by
  have h : 0 ≤ (a-1)*(b-1) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem mixed_middle_positive (D U V L K : Int)
    (hD : 0 < D) (hU : 2*D ≤ U) (hV : V ≤ D)
    (hL : 2 ≤ L) (hK : 2 ≤ K) :
    0 < ((L+1)*U-3*D)*K-2*(L*V+D-U) := by
  have h1 : 0 ≤ (U-2*D)*K := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ D*(K-2) := Int.mul_nonneg (by omega) (by omega)
  have h3 : 0 ≤ (L-1)*(U*K-2*V) := Int.mul_nonneg (by omega) (by grind)
  grind

theorem mixed_high_positive (D U V L K : Int)
    (hD : 0 < D) (hL : 0 ≤ L) (hK : 0 ≤ K)
    (hU : U ≤ 2*D*K) (hP : 0 ≤ D*K*K-U*K+V) :
    0 < (L+2)*D*K*K-((L+1)*U-3*D)*K+L*V+D-U := by
  have h1 : 0 ≤ L*(D*K*K-U*K+V) := Int.mul_nonneg hL hP
  have h2 : 0 ≤ (2*D*K-U)*(K+1) := Int.mul_nonneg (by omega) (by omega)
  have h3 : 0 < D*(K+1) := Int.mul_pos hD (by omega)
  grind

theorem threshold_catalan_ratio (L : Int) (hL : 6 ≤ L) :
    (L+4)*L*L ≤ 2*(L+3)*(L-2)*(L-1) := by
  have h1 : 0 ≤ (L-6)*((L-6)*(L-6)+14*(L-6)+46) := Int.mul_nonneg (by omega) (by
    have h : 0 ≤ (L-6)*(L-6) := Int.mul_nonneg (by omega) (by omega)
    omega)
  grind

end RectangularProtrusion51
