import Std
set_option warningAsError true

namespace RowConstantBicirculant40

def signedDigits (q : Int) : List Int → Int
  | [] => 0
  | d :: ds => d + q * signedDigits q ds

/-- No cancellation of a first nonzero signed digit of magnitude at most two
in base q>=3. Applies to interior and terminal Fourier trace differences. -/
theorem no_return_signed_digits (q : Int) (hq : 3 <= q) (ds : List Int)
    (hb : ∀ d ∈ ds, -2 <= d ∧ d <= 2)
    (hz : signedDigits q ds = 0) : ∀ d ∈ ds, d = 0 := by
  induction ds with
  | nil => simp
  | cons d ds ih =>
    have hd := hb d (by simp)
    simp only [signedDigits] at hz
    have hdvd : q ∣ d := by
      refine ⟨-signedDigits q ds, ?_⟩
      rw [Int.mul_neg]
      omega
    have hdn : q.natAbs ∣ d.natAbs := Int.natAbs_dvd_natAbs.mpr hdvd
    have hd0 : d=0 := by
      by_cases h : d=0
      · exact h
      · have hp : 0 < d.natAbs := by omega
        have hle := Nat.le_of_dvd hp hdn
        omega
    rw [hd0, Int.zero_add] at hz
    have htail : signedDigits q ds = 0 := by
      rcases Int.mul_eq_zero.mp hz with h|h
      · omega
      · exact h
    intro x hx
    rcases List.mem_cons.mp hx with h|h
    · rwa [h]
    · exact ih (fun y hy => hb y (List.mem_cons_of_mem d hy)) htail x h

/-- An outside row with a fixed nonzero ternary digit cannot be cancelled by
one remaining row of length Q whose origin digit is zero. -/
theorem row_mass_obstruction (P Q d t : Int)
    (hP : 3 <= P) (hQ : 1 <= Q)
    (hd : d = -1 ∨ d = 0 ∨ d = 1)
    (ht : -(Q-1) <= t ∧ t <= Q-1)
    (hs : (P-1)*Q*d+t=0) : d=0 := by
  have h := Int.mul_le_mul_of_nonneg_right (show 1 <= P-1 by omega) (show 0 <= Q by omega)
  rw [Int.one_mul] at h
  rcases hd with hd|hd|hd
  · rw [hd, Int.mul_neg, Int.mul_one] at hs
    omega
  · exact hd
  · rw [hd, Int.mul_one] at hs
    omega

/-- Coordinate-only first lines cannot alternate opposite layer types around
an odd additive cycle. -/
theorem odd_coordinate_cycle (f : Nat → Bool) (m : Nat)
    (ho : m % 2 = 1) (hf : ∀ k, f (k+1) = !f k)
    (hc : f m = f 0) : False := by
  have he : ∀ k : Nat, f (2*k) = f 0 := by
    intro k
    induction k with
    | zero => rfl
    | succ k ih =>
      have h : 2*(k+1)=2*k+1+1 := by omega
      rw [h, hf, hf, ih]
      simp
  have hm : m=2*(m/2)+1 := by omega
  rw [hm, hf, he] at hc
  cases h : f 0 <;> simp [h] at hc

#print axioms no_return_signed_digits
#print axioms row_mass_obstruction
#print axioms odd_coordinate_cycle
end RowConstantBicirculant40
