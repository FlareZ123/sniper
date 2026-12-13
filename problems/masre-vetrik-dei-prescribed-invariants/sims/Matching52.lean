import Std

theorem reciprocal_gap (s t d : Int) :
  (2*t+1)*s*(s+t) + (d+s-1)*(s+t)*(s+2*t) - (s+2*t+d)*s*(s+2*t)
    = t*((d-1)*(s+2*t)+s*(s-1)) := by
  grind

theorem reciprocal_gap_pos (s t d : Int) (hs : 1 ≤ s) (ht : 0 < t) (hd : 2 ≤ d) :
  0 < t*((d-1)*(s+2*t)+s*(s-1)) := by
  apply Int.mul_pos ht
  have hp : 0 < (d-1)*(s+2*t) := Int.mul_pos (by omega) (by omega)
  have hn : 0 ≤ s*(s-1) := Int.mul_nonneg (by omega) (by omega)
  omega

theorem reciprocal_cross_mul_strict (s t d : Int) (hs : 1 ≤ s) (ht : 0 < t) (hd : 2 ≤ d) :
  (s+2*t+d)*s*(s+2*t) < (2*t+1)*s*(s+t) + (d+s-1)*(s+t)*(s+2*t) := by
  have h := reciprocal_gap s t d
  have p := reciprocal_gap_pos s t d hs ht hd
  omega

theorem reciprocal_den_pos (s t : Int) (hs : 1 ≤ s) (ht : 0 ≤ t) :
  0 < s*(s+t)*(s+2*t) := by
  exact Int.mul_pos (Int.mul_pos (by omega) (by omega)) (by omega)

theorem matching_vertex_count (s t d : Int) :
  s + (2*t+1) + (d+s-1) = 2*(s+t)+d := by omega

theorem matching_degree_gap (s t d : Int) (hs : 1 ≤ s) (ht : 0 ≤ t) (hd : 2 ≤ d) :
  s+t < 2*(s+t)+d-1 := by omega

#print axioms reciprocal_gap
#print axioms reciprocal_gap_pos
#print axioms reciprocal_cross_mul_strict
#print axioms reciprocal_den_pos
#print axioms matching_vertex_count
#print axioms matching_degree_gap
