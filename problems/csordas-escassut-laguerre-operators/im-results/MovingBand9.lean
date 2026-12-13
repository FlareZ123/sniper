import Std

namespace MovingBand9

private theorem sq_nonneg (u : Rat) : 0 <= u*u := by
  rcases Rat.le_total (a := 0) (b := u) with hp | hm
  · exact Rat.mul_nonneg hp hp
  · have hn : 0 <= -u := by grind
    have hh := Rat.mul_nonneg hn hn
    grind

/-- Cross-multiplied Young inequality for a Cauchy-Schwarz bound.
    No division or square root is needed. -/
theorem young_from_square (H K w D e : Rat) (hD : 0 <= D)
    (_he : 0 < e) (h : H*H <= K*w*D) (_hw : 0 <= K*w) :
    4*e*H <= 4*e*e*D+K*w := by
  by_cases hz : D = 0
  · subst D
    have hs := sq_nonneg H
    have hu : H*H <= 0 := by simpa using h
    have hh0 : H*H = 0 := Rat.le_antisymm hu hs
    have hh : H = 0 := (Rat.mul_eq_zero.mp hh0).elim id id
    grind
  · have hp : 0 < D := by grind
    have hs := sq_nonneg (2*e*D-H)
    have hb : (4*e*H-4*e*e*D-K*w)*D <= 0 := by grind
    by_cases hn : 4*e*H <= 4*e*e*D+K*w
    · exact hn
    · have ht : 0 < 4*e*H-4*e*e*D-K*w := by grind
      have hc := Rat.mul_pos ht hp
      grind

/-- Cancellation for two active roots. The vertical difference is the
    difference of their heights above the same moving line. -/
theorem active_pair_cancellation (vi vj ai aj wi wj dx : Rat) :
    (vi*ai-vj*aj)*dx-(wi-wj)*(vi-vj) =
      vi*(ai-aj)*dx+(vi-vj)*(aj*dx-(wi-wj)) := by grind

/-- Squared cutoff derivative: each summand has a common cutoff factor. -/
theorem cutoff_square (a b c : Rat) :
    (c*(a+b))*(c*(a+b)) <= 2*c*c*(a*a+b*b) := by
  have h := Rat.mul_nonneg (sq_nonneg c) (sq_nonneg (a-b))
  grind

/-- Weighted count minus a small multiple of weighted excess height
    remains at least half the weighted count. -/
theorem positive_count (N V A c : Rat) (hN : 0 <= N)
    (hc : 0 <= c) (hV : V <= A*N) (hA : 2*c*A <= 1) :
    N <= 2*(N-c*V) := by
  have h1 := Rat.mul_nonneg hc (show 0 <= A*N-V by grind)
  have h2 := Rat.mul_nonneg hN (show 0 <= 1-2*c*A by grind)
  grind

/-- Combining the count and height inequalities removes dissipation. -/
theorem cancel_dissipation (Np Vp e D C1 C2 N : Rat)
    (he : 0 <= e) (hN : -e*D-C1*N <= Np)
    (hV : 2*Vp <= -D+2*C2*N) :
    -(C1+2*e*C2)*N <= Np-2*e*Vp := by
  have h1 := Rat.mul_nonneg he (show 0 <= -D+2*C2*N-2*Vp by grind)
  grind

/-- Cross-multiplied heat-time transformation is monotone. -/
theorem heat_time_monotone (g s t : Rat) (h : s <= t) :
    s*(1+4*g*t) <= t*(1+4*g*s) := by grind

/-- Exact scaled root displacement for the quadratic base spectrum. -/
theorem quadratic_window (B T d : Rat) :
    B*((T+d)*(T+d)-T*T) = 2*B*T*d+B*d*d := by grind

/-- Gaussian factor from escaped roots after normalization at i.
    Real part of -a(w-i)^2 -2 a i(w-i) equals -a Re(w^2)-a. -/
theorem gaussian_anchor_real (a x y : Rat) :
    -a*(x*x-(y-1)*(y-1))+2*a*(y-1) = -a*(x*x-y*y)-a := by grind

#print axioms young_from_square
#print axioms active_pair_cancellation
#print axioms cutoff_square
#print axioms positive_count
#print axioms cancel_dissipation
#print axioms heat_time_monotone
#print axioms quadratic_window
#print axioms gaussian_anchor_real
end MovingBand9
