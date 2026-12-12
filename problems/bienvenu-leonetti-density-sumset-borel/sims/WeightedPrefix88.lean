import Std
import Std.Tactic

namespace WeightedPrefix88

def pref (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => pref f n + f n

def diffs (w : Nat → Int) (e : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => diffs w e n + e (n+1) * (w n - w (n+1))

-- Index convention: E(k)=sum_{i<k} a_i; a_i is an error indicator in applications.
theorem abel (w a : Nat → Int) (n : Nat) :
    pref (fun i => a i * w i) (n+1) = pref a (n+1) * w n + diffs w (pref a) n := by
  induction n with
  | zero => simp [pref, diffs]
  | succ n ih =>
    simp only [pref, diffs] at ih ⊢
    rw [ih]
    grind

-- A tail of the Abel transform. The first n coefficients vanish below p.
def tailDiff (w e : Nat → Int) (p : Nat) : Nat → Int
  | 0 => 0
  | n+1 => tailDiff w e p n + if p ≤ n+1 then e (n+1) * (w n - w (n+1)) else 0

theorem diffs_ge_tail (w e : Nat → Int) (p n : Nat)
    (hw : ∀ i, w (i+1) ≤ w i) (he : ∀ i, 0 ≤ e i) :
    tailDiff w e p n ≤ diffs w e n := by
  induction n with
  | zero => simp [tailDiff, diffs]
  | succ n ih =>
    simp only [tailDiff, diffs]
    split
    · omega
    · have h := Int.mul_nonneg (he (n+1)) (show 0 ≤ w n-w (n+1) by have := hw n; omega)
      omega

-- The coefficient tail for the benchmark k is exactly W(n+1)-W(p)+p*w(p).
-- For convenient successor indexing the threshold is p+1 and endpoint n+1.
theorem unit_tail (w : Nat → Int) (p n : Nat) (hpn : p ≤ n) :
    ((n+1 : Nat) : Int) * w n + tailDiff w (fun k => (k : Int)) (p+1) n =
      pref w (n+1) - pref w p + (p : Int) * w p := by
  induction n with
  | zero =>
    have hp : p=0 := by omega
    subst p
    simp [tailDiff, pref]
  | succ n ih =>
    by_cases h : p ≤ n
    · specialize ih h
      simp only [tailDiff, if_pos (show p+1 ≤ n+1 by omega), pref] at ih ⊢
      grind
    · have hp : p=n+1 := by omega
      subst p
      have hz : tailDiff w (fun k => (k : Int)) (n+2) (n+1) = 0 := by
        have aux : ∀ m q : Nat, m < q → tailDiff w (fun k => (k : Int)) q m=0 := by
          intro m
          induction m with
          | zero => intro q hq; rfl
          | succ m ih =>
            intro q hq
            simp [tailDiff, if_neg (show ¬ q ≤ m+1 by omega), ih q (by omega)]
        exact aux _ _ (by omega)
      rw [hz]
      simp only [pref]
      grind

-- Multiplying all prefix errors by d represents the rational lower bound E(k)>=k/d.
theorem scaled_tail (w e : Nat → Int) (d : Int) (p n : Nat)
    (hw : ∀ i, w (i+1) ≤ w i)
    (h : ∀ k, p ≤ k → k ≤ n → (k : Int) ≤ d * e k) :
    tailDiff w (fun k => (k : Int)) p n ≤ d * tailDiff w e p n := by
  induction n with
  | zero => simp [tailDiff]
  | succ n ih =>
    simp only [tailDiff]
    split
    · rename_i hn
      have ha := h (n+1) hn (by omega)
      have ih' := ih (fun k hpk hkn => h k hpk (by omega))
      have hb : 0 ≤ w n - w (n+1) := by have := hw n; omega
      have hc := Int.mul_le_mul_of_nonneg_right ha hb
      grind
    · have ih' := ih (fun k hpk hkn => h k hpk (by omega))
      grind

-- If all large prefixes have a fixed positive ordinary error proportion, the
-- weighted error at the endpoint cannot vanish as a proportion of the weight.
theorem weighted_tail_lower (w a : Nat → Int) (d : Int) (p n : Nat)
    (hp : p ≤ n) (hd : 0 ≤ d) (hw0 : ∀ i, 0 ≤ w i)
    (hw : ∀ i, w (i+1) ≤ w i) (ha : ∀ i, 0 ≤ pref a i)
    (he : ∀ k, p+1 ≤ k → k ≤ n+1 → (k : Int) ≤ d * pref a k) :
    pref w (n+1) - pref w p ≤ d * pref (fun i => a i * w i) (n+1) := by
  rw [abel]
  have h1 := Int.mul_le_mul_of_nonneg_right (he (n+1) (by omega) (by omega)) (hw0 n)
  have h2 := scaled_tail w (pref a) d (p+1) n hw (fun k hpk hkn => he k hpk (by omega))
  have h3 := Int.mul_le_mul_of_nonneg_left (diffs_ge_tail w (pref a) (p+1) n hw ha) hd
  have h4 := unit_tail w p n hp
  have h5 := Int.mul_nonneg (show 0 ≤ (p : Int) by omega) (hw0 p)
  grind

#print axioms abel
#print axioms diffs_ge_tail
#print axioms unit_tail
#print axioms scaled_tail
#print axioms weighted_tail_lower
end WeightedPrefix88
