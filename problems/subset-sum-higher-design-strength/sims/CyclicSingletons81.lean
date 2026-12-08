import Std

namespace CyclicSingletons81

-- The two semiprime equations have only their zero solution.  This
-- isolates the determinant argument from the Fourier computation.
theorem bounded_determinant
    (A B p q : Int) (ha : A ≠ 0) (hb : B ≠ 0)
    (hA : (q-1).natAbs ≤ A.natAbs) (hB : (p-1).natAbs ≤ B.natAbs)
    (hpq : 4 < p.natAbs * q.natAbs) :
    A * B * p * q ≠ (A+(q-1))*(B+(p-1)) := by
  intro h
  have h1 : (A+(q-1)).natAbs ≤ 2*A.natAbs := by
    have ht := Int.natAbs_add_le A (q-1)
    omega
  have h2 : (B+(p-1)).natAbs ≤ 2*B.natAbs := by
    have ht := Int.natAbs_add_le B (p-1)
    omega
  have hh : A.natAbs*B.natAbs*(p.natAbs*q.natAbs) =
      (A+(q-1)).natAbs*(B+(p-1)).natAbs := by
    simpa [Int.natAbs_mul, Nat.mul_assoc] using congrArg Int.natAbs h
  have hle : A.natAbs*B.natAbs*(p.natAbs*q.natAbs) ≤
      A.natAbs*B.natAbs*4 := by
    rw [hh]
    calc
      _ ≤ (2*A.natAbs)*(2*B.natAbs) := Nat.mul_le_mul h1 h2
      _ = _ := by ac_rfl
  have hab : 0 < A.natAbs*B.natAbs :=
    Nat.mul_pos (Int.natAbs_pos.mpr ha) (Int.natAbs_pos.mpr hb)
  have := Nat.le_of_mul_le_mul_left hle hab
  omega

theorem semiprime_two_equations
    (A B p q u v : Int) (ha : A ≠ 0) (hb : B ≠ 0)
    (hp : p ≠ 0) (hA : (q-1).natAbs ≤ A.natAbs)
    (hB : (p-1).natAbs ≤ B.natAbs)
    (hpq : 4 < p.natAbs*q.natAbs)
    (h1 : A*q*u = (A+(q-1))*v)
    (h2 : B*p*v = (B+(p-1))*u) : u=0 ∧ v=0 := by
  have hu : u=0 := by
    by_cases hn : u = 0
    · exact hn
    exfalso
    have he : (A*B*p*q)*u = ((A+(q-1))*(B+(p-1)))*u := calc
      _ = (B*p)*(A*q*u) := by ac_rfl
      _ = (B*p)*((A+(q-1))*v) := by rw [h1]
      _ = (A+(q-1))*(B*p*v) := by ac_rfl
      _ = (A+(q-1))*((B+(p-1))*u) := by rw [h2]
      _ = _ := by ac_rfl
    exact bounded_determinant A B p q ha hb hA hB hpq
      (Int.eq_of_mul_eq_mul_right hn he)
  refine ⟨hu, ?_⟩
  rw [hu, Int.mul_zero] at h2
  rcases Int.mul_eq_zero.mp h2 with hab | hv
  · rcases Int.mul_eq_zero.mp hab with hba | hpa
    · exact (hb hba).elim
    · exact (hp hpa).elim
  · exact hv

-- The numerical constant used in the fourth-binomial dominance bound.
-- Multiplying this inequality by m^3 gives the desired quartic comparison.
theorem fourth_binomial_constant (m : Nat) (hm : 25 ≤ m) :
    3*25^4*24 < 20*16^4*m := by omega

theorem fourth_binomial_scaled (m : Nat) (hm : 25 ≤ m) :
    3*25^4*24*(m^3) < 20*16^4*(m^4) := by
  have hp : 0 < m^3 := by
    apply Nat.pow_pos
    omega
  have ht := Nat.mul_lt_mul_of_pos_right (fourth_binomial_constant m hm) hp
  calc
    _ < 20*16^4*m*m^3 := ht
    _ = _ := by rw [Nat.pow_succ m 3]; ac_rfl

-- Integer-rational balance identity without a division operation.
theorem balanced_remainder (q m s r k : Int)
    (hk : k=q*s+r) (hr : (m-1)*r=(q-1)*s) :
    (m-1)*k=(q*m-1)*s := by
  rw [hk, Int.mul_add, hr]
  grind

-- A proper initial interval cannot be invariant under a nonidentity
-- prime-field multiplier once the nonzero sum of the interval is known.
theorem interval_sum_obstruction (q t S : Int)
    (h : t*S % q = S % q) (hS : S % q ≠ 0)
    (hcancel : ∀ a b : Int, (a*b)%q=0 → a%q=0 ∨ b%q=0) :
    (t-1)%q=0 := by
  have he : ((t-1)*S)%q=0 := by
    rw [Int.sub_mul, Int.one_mul, Int.sub_emod, h, Int.sub_self, Int.zero_emod]
  rcases hcancel (t-1) S he with ht | hs
  · exact ht
  · exact (hS hs).elim

#print axioms bounded_determinant
#print axioms semiprime_two_equations
#print axioms fourth_binomial_constant
#print axioms fourth_binomial_scaled
#print axioms balanced_remainder
#print axioms interval_sum_obstruction

end CyclicSingletons81
