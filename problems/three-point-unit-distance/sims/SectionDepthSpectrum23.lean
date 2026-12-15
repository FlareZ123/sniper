import Std

set_option autoImplicit false
set_option linter.unusedSimpArgs false

namespace SectionDepth23

-- Pascal binomial coefficients, including the zero extension.
def ch : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => ch n k + ch n (k + 1)

-- Sum over 0 <= i < n.
def sumN {α : Type} [OfNat α 0] [Add α] (n : Nat) (f : Nat → α) : α :=
  match n with
  | 0 => 0
  | n+1 => sumN n f + f n

theorem sum_congr {α : Type} [OfNat α 0] [Add α] (n : Nat) (f g : Nat → α)
    (h : ∀ i, i < n → f i = g i) : sumN n f = sumN n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumN]
    rw [ih (fun i hi => h i (by omega)), h n (by omega)]

theorem sum_add (n : Nat) (f g : Nat → Nat) :
    sumN n (fun i => f i + g i) = sumN n f + sumN n g := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumN, ih]; omega

theorem sum_mul (n c : Nat) (f : Nat → Nat) :
    sumN n (fun i => c * f i) = c * sumN n f := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp [sumN, ih, Nat.mul_add]

theorem ch_gt (n k : Nat) (h : n < k) : ch n k = 0 := by
  induction n generalizing k with
  | zero => cases k with
    | zero => omega
    | succ k => rfl
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k =>
      simp only [ch]
      rw [ih k (by omega), ih (k+1) (by omega)]

theorem ch_self (n : Nat) : ch n n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [ch, ih, ch_gt n (n+1) (by omega)]

theorem hockey (n k : Nat) : sumN n (fun i => ch i k) = ch n (k+1) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumN, ih, ch]; omega

theorem ch_mul (n k : Nat) : (n+1)*ch n k = (k+1)*ch (n+1) (k+1) := by
  induction n generalizing k with
  | zero => cases k with
    | zero => decide
    | succ k => simp [ch]
  | succ n ih =>
    cases k with
    | zero =>
      simp only [ch, Nat.mul_one]
      have h := ih 0
      simp only [ch, Nat.mul_one] at h
      omega
    | succ k =>
      calc
        (n+1+1)*ch (n+1) (k+1) =
            (n+1)*ch n k + (n+1)*ch n (k+1) + ch (n+1) (k+1) := by
              simp only [Nat.add_mul, Nat.one_mul, Nat.mul_add, ch]
              omega
        _ = (k+1)*ch (n+1) (k+1) + (k+2)*ch (n+1) (k+2) + ch (n+1) (k+1) := by
              rw [ih k, ih (k+1)]
        _ = (k+2)*ch (n+2) (k+2) := by
              rw [show k+2=k+1+1 by omega, show n+2=n+1+1 by omega]
              -- Expand only the outer Pascal step on the right, and distribute.
              change (k+1)*ch (n+1) (k+1) + (k+1+1)*ch (n+1) (k+1+1) + ch (n+1) (k+1) =
                (k+1+1)*(ch (n+1) (k+1) + ch (n+1) (k+1+1))
              simp only [Nat.add_mul, Nat.one_mul, Nat.mul_add]
              omega

-- A shifted hockey-stick identity (zero initial summand since k+1>0).
theorem hockey_shift (n k : Nat) : sumN n (fun i => ch (i+1) (k+1)) = ch (n+1) (k+2) := by
  induction n with
  | zero => simp [sumN, ch]
  | succ n ih =>
    simp only [sumN, ih]
    change ch (n+1) (k+2) + ch (n+1) (k+1) = ch (n+1+1) (k+1+1)
    rw [show ch (n+1+1) (k+1+1) = ch (n+1) (k+1) + ch (n+1) (k+1+1) by rfl]
    rw [show k+1+1=k+2 by omega]
    omega

