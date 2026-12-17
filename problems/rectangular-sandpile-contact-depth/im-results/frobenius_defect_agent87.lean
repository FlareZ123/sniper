import Lean
/-! Exact algebraic form of the sandpile contact Frobenius defect. -/
def contactLine (t s : Int) : Int := s * (t + 1) - (t - 1)
def geometricSum (x y : Int) : Nat → Int
  | 0 => 0
  | n + 1 => x ^ n + y * geometricSum x y n
theorem power_difference_factor (x y : Int) : ∀ n : Nat,
    x ^ n - y ^ n = (x - y) * geometricSum x y n := by
  intro n
  induction n with
  | zero => simp [geometricSum]
  | succ n ih =>
      simp only [Int.pow_succ, geometricSum]
      calc
        x ^ n * x - y ^ n * y = (x - y) * x ^ n + y * (x ^ n - y ^ n) := by grind
        _ = (x - y) * (x ^ n + y * geometricSum x y n) := by
          rw [ih]
          grind
theorem exact_contact_frobenius_factor (t s : Int) (q : Nat)
    (hs : s ^ q = s) :
    s * ((t + 1) ^ q - (t + 1)) - ((t - 1) ^ q - (t - 1)) =
      contactLine t s * (geometricSum (s * (t + 1)) (t - 1) q - 1) := by
  unfold contactLine
  have h := power_difference_factor (s * (t + 1)) (t - 1) q
  have hX : (s * (t + 1)) ^ q = s * (t + 1) ^ q := by
    rw [Int.mul_pow, hs]
  calc
    s * ((t + 1) ^ q - (t + 1)) - ((t - 1) ^ q - (t - 1)) =
        (s * (t + 1)) ^ q - s * (t + 1) - (t - 1) ^ q + (t - 1) := by
          rw [Int.mul_sub, ← hX]
          grind
    _ = ((s * (t + 1)) ^ q - (t - 1) ^ q) -
        ((s * (t + 1)) - (t - 1)) := by grind
    _ = ((s * (t + 1)) - (t - 1)) * geometricSum (s * (t + 1)) (t - 1) q -
        ((s * (t + 1)) - (t - 1)) := by rw [h]
    _ = ((s * (t + 1)) - (t - 1)) *
        (geometricSum (s * (t + 1)) (t - 1) q - 1) := by grind

/-! The geometric factor is a unit modulo p when p divides q and X ≡ Y (mod p). -/
theorem geometricSum_congruent (p x y : Int) (q : Nat)
    (hxy : p ∣ x - y) :
    p ∣ geometricSum x y q - (q : Int) * y ^ (q - 1) := by
  induction q with
  | zero => simp [geometricSum]
  | succ n ih =>
      have hpow : p ∣ x ^ n - y ^ n := by
        rw [power_difference_factor x y n]
        rcases hxy with ⟨k, hk⟩
        refine ⟨k * geometricSum x y n, ?_⟩
        rw [hk]
        grind
      have hrec : p ∣ y * (geometricSum x y n - (n : Int) * y ^ (n - 1)) := by
        rcases ih with ⟨k, hk⟩
        refine ⟨y * k, ?_⟩
        rw [hk]
        grind
      have hsum : p ∣ (x ^ n - y ^ n) +
          y * (geometricSum x y n - (n : Int) * y ^ (n - 1)) :=
        Int.dvd_add hpow hrec
      have heq : geometricSum x y (n + 1) - ((n + 1 : Nat) : Int) * y ^ n =
          (x ^ n - y ^ n) + y * (geometricSum x y n - (n : Int) * y ^ (n - 1)) := by
        cases n with
        | zero => simp [geometricSum]
        | succ m =>
            simp [geometricSum, Int.pow_succ]
            grind
      have heq' : geometricSum x y (n + 1) - ((n + 1 : Nat) : Int) * y ^ (n + 1 - 1) =
          (x ^ n - y ^ n) + y * (geometricSum x y n - (n : Int) * y ^ (n - 1)) := by
        simpa [Nat.succ_sub_one] using heq
      rw [heq']
      exact hsum
theorem geometricSum_divisible (p x y : Int) (q : Nat)
    (hxy : p ∣ x - y) (hq : p ∣ (q : Int)) :
    p ∣ geometricSum x y q := by
  have h := geometricSum_congruent p x y q hxy
  have hterm : p ∣ (q : Int) * y ^ (q - 1) := by
    rcases hq with ⟨k, hk⟩
    refine ⟨k * y ^ (q - 1), ?_⟩
    rw [hk]
    grind
  have hsum : p ∣ (geometricSum x y q - (q : Int) * y ^ (q - 1)) +
      (q : Int) * y ^ (q - 1) := Int.dvd_add h hterm
  have heq : geometricSum x y q =
      (geometricSum x y q - (q : Int) * y ^ (q - 1)) +
        (q : Int) * y ^ (q - 1) := by grind
  rw [heq]
  exact hsum
theorem geometricSum_factor_not_divisible (p x y : Int) (q : Nat)
    (hxy : p ∣ x - y) (hq : p ∣ (q : Int)) (hp1 : ¬ p ∣ 1) :
    ¬ p ∣ geometricSum x y q - 1 := by
  intro hbad
  have hG := geometricSum_divisible p x y q hxy hq
  rcases hG with ⟨a, ha⟩
  rcases hbad with ⟨b, hb⟩
  apply hp1
  refine ⟨a - b, ?_⟩
  calc
    1 = geometricSum x y q - (geometricSum x y q - 1) := by grind
    _ = p * a - p * b := by rw [hb, ha]
    _ = p * (a - b) := by grind
