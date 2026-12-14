import Std

/-! Integer core of the Weyl normal-order formula and the finite oscillator
resolvent.  This does not formalize the analytic Gaussian estimates. -/
namespace AdaptiveResolvent84

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1) * fac n

def den (u k l : Nat) : Nat := fac u * fac k * (2^l * fac l)

/-- Coefficients of t^u D^k in (D+t)^n, with n=u+k+2*l.
The three predecessor terms are multiplication by t, applying D to the
function, and applying D to the preceding monomial t^(u+1). -/
def w : Nat → Nat → Nat → Nat → Nat
  | 0, u, k, l => if u = 0 ∧ k = 0 ∧ l = 0 then 1 else 0
  | n+1, u, k, l =>
      (if u = 0 then 0 else w n (u-1) k l) +
      (if k = 0 then 0 else w n u (k-1) l) +
      (if l = 0 then 0 else (u+1) * w n (u+1) k (l-1))

theorem den_u (u k l : Nat) : den (u+1) k l = (u+1) * den u k l := by
  simp [den, fac, Nat.mul_assoc]

theorem den_k (u k l : Nat) : den u (k+1) l = (k+1) * den u k l := by
  simp [den, fac, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]

theorem den_l (u k l : Nat) : den u k (l+1) = (2*(l+1)) * den u k l := by
  simp [den, fac, Nat.pow_succ, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]

theorem normal_order (n u k l : Nat) (h : u+k+2*l = n) :
    w n u k l * den u k l = fac n := by
  induction n generalizing u k l with
  | zero =>
    have hu : u = 0 := by omega
    have hk : k = 0 := by omega
    have hl : l = 0 := by omega
    subst u; subst k; subst l
    decide
  | succ n ih =>
    have h1 : (if u = 0 then 0 else w n (u-1) k l) * den u k l = u * fac n := by
      cases u with
      | zero => simp
      | succ u =>
        have hh : u+k+2*l = n := by omega
        have e := ih u k l hh
        simp only [Nat.succ_ne_zero, ite_false, Nat.add_one_sub_one]
        rw [den_u]
        simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using congrArg (fun x => (u+1)*x) e
    have h2 : (if k = 0 then 0 else w n u (k-1) l) * den u k l = k * fac n := by
      cases k with
      | zero => simp
      | succ k =>
        have hh : u+k+2*l = n := by omega
        have e := ih u k l hh
        simp only [Nat.succ_ne_zero, ite_false, Nat.add_one_sub_one]
        rw [den_k]
        simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using congrArg (fun x => (k+1)*x) e
    have h3 : (if l = 0 then 0 else (u+1) * w n (u+1) k (l-1)) * den u k l = (2*l) * fac n := by
      cases l with
      | zero => simp
      | succ l =>
        have hh : (u+1)+k+2*l = n := by omega
        have e := ih (u+1) k l hh
        simp only [Nat.succ_ne_zero, ite_false, Nat.add_one_sub_one]
        rw [den_l, den_u] at *
        simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using congrArg (fun x => (2*(l+1))*x) e
    rw [w, Nat.add_mul, Nat.add_mul, h1, h2, h3, ← Nat.add_mul, ← Nat.add_mul, h, fac]

/-- Squared norm of Q^k on the top Hermite vector of degree m. -/
def ladder (m : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => 2 * (m-k) * ladder m k

theorem ladder_step (m k : Nat) (h : k < m) :
    ladder m (k+1) * fac (m-(k+1)) = 2 * (ladder m k * fac (m-k)) := by
  have hh : m-k = (m-(k+1))+1 := by omega
  have e : fac (m-k) = (m-k) * fac (m-(k+1)) := by
    calc
      fac (m-k) = fac ((m-(k+1))+1) := congrArg fac hh
      _ = ((m-(k+1))+1) * fac (m-(k+1)) := rfl
      _ = (m-k) * fac (m-(k+1)) := by rw [← hh]
  rw [ladder, e]
  simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]

theorem ladder_factorial (m k : Nat) (h : k ≤ m) :
    ladder m k * fac (m-k) = 2^k * fac m := by
  induction k with
  | zero => simp [ladder]
  | succ k ih =>
    have hk : k < m := by omega
    rw [ladder_step m k hk, ih (by omega), Nat.pow_succ]
    simp [Nat.mul_left_comm, Nat.mul_comm]

/-- Exact rational-parameter comparison of consecutive squared terms.
The weight is (b/a)^k times the squared ladder, where a,b are positive
integers and a/b represents the squared pole radius. -/
def term (m a b k : Nat) : Nat := ladder m k * b^k * a^(m-k)

theorem term_ratio (m a b k : Nat) (h : k < m) :
    a * term m a b (k+1) = (2*(m-k)*b) * term m a b k := by
  have hh : m-k = (m-(k+1))+1 := by omega
  simp only [term, ladder, Nat.pow_succ]
  have e : a^(m-k) = a^(m-(k+1))*a := by rw [hh, Nat.pow_succ]
  rw [e]
  simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]

end AdaptiveResolvent84

#print axioms AdaptiveResolvent84.normal_order
#print axioms AdaptiveResolvent84.ladder_factorial
#print axioms AdaptiveResolvent84.term_ratio
