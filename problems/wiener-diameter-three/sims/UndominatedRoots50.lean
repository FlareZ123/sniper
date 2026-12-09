import Std

namespace UndominatedRoots50

-- Balanced binomial cost, including zero-sized groups in the definition.
def B (c : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => B c n + n/c

-- Cost with the constant -c omitted.
def D (c n : Nat) : Nat := c*n + B c n

-- The root-cover and virtual-addition parameters pay for the missing a vertices.
theorem edge_pay (k l a : Nat) (ha : a ≤ k) :
    (k+l)*a ≤ (a+l)*k := by
  simp only [Nat.add_mul, Nat.mul_comm k a]
  exact Nat.add_le_add_left (Nat.mul_le_mul_left l ha) (a*k)

theorem cover_surplus (k a : Nat) (hk : 3 ≤ k) (ha : a ≤ k) :
    a ≤ k*(k-1)/2 := by
  have h : 2*k ≤ k*(k-1) := by
    rw [Nat.mul_comm 2 k]
    exact Nat.mul_le_mul_left k (by omega)
  omega

-- The discrete marginal comparison for every number of virtual vertices.
theorem increment_bound (c m a h : Nat)
    (H : ∀ j, m ≤ j → j < m+a → j/c ≤ h) :
    B c (m+a) ≤ B c m + a*h := by
  induction a with
  | zero => simp
  | succ a ih =>
    have hp : B c (m+a) ≤ B c m + a*h := ih (by
      intro j hj hj'; exact H j hj (by omega))
    have hq : (m+a)/c ≤ h := H (m+a) (by omega) (by omega)
    change B c (m+a) + (m+a)/c ≤ B c m + (a+1)*h
    rw [Nat.add_mul, Nat.one_mul]
    omega

theorem initial_increment (c m a : Nat) (hc : 0 < c)
    (hn : m+a ≤ 2*c*(c+1)) : B c (m+a) ≤ B c m + a*(2*c+1) := by
  apply increment_bound
  intro j hj hj'
  have h : j < (2*c+2)*c := by
    have hh : 2*c*(c+1) = (2*c+2)*c := by
      simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one]
    omega
  have hd := (Nat.div_lt_iff_lt_mul hc).2 h
  omega

-- The increment after the crossover is nonnegative, uniformly a <= c.
theorem crossover_step (c n a : Nat) (hc : 0 < c) (ha : a ≤ c)
    (hn : 2*c*(c+1) ≤ n) : n/(c+1)+1 ≤ (n-a)/c := by
  let q := n/(c+1)
  have hq : 2*c ≤ q := (Nat.le_div_iff_mul_le (by omega : 0 < c+1)).2 hn
  have hprod : q*(c+1) ≤ n := Nat.div_mul_le_self n (c+1)
  have hmul : (q+1)*c ≤ n-a := by
    rw [Nat.mul_add] at hprod
    simp only [Nat.mul_one] at hprod
    rw [Nat.add_mul, Nat.one_mul]
    omega
  exact (Nat.le_div_iff_mul_le hc).2 hmul

-- Exact comparison propagation once the initial numerical inequality is known.
theorem crossover_propagation (c a n0 n : Nat)
    (hc : 0 < c) (ha : a ≤ c) (hn0 : n0 = 2*c*(c+1))
    (hinit : D (c+1) n0 + c ≤ c*n0 + B c (n0-a) + (2*c+1)*a + (c+1))
    (hn : n0 ≤ n) :
    D (c+1) n + c ≤ c*n + B c (n-a) + (2*c+1)*a + (c+1) := by
  induction n with
  | zero =>
    have h : 0 < n0 := by
      rw [hn0]; exact Nat.mul_pos (Nat.mul_pos (by decide) hc) (by omega)
    omega
  | succ n ih =>
    by_cases h : n0 ≤ n
    · have hp := ih h
      have hg := crossover_step c n a hc ha (by omega)
      have hnA : a ≤ n := by
        have hm : c ≤ 2*c*(c+1) := by
          calc
            c = 1*c := by simp
            _ ≤ 2*c := Nat.mul_le_mul_right c (by decide)
            _ ≤ 2*c*(c+1) := by
              exact Nat.le_mul_of_pos_right _ (by omega)
        omega
      have hs : n+1-a = (n-a)+1 := by omega
      rw [D] at hp ⊢
      rw [hs]
      simp only [B, Nat.mul_succ]
      omega
    · have he : n+1=n0 := by omega
      rw [he]
      exact hinit

#print axioms edge_pay
#print axioms cover_surplus
#print axioms increment_bound
#print axioms initial_increment
#print axioms crossover_step
#print axioms crossover_propagation
end UndominatedRoots50
