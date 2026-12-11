import Std

/- Integer and scalar arithmetic for the paired-binomial hole-budget theorem.
   The probability and operational arguments are in the accompanying manuscript. -/
namespace PairedBudget12

theorem initial_blocks (n D J : Nat) (hD : 0 < D)
    (hn : 3000 * D <= n) (hJ : J = n / (24 * D)) :
    125 <= J ∧ n <= 25 * D * J := by
  have hpos : 0 < 24 * D := by omega
  have hdiv : 125 <= n / (24 * D) := by
    apply (Nat.le_div_iff_mul_le hpos).2
    omega
  have hj : 125 <= J := by omega
  have hrem : n < (J + 1) * (24 * D) := by
    rw [hJ]
    exact (Nat.div_lt_iff_lt_mul hpos).1 (Nat.lt_succ_self _)
  have hb : 24 * (J + 1) <= 25 * J := by omega
  have hm := Nat.mul_le_mul_right D hb
  constructor
  · exact hj
  · calc
      n <= (J + 1) * (24 * D) := Nat.le_of_lt hrem
      _ = (24 * (J + 1)) * D := by ac_rfl
      _ <= (25 * J) * D := hm
      _ = 25 * D * J := by ac_rfl

theorem square_bound (d : Nat) (hd : 1 <= d) :
    12 * (d+2) * (d+2) <= 108 * d * d := by
  have h : d+2 <= 3*d := by omega
  have h1 := Nat.mul_le_mul h h
  have h2 := Nat.mul_le_mul_left 12 h1
  calc
    12*(d+2)*(d+2) = 12*((d+2)*(d+2)) := by ac_rfl
    _ <= 12*((3*d)*(3*d)) := h2
    _ = 108*d*d := by
      calc
        12 * (3 * d * (3 * d)) = (12*3*3)*d*d := by ac_rfl
        _ = 108*d*d := by rfl

theorem turnover_blocks (n d D J L : Nat) (_hd : 1 <= d)
    (hD : d <= D) (hDpos : 0 < D) (hn : 3000 * D <= n)
    (hL : L <= 108 * D) (hcover : n <= (J+1)*L+d) :
    10 <= J ∧ n <= 120 * D * J := by
  have hm := Nat.mul_le_mul_left (J+1) hL
  have hsum : n <= (108*J+109)*D := by
    calc
      n <= (J+1)*L+d := hcover
      _ <= (J+1)*(108*D)+D := Nat.add_le_add hm hD
      _ = (108*J+109)*D := by
        calc
          (J + 1) * (108 * D) + D = (J * 108 + 108 + 1) * D := by
            simp [Nat.add_mul, Nat.mul_assoc]
          _ = (108 * J + 109) * D := by rw [Nat.mul_comm J 108]
  have hj : 10 <= J := by
    apply Nat.le_of_not_gt
    intro h
    have hb : 108*J+109 <= 1081 := by omega
    have hh := Nat.mul_le_mul_right D hb
    omega
  have hb : 108*J+109 <= 120*J := by omega
  have hh := Nat.mul_le_mul_right D hb
  constructor
  · exact hj
  · calc
      n <= (108*J+109)*D := hsum
      _ <= (120*J)*D := hh
      _ = 120*D*J := by ac_rfl

theorem paired_tail : 12 * 23^2 > 6 * 32^2 := by decide

theorem turnover_tail : 15 * 253^2 > 6 * 400^2 := by decide

theorem mgf_exponent : 5 * 40 > 2 * 8 * 12 := by decide

theorem absorption : 125 * 2 > 80 * 3 := by decide

theorem rate : 120 * 15 <= 2000 ∧ 25 * 80 = 2000 ∧ 7 * 2000 <= 3 * 5000 := by decide

#print axioms initial_blocks
#print axioms square_bound
#print axioms turnover_blocks
#print axioms paired_tail
#print axioms turnover_tail
#print axioms mgf_exponent
#print axioms absorption
#print axioms rate
end PairedBudget12
