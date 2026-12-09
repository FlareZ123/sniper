import Std.Tactic

open Finset

/-- For nonnegative cluster masses, the sum of squares is bounded by the
    square of the total mass. -/
theorem sum_sq_le_sq_sum76 {n : Nat} (m : Fin n -> Rat)
    (hm : forall i, 0 <= m i) :
    (Finset.univ.sum (fun i => (m i) ^ 2)) <=
      (Finset.univ.sum (fun i => m i)) ^ 2 := by
  classical
  let S : Rat := Finset.univ.sum (fun i => m i)
  calc
    Finset.univ.sum (fun i => (m i) ^ 2)
        <= Finset.univ.sum (fun i => m i * S) := by
          apply Finset.sum_le_sum
          intro i hi
          have hs : m i <= S := by
            exact Finset.single_le_sum (s := Finset.univ)
              (f := fun j => m j) (fun j hj => hm j) (Finset.mem_univ i)
          simpa [S, pow_two] using mul_le_mul_of_nonneg_left hs (hm i)
    _ = S ^ 2 := by
      simp [S, Finset.sum_mul, pow_two]

/-- Rational Cauchy-Schwarz for finite families. -/
theorem weightedCS76 {n : Nat} (w v : Fin n -> Rat) :
    (Finset.univ.sum (fun i => w i * v i)) ^ 2 <=
      (Finset.univ.sum (fun i => (w i) ^ 2)) *
      (Finset.univ.sum (fun i => (v i) ^ 2)) := by
  classical
  let A : Rat := Finset.univ.sum (fun i => (w i) ^ 2)
  let B : Rat := Finset.univ.sum (fun i => w i * v i)
  let C : Rat := Finset.univ.sum (fun i => (v i) ^ 2)
  have hnonneg : forall t : Rat, 0 <=
      Finset.univ.sum (fun i => (w i * t - v i) ^ 2) := by
    intro t
    apply Finset.sum_nonneg
    intro i hi
    exact sq_nonneg (w i * t - v i)
  have hquad : forall t : Rat, 0 <= A * t ^ 2 - 2 * B * t + C := by
    intro t
    have heq : A * t ^ 2 - 2 * B * t + C =
        Finset.univ.sum (fun i => (w i * t - v i) ^ 2) := by
      simp [A, B, C, Finset.sum_sub_distrib, Finset.sum_add_distrib,
        Finset.sum_mul, Finset.mul_sum, pow_two]
      <;> ring
    rw [heq]
    exact hnonneg t
  by_cases hA : A = 0
  · have hw : forall i, w i = 0 := by
      intro i
      have hsum : Finset.univ.sum (fun j => (w j) ^ 2) = 0 := by
        simpa [A] using hA
      have hzero : (w i) ^ 2 = 0 := by
        have hterms : forall j, 0 <= (w j) ^ 2 := by
          intro j
          exact sq_nonneg (w j)
        have hz := (Finset.sum_eq_zero_iff_of_nonneg hterms).mp hsum
        exact hz i (Finset.mem_univ i)
      nlinarith [hzero]
    have hB : B = 0 := by
      simp [B, hw]
    simp [A, hB]
  · have hApos : 0 < A := by
      have hA_nonneg : 0 <= A := by
        simp [A, Finset.sum_nonneg]
      exact lt_of_le_of_ne hA_nonneg (Ne.symm hA)
    have hdisc : B ^ 2 <= A * C := by
      have h := hquad (B / A)
      have h' : A * (B / A) ^ 2 - 2 * B * (B / A) + C = C - B ^ 2 / A := by
        field_simp [hA]
      rw [h'] at h
      nlinarith [h, hApos]
    simpa [A, B, C] using hdisc

/-- Conditional aggregation of local cluster estimates in the concrete
    critical case d=3, p=2, s=3/2, tau=1. If cluster C_i has mass m_i
    and local norm a_i, then sum_i m_i a_i <= n (sum_i a_i^2)^(1/2).
    The analytic cluster decomposition and local Bernstein estimate are
    deliberately not assumed or claimed here. -/
theorem cluster_aggregation_d3_76 {n : Nat} (m a : Fin n -> Rat)
    (hm : forall i, 0 <= m i) :
    (Finset.univ.sum (fun i => m i * a i)) ^ 2 <=
      (Finset.univ.sum (fun i => m i)) ^ 2 *
      (Finset.univ.sum (fun i => (a i) ^ 2)) := by
  have hcs := weightedCS76 m a
  have hmass := sum_sq_le_sq_sum76 m hm
  have ha : 0 <= Finset.univ.sum (fun i => (a i) ^ 2) := by
    apply Finset.sum_nonneg
    intro i hi
    exact sq_nonneg (a i)
  exact le_trans hcs (mul_le_mul_of_nonneg_right hmass ha)

/-- The critical exponent identities for d=3, p=2, s=3/2, tau=1.
    Here alpha=s(d+1)/(2d)=1 and alpha*p*tau/(p-tau)=(d+1)/2=2. -/
theorem d3_critical_exponent_identity76 :
    (1 : Rat) / 1 - (1 : Rat) / 2 = ((3 : Rat) / 2) / 3 /\
    ((3 : Rat) / 2 * ((3 : Rat) + 1) / (2 * 3) = 1) /\
    ((1 : Rat) * 2 * 1 = ((3 : Rat) + 1) / 2) := by
  norm_num
