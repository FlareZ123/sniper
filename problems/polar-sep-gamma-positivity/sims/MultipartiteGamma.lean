import Std

/-! Core integer-coefficient recurrence for the complete multipartite polar
symmetric-edge-polytope gamma proof. Index m corresponds to n=m+1.
The geometric count and exponential-generating-function derivation are in
proof.md; this file proves the coefficient recurrence identity, finite degree
bounds and nonnegativity for ALL indices, not just computed examples. -/
namespace MultipartiteGamma

def prev (f : Nat → Int) : Nat → Int
  | 0 => 0
  | k+1 => f k

def U : Nat → Nat → Int
  | 0, k => if k = 0 then 1 else 0
  | m+1, k => 2 * ((k : Int)+1) * U m k +
      4 * ((m : Int)+2-2*(k : Int)) * prev (U m) k

def V : Nat → Nat → Int
  | 0, k => if k = 0 then 1 else 0
  | m+1, k => (2 * (k : Int)+1) * V m k +
      4 * ((m : Int)+3-2*(k : Int)) * prev (V m) k

def W : Nat → Nat → Int
  | 0, _ => 0
  | m+1, k => (2 * (k : Int)+1) * W m k +
      4 * ((m : Int)+1-2*(k : Int)) * prev (W m) k + U m k

/-- U is 2^(n-1) times the type A Eulerian gamma array. -/
theorem U_support (m k : Nat) (h : m < 2*k) : U m k = 0 := by
  induction m generalizing k with
  | zero =>
    have hk : k ≠ 0 := by omega
    simp [U, hk]
  | succ m ih =>
    cases k with
    | zero => omega
    | succ k =>
      have h1 : U m (k+1) = 0 := ih _ (by omega)
      simp only [U, prev]
      rw [h1]
      by_cases h2 : m < 2*k
      · rw [ih _ h2]; simp
      · have hc : (m : Int)+2-2*(↑(k+1) : Int) = 0 := by omega
        rw [hc]; simp

/-- U's coefficients are nonnegative because the possible negative factor
is outside the support of the previous row. -/
theorem U_nonneg (m k : Nat) : 0 ≤ U m k := by
  induction m generalizing k with
  | zero => simp [U]; split <;> omega
  | succ m ih =>
    cases k with
    | zero =>
      simp only [U, prev]
      have h := ih 0
      grind
    | succ k =>
      simp only [U, prev]
      have hmain : 0 ≤ 2*((↑(k+1) : Int)+1)*U m (k+1) :=
        Int.mul_nonneg (by omega) (ih _)
      by_cases h2 : m < 2*k
      · rw [U_support _ _ h2]; simpa using hmain
      · have hc : 0 ≤ 4*((m : Int)+2-2*(↑(k+1) : Int)) := by omega
        exact Int.add_nonneg hmain (Int.mul_nonneg hc (ih _))

/-- W has degree at most floor(n/2)-1. -/
theorem W_support (m k : Nat) (h : m < 2*k+1) : W m k = 0 := by
  induction m generalizing k with
  | zero => rfl
  | succ m ih =>
    cases k with
    | zero => omega
    | succ k =>
      have h1 : W m (k+1) = 0 := ih _ (by omega)
      have hu : U m (k+1) = 0 := U_support _ _ (by omega)
      simp only [W, prev]
      rw [h1, hu]
      by_cases h2 : m < 2*k+1
      · rw [ih _ h2]; simp
      · have hc : (m : Int)+1-2*(↑(k+1) : Int) = 0 := by omega
        rw [hc]; simp

/-- All W coefficients are nonnegative, uniformly in n and k. -/
theorem W_nonneg (m k : Nat) : 0 ≤ W m k := by
  induction m generalizing k with
  | zero => simp [W]
  | succ m ih =>
    cases k with
    | zero =>
      simp only [W, prev]
      have hw := ih 0
      have hu := U_nonneg m 0
      grind
    | succ k =>
      simp only [W, prev]
      have hmain : 0 ≤ (2*(↑(k+1) : Int)+1)*W m (k+1) :=
        Int.mul_nonneg (by omega) (ih _)
      have hu := U_nonneg m (k+1)
      by_cases h2 : m < 2*k+1
      · rw [W_support _ _ h2]
        simpa using Int.add_nonneg hmain hu
      · have hc : 0 ≤ 4*((m : Int)+1-2*(↑(k+1) : Int)) := by omega
        exact Int.add_nonneg (Int.add_nonneg hmain (Int.mul_nonneg hc (ih _))) hu

/-- Exact coefficient identity U_n - V_n = (1-4y) W_n. -/
theorem difference (m k : Nat) : U m k - V m k = W m k - 4*prev (W m) k := by
  induction m generalizing k with
  | zero => cases k <;> simp [U, V, W, prev]
  | succ m ih =>
    cases k with
    | zero =>
      have h0 := ih 0
      simp only [prev] at h0
      simp only [U, V, W, prev]
      grind
    | succ k =>
      have h1 := ih (k+1)
      have h0 := ih k
      simp only [prev] at h1
      cases k with
      | zero =>
        simp only [prev] at h0
        simp only [U, V, W, prev]
        grind
      | succ k =>
        simp only [prev] at h0
        simp only [U, V, W, prev]
        grind

#eval (List.range 5).map (fun k => W 7 k)
#eval (List.range 5).map (fun k => U 7 k)
#print axioms U_support
#print axioms U_nonneg
#print axioms W_support
#print axioms W_nonneg
#print axioms difference
end MultipartiteGamma
