import Std
/- Abstract certificate logic for the mask projection. No finite data axioms. -/
namespace FrontMask110

variable {Q S : Type}

def it (T : (Q → Int) → Q → Int) (g : Q → Int) : Nat → Q → Int
  | 0 => g
  | k+1 => T (it T g k)

theorem weightedRow (base slope h x : Int) (hx : 0 ≤ x) (hxh : x ≤ h) :
    base + min 0 (h * slope) ≤ base + x * slope := by
  by_cases hs : 0 ≤ slope
  · have := Int.mul_nonneg hx hs
    omega
  · have := Int.mul_le_mul_of_nonpos_right hxh (show slope ≤ 0 by omega)
    omega

theorem redirected (base slope h x gap prev curr : Int)
    (hx : 0 ≤ x) (hxh : x ≤ h) :
    (base + gap * (prev - curr)) + min 0 (h * (slope + (prev - curr))) ≤
    base + x * slope + (gap + x) * (prev - curr) := by
  have hh := weightedRow (base + gap * (prev - curr)) (slope + (prev - curr)) h x hx hxh
  rw [Int.mul_add x] at hh
  rw [Int.add_mul]
  omega

theorem lift
    (T : (Q → Int) → Q → Int)
    (mono : ∀ a b, (∀ q, a q ≤ b q) → ∀ q, T a q ≤ T b q)
    (hom : ∀ (c : Int), 0 ≤ c → ∀ g q, T (fun x => c * g x) q = c * T g q)
    (pi : Q → S) (f : Nat → S → Int) (g : Q → Int)
    (n : Int) (hn : 0 < n) (H : Nat)
    (start : ∀ q, f 0 (pi q) ≤ g q)
    (step : ∀ i, i < H → ∀ q, n * f (i+1) (pi q) ≤ T (fun x => f i (pi x)) q) :
    ∀ i, i ≤ H → ∀ q, n^i * f i (pi q) ≤ it T g i q := by
  intro i
  induction i with
  | zero => intro _ q; simpa [it] using start q
  | succ i ih =>
    intro h q
    have hc : 0 ≤ n^i := Int.pow_nonneg (by omega)
    apply Int.le_trans _ (mono _ _ (ih (by omega)) q)
    rw [hom _ hc, Int.pow_succ, Int.mul_assoc]
    exact Int.mul_le_mul_of_nonneg_left (step i h q) hc

theorem terminal
    (T : (Q → Int) → Q → Int) (g : Q → Int)
    (pos : ∀ a, (∀ q, 0 < a q) → ∀ q, 0 < T a q)
    (pi : Q → S) (f : Nat → S → Int)
    (n : Int) (hn : 0 < n) (H h : Nat) (empty : Q)
    (cert : ∀ i, i ≤ H → ∀ q, n^i * f i (pi q) ≤ it T g i q)
    (early : ∀ i, h ≤ i → i < H → 0 < f i (pi empty))
    (all : ∀ s, 0 < f H s) :
    ∀ i, h ≤ i → 0 < it T g i empty := by
  intro i hi
  by_cases hh : i < H
  · exact Int.lt_of_lt_of_le (Int.mul_pos (Int.pow_pos hn) (early i hi hh))
       (cert i (by omega) _)
  · have tail : ∀ k, H ≤ k → ∀ q, 0 < it T g k q := by
      intro k hk
      induction hk with
      | refl => exact fun q => Int.lt_of_lt_of_le (Int.mul_pos (Int.pow_pos hn) (all _)) (cert H (Nat.le_refl _) q)
      | step _ ih => exact pos _ ih
    exact tail i (by omega) empty

theorem fromRates (a b : Nat → Int) (d c : Int)
    (hd : 0 < d) (hc : 0 < c) (h : Nat) (base : b h < a h)
    (lo : ∀ m, h ≤ m → c * a m < d * a (m+1))
    (hi : ∀ m, h ≤ m → d * b (m+1) < c * b m) :
    ∀ m, h ≤ m → b m < a m := by
  intro m hm
  induction hm with
  | refl => exact base
  | @step k hk ih =>
    have mid := Int.mul_lt_mul_of_pos_left ih hc
    have p := hi k hk
    have q := lo k hk
    apply Classical.byContradiction
    intro ht
    have bad := Int.mul_le_mul_of_nonneg_left (Int.le_of_not_gt ht) (Int.le_of_lt hd)
    exact (Int.lt_irrefl _) (Int.lt_of_lt_of_le (Int.lt_trans p (Int.lt_trans mid q)) bad)
#print axioms weightedRow
#print axioms redirected
#print axioms lift
#print axioms terminal
#print axioms fromRates
end FrontMask110
