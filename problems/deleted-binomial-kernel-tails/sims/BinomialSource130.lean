import BinomialTail130

/-!
All-parameter source-normalization support for the deleted-binomial tail proof.
This module preserves both source cases (b <= N and b = N+1).  Its use of
BinomialTail130's literal numerator/denominator definitions is intentional.
The analytic Bernstein coefficient identity remains outside the formal scope.
-/

namespace BinomialTail130

theorem binom_above (n k : Nat) (hk : n < k) : binom n k = 0 := by
  induction n generalizing k with
  | zero =>
    cases k with
    | zero => omega
    | succ k => rfl
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k =>
      change binom n k + binom n (k + 1) = 0
      rw [ih k (by omega), ih (k + 1) (by omega)]

theorem binom_diagonal (n : Nat) : binom n n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change binom n n + binom n (n + 1) = 1
    rw [ih, binom_above n (n + 1) (by omega)]

/-- The first multiplicative Pascal identity, without factorial divisions. -/
theorem weighted_pascal (n k : Nat) :
    (k + 1) * binom (n + 1) (k + 1) = (n + 1) * binom n k := by
  induction n generalizing k with
  | zero =>
    cases k with
    | zero => decide
    | succ k => simp [binom]
  | succ n ih =>
    cases k with
    | zero => simp [binom_zero, binom_one]
    | succ k =>
      have hleft := ih k
      have hright := ih (k + 1)
      have hsum :
          (n + 1) * binom (n + 1) (k + 1) =
            (n + 1) * binom n k + (n + 1) * binom n (k + 1) := by
        change (n + 1) * (binom n k + binom n (k + 1)) = _
        rw [Nat.mul_add]
      have hadd :
          (k + 2) * binom (n + 1) (k + 1) =
            (k + 1) * binom (n + 1) (k + 1) + binom (n + 1) (k + 1) := by
        simp only [Nat.add_mul, Nat.one_mul]
        omega
      calc
        (k + 1 + 1) * binom (n + 1 + 1) (k + 1 + 1) =
            (k + 2) * binom (n + 1) (k + 1) +
              (k + 2) * binom (n + 1) (k + 2) := by
                change (k + 2) * (binom (n + 1) (k + 1) + binom (n + 1) (k + 2)) = _
                rw [Nat.mul_add]
        _ = (n + 1) * binom n k + binom (n + 1) (k + 1) +
              (n + 1) * binom n (k + 1) := by
                rw [hadd, hleft, hright]
        _ = (n + 1) * binom (n + 1) (k + 1) + binom (n + 1) (k + 1) := by
                rw [hsum]
                omega
        _ = (n + 1 + 1) * binom (n + 1) (k + 1) := by
                simp only [Nat.add_mul, Nat.one_mul]
                omega

/-- The exact identity used in both source boundary normalizations. -/
theorem same_column_ratio (n k : Nat) (hk : k ≤ n + 1) :
    (n + 1 - k) * binom (n + 1) k = (n + 1) * binom n k := by
  cases k with
  | zero => simp [binom_zero]
  | succ k =>
    have hratio := weighted_pascal n k
    have hsum :
        (n + 1 - (k + 1)) * binom (n + 1) (k + 1) +
          (k + 1) * binom (n + 1) (k + 1) =
          (n + 1) * binom (n + 1) (k + 1) := by
      rw [← Nat.add_mul]
      have heq : n + 1 - (k + 1) + (k + 1) = n + 1 := by omega
      rw [heq]
    have hpas :
        (n + 1) * binom (n + 1) (k + 1) =
          (n + 1) * binom n k + (n + 1) * binom n (k + 1) := by
      change (n + 1) * (binom n k + binom n (k + 1)) = _
      rw [Nat.mul_add]
    omega

def uniformBNum (N a b : Nat) : Nat :=
  binom (2 * N) N * 2 ^ (2 * N + 1 - a - b) * (b - a) ^ 2 *
    binom (N + 1) a * binom (N + 1) b

