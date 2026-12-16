import Std
set_option autoImplicit false
set_option warningAsError true

namespace Agent99

-- Each budget is an integer. The coefficient allocation identity is
-- valid at every evaluation point (there is no rational scaling).
theorem pair_accounting (alpha beta gamma lam W Y Z S T : Int) :
    alpha * W * (lam * Y * T + S) - beta * Z * T =
    alpha * W * S + (alpha * lam - gamma) * W * Y * T +
      (gamma * W * Y - beta * Z) * T := by
  grind

theorem affine_constant_bound (n nn H L : Nat)
    (hH : L ≤ H) (_hn : n ≤ nn) (hcost : n*H ≤ nn*L) :
    nn*L - n*H ≤ (nn-n)*L := by
  rw [Nat.sub_mul]
  have h : n*L ≤ n*H := Nat.mul_le_mul_left n hH
  omega

theorem affine_alloc (d c A : Nat) (hd : 0 < d) (hc : c ≤ A*d) :
    c = (c/d)*d + c%d ∧ c/d ≤ A ∧
      (0 < c%d → c/d + 1 ≤ A) := by
  have he := Nat.div_add_mod c d
  have hr := Nat.mod_lt c hd
  have hq : c/d ≤ A := by
    by_cases hh : c/d ≤ A
    · exact hh
    have hh' : A+1 ≤ c/d := by omega
    have hmul := Nat.mul_le_mul_right d hh'
    rw [Nat.add_mul] at hmul
    rw [Nat.mul_comm d (c/d)] at he
    omega
  constructor
  · rw [Nat.mul_comm d (c/d)] at he
    omega
  · refine ⟨hq, ?_⟩
    intro hpos
    by_cases hh : c/d + 1 ≤ A
    · exact hh
    have hEq : c/d = A := by omega
    rw [hEq] at he
    rw [Nat.mul_comm d A] at he
    omega

theorem floor_low (B : Nat) (hB : 200 ≤ B) :
    9*B ≤ 200*(B/20) ∧ 20*(B-B/20) ≥ 19*B := by
  omega

theorem floor_mid (B : Nat) (hB : 200 ≤ B) :
    99*B ≤ 200*(B/2) ∧ 2*(B-B/2) ≥ B := by
  omega

theorem floor_high (B : Nat) (hB : 200 ≤ B) :
    189*B ≤ 200*(19*B/20) ∧ 20*(B-19*B/20) ≥ B := by
  omega

-- Weak and exceptional normalized pair debts, with rounding.
theorem weak_margin : (459*151)*4000 < 9*(225000*150) := by decide
theorem exceptional_margin : 604*4000 < 3591*675 := by decide
theorem rounding_margin : 4*150 ≤ 3*200 := by decide

theorem floor_ribbon_low (B : Nat) (hB : 200 ≤ B) :
    39*B ≤ 200*(B/5) ∧ 5*(B-B/5) ≥ 4*B := by
  omega

theorem floor_ribbon_high (B : Nat) (hB : 200 ≤ B) :
    159*B ≤ 200*(4*B/5) ∧ 5*(B-4*B/5) ≥ B := by
  omega

theorem ribbon_weak_margin : 6*1000 < 39*199 := by decide
theorem ribbon_exceptional_margin : 50*1000 < 636*99 := by decide

-- k=1, with a=b+d: the half-overlap estimate is equivalent to
-- (2*a+b)^2 >= 9*a*b.
theorem exceptional_one (b d : Nat) :
    9*(b+d)*b ≤ (2*(b+d)+b)*(2*(b+d)+b) := by
  have hid :
      (2*(b+d)+b)*(2*(b+d)+b) = 9*(b+d)*b + 3*b*d + 4*d*d := by
    simp only [Nat.mul_add, Nat.add_mul]
    -- normalize the degree-two semiring identity
    grind
  omega

#print axioms pair_accounting
#print axioms affine_constant_bound
#print axioms affine_alloc
#print axioms floor_low
#print axioms floor_mid
#print axioms floor_high
#print axioms weak_margin
#print axioms exceptional_margin
#print axioms rounding_margin
#print axioms floor_ribbon_low
#print axioms floor_ribbon_high
#print axioms ribbon_weak_margin
#print axioms ribbon_exceptional_margin
#print axioms exceptional_one

end Agent99
