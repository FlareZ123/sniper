import Std
namespace ForestSpiderAgent4

-- The valuation of the linear arm term cannot equal the integer root valuation.
theorem mass_no_tie {M h W L f a S : Nat}
    (hf : 0 < f) (hL : 0 < L) (hW : 0 < W) (hS : 0 < S)
    (hm : h * W < M) (ha : a < h - 1) (hs : S ≤ L * W)
    (he : f * (L * M - S) = M * a) : False := by
  have hh : 1 < h := by omega
  have hM : 0 < M := by omega
  have hWM : W < M := by
    have H : W ≤ h * W := by
      simpa using Nat.mul_le_mul_right W (show 1 ≤ h by omega)
    omega
  have hSL : S < L * M := Nat.lt_of_le_of_lt hs (Nat.mul_lt_mul_of_pos_left hWM hL)
  have hEq : f * L * M = M * a + f * S := by
    have H : L * M - S + S = L * M := Nat.sub_add_cancel (Nat.le_of_lt hSL)
    have H' := congrArg (fun u : Nat => f * u) H
    rw [Nat.mul_add, he, ← Nat.mul_assoc] at H'
    exact H'.symm
  have hspos : 0 < f * S := Nat.mul_pos hf hS
  have hfl : a < f * L := by
    apply Nat.lt_of_not_ge
    intro H
    have hh' : f * L ≤ a := H
    have K := Nat.mul_le_mul_right M hh'
    rw [Nat.mul_comm a M] at K
    omega
  have hMassBound : h * (f * S) < (f * L) * M := by
    have K1 := Nat.mul_le_mul_left (h * f) hs
    have K2 := Nat.mul_lt_mul_of_pos_left hm (Nat.mul_pos hf hL)
    simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] at K1 K2 ⊢
    exact Nat.lt_of_le_of_lt K1 K2
  have hmEq : f * S = (f * L - a) * M := by
    rw [Nat.mul_sub_right_distrib, Nat.mul_comm a M]
    omega
  have hlt : h * (f * L - a) < f * L := by
    rw [hmEq, ← Nat.mul_assoc] at hMassBound
    exact Nat.lt_of_mul_lt_mul_left (by simpa only [Nat.mul_comm] using hMassBound)
  let t := f * L - a
  have ht : 1 ≤ t := by dsimp [t]; omega
  have hfle : f * L = a + t := by dsimp [t]; omega
  have hprod : (h - 1) * t ≤ a := by
    have H : h * t = (h - 1) * t + t := by
      calc
        h * t = (h - 1 + 1) * t := by congr 1; omega
        _ = (h - 1) * t + t := by rw [Nat.add_mul, Nat.one_mul]
    change h * t < f * L at hlt
    omega
  have H := Nat.mul_le_mul_left (h - 1) ht
  rw [Nat.mul_one] at H
  omega

-- Elementary bound used for the exceptional rank-two, characteristic-two case.
theorem power_add_two (a : Nat) (ha : 1 ≤ a) : a + 2 ≤ 2 ^ a + 1 := by
  induction a with
  | zero => omega
  | succ a ih =>
    cases a with
    | zero => decide
    | succ a =>
      have H := ih (by omega)
      have P := Nat.pow_pos (a := 2) (n := a + 1) (by decide : 0 < 2)
      rw [Nat.pow_succ]
      omega

-- At least two longest arms implies that deleting one costs at most half the mass.
theorem repeated_largest_bound {A B : Nat} (hA : 0 < A) (hB : A ≤ B) :
    4 * (A+B) < 9 * B := by omega

#print axioms mass_no_tie
#print axioms power_add_two
#print axioms repeated_largest_bound
end ForestSpiderAgent4
