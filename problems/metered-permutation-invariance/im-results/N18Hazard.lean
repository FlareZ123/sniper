import Lean

namespace MeteredParkingN18

/--
Conditional hazard-sandwich lemma for the fixed street size n = 18.

`A10` and `A11` are the two count sequences. `R10` and `R11` are their
mean numbers of failing next-preference letters. The one-step count
recurrence is A_t(m+1) = A_t(m) * (18 - R_t(m)).
If a rational separator c lies between the two hazards for every m >= M,
then the meter-10 count stays at least the meter-11 count after M.
-/
theorem hazard_sandwich_preserves_order
    (M : Nat)
    (c : Rat)
    (A10 A11 R10 R11 : Nat → Rat)
    (hbase : A11 M ≤ A10 M)
    (hA10 : ∀ m, 0 ≤ A10 m)
    (hR10 : ∀ m, M ≤ m → R10 m ≤ c)
    (hR11 : ∀ m, M ≤ m → c ≤ R11 m)
    (hR11upper : ∀ m, M ≤ m → R11 m ≤ 18)
    (hrec10 : ∀ m, A10 (m + 1) = A10 m * (18 - R10 m))
    (hrec11 : ∀ m, A11 (m + 1) = A11 m * (18 - R11 m)) :
    ∀ m, M ≤ m → A11 m ≤ A10 m := by
  intro m hm
  induction m, hm using Nat.le_induction with
  | base => exact hbase
  | succ k hk ih =>
      have hr10 := hR10 k hk
      have hr11 := hR11 k hk
      have hr11u := hR11upper k hk
      have hR : R10 k ≤ R11 k := le_trans hr10 hr11
      have hfactor : 18 - R11 k ≤ 18 - R10 k := sub_le_sub_left hR 18
      have hfactor_nonneg : 0 ≤ 18 - R11 k := sub_nonneg.mpr hr11u
      calc
        A11 (k + 1) = A11 k * (18 - R11 k) := hrec11 k
        _ ≤ A10 k * (18 - R11 k) := mul_le_mul_of_nonneg_right ih hfactor_nonneg
        _ ≤ A10 k * (18 - R10 k) := mul_le_mul_of_nonneg_left hfactor (hA10 k)
        _ = A10 (k + 1) := (hrec10 k).symm

end MeteredParkingN18