/-- Literal source B, including its separately defined last column. -/
theorem source_B_normalization (N a b : Nat)
    (hN : 1 ≤ N) (hab : a < b) (hb : b ≤ N + 1) :
    sourceBNum N a b * (N + 1) ^ 2 = uniformBNum N a b * sourceBDen N a b := by
  have ha := same_column_ratio N a (by omega)
  by_cases hbi : b ≤ N
  · have hbb := same_column_ratio N b (by omega)
    have he : 2 * N - a - b + 1 = 2 * N + 1 - a - b := by omega
    unfold sourceBNum sourceBDen uniformBNum
    rw [if_pos hbi, if_pos hbi, he]
    have hp : (N + 1) ^ 2 = (N + 1) * (N + 1) := by
      simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
    rw [hp]
    calc
      _ = (binom (2 * N) N * 2 ^ (2 * N + 1 - a - b) * (b - a) ^ 2) *
            ((N + 1) * binom N a) * ((N + 1) * binom N b) := by
              simp only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
      _ = (binom (2 * N) N * 2 ^ (2 * N + 1 - a - b) * (b - a) ^ 2) *
            ((N + 1 - a) * binom (N + 1) a) *
            ((N + 1 - b) * binom (N + 1) b) := by
              rw [← ha, ← hbb]
      _ = _ := by simp only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  · have hbe : b = N + 1 := by omega
    subst b
    have he : 2 * N + 1 - a - (N + 1) = N - a := by omega
    unfold sourceBNum sourceBDen uniformBNum
    rw [if_neg (by omega), if_neg (by omega), he, binom_diagonal]
    have hp : (N + 1) ^ 2 = (N + 1) * (N + 1) := by
      simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
    have hq : (N + 1 - a) ^ 2 = (N + 1 - a) * (N + 1 - a) := by
      simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
    rw [hp, hq]
    calc
      _ = (binom (2 * N) N * 2 ^ (N - a)) * (N + 1 - a) *
            ((N + 1) * binom N a) * (N + 1) := by
              simp only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
      _ = (binom (2 * N) N * 2 ^ (N - a)) * (N + 1 - a) *
            ((N + 1 - a) * binom (N + 1) a) * (N + 1) := by rw [← ha]
      _ = _ := by simp only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm, Nat.mul_one]

theorem prodN_congr (f g : Nat → Nat) :
    ∀ n : Nat, (∀ i : Nat, i < n → f i = g i) → prodN n f = prodN n g := by
  intro n
  induction n with
  | zero => intro h; rfl
  | succ n ih =>
    intro h
    change prodN n f * f n = prodN n g * g n
    rw [ih (fun i hi => h i (by omega)), h n (by omega)]

theorem prodN_delete (f : Nat → Nat) : ∀ n a : Nat, a < n →
    prodN n f = f a * prodN n (fun i => if i = a then 1 else f i) := by
  intro n
  induction n with
  | zero => intro a ha; omega
  | succ n ih =>
    intro a ha
    by_cases heq : a = n
    · subst a
      have hc : prodN n f = prodN n (fun i => if i = n then 1 else f i) := by
        apply prodN_congr
        intro i hi
        rw [if_neg (by omega)]
      change prodN n f * f n = f n *
        (prodN n (fun i => if i = n then 1 else f i) * (if n = n then 1 else f n))
      rw [if_pos rfl, Nat.mul_one, ← hc]
      exact Nat.mul_comm _ _
    · have hne : n ≠ a := by omega
      have hinit := ih a (by omega)
      change prodN n f * f n = f a *
        (prodN n (fun i => if i = a then 1 else f i) * (if n = a then 1 else f n))
      rw [if_neg hne, hinit, Nat.mul_assoc]

theorem prodN_delete_two (f : Nat → Nat) (n a b : Nat)
    (ha : a < n) (hb : b < n) (hab : a ≠ b) :
    prodN n f = f a * f b *
      prodN n (fun i => if i = a ∨ i = b then 1 else f i) := by
  let g := fun i => if i = a then 1 else f i
  have hfirst := prodN_delete f n a ha
  have hsecond := prodN_delete g n b hb
  have hgb : g b = f b := by
    dsimp [g]
    rw [if_neg (by omega)]
  have hd : prodN n (fun i => if i = b then 1 else g i) =
      prodN n (fun i => if i = a ∨ i = b then 1 else f i) := by
    apply prodN_congr
    intro i hi
    by_cases hia : i = a <;> by_cases hib : i = b <;> simp [g, hia, hib]
  change prodN n f = _
  calc
    prodN n f = f a * prodN n g := hfirst
    _ = f a * (g b * prodN n (fun i => if i = b then 1 else g i)) := by rw [hsecond]
    _ = _ := by rw [hgb, hd, Nat.mul_assoc]

