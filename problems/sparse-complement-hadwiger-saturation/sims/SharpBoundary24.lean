import Std
set_option maxHeartbeats 1000000

-- Arithmetic parts only; graph-theoretic arguments are analytic.

theorem local_degree_bound (d s t : Int) (hd : d >= 2)
    (_hs : s >= 0) (_ht : t >= 0) (hst : s+t <= d) :
    s*(d-1)+t*(d-2)+t <= d*(d-1) := by
  have h := Int.mul_le_mul_of_nonneg_right hst (by omega : 0 <= d-1)
  grind

theorem tutte_boundary (D s : Int) (_hD : D >= 2)
    (hs : 0 <= s) (hupper : s <= D-1)
    (hcount : (s+2)*(D-s) <= 2*D-s) : s = 0 ∨ s = D-1 := by
  by_cases hz : s = 0
  · exact Or.inl hz
  by_cases ht : s = D-1
  · exact Or.inr ht
  exfalso
  have hpos : 0 < s := by omega
  have hpos2 : 0 < D-s-1 := by omega
  have hp := Int.mul_pos hpos hpos2
  grind

theorem mixed_product (m q a : Int) (ha : q <= a) (hb : a <= m-q) :
    q*(m-q) <= a*(m-a) := by
  have h := Int.mul_nonneg (by omega : 0 <= a-q) (by omega : 0 <= m-q-a)
  grind

theorem pure_pair_deficit (m D t f c : Int) (hF : f >= 1)
    (ht : t <= D) (hcount : m-3*D <= 2*t*(f-1)+2*c) :
    m <= D*(2*f+1)+2*c := by
  have h := Int.mul_le_mul_of_nonneg_right ht (by omega : 0 <= f-1)
  grind

theorem odd_plane_no_added_flag (q D : Int) (hq : q >= 3)
    (hD : D <= q-2) : ¬ (q*q+q+1 <= D*(q+2)+2) := by
  intro h
  have h' := Int.mul_le_mul_of_nonneg_right hD (by omega : 0 <= q+2)
  grind

theorem even_plane_no_pure_improvement (q D : Int) (hq : q >= 2)
    (hD : D <= q-1) : ¬ (q*q+q+1 <= D*(q+1)+2) := by
  intro h
  have h' := Int.mul_le_mul_of_nonneg_right hD (by omega : 0 <= q+1)
  grind

#print axioms local_degree_bound
#print axioms tutte_boundary
#print axioms mixed_product
#print axioms pure_pair_deficit
#print axioms odd_plane_no_added_flag
#print axioms even_plane_no_pure_improvement
