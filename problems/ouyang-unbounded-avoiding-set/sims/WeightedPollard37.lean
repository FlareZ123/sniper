import Std

namespace WeightedPollard37

-- A nonnegative multiplicity bounded by C converts a truncated
-- defect bound into a weighted defect bound.
theorem weightedPoint (rho f u C : Int)
    (hr : 0 <= rho) (hC : rho <= C) :
    rho * u <= rho * f + C * max (u-f) 0 := by
  by_cases h : f <= u
  · have hm : max (u-f) 0 = u-f := by omega
    rw [hm]
    have hp := Int.mul_le_mul_of_nonneg_right hC (by omega : 0 <= u-f)
    grind
  · have hm : max (u-f) 0 = 0 := by omega
    rw [hm]
    have hp := Int.mul_le_mul_of_nonneg_left (by omega : u <= f) hr
    omega

def mass : List (Int × Int) → Int
  | [] => 0
  | (r, _) :: xs => r + mass xs

def cost : List (Int × Int) → Int
  | [] => 0
  | (r, f) :: xs => r*f + cost xs

def trunc (u : Int) : List (Int × Int) → Int
  | [] => 0
  | (_, f) :: xs => max (u-f) 0 + trunc u xs

theorem weightedList (xs : List (Int × Int)) (u C : Int)
    (h : ∀ x ∈ xs, 0 <= x.1 ∧ x.1 <= C) :
    mass xs * u <= cost xs + C * trunc u xs := by
  induction xs with
  | nil => simp [mass, cost, trunc]
  | cons x xs ih =>
    obtain ⟨r,f⟩ := x
    have hx := h (r,f) (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    have hp := weightedPoint r f u C hx.1 hx.2
    simp only [mass, cost, trunc, Int.add_mul, Int.mul_add]
    omega

theorem pollardWeighted (xs : List (Int × Int)) (u C : Int)
    (hC : 0 <= C) (h : ∀ x ∈ xs, 0 <= x.1 ∧ x.1 <= C)
    (hp : trunc u xs <= u*u-u) :
    mass xs * u - C*(u*u-u) <= cost xs := by
  have hw := weightedList xs u C h
  have ht := Int.mul_le_mul_of_nonneg_left hp hC
  omega

theorem harmonicBudget (m n a b T : Int)
    (hm : 0 <= m) (hn : 0 <= n)
    (hA : T <= m*a) (hB : T <= n*b) :
    (m+n)*T <= m*n*(a+b) := by
  have ha := Int.mul_le_mul_of_nonneg_left hA hn
  have hb := Int.mul_le_mul_of_nonneg_left hB hm
  grind

theorem cutoffContradiction (k d a delta c T : Int)
    (hk : 0 <= k) (hkd : 4*d <= k) (ha : 0 <= a)
    (hd : 0 < delta) (hc : a-delta <= c) (hT : T <= d*a)
    (hbad : k*c+2*k*delta < 4*T) : False := by
  have hc' := Int.mul_le_mul_of_nonneg_left hc hk
  have ha' := Int.mul_le_mul_of_nonneg_right hkd ha
  have hpos := Int.mul_nonneg hk (by omega : 0 <= delta)
  grind

theorem roundedQuadratic (C u M : Int)
    (hlo : 0 <= 2*C*u-M) (hhi : 2*C*u-M <= 2*C) :
    M*(M+2*C) <= 4*C*(u*M-C*(u*u-u)) := by
  have hp := Int.mul_nonneg hlo (by omega : 0 <= 2*C-(2*C*u-M))
  grind

theorem cutoffCost (k C c W T delta : Int)
    (hk : 2 <= k) (hC : 0 < C) (hc : 0 < c)
    (hsmall : 2*C*c < k*(k-1))
    (hlo : c*k*(k-1)-C*(c*c-c) <= W)
    (hhi : W <= (k-1)*(2*T-k*delta)) :
    k*c+2*k*delta < 4*T := by
  have hpos := Int.mul_pos hc (by omega : 0 < k*(k-1)-2*C*c)
  have hCC := Int.mul_pos hC hc
  have hh : (k-1)*(k*c+2*k*delta) < (k-1)*(4*T) := by grind
  exact Int.lt_of_mul_lt_mul_left hh (by omega)

theorem finiteBound (k C u W T delta : Int)
    (hk : 2 <= k) (hC : 0 < C)
    (hlo : 0 <= 2*C*u-k*(k-1))
    (hhi : 2*C*u-k*(k-1) <= 2*C)
    (hW : u*k*(k-1)-C*(u*u-u) <= W)
    (hT : W <= (k-1)*(2*T-k*delta)) :
    k*k*(k-1)+2*C*k <= 4*C*(2*T-k*delta) := by
  have hp := roundedQuadratic C u (k*(k-1)) hlo hhi
  have hW' := Int.mul_le_mul_of_nonneg_left hW (by omega : 0 <= 4*C)
  have hT' := Int.mul_le_mul_of_nonneg_left hT (by omega : 0 <= 4*C)
  have hh : (k-1)*(k*k*(k-1)+2*C*k) <= (k-1)*(4*C*(2*T-k*delta)) := by grind
  exact Int.le_of_mul_le_mul_left hh (by omega)

#print axioms weightedPoint
#print axioms weightedList
#print axioms pollardWeighted
#print axioms harmonicBudget
#print axioms cutoffContradiction
#print axioms roundedQuadratic
#print axioms cutoffCost
#print axioms finiteBound

end WeightedPollard37
