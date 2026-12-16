import Std
namespace OmegaVeronese78

-- All-tight bullets: L is the length, S the target weight, R the residual
-- weight, and a the smallest target coordinate. K=d*(m-1).
theorem exceptional (d m S R L a K : Int)
    (hm : 2 <= m) (ha : 1 <= a) (hS : d*a <= S)
    (hK : K=d*(m-1)) (hR : R <= K) (hL : m*L = S+R)
    (hk : m < K) (hbad : S-a < L) :
    a=1 ∧ S=d ∧ R=K := by
  have h1 := Int.mul_le_mul_of_nonneg_left (show S-a+1 <= L by omega)
    (show 0 <= m by omega)
  rw [Int.mul_add, Int.mul_sub, Int.mul_one] at h1
  have h2 : (m-1)*S <= K+m*a-m := by
    rw [Int.sub_mul, Int.one_mul]
    omega
  have h3 := Int.mul_le_mul_of_nonneg_left hS (show 0 <= m-1 by omega)
  rw [← Int.mul_assoc, Int.mul_comm (m-1) d, ← hK] at h3
  have h4 : (K-m)*(a-1) <= 0 := by
    rw [Int.mul_sub, Int.sub_mul, Int.mul_one]
    omega
  have ha1 : a=1 := by
    by_cases h : a=1
    · exact h
    · have hpos := Int.mul_pos (show 0 < K-m by omega)
        (show 0 < a-1 by omega)
      omega
  subst a
  simp only [Int.mul_one] at h2 hS
  have h2' : (m-1)*S <= (m-1)*d := by
    rw [Int.mul_comm (m-1) d, ← hK]
    omega
  have hSd := Int.le_of_mul_le_mul_left h2' (show 0 < m-1 by omega)
  have heq : S=d := by omega
  subst S
  have hK' : K=m*d-d := by
    rw [hK, Int.mul_sub, Int.mul_one, Int.mul_comm d m]
  omega

-- If some coordinate is omitted from the tight assignment, summing the
-- per-coordinate capacities bounds length by the sum of all but a minimum.
-- This local lemma is used with the minimum occupied atom coordinate q.
theorem assigned_count (q L x r : Int) (hq : 1 <= q) (hL : 0 <= L)
    (hx : 0 <= x) (hr : r < q) (h : q*L <= x+r) : L <= x := by
  by_cases hn : L <= x
  · exact hn
  · have h1 := Int.mul_le_mul_of_nonneg_left (show x+1 <= L by omega)
      (show 0 <= q by omega)
    have h2 := Int.mul_le_mul_of_nonneg_right hq hx
    rw [Int.mul_add, Int.mul_one] at h1
    rw [Int.one_mul] at h2
    omega

-- Binary all-tight bound: with same-parity coordinates, excess length
-- can occur only on the diagonal, with both residual coordinates one.
theorem binary_exception (x y r s L : Int)
    (hx : 0 <= x) (hy : 0 <= y)
    (hr : 0 <= r ∧ r <= 1) (hs : 0 <= s ∧ s <= 1)
    (hp : (x+y)%2=0) (hL : 2*L=x+y+r+s)
    (hbad : max x y < L) : x=y ∧ r=1 ∧ s=1 ∧ L=x+1 := by
  by_cases hxy : x <= y
  · rw [Int.max_eq_right hxy] at hbad
    omega
  · rw [Int.max_eq_left (show y <= x by omega)] at hbad
    omega

#print axioms exceptional
#print axioms assigned_count
#print axioms binary_exception
end OmegaVeronese78
