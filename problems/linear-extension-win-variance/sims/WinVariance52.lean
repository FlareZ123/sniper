import Std.Tactic

set_option warningAsError true

-- Cleared arithmetic for the simpler (unbounded-support) moment proof:
-- 8v <= (n+2)w-2(n+1), w <= n+1 implies 8v <= nw.
theorem sharp_eight_simple (n w v : Int) (hmax : w <= n+1)
    (hbound : 8*v <= (n+2)*w-2*(n+1)) : 8*v <= n*w := by
  have hid : (n+2)*w-2*(n+1) = n*w+2*(w-(n+1)) := by grind
  omega

-- Cleared arithmetic for the stronger (bounded-support) moment proof.
theorem sharp_eight_int (n w v : Int) (hn : 0 < n)
    (hw : 2 <= w) (hmax : w <= n+1)
    (hbound : 4*v*(2*(n+1)+w) <= (n+1)^2*(w-2)) :
    8*v <= n*w := by
  by_cases hh : 8*v <= n*w
  · exact hh
  · have hlt : n*w < 8*v := by omega
    have hpos : 0 < 2*(n+1)+w := by omega
    have hm := Int.mul_lt_mul_of_pos_right hlt hpos
    have hd := Int.mul_le_mul_of_nonneg_left hbound (show 0 <= (2:Int) by decide)
    have h1 : 8*v*(2*(n+1)+w) <= 2*(n+1)^2*(w-2) := by grind
    have h2 : (n+1)*(w-2) <= n*w := by
      have he : (n+1)*(w-2) = n*w+w-2*(n+1) := by grind
      omega
    have h3 := Int.mul_le_mul_of_nonneg_left h2 (show 0 <= 2*(n+1) by omega)
    have h4 : 2*(n+1)^2*(w-2) <= 2*(n+1)*(n*w) := by grind
    have h5 := Int.mul_nonneg (show 0 <= n*w by exact Int.mul_nonneg (by omega) (by omega)) (show 0 <= w by omega)
    have h6 : 2*(n+1)*(n*w) <= n*w*(2*(n+1)+w) := by grind
    omega

-- Finite optimum factorization: N = s^2-1, and w* = 2(s+1).
theorem finite_optimum_identity (s w : Int) :
    w*(2*(s*s-1)+w) - 2*(s+1)^2*(w-2) = (w-2*(s+1))^2 := by
  grind

-- Explicit n=19, three-chain midpoint counterexample.
-- w = 10, variance = 16 (for n=19 and m=3).
theorem constant_twelve_counterexample : 19*10 < 12*16 := by decide

#print axioms sharp_eight_simple
#print axioms sharp_eight_int
#print axioms finite_optimum_identity
#print axioms constant_twelve_counterexample