theorem deleted_product_identity (N a b : Nat)
    (hab : a < b) (hb : b ≤ N + 1) :
    prodN (N + 2) (fun i => 2 * N + 2 - i) =
      (2 * N + 2 - a) * (2 * N + 2 - b) * deletedProduct N a b := by
  exact prodN_delete_two (fun i => 2 * N + 2 - i) (N + 2) a b
    (by omega) (by omega) (by omega)

theorem normalized_Y_expansion (N a b : Nat) :
    normalizedYNum (N + 1) a b =
      binom (2 * N) N * 2 ^ (2 * N + 1 - a) * binom (N + 1) a *
        prodN (N + 2) (fun i => 2 * N + 2 - i) * (b - a) ^ 2 * binom (N + 1) b := by
  unfold normalizedYNum
  have h0 : 2 * (N + 1) - 2 = 2 * N := by omega
  have h1 : N + 1 - 1 = N := by omega
  have he : 2 * (N + 1) - a - 1 = 2 * N + 1 - a := by omega
  rw [h0, h1, he]
  simp only [Nat.mul_add, Nat.mul_one, Nat.add_assoc]

/-- Full literal Y normalization for every source-admissible N,a,b. -/
theorem source_Y_normalization (N a b : Nat)
    (hN : 1 ≤ N) (hab : a < b) (hb : b ≤ N + 1) :
    sourceYNum N a b * normalizedYDen (N + 1) a b =
      normalizedYNum (N + 1) a b * sourceBDen N a b := by
  let P := prodN (N + 2) (fun i => 2 * N + 2 - i)
  have hB := source_B_normalization N a b hN hab hb
  have hP : P = (2 * N + 2 - a) * (2 * N + 2 - b) * deletedProduct N a b :=
    deleted_product_identity N a b hab hb
  have hpow : 2 ^ (2 * N + 1 - a - b) * 2 ^ b = 2 ^ (2 * N + 1 - a) := by
    rw [← Nat.pow_add]
    have he : 2 * N + 1 - a - b + b = 2 * N + 1 - a := by omega
    rw [he]
  have hU : uniformBNum N a b * 2 ^ b * P = normalizedYNum (N + 1) a b := by
    rw [normalized_Y_expansion]
    unfold uniformBNum
    calc
      _ = binom (2 * N) N * (2 ^ (2 * N + 1 - a - b) * 2 ^ b) *
            binom (N + 1) a * P * (b - a) ^ 2 * binom (N + 1) b := by
              simp only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
      _ = _ := by rw [hpow]
  have hden : normalizedYDen (N + 1) a b =
      (N + 1) ^ 2 * (2 * N + 2 - a) * 2 ^ b * (2 * N + 2 - b) := by
    simp only [normalizedYDen, Nat.mul_add, Nat.mul_one]
  rw [sourceYNum, hden]
  calc
    _ = (sourceBNum N a b * (N + 1) ^ 2) *
          ((2 * N + 2 - a) * (2 * N + 2 - b) * deletedProduct N a b) * 2 ^ b := by
            simp only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
    _ = (uniformBNum N a b * sourceBDen N a b) * P * 2 ^ b := by rw [hB, ← hP]
    _ = (uniformBNum N a b * 2 ^ b * P) * sourceBDen N a b := by
          simp only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
    _ = _ := by rw [hU]

/-- The literal finite tail includes exactly b=a+k,...,N+1. -/
theorem tail_index_range (N a k j : Nat)
    (hk : 2 ≤ k) (hs : a + k ≤ N + 1) (hj : j < N + 2 - a - k) :
    a < a + k + j ∧ a + k + j ≤ N + 1 := by
  omega

theorem tail_last_index (N a k : Nat)
    (hk : 2 ≤ k) (hs : a + k ≤ N + 1) :
    0 < N + 2 - a - k ∧ a + k + (N + 2 - a - k - 1) = N + 1 := by
  omega

end BinomialTail130
