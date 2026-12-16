import Lean

open Lean

def sign4 (n : Nat) : Nat := if n % 2 = 0 then 1 else 3

def oddFactorProduct (es : List Nat) : Nat :=
  (es.map (fun e => 2 * e + 1)).prod

theorem sign4_add (a b : Nat) :
    sign4 (a + b) = (sign4 a * sign4 b) % 4 := by
  unfold sign4
  by_cases ha : a % 2 = 0
  · by_cases hb : b % 2 = 0
    · have hs : (a + b) % 2 = 0 := by omega
      simp [ha, hb, hs]
    · have hb1 : b % 2 = 1 := by omega
      have hs : (a + b) % 2 = 1 := by omega
      simp [ha, hb, hb1, hs]
  · have ha1 : a % 2 = 1 := by omega
    by_cases hb : b % 2 = 0
    · have hs : (a + b) % 2 = 1 := by omega
      simp [ha, ha1, hb, hs]
    · have hb1 : b % 2 = 1 := by omega
      have hs : (a + b) % 2 = 0 := by omega
      simp [ha, ha1, hb, hb1, hs]

theorem odd_factor_mod4 (e : Nat) :
    (2 * e + 1) % 4 = sign4 e := by
  unfold sign4
  by_cases h : e % 2 = 0
  · omega
  · have h1 : e % 2 = 1 := by omega
    omega

theorem odd_factor_product_mod4 (es : List Nat) :
    oddFactorProduct es % 4 = sign4 es.sum := by
  induction es with
  | nil => simp [oddFactorProduct, sign4]
  | cons e es ih =>
      simp only [oddFactorProduct, List.map_cons, List.prod_cons, List.sum_cons]
      calc
        ((2 * e + 1) * (es.map (fun x => 2 * x + 1)).prod) % 4
            = (((2 * e + 1) % 4) * ((es.map (fun x => 2 * x + 1)).prod % 4)) % 4 := by
                rw [Nat.mul_mod]
        _ = (sign4 e * sign4 es.sum) % 4 := by rw [odd_factor_mod4, ih]
        _ = sign4 (e + es.sum) := by rw [sign4_add]

theorem odd_factor_product_odd (es : List Nat) :
    oddFactorProduct es % 2 = 1 := by
  induction es with
  | nil => simp [oddFactorProduct]
  | cons e es ih =>
      simp only [oddFactorProduct, List.map_cons, List.prod_cons]
      rw [Nat.mul_mod]
      have he : (2 * e + 1) % 2 = 1 := by omega
      rw [he, ih]
      decide

def rankWeight (r : Nat) (es : List Nat) : Nat :=
  2 ^ (r - 2) * oddFactorProduct es

theorem rank_two_weight_mod4 (es : List Nat) :
    rankWeight 2 es % 4 = sign4 es.sum := by
  simpa [rankWeight] using odd_factor_product_mod4 es

theorem rank_three_weight_mod4 (es : List Nat) :
    rankWeight 3 es % 4 = 2 := by
  simp [rankWeight]
  have hodd := odd_factor_product_odd es
  omega

theorem rank_at_least_four_weight_mod4 (r : Nat) (es : List Nat)
    (hr : 4 <= r) : rankWeight r es % 4 = 0 := by
  unfold rankWeight
  have hpow : r - 2 = 2 + (r - 4) := by omega
  apply Nat.mod_eq_zero_of_dvd
  refine ⟨2 ^ (r - 4) * oddFactorProduct es, ?_⟩
  calc
    2 ^ (r - 2) * oddFactorProduct es
        = (2 ^ 2 * 2 ^ (r - 4)) * oddFactorProduct es := by
            rw [hpow, Nat.pow_add]
    _ = 4 * (2 ^ (r - 4) * oddFactorProduct es) := by
          have h22 : 2 ^ 2 = 4 := by decide
          rw [h22]
          ac_rfl
