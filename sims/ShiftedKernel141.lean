import Lean

/-!
Exact algebraic core of the even-t shifted-kernel log-concavity reduction.
The combinatorial hypotheses giving x,y,R >= 0 and R >= c*(E+2)
are proved in the accompanying manuscript; this file checks the rational-free
integer identities used after clearing positive denominators.
-/

theorem even_kernel_gap_identity (R c x y : Int) :
    ((R - c)^2 * (x + 1) * (y + 1)
      - (R * x + c * (y + 1)) * (R * y + c * (x + 1)))
      = R * (x + y + 1) * (R - c * (x + y + 2)) := by
  grind

theorem odd_kernel_gap_identity (R c x y : Int) :
    ((R + c)^2 * (x + 1) * (y + 1)
      - (R * x - c * (y + 1)) * (R * y - c * (x + 1)))
      = R * (x + y + 1) * (R + c * (x + y + 2)) := by
  grind

theorem even_kernel_gap_nonneg (R c x y : Int)
    (hR : c * (x + y + 2) <= R)
    (hR0 : 0 <= R) (hc : 0 <= c)
    (hx : 0 <= x) (hy : 0 <= y) :
    0 <= ((R - c)^2 * (x + 1) * (y + 1)
      - (R * x + c * (y + 1)) * (R * y + c * (x + 1))) := by
  rw [even_kernel_gap_identity]
  have h1 : 0 <= x + y + 1 := by omega
  have h2 : 0 <= R - c * (x + y + 2) := by omega
  have h3 : 0 <= R * (x + y + 1) := Int.mul_nonneg hR0 h1
  exact Int.mul_nonneg h3 h2

theorem odd_kernel_gap_nonneg (R c x y : Int)
    (hR0 : 0 <= R) (hc : 0 <= c)
    (hx : 0 <= x) (hy : 0 <= y) :
    0 <= ((R + c)^2 * (x + 1) * (y + 1)
      - (R * x - c * (y + 1)) * (R * y - c * (x + 1))) := by
  rw [odd_kernel_gap_identity]
  have h1 : 0 <= x + y + 1 := by omega
  have hxy : 0 <= x + y + 2 := by omega
  have hprod : 0 <= c * (x + y + 2) := Int.mul_nonneg hc hxy
  have h2 : 0 <= R + c * (x + y + 2) := Int.add_nonneg hR0 hprod
  have h3 : 0 <= R * (x + y + 1) := Int.mul_nonneg hR0 h1
  exact Int.mul_nonneg h3 h2
