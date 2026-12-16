import Std

namespace SparseRowBucket103

-- Generic exact tail-charge telescoping, integer version. The analytic
-- proof uses the identical distributive identity over nonnegative reals.
def factors (a : Nat) (xs : List Nat) : Nat :=
  (xs.map (fun x => 1 + a*x)).prod

def tailCharge (a : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => x * factors a xs + tailCharge a xs

theorem tail_charge_identity (a : Nat) (xs : List Nat) :
    1 + a * tailCharge a xs = factors a xs := by
  induction xs with
  | nil => simp [tailCharge, factors]
  | cons x xs ih =>
    simp only [tailCharge, factors, List.map_cons, List.prod_cons] at *
    rw [Nat.mul_add, ← Nat.mul_assoc, Nat.add_mul, Nat.one_mul, ← ih]
    omega

-- For P=p/d and C=c/b, the condition 2P<=C+1 is exactly
-- the cross-multiplied closure of P/(1-(P-1)/C)<=C.
theorem row_ratio_closure (p d c b : Nat) (hd : 0 < d) (hb : 0 < b)
    (hc : b < c) (hp : 2*(b*p) ≤ (c+b)*d) :
    b*p < (c+b)*d ∧ b*p ≤ (c+b)*d-b*p := by
  have hpos : 0 < (c+b)*d := Nat.mul_pos (by omega) hd
  constructor <;> omega

-- Q >= (539/125) K, C=10/3 implies CK/Q <= 1250/1617.
theorem threshold_scaled (Q K : Nat) (h : 539*K ≤ 125*Q) :
    1617*(10*K) ≤ 1250*(3*Q) := by omega

-- ln(13/6) = 2 atanh(7/19), larger than the first four terms.
-- The following rational lower bound equals
-- 2*(7/19 + (7/19)^3/3 + (7/19)^5/5 + (7/19)^7/7).
def lowerNum : Nat := 10366569472
def lowerDen : Nat := 13408076085

theorem log_lower_value :
    lowerNum * (105*19^7) =
      lowerDen * (2*(105*7*19^6 + 35*7^3*19^4 + 21*7^5*19^2 + 15*7^7)) := by decide

theorem threshold_log_margin : 1250*lowerDen < 1617*lowerNum := by decide

theorem scaled_less_one : 1250 < 1617 := by decide

#print axioms tail_charge_identity
#print axioms row_ratio_closure
#print axioms threshold_scaled
#print axioms log_lower_value
#print axioms threshold_log_margin
#print axioms scaled_less_one

end SparseRowBucket103
