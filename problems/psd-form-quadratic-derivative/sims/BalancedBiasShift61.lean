import Std

/- Rational core for the general matching tangent identity. The real moment
   construction and local positivity are analytic arguments in the manuscript. -/
namespace BalancedBiasShift61
set_option maxHeartbeats 0
set_option maxRecDepth 10000

theorem stationary_cancel (C d' t' r' L : Rat)
    (hf : 4*C = C*d'+C*t')
    (hg : L = -C*(r'+t')) (hs : d'=r') : L = -4*C := by
  grind

theorem matching (C d t r2 base k L V H : Rat)
    (hf : base+4*C*k=C*(d+t))
    (hg : V+k*L= -2*C*(r2+t))
    (hh : H=C*(r2+t)) (hl : L= -4*C) :
    base+V+H=C*(d-r2) := by grind

theorem vertex_identity (A B C D k b k' b' : Rat)
    (hs : 2*A*k+B=0) (hz : A*k*k+B*k+C+D*b=0) :
    A*k'*k'+B*k'+C+D*b' = A*(k'-k)^2+D*(b'-b) := by grind

theorem vertex_sign (A D k k' b b' : Rat)
    (ha : A < 0) (hd : 0 < D) (hb : b' < b) :
    A*(k'-k)^2+D*(b'-b) < 0 := by
  have hn : 0 <= (k'-k)^2 := by
    by_cases h : 0 <= k'-k
    · have h2 := Rat.mul_nonneg h h
      grind
    · have h2 : 0 <= -(k'-k) := by grind
      have h3 := Rat.mul_nonneg h2 h2
      grind
  have hnA : 0 <= -A := by grind
  have hm := Rat.mul_nonneg hnA hn
  have hp := (Rat.mul_neg_iff_of_pos_left hd).2 (show b'-b<0 from by grind)
  grind

theorem positive_slope (e d a r beta c : Rat)
    (he : 0 < e) (hd : 0 < d) (ha : 89/10 < a)
    (_hr : 0 <= r) (hr' : r < 1/200)
    (hb : 0 < beta) (hc : c < 0) :
    373/10 < 8*e*d+6*a-16*(1+r)-2*beta*c := by
  have p := Rat.mul_pos he hd
  have q := (Rat.mul_neg_iff_of_pos_left hb).2 hc
  grind

#print axioms stationary_cancel
#print axioms matching
#print axioms vertex_identity
#print axioms vertex_sign
#print axioms positive_slope
end BalancedBiasShift61
