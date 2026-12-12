import Std

set_option maxHeartbeats 1500000

namespace MixedTail80

def poly (c k x : Int) : Int := 1-2*x+c*x*(x-1)+k*x*(x-1)*(x+1)

theorem positive_growth (x c k : Int) (hx : x ≥ 5) (hc : c ≥ 1)
    (hc2 : 2*c ≤ x-3) : poly c k x > x ∨ poly c k x < -x := by
  have h1 : 0 ≤ x*(x-1) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ (c-1)*(x*(x-1)) := Int.mul_nonneg (by omega) h1
  have h3 : 0 ≤ (x-5)*x := Int.mul_nonneg (by omega) (by omega)
  have hp : 1-2*x+c*x*(x-1) > x := by grind
  have hq : 0 ≤ x*(x-1)*(x+1) := Int.mul_nonneg h1 (by omega)
  have h4 : 0 ≤ (x+1-c)*(x*(x-1)) := Int.mul_nonneg (by omega) h1
  have h5 : x*(x-1)*(x+1) - (1-2*x+c*x*(x-1)) > x := by grind
  by_cases hk : k ≥ 0
  · left
    have h := Int.mul_nonneg hk hq
    unfold poly
    grind
  · right
    have h := Int.mul_nonneg (show 0 ≤ -k-1 by omega) hq
    unfold poly
    grind

theorem negative_growth (n c k : Int) (hn : n ≥ 5) (hc : c ≥ 1)
    (hc2 : 2*c ≤ n-3) : poly c k (-n) > n ∨ poly c k (-n) < -n := by
  have h1 : 0 ≤ n*(n+1) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ c*(n*(n+1)) := Int.mul_nonneg (by omega) h1
  have hp : 1+2*n+c*n*(n+1) > n := by grind
  have hq : 0 ≤ n*(n+1)*(n-1) := Int.mul_nonneg h1 (by omega)
  have h3 : 0 ≤ (n-1-c-3)*(n*(n+1)) := Int.mul_nonneg (by omega) h1
  have h4 : 0 ≤ n*(n-5) := Int.mul_nonneg (by omega) (by omega)
  have h5 : n*(n+1)*(n-1) - (1+2*n+c*n*(n+1)) > n := by grind
  by_cases hk : k ≤ 0
  · left
    have h := Int.mul_nonneg (show 0 ≤ -k by omega) hq
    unfold poly
    grind
  · right
    have h := Int.mul_nonneg (show 0 ≤ k-1 by omega) hq
    unfold poly
    grind

theorem growth (B x c k : Int) (hB : B ≥ 5) (hc : 2*c=B-3)
    (hx : x ≥ B ∨ x ≤ -B) : (poly c k x).natAbs > x.natAbs := by
  rcases hx with hx | hx
  · have h := positive_growth x c k (by omega) (by omega) (by omega)
    omega
  · have h := negative_growth (-x) c k (by omega) (by omega) (by omega)
    have he : - - x = x := by omega
    rw [he] at h
    omega

theorem plus_window (H B k : Int) (hH : H ≥ 5) (hB : 1 < B) (hBH : B < H)
    (hdiv : B+1=k*(H+1)) : False := by
  by_cases hk : k ≤ 0
  · have h := Int.mul_nonneg (show 0 ≤ -k by omega) (show 0 ≤ H+1 by omega)
    grind
  · have h := Int.mul_nonneg (show 0 ≤ k-1 by omega) (show 0 ≤ H+1 by omega)
    grind

theorem minus_window (H B k : Int) (hH : H ≥ 5) (hB : 1 < B) (hBH : B < H)
    (hdiv : B+1=k*(H-1)) : B=H-2 := by
  have hk : k ≥ 1 := by
    by_cases h : k ≥ 1
    · exact h
    · have h2 := Int.mul_nonneg (show 0 ≤ -k by omega) (show 0 ≤ H-1 by omega)
      grind
  have hk2 : k ≤ 1 := by
    by_cases h : k ≤ 1
    · exact h
    · have h2 := Int.mul_nonneg (show 0 ≤ k-2 by omega) (show 0 ≤ H-1 by omega)
      grind
  have he : k=1 := by omega
  rw [he] at hdiv
  omega

theorem odd_gap (H B C : Int) (hH : H%2=1) (hC : C%2=1) (hB : B=H-2)
    (hBC : B<C) (hCH : C<H) : False := by omega

theorem mixed_window (H B C k sigma : Int) (hH : H ≥ 5) (hodd : H%2=1)
    (hB : 1<B) (hBC : B<C) (hCH : C<H) (hC : C%2=1)
    (hs : sigma=1 ∨ sigma= -1) (hdiv : B+1=k*(H+sigma)) : False := by
  rcases hs with hs | hs
  · rw [hs] at hdiv
    exact plus_window H B k hH hB (by omega) hdiv
  · rw [hs] at hdiv
    have he := minus_window H B k hH hB (by omega) (by grind)
    exact odd_gap H B C hodd hC he hBC hCH

#print axioms positive_growth
#print axioms negative_growth
#print axioms growth
#print axioms plus_window
#print axioms minus_window
#print axioms odd_gap
#print axioms mixed_window
end MixedTail80
