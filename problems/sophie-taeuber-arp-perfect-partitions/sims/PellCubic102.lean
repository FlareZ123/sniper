import Std
namespace PellCubic102
set_option maxHeartbeats 3000000

-- All three equations from the last odd-negative-Pell Y branch.
-- No Pell parametrization, parity, bounds on index, or primality hypothesis.
theorem divisibility (n x t k : Int)
    (hP : 2*x*x-5*n*n = -3)
    (hM : 4*t*k = 3*n*n+1)
    (hY : 2*(3*n-x)*(k+n-t)+t*t = 4*n*n+1) :
    ∃ q : Int, 4*k+n-x = t*q := by
  let d := 4*k+n-x
  let c := 4*n*n + (4*k-t)*(3*n+x)-12*k*(k+n-t)
  have hX : x*x = 7*n*n-6*t*k := by grind
  have hN : n*n*d=t*c := by
    dsimp [d,c]
    -- Multiply the Y equation by the conjugate 3n+x and use hX.
    have h := congrArg (fun z : Int => z*(3*n+x)) hY
    have hx := congrArg (fun z : Int => z*(k+n-t)) hX
    have hm := congrArg (fun z : Int => z*(3*n+x)) hM
    grind
  refine ⟨4*k*d-3*c, ?_⟩
  have h := congrArg (fun z : Int => z*d) hM
  change d = t*(4*k*d-3*c)
  grind

theorem ratio_bounds (n x t k : Int) (hn : 2 ≤ n) (hx : 0 < x)
    (ht : 0 < t) (htk : t < k) (hkn : k < n)
    (hP : 2*x*x-5*n*n = -3) (hM : 4*t*k = 3*n*n+1) :
    3*t < 4*k+n-x ∧ 4*k+n-x < 5*t := by
  have htbound : 3*n < 4*t := by
    by_cases h : 3*n < 4*t
    · exact h
    exfalso
    have h1 := Int.mul_nonneg (show 0 ≤ 3*n-4*t by omega) (show 0 ≤ n by omega)
    have h2 := Int.mul_nonneg (show 0 ≤ n-k by omega) (show 0 ≤ t by omega)
    grind
  have hxlow : 5*n < 4*x := by
    by_cases h : 5*n < 4*x
    · exact h
    exfalso
    have h1 := Int.mul_nonneg (show 0 ≤ 5*n-4*x by omega) (show 0 ≤ 5*n+4*x by omega)
    have h2 := Int.mul_nonneg (show 0 ≤ n-2 by omega) (show 0 ≤ n+2 by omega)
    grind
  have hxhigh : 4*x < 7*n := by
    by_cases h : 4*x < 7*n
    · exact h
    exfalso
    have h1 := Int.mul_nonneg (show 0 ≤ 4*x-7*n by omega) (show 0 ≤ 4*x+7*n by omega)
    have h2 := Int.mul_nonneg (show 0 ≤ n by omega) (show 0 ≤ n by omega)
    grind
  omega

theorem ratio_forced (t d q : Int) (ht : 0 < t)
    (hlo : 3*t < d) (hhi : d < 5*t) (hd : d=t*q) : q=4 := by
  by_cases h : q=4
  · exact h
  exfalso
  have hl : q ≤ 3 ∨ 5 ≤ q := by omega
  rcases hl with hq|hq
  · have h1 := Int.mul_nonneg (show 0 ≤ 3-q by omega) (show 0 ≤ t by omega)
    grind
  · have h1 := Int.mul_nonneg (show 0 ≤ q-5 by omega) (show 0 ≤ t by omega)
    grind

theorem no_residual (n x t k : Int) (hn : 2 ≤ n) (hx : 0 < x)
    (ht : 0 < t) (htk : t < k) (hkn : k < n)
    (hP : 2*x*x-5*n*n = -3) (hM : 4*t*k = 3*n*n+1)
    (hY : 2*(3*n-x)*(k+n-t)+t*t = 4*n*n+1) : False := by
  obtain ⟨q,hq⟩ := divisibility n x t k hP hM hY
  obtain ⟨hlo,hhi⟩ := ratio_bounds n x t k hn hx ht htk hkn hP hM
  have hq4 := ratio_forced t (4*k+n-x) q ht hlo hhi hq
  rw [hq4] at hq
  have hxval : x = n+4*(k-t) := by omega
  rw [hxval] at hP hY
  have hsq : t*t=t*k := by grind
  have hpositive := Int.mul_pos ht (show 0 < k-t by omega)
  grind

#print axioms divisibility
#print axioms ratio_bounds
#print axioms ratio_forced
#print axioms no_residual
end PellCubic102
