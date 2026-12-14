import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 2000000

namespace RankNinePair90

/-- The three unwanted defect types violate the residual Fourier bound. -/
theorem forbidden_types (u v t d2 d3 d4 : Int)
    (h2 : -1 ≤ d2 ∧ d2 ≤ 1) (h3 : -3 ≤ d3 ∧ d3 ≤ 3)
    (h4 : 0 ≤ d4 ∧ d4 ≤ 2)
    (hz : u * v = t + 2*d2 + 2*d3 + 4*d4)
    (hr : -60 ≤ u*t+v ∧ u*t+v ≤ 60)
    (ht : (u = 5 ∧ (v = 6 ∨ v = -6)) ∨
          (u = -7 ∧ (v = 4 ∨ v = -4)) ∨
          (u = 9 ∧ (v = 4 ∨ v = -4))) : False := by
  rcases ht with ⟨rfl, rfl | rfl⟩ | ⟨rfl, rfl | rfl⟩ | ⟨rfl, rfl | rfl⟩ <;> omega

private def q (e d b c : Int) : Int := (e-d)^2-(b-c)*(e-d)
private def r (e d : Int) : Int :=
  e%2+d%2+2*((if e=2 then 1 else 0)-(if d=2 then 1 else 0))^2

/-- Exact pairwise bound when the integer difference has amplitude at most one. -/
theorem pair_table : ∀ e d : Fin 5, ∀ b c : Fin 2,
    -1 ≤ (e.val : Int)-b.val-d.val+c.val ∧
      (e.val : Int)-b.val-d.val+c.val ≤ 1 →
    q e.val d.val b.val c.val ≤ r e.val d.val := by decide

/-- The sole finite arithmetic ingredient in the small RM weight-gap proof. -/
theorem gap_table : ∀ m r : Fin 9, ∀ k : Fin 128,
    2 ≤ r.val ∧ r.val < m.val ∧ 0 < k.val ∧ 2*k.val < 2^(m.val-r.val) →
    let d := 2^(m.val-r.val)
    (d+k.val)^2+(2^m.val-1)*k.val^2 ≠ 2^m.val*(d+k.val) := by decide

#print axioms forbidden_types
#print axioms pair_table
#print axioms gap_table

end RankNinePair90
