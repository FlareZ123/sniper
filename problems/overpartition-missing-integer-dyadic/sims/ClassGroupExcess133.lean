import Std

namespace ClassGroupExcess133

def genusWeight (omega : Nat) : Nat := 2 ^ (omega - 1)
def excessWeight (omega k : Nat) : Nat := genusWeight omega * (k - 1)

theorem weight_decomposition (omega k : Nat) (hk : 1 <= k) :
    genusWeight omega * k = genusWeight omega + excessWeight omega k := by
  unfold excessWeight
  calc
    genusWeight omega * k = genusWeight omega * ((k - 1) + 1) := by
      rw [Nat.sub_add_cancel hk]
    _ = genusWeight omega * (k - 1) + genusWeight omega := by
      rw [Nat.mul_add, Nat.mul_one]
    _ = genusWeight omega + genusWeight omega * (k - 1) := by omega

def sumBy {alpha : Type} (f : alpha -> Nat) : List alpha -> Nat
  | [] => 0
  | x :: xs => f x + sumBy f xs

theorem sum_weight_decomposition {alpha : Type}
    (xs : List alpha) (omega k : alpha -> Nat)
    (hk : forall x, x ∈ xs -> 1 <= k x) :
    sumBy (fun x => genusWeight (omega x) * k x) xs =
      sumBy (fun x => genusWeight (omega x)) xs +
      sumBy (fun x => excessWeight (omega x) (k x)) xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
      simp only [sumBy]
      have hx : 1 <= k x := hk x (by simp)
      have htail : forall y, y ∈ xs -> 1 <= k y := by
        intro y hy
        exact hk y (by simp [hy])
      rw [weight_decomposition (omega x) (k x) hx, ih htail]
      omega

theorem strip_excess_mod8
    (g3 g15 e3 e15 i3 i15 : Nat)
    (h3 : i3 = 2 * g3 + e3)
    (h15 : i15 = 2 * g15 + e15)
    (d3 : 8 ∣ i3) (d15 : 8 ∣ i15) :
    8 ∣ (2 * (2 * g3 + g15) + 2 * e3 + e15) := by
  obtain ⟨a, ha⟩ := d3
  obtain ⟨b, hb⟩ := d15
  have htarget : 2 * (2 * g3 + g15) + 2 * e3 + e15 = 2 * i3 + i15 := by omega
  rw [htarget, ha, hb]
  refine ⟨2 * a + b, ?_⟩
  omega

/-- For b >= 2, the exponent 3^(b-1) in both Deuring formulas is >= 3. -/
theorem three_pow_prev_ge_three (b : Nat) (hb : 2 <= b) :
    3 <= 3 ^ (b - 1) := by
  have h : 1 <= b - 1 := by omega
  exact Nat.pow_le_pow_right (n := 3) (by omega) h

/-- A power of two with exponent at least three is divisible by eight. -/
theorem eight_dvd_two_pow (n : Nat) (hn : 3 <= n) :
    8 ∣ 2 ^ n := by
  obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le hn
  change 2 ^ 3 ∣ 2 ^ n
  rw [hk, Nat.pow_add]
  exact Nat.dvd_mul_right (2 ^ 3) (2 ^ k)

/-- The two Möbius sums from Deuring's formula on the odd rays. -/
def deuringThree (b : Nat) : Nat :=
  2 ^ (3 ^ b) - 2 ^ (3 ^ (b - 1))

def deuringFifteen (b : Nat) : Nat :=
  (2 ^ (5 * 3 ^ b) - 2 ^ (5 * 3 ^ (b - 1))) -
    (2 ^ (3 ^ b) - 2 ^ (3 ^ (b - 1)))

/-- The Deuring sums on both rays are divisible by eight for b >= 2. -/
theorem deuring_rays_dvd_eight (b : Nat) (hb : 2 <= b) :
    8 ∣ deuringThree b /\\ 8 ∣ deuringFifteen b := by
  have hprev : 3 <= 3 ^ (b - 1) := three_pow_prev_ge_three b hb
  have hcur : 3 <= 3 ^ b := by
    have hb' : 1 <= b := by omega
    exact Nat.pow_le_pow_right (n := 3) (by omega) hb'
  have h3prev := eight_dvd_two_pow (3 ^ (b - 1)) hprev
  have h3cur := eight_dvd_two_pow (3 ^ b) hcur
  have h5prev := eight_dvd_two_pow (5 * 3 ^ (b - 1)) (by omega)
  have h5cur := eight_dvd_two_pow (5 * 3 ^ b) (by omega)
  constructor
  · exact Nat.dvd_sub h3cur h3prev
  · exact Nat.dvd_sub (Nat.dvd_sub h5cur h5prev) (Nat.dvd_sub h3cur h3prev)

end ClassGroupExcess133
