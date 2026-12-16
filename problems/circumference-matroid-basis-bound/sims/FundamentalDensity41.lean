import Std

namespace FundamentalDensity41

/-- Falling factorial. Nat subtraction automatically gives zero for k>n. -/
def fall (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => fall n k * (n-k)

theorem fall_mono (i r k : Nat) (hir : i ≤ r) : fall i k ≤ fall r k := by
  induction k with
  | zero => simp [fall]
  | succ k ih =>
    simp only [fall]
    exact Nat.mul_le_mul ih (by omega)

theorem fall_split (n a b : Nat) : fall n (a+b) = fall n a * fall (n-a) b := by
  induction b with
  | zero => simp [fall]
  | succ b ih =>
    rw [Nat.add_succ, fall, ih, fall]
    rw [Nat.mul_assoc]
    rw [Nat.sub_sub]

/-- A support of size k≤d fits inside an i-prefix at least as often as
    a support of size d. Cross-multiplied; no division by a zero factorial. -/
theorem support_ratio (i r k d : Nat) (hir : i ≤ r) (hkd : k ≤ d) :
    fall i d * fall r k ≤ fall i k * fall r d := by
  obtain ⟨l, hl⟩ := Nat.exists_eq_add_of_le hkd
  rw [hl, fall_split, fall_split]
  have h := fall_mono (i-k) (r-k) l (by omega)
  calc
    fall i k * fall (i-k) l * fall r k =
        (fall i k * fall r k) * fall (i-k) l := by grind
    _ ≤ (fall i k * fall r k) * fall (r-k) l := Nat.mul_le_mul_left _ h
    _ = fall i k * (fall r k * fall (r-k) l) := by grind

theorem fall_pos (r k : Nat) (hkr : k ≤ r) : 0 < fall r k := by
  induction k with
  | zero => simp [fall]
  | succ k ih =>
    simp only [fall]
    exact Nat.mul_pos (ih (by omega)) (by omega)

/-- Prefix size at least half the rank: for rank ≥4d every factor in the
    support-inclusion probability is at least 1/4. -/
theorem quarter_fall (i r d : Nat) (hrd : 4*d ≤ r) (hhalf : r ≤ 2*i) :
    fall r d ≤ 4^d * fall i d := by
  induction d with
  | zero => simp [fall]
  | succ d ih =>
    have hp : fall r d ≤ 4^d * fall i d := ih (by omega)
    have hfactor : r-d ≤ 4*(i-d) := by omega
    simp only [fall, Nat.pow_succ]
    calc
      fall r d * (r-d) ≤ (4^d*fall i d)*(4*(i-d)) := Nat.mul_le_mul hp hfactor
      _ = 4^d * 4 * (fall i d * (i-d)) := by grind

/-- Cross-multiplied normalized survival-factor bound. -/
theorem survival_quarter (i r d : Nat) (hrd : 4*d ≤ r)
    (hhalf : r ≤ 2*i) (hir : i ≤ r) :
    4^d * (fall r d - fall i d) ≤ (4^d-1)*fall r d := by
  have h := quarter_fall i r d hrd hhalf
  have hm := fall_mono i r d hir
  have hpow : 0 < 4^d := Nat.pow_pos (by decide : 0 < 4)
  have ha : 4^d * (fall r d - fall i d) + 4^d * fall i d = 4^d * fall r d := by
    rw [← Nat.mul_add, Nat.sub_add_cancel hm]
  have hb : (4^d-1)*fall r d + fall r d = 4^d * fall r d := by
    calc
      (4^d-1)*fall r d + fall r d = (4^d-1+1)*fall r d := by grind
      _ = 4^d*fall r d := by rw [Nat.sub_add_cancel (by omega : 1 ≤ 4^d)]
  omega

/-- Product version: if each normalized factor is bounded by c/D,
    multiply the bounds without rational or floating-point arithmetic. -/
theorem product_bound (xs : List Nat) (a c : Nat)
    (h : ∀ x ∈ xs, a*x ≤ c) : a^xs.length * xs.prod ≤ c^xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : a*x ≤ c := h x (by simp)
    have ht : a^xs.length*xs.prod ≤ c^xs.length := ih (by
      intro y hy
      exact h y (by simp [hy]))
    simp only [List.length_cons, List.prod_cons, Nat.pow_succ]
    calc
      a^xs.length*a*(x*xs.prod) = (a*x)*(a^xs.length*xs.prod) := by grind
      _ ≤ c*c^xs.length := Nat.mul_le_mul hx ht
      _ = c^xs.length*c := Nat.mul_comm _ _

-- A second, purely algebraic useful estimate for the variance proof:
-- the integer power function on [0,M] is k M^(k-1)-Lipschitz.
theorem pow_lipschitz (a b M h k : Nat) (ha : a ≤ M) (hb : b ≤ M)
    (hab : a ≤ b+h) : a^(k+1) ≤ b^(k+1)+(k+1)*h*M^k := by
  induction k with
  | zero => simpa using hab
  | succ k ih =>
    have hp : b^(k+1) ≤ M^(k+1) := Nat.pow_le_pow_left hb _
    calc
      a^(k+1+1) = a^(k+1)*a := by rw [Nat.pow_succ]
      _ ≤ (b^(k+1)+(k+1)*h*M^k)*a := Nat.mul_le_mul_right _ ih
      _ = b^(k+1)*a + ((k+1)*h*M^k)*a := by grind
      _ ≤ b^(k+1)*(b+h) + ((k+1)*h*M^k)*M :=
        Nat.add_le_add (Nat.mul_le_mul_left _ hab) (Nat.mul_le_mul_left _ ha)
      _ = b^(k+1+1) + b^(k+1)*h + ((k+1)*h*M^(k+1)) := by
        simp only [Nat.pow_succ]; grind
      _ ≤ b^(k+1+1) + M^(k+1)*h + ((k+1)*h*M^(k+1)) :=
        Nat.add_le_add_right (Nat.add_le_add_left (Nat.mul_le_mul_right _ hp) _) _
      _ = b^(k+1+1)+(k+1+1)*h*M^(k+1) := by grind

#print axioms fall_mono
#print axioms fall_split
#print axioms support_ratio
#print axioms fall_pos
#print axioms quarter_fall
#print axioms survival_quarter
#print axioms product_bound
#print axioms pow_lipschitz
end FundamentalDensity41