-- Double hockey stick: sum (n-i) C(i+1,k+1) = C(n+2,k+3).
theorem double_hockey (n k : Nat) :
    sumN n (fun i => (n-i)*ch (i+1) (k+1)) = ch (n+2) (k+3) := by
  induction n with
  | zero => simp [sumN, ch]
  | succ n ih =>
    simp only [sumN]
    have heq : sumN n (fun i => (n+1-i)*ch (i+1) (k+1)) =
        sumN n (fun i => (n-i)*ch (i+1) (k+1) + ch (i+1) (k+1)) := by
      apply sum_congr
      intro i hi
      rw [show n+1-i=(n-i)+1 by omega, Nat.add_mul, Nat.one_mul]
    rw [heq, sum_add, ih, hockey_shift]
    rw [show n+1-n=1 by omega, Nat.one_mul]
    -- Two successive Pascal steps.
    have h : ch (n+2) (k+2) = ch (n+1) (k+1) + ch (n+1) (k+2) := rfl
    have h' : ch (n+1+2) (k+3) = ch (n+2) (k+2) + ch (n+2) (k+3) := rfl
    rw [h',h]
    omega

-- Equation (7) of the manuscript, with d=n+2 and a=k+3,
-- and u=d-3-j as the summation index.
theorem kernel_transform (n k : Nat) :
    sumN n (fun u => (n-u)*(u+1)*ch u k) = (k+1)*ch (n+2) (k+3) := by
  calc
    sumN n (fun u => (n-u)*(u+1)*ch u k) =
        sumN n (fun u => (k+1)*((n-u)*ch (u+1) (k+1))) := by
      apply sum_congr
      intro u hu
      rw [Nat.mul_assoc, ch_mul]
      simp only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
    _ = (k+1)*ch (n+2) (k+3) := by rw [sum_mul, double_hockey]

-- Lower bound at the common test depth in an r-wide band.
theorem kernel_band_lower (r d j : Nat) (hr : 8 ≤ r) (hd : r ≤ d)
    (hjlo : r/4 ≤ j) (hjhi : j ≤ r/2) :
    r*d ≤ 16*((j+1)*(d-j-2)) := by
  have h1 : r ≤ 4*(j+1) := by omega
  have h2 : d ≤ 4*(d-j-2) := by omega
  calc
    r*d ≤ (4*(j+1))*(4*(d-j-2)) := Nat.mul_le_mul h1 h2
    _ = 16*((j+1)*(d-j-2)) := by
      simp only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]

-- A zero finite integer sum.
theorem sum_zero_int (n : Nat) : sumN n (fun _ => (0 : Int)) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [sumN, ih]

-- Binomial transform is injective (reverse the spectrum before applying).
theorem transform_injective (n : Nat) (f : Nat → Int)
    (h : ∀ t, t < n → sumN n (fun k => f k * Int.ofNat (ch k t)) = 0) :
    ∀ k, k < n → f k = 0 := by
  induction n with
  | zero => intro k hk; omega
  | succ n ih =>
    have hz : sumN n (fun k => f k * Int.ofNat (ch k n)) = 0 := by
      rw [sum_congr n (fun k => f k * Int.ofNat (ch k n)) (fun _ => (0 : Int))]
      · exact sum_zero_int n
      · intro k hk
        simp [ch_gt k n hk]
    have htop := h n (by omega)
    change sumN n (fun k => f k * Int.ofNat (ch k n)) + f n * Int.ofNat (ch n n) = 0 at htop
    rw [hz, ch_self] at htop
    have hfn : f n = 0 := by simpa using htop
    have hsub : ∀ t, t < n → sumN n (fun k => f k * Int.ofNat (ch k t)) = 0 := by
      intro t ht
      have hh := h t (by omega)
      change sumN n (fun k => f k * Int.ofNat (ch k t)) + f n * Int.ofNat (ch n t) = 0 at hh
      rw [hfn, Int.zero_mul, Int.add_zero] at hh
      exact hh
    intro k hk
    by_cases he : k = n
    · simpa [he] using hfn
    · exact ih hsub k (by omega)

#print axioms kernel_transform
#print axioms transform_injective
#print axioms kernel_band_lower

end SectionDepth23
