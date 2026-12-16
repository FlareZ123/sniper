import Std
namespace ClusterLog114

/-- The extra weight of a Frobenius tower defeats its denominator loss. -/
theorem pow_ge_two_t_add_one (p t : Nat) (hp : 3 ≤ p) : 2*t+1 ≤ p^t := by
  induction t with
  | zero => simp
  | succ t ih =>
    rw [Nat.pow_succ]
    have h1 : (2*t+1)*3 ≤ p^t*3 := Nat.mul_le_mul_right 3 ih
    have h2 : p^t*3 ≤ p^t*p := Nat.mul_le_mul_left _ hp
    omega

theorem frobenius_tower_strict (p t W : Nat) (hp : 3 ≤ p) (ht : 0 < t)
    (hW : 0 < W) : W*p^t > W+t := by
  have h := pow_ge_two_t_add_one p t hp
  have h1 : W*(2*t+1) ≤ W*p^t := Nat.mul_le_mul_left W h
  have h2 : 2*t ≤ W*(2*t) := by
    have hh := Nat.mul_le_mul_right (2*t) (show 1 ≤ W by omega)
    simpa using hh
  rw [Nat.mul_add, Nat.mul_one] at h1
  omega

/-- Normalized tail bound for all indices, from p^t | j and p>=3. -/
theorem normalized_tail (p t j M W : Nat) (hp : 3 ≤ p) (hj : p^t ≤ j)
    (hM : 2*M < j) (hW : 0 < W) : W*(j-1) ≥ M+t := by
  have h := pow_ge_two_t_add_one p t hp
  have h1 : 2*t+1 ≤ j := Nat.le_trans h hj
  have h2 : j-1 ≤ W*(j-1) := by
    have hh := Nat.mul_le_mul_right (j-1) (show 1 ≤ W by omega)
    simpa using hh
  omega

/-- A common p-power dividing A makes every low-level carry equal one. -/
theorem full_residue (A j w : Nat) (hA : 0 < A) (hj : 0 < j) (hw : 0 < w)
    (hdiv : w ∣ A) : (A*j-1)%w = w-1 := by
  obtain ⟨k,hk⟩ := hdiv
  have hkpos : 0 < k := by
    by_cases hz : k=0
    · simp [hz] at hk
      omega
    · omega
  have hkj : 0 < k*j := Nat.mul_pos hkpos hj
  have heq : A*j-1 = w*(k*j-1)+(w-1) := by
    rw [hk, Nat.mul_assoc]
    have hh : k*j=(k*j-1)+1 := by omega
    have hh2 : w*(k*j) = w*(k*j-1)+w := by
      calc
        w*(k*j) = w*((k*j-1)+1) := congrArg (w*·) hh
        _ = _ := by simp [Nat.mul_add]
    omega
  rw [heq, Nat.add_mod, Nat.mul_mod_right]
  simp [Nat.mod_eq_of_lt (show w-1 < w by omega)]

/-- Exact floor relation in the p-scaled numerator/denominator products. -/
theorem div_scaled_pred (p N : Nat) (hp : 0 < p) (hN : 0 < N) : (p*N-1)/p = N-1 := by
  have h : p*N-1 = (N-1)*p+(p-1) := by
    have hh : N=N-1+1 := by omega
    have hh2 : p*N = p*(N-1)+p := by
      calc
        p*N = p*(N-1+1) := congrArg (p*·) hh
        _ = _ := by simp [Nat.mul_add]
    rw [Nat.mul_comm (N-1) p]
    omega
  rw [h, Nat.mul_comm (N-1) p, Nat.mul_add_div hp]
  rw [Nat.div_eq_of_lt (show p-1<p by omega)]
  simp

/-- Sum of a sequence on positive indices. -/
def psum (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => psum f n + f (n+1)

/-- If supported on multiples of p, the sequence sum compresses exactly.
    This is the counting part of the binomial valuation Frobenius identity. -/
theorem compress_sum (p : Nat) (f : Nat → Int) (hp : 0 < p)
    (hf : ∀ i, ¬ p ∣ i → f i = 0) : ∀ n, psum f n = psum (fun j => f (p*j)) (n/p) := by
  intro n
  induction n with
  | zero => simp [psum]
  | succ n ih =>
    rw [psum, ih]
    by_cases h : p ∣ n+1
    · obtain ⟨k,hk⟩ := h
      have hkpos : 0 < k := by
        by_cases hz : k=0
        · simp [hz] at hk
        · omega
      have hndiv : n/p=k-1 := by
        have hn : n=p*k-1 := by omega
        rw [hn, div_scaled_pred p k hp hkpos]
      have hn1div : (n+1)/p=k := by
        rw [hk, Nat.mul_comm, Nat.mul_div_cancel _ hp]
      rw [hndiv, hn1div, hk]
      have hsum : psum (fun j => f (p*j)) k = psum (fun j => f (p*j)) (k-1) + f (p*k) := by
        cases k with
        | zero => omega
        | succ k => simp [psum]
      exact hsum.symm
    · rw [hf (n+1) h, Int.add_zero]
      congr 1
      exact (Nat.succ_div_of_not_dvd h).symm

theorem psum_congr_pos (f g : Nat → Int) (h : ∀ i, 0 < i → f i = g i) :
    ∀ n, psum f n = psum g n := by
  intro n
  induction n with
  | zero => rfl
  | succ n ih => simp only [psum, ih, h (n+1) (Nat.succ_pos n)]

/-- General binomial valuation identity under abstract prime-valuation laws.
    The arithmetic bridge is unconditional for the usual p-adic valuation. -/
theorem scaled_binomial_valuation (p D A j : Nat) (v : Nat → Int)
    (hp : 0 < p) (hD : 0 < D) (hA : 0 < A) (hj : 0 < j)
    (hval : ∀ n, 0 < n → v (p*n) = v n + 1)
    (hzero : ∀ r, ¬ p ∣ r → v (D*r+p*j) = v (D*r)) :
    psum (fun r => v (D*r+p*j)-v (D*r)) (A*(p*j)-1) =
    psum (fun r => v (D*r+j)-v (D*r)) (A*j-1) := by
  let f := fun r => v (D*r+p*j)-v (D*r)
  have hf : ∀ i, ¬ p ∣ i → f i=0 := by
    intro i hi; simp [f,hzero i hi]
  change psum f (A*(p*j)-1) = _
  rw [compress_sum p f hp hf]
  rw [show A*(p*j)=p*(A*j) by ac_rfl, div_scaled_pred p (A*j) hp (Nat.mul_pos hA hj)]
  apply psum_congr_pos
  intro r hr
  simp only [f]
  rw [show D*(p*r)+p*j=p*(D*r+j) by rw [Nat.mul_add]; ac_rfl,
      show D*(p*r)=p*(D*r) by ac_rfl,
      hval _ (Nat.add_pos_right _ hj), hval _ (Nat.mul_pos hD hr)]
  omega

#print axioms pow_ge_two_t_add_one
#print axioms frobenius_tower_strict
#print axioms normalized_tail
#print axioms full_residue
#print axioms div_scaled_pred
#print axioms compress_sum
#print axioms psum_congr_pos
#print axioms scaled_binomial_valuation
end ClusterLog114
