import Std

set_option linter.unusedSectionVars false

namespace PaddedRuns99

-- The matrix power argument, valid in a noncommutative semiring.
section Algebra
variable {M : Type} [Mul M] [Add M] [OfNat M 0]

-- pwr x n means the positive power x^(n+1).
def pwr (x : M) : Nat → M
  | 0 => x
  | n+1 => pwr x n * x

variable (assoc : ∀ a b c : M, (a*b)*c = a*(b*c))
variable (zm : ∀ a : M, 0*a = 0) (mz : ∀ a : M, a*0 = 0)
variable (za : ∀ a : M, 0+a = a) (az : ∀ a : M, a+0 = a)
variable (ma : ∀ a b c : M, a*(b+c) = a*b+a*c)
variable (am : ∀ a b c : M, (a+b)*c = a*c+b*c)

include assoc zm in
theorem left_zero (p r : M) (h : p*r=0) (n : Nat) : p*pwr r n=0 := by
  induction n with
  | zero => exact h
  | succ n ih =>
      rw [pwr, ← assoc, ih, zm]

include assoc mz in
theorem right_zero (p r : M) (h : r*p=0) (n : Nat) : pwr r n*p=0 := by
  cases n with
  | zero => exact h
  | succ n => rw [pwr, assoc, h, mz]

include assoc mz za az ma am in
theorem split_power (p r : M) (hp : p*p=p) (hpr : p*r=0) (hrp : r*p=0)
    (n : Nat) : pwr (p+r) n = p + pwr r n := by
  induction n with
  | zero => rfl
  | succ n ih =>
      rw [pwr, ih, am, ma, ma, hp, hpr,
          right_zero assoc mz p r hrp n, az, za]
      rfl

-- Abstract relative entrywise comparison: the concrete matrix interpretation
-- is |X| <= rho^k P with P nonnegative idempotent. Only the multiplicative
-- closure assumption is needed to propagate it to all positive powers.
theorem positive_power_bound (B : M → Nat → Prop)
    (closed : ∀ x y i j, B x i → B y j → B (x*y) (i+j))
    (r : M) (hr : B r 1) (n : Nat) : B (pwr r n) (n+1) := by
  induction n with
  | zero => exact hr
  | succ n ih => exact closed (pwr r n) r (n+1) 1 ih hr

end Algebra

-- Coarse quadratic copy count with K = A + 2*d + 40.
theorem pad_budget (T d A m : Nat) (hT : 1 ≤ T) (hd : d ≤ T)
    (hm : m ≤ T*T) : m + d*(A+2*d+40) ≤ (A+43)*(T*T) := by
  have h1 : A+2*d+40 ≤ A+2*T+40 := by omega
  have h2 := Nat.mul_le_mul hd h1
  have h3 : T ≤ T*T := by
    have h := Nat.mul_le_mul_left T hT
    simpa using h
  calc
    m + d*(A+2*d+40) ≤ T*T + T*(A+2*T+40) := Nat.add_le_add hm h2
    _ = (A+40)*T + 3*(T*T) := by
      rw [Nat.mul_add, Nat.mul_add, Nat.mul_comm T A, Nat.mul_comm T 40,
          ← Nat.mul_assoc T 2 T, Nat.mul_comm T 2, Nat.mul_assoc 2 T T,
          Nat.add_mul]
      omega
    _ ≤ (A+40)*(T*T) + 3*(T*T) := Nat.add_le_add_right (Nat.mul_le_mul_left (A+40) h3) _
    _ = (A+43)*(T*T) := by rw [← Nat.add_mul]

-- The exponent n*K has sufficient room for all d determinant factors.
theorem padded_exponent (n A d : Nat) (hn : 1 ≤ n) :
    A*n+2*d+40 ≤ n*(A+2*d+40) := by
  have h1 : 2*d+40 ≤ n*(2*d+40) := by
    have h := Nat.mul_le_mul_right (2*d+40) hn
    simpa using h
  calc
    A*n+2*d+40 ≤ A*n+n*(2*d+40) := Nat.add_le_add_left h1 _
    _ = n*(A+2*d+40) := by simp [Nat.mul_add, Nat.mul_comm, Nat.add_assoc]

#print axioms left_zero
#print axioms right_zero
#print axioms split_power
#print axioms positive_power_bound
#print axioms pad_budget
#print axioms padded_exponent
end PaddedRuns99
