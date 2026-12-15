import Lean

/-! Core arithmetic certificate for the gamma(2,1) odd-moment comparison in
    rank-three-real-root-exclusion-agent94.md. No measure-theory claims are
    formalized here: the integral, likelihood-ratio and flag bridges are prose. -/
namespace ScherbakRealTriple94

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1) * fac n

theorem fac_pos (n : Nat) : 0 < fac n := by
  induction n with
  | zero => decide
  | succ n ih => exact Nat.mul_pos (Nat.succ_pos n) ih

theorem bernoulli_step (x k : Nat) : x * (x+1)^k ≥ (x+k)*x^k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.pow_succ, Nat.pow_succ]
    calc
      (x+(k+1))*(x^k*x) = ((x+(k+1))*x)*x^k := by ac_rfl
      _ ≤ ((x+k)*(x+1))*x^k := Nat.mul_le_mul_right _ (by grind)
      _ = ((x+k)*x^k)*(x+1) := by ac_rfl
      _ ≤ (x*(x+1)^k)*(x+1) := Nat.mul_le_mul_right _ ih
      _ = x*((x+1)^k*(x+1)) := by ac_rfl

theorem power_ratio (n : Nat) (hn : 2 ≤ n) :
    8*(n+1)^(2*n+1) ≤ 3*(n+2)^(2*n+1) := by
  have h := bernoulli_step (n+1) (2*n+1)
  have he : n+1+1=n+2 := by omega
  rw [he] at h
  have hh : (n+1)*(8*(n+1)^(2*n+1)) ≤ (n+1)*(3*(n+2)^(2*n+1)) := by
    calc
      (n+1)*(8*(n+1)^(2*n+1)) = (8*(n+1))*(n+1)^(2*n+1) := by ac_rfl
      _ ≤ (3*(n+1+(2*n+1)))*(n+1)^(2*n+1) := Nat.mul_le_mul_right _ (by omega)
      _ = 3*((n+1+(2*n+1))*(n+1)^(2*n+1)) := by ac_rfl
      _ ≤ 3*((n+1)*(n+2)^(2*n+1)) := Nat.mul_le_mul_left _ h
      _ = (n+1)*(3*(n+2)^(2*n+1)) := by ac_rfl
  exact Nat.le_of_mul_le_mul_left hh (by omega)

def lhs (n : Nat) : Nat := 5^(n+1)*(n+1)^(2*n+1)
def rhs (n : Nat) : Nat := 2^(n+2)*fac (2*n+1)*(3*n+4)

theorem multiplier (n : Nat) :
    6*(2*n+2)*(2*n+3)*(3*n+7) ≤ 40*(n+2)^2*(3*n+4) := by grind

theorem lhs_growth (n : Nat) (hn : 2 ≤ n) :
    40*(n+2)^2*lhs n ≤ 3*lhs (n+1) := by
  unfold lhs
  have hpow : 2*(n+1)+1 = (2*n+1)+2 := by omega
  rw [hpow, Nat.pow_succ 5 (n+1), Nat.pow_add (n+1+1) (2*n+1) 2]
  calc
    40*(n+2)^2*(5^(n+1)*(n+1)^(2*n+1)) =
      (5^(n+1)*5*(n+2)^2)*(8*(n+1)^(2*n+1)) := by grind
    _ ≤ (5^(n+1)*5*(n+2)^2)*(3*(n+2)^(2*n+1)) :=
      Nat.mul_le_mul_left _ (power_ratio n hn)
    _ = 3*(5^(n+1)*5*((n+1+1)^(2*n+1)*(n+1+1)^2)) := by
      have he : n+1+1=n+2 := by omega
      rw [he]
      ac_rfl

theorem rhs_growth (n : Nat) :
    3*rhs (n+1) ≤ 40*(n+2)^2*rhs n := by
  unfold rhs
  have h1 : n+1+2 = (n+2)+1 := by omega
  have h2 : 2*(n+1)+1 = ((2*n+1)+1)+1 := by omega
  have h3 : 3*(n+1)+4 = 3*n+7 := by omega
  rw [h1,h2,h3,Nat.pow_succ]
  simp only [fac]
  have h4 : 2*n+1+1=2*n+2 := by omega
  have h5 : 2*n+2+1=2*n+3 := by omega
  rw [h4,h5]
  calc
    3*(2^(n+2)*2*((2*n+3)*((2*n+2)*fac (2*n+1)))*(3*n+7)) =
      (2^(n+2)*fac (2*n+1))*(6*(2*n+2)*(2*n+3)*(3*n+7)) := by grind
    _ ≤ (2^(n+2)*fac (2*n+1))*(40*(n+2)^2*(3*n+4)) :=
      Nat.mul_le_mul_left _ (multiplier n)
    _ = 40*(n+2)^2*(2^(n+2)*fac (2*n+1)*(3*n+4)) := by ac_rfl

theorem step (n : Nat) (hn : 2 ≤ n) (ih : rhs n < lhs n) :
    rhs (n+1) < lhs (n+1) := by
  have hp : 0 < 40*(n+2)^2 := Nat.mul_pos (by decide) (Nat.pow_pos (by omega))
  apply Nat.lt_of_mul_lt_mul_left (a := 3)
  calc
    3*rhs (n+1) ≤ 40*(n+2)^2*rhs n := rhs_growth n
    _ < 40*(n+2)^2*lhs n := Nat.mul_lt_mul_of_pos_left ih hp
    _ ≤ 3*lhs (n+1) := lhs_growth n hn

theorem gamma_bound (n : Nat) (hn : 2 ≤ n) : rhs n < lhs n := by
  obtain ⟨k,hk⟩ : ∃ k, n=k+2 := ⟨n-2, by omega⟩
  subst n
  clear hn
  induction k with
  | zero => decide
  | succ k ih =>
    have he : k+1+2=k+2+1 := by omega
    rw [he]
    exact step (k+2) (by omega) ih

-- Gamma(2,1) moments are E[X^j]=(j+1)!.  The exceptional cases k=1,3
-- are exact: at H=2 the first moment is zero; at H=3 the third is 3.
theorem gamma_first : (2:Int)-2=0 := by decide
theorem gamma_third : (3:Int)^3-3*3^2*2+3*3*6-24=3 := by decide

#print axioms fac_pos
#print axioms bernoulli_step
#print axioms power_ratio
#print axioms multiplier
#print axioms lhs_growth
#print axioms rhs_growth
#print axioms gamma_bound
#print axioms gamma_first
#print axioms gamma_third
end ScherbakRealTriple94
