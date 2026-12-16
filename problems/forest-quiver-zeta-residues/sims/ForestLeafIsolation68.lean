import Std
namespace ForestLeafIsolation68

-- Scalar part of the unique minimum-mass negative exponent among the
-- maximum-complement family. The graph statements are proved on paper.
theorem lower_upper (M S w r c L : Int)
    (hM : 0 < M) (hS : 0 < S) (hSM : S < M)
    (hw : 0 < w) (hwM : w < M) (hr : 1 <= r)
    (hc : 1 <= c) (hcL : c <= L) (hL : 2 <= L)
    (hB : 1 <= r*(L-1)-1) :
    let B := r*(L-1)-1
    let K := B*M+S
    let E := w+M*r*(1-c)
    (-2*K < E ∧ E < 2*K) := by
  dsimp
  have hRM : 0 <= M*r := Int.mul_nonneg (by omega) (by omega)
  have hR : 0 <= M*r*(L-c) := Int.mul_nonneg hRM (by omega)
  have hT : 0 <= M*r*(c-1) := Int.mul_nonneg hRM (by omega)
  have hBM : 0 <= M*(r*(L-1)-2) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem smaller_complement (M S w r c L : Int)
    (hM : 0 < M) (hS : 0 < S) (hw : 0 < w) (hwM : w < M)
    (hr : 1 <= r) (hc : 1 <= c) (hcL : c < L)
    (hB : 1 <= r*(L-1)-1) :
    let K := (r*(L-1)-1)*M+S
    let E := w+M*r*(1-c)
    (-K < E ∧ E < K) := by
  dsimp
  have hRM : 0 <= M*r := Int.mul_nonneg (by omega) (by omega)
  have hR : 0 <= M*r*(L-c-1) := Int.mul_nonneg hRM (by omega)
  have hR2 : 0 <= M*(r-1) := Int.mul_nonneg (by omega) (by omega)
  have hT : 0 <= M*r*(c-1) := Int.mul_nonneg hRM (by omega)
  have hBM : 0 <= M*(r*(L-1)-2) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem same_complement (M S w r L : Int)
    (hM : 0 < M) (hS : 0 < S) (hw : 0 < w) (hwM : w < M)
    (hB : 1 <= r*(L-1)-1) :
    let K := (r*(L-1)-1)*M+S
    let E := w+M*r*(1-L)
    E < 0 ∧ (E = -K ↔ w = M-S) := by
  dsimp
  have hBM : 0 <= M*(r*(L-1)-2) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem full_bound (M S B n : Int)
    (hM : 0 < M) (hS : 0 < S) (hSM : S < M)
    (hn : 0 < n) (hB : 1 <= B) (hBn : n <= 2*B) :
    let K := B*M+S
    0 < n*M ∧ n*M < 2*K ∧ n*M ≠ K := by
  dsimp
  have hBM : 0 <= (2*B-n)*M := Int.mul_nonneg (by omega) (by omega)
  have hp : 0 < n*M := Int.mul_pos hn hM
  refine ⟨hp, by grind, ?_⟩
  intro h
  by_cases hnb : n <= B
  · have hh := Int.mul_nonneg (show 0 <= B-n by omega) (show 0 <= M by omega)
    grind
  · have hh := Int.mul_nonneg (show 0 <= n-B-1 by omega) (show 0 <= M by omega)
    grind

theorem rank3_path_full (M S : Int) (hM : 0 < M)
    (hS : 0 < S) (hSM : S < M) (k : Int) (hk : 0 < k)
    (h : k*(M+S) = 3*M) : k = 2 ∧ 2*S = M := by
  have h1 : k < 3 := by
    by_cases hn : k < 3
    · exact hn
    have H := Int.mul_nonneg (show 0 <= k-3 by omega) (show 0 <= M+S by omega)
    grind
  have h2 : k ≠ 1 := by intro hh; subst k; omega
  have hk2 : k = 2 := by omega
  subst k
  omega

theorem branching_full (n L : Int) (hn : 2 <= n) (hL : 3 <= L) :
    n <= 2*((n-1)*(L-1)-1) := by
  have H := Int.mul_nonneg (show 0 <= n-1 by omega) (show 0 <= L-3 by omega)
  grind

theorem high_rank_path_full (n : Int) (hn : 4 <= n) : n <= 2*(n-2) := by omega

theorem exception_six (B F : Int) (hB : 1 <= B) (hF : 2 <= F)
    (hlo : F*B < 6) (hhi : 6 < F*(B+1)) : B = 1 ∧ (F = 4 ∨ F = 5) := by
  have hb : B < 3 := by
    by_cases h : B < 3
    · exact h
    have H := Int.mul_nonneg (show 0 <= F-2 by omega) (show 0 <= B by omega)
    grind
  have hf : F < 6 := by
    by_cases h : F < 6
    · exact h
    have H := Int.mul_nonneg (show 0 <= F by omega) (show 0 <= B-1 by omega)
    grind
  have hb' : B = 1 ∨ B = 2 := by omega
  have hf' : F = 2 ∨ F = 3 ∨ F = 4 ∨ F = 5 := by omega
  rcases hb' with h|h <;> rcases hf' with t|t|t|t <;> subst B <;> subst F <;> omega

#print axioms lower_upper
#print axioms smaller_complement
#print axioms same_complement
#print axioms full_bound
#print axioms rank3_path_full
#print axioms branching_full
#print axioms high_rank_path_full
#print axioms exception_six
end ForestLeafIsolation68
