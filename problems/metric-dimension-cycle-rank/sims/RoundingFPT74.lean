import Std

namespace RoundingFPT74

/-- A component with `e` cotree edges has `e+1` vertices if it is a tree. -/
theorem succ_le_two_pow (e : Nat) : e + 1 <= 2 ^ e := by
  induction e with
  | zero => simp
  | succ e ih =>
      have hlinear : e + 1 + 1 <= 2 * (e + 1) := by omega
      calc
        e + 1 + 1 <= 2 * (e + 1) := hlinear
        _ <= 2 * (2 ^ e) := Nat.mul_le_mul_left 2 ih
        _ = 2 ^ (e + 1) := by rw [Nat.pow_succ, Nat.mul_comm]

/-- The product of omission-domain sizes is bounded by two to the total
number of cotree edges in the free tree components. -/
theorem product_domain_bound (edges : List Nat) :
    (edges.map (fun e => e + 1)).prod <= 2 ^ edges.sum := by
  induction edges with
  | nil => simp
  | cons e es ih =>
      simp only [List.map_cons, List.prod_cons, List.sum_cons]
      calc
        (e + 1) * (es.map (fun x => x + 1)).prod
            <= (2 ^ e) * (2 ^ es.sum) := Nat.mul_le_mul (succ_le_two_pow e) ih
        _ = 2 ^ (e + es.sum) := by rw [← Nat.pow_add]

/-- If free tree components use at most `c` cotree edges in total,
then at most `2^c` component-maximal omission assignments are possible. -/
theorem product_domain_bound_of_budget (edges : List Nat) (c : Nat)
    (hbudget : edges.sum <= c) :
    (edges.map (fun e => e + 1)).prod <= 2 ^ c := by
  calc
    (edges.map (fun e => e + 1)).prod <= 2 ^ edges.sum := product_domain_bound edges
    _ <= 2 ^ c := Nat.pow_le_pow_right (by decide : 2 > 0) hbudget

end RoundingFPT74
