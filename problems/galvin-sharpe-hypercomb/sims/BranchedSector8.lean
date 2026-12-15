import Lean

namespace Agent8Sector

theorem disk_barrier (s v : Rat) (h : s*s <= s-2*v) : 8*v <= 1 := by
  have hh : 0 <= (2*s-1)*(2*s-1) := by
    by_cases h0 : 0 <= 2*s-1
    · exact Rat.mul_nonneg h0 h0
    · have h1 : 0 <= -(2*s-1) := by grind
      have h2 := Rat.mul_nonneg h1 h1
      grind
  grind

theorem negative_branch (Y K H : Rat) (_hy : 0 <= Y) (hyk : Y < K)
    (hk : 3*K <= 1) (hh : 0 <= H) : 3*Y*(1+K-Y) < (1+H)^2 := by
  have h1 : 0 < K-Y := by grind
  have h2 : 0 < 1-Y := by grind
  have hp := Rat.mul_pos h1 h2
  have h3 : 0 <= H*H := Rat.mul_nonneg hh hh
  grind

theorem positive_branch (Y K H : Rat) (hy : 0 < Y) (hH : Y <= H)
    (hk : 3*K <= 1) : 3*Y*(1+K-Y) < (1+H)^2 := by
  have h1 : 3*(1+K-Y) < 4 := by grind
  have h2 := Rat.mul_lt_mul_of_pos_right h1 hy
  have h3 : 0 <= H-Y := by grind
  have h4 : 0 <= 2+H+Y := by grind
  have h5 := Rat.mul_nonneg h3 h4
  have h6 : 0 <= (Y-1)*(Y-1) := by
    by_cases h0 : 0 <= Y-1
    · exact Rat.mul_nonneg h0 h0
    · have h7 : 0 <= -(Y-1) := by grind
      have h8 := Rat.mul_nonneg h7 h7
      grind
  grind

theorem projection_identity (h k : Rat) :
  (h-k)^2*(1-h*h+2*k*h) = (h-k)^2*(1+k*k-(h-k)^2) := by grind

#print axioms disk_barrier
#print axioms negative_branch
#print axioms positive_branch
#print axioms projection_identity
end Agent8Sector
