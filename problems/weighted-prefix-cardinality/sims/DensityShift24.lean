import Std

/-! Supporting exact arithmetic for A24's density-sensitive stock theorem.
    The analytic probability bounds are not claimed kernel checked. -/
namespace DensityShift24

def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, r+1 => choose n r + choose n (r+1)

@[simp] theorem choose_zero (n : Nat) : choose n 0 = 1 := by
  cases n <;> rfl

@[simp] theorem choose_zero_succ (r : Nat) : choose 0 (r+1) = 0 := rfl

def nsum (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => nsum f n + f n

theorem nsum_congr (f g : Nat → Nat) (n : Nat)
    (h : ∀ k, k < n → f k = g k) : nsum f n = nsum g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [nsum, nsum, ih (fun k hk => h k (by omega)), h n (by omega)]

theorem nsum_add (f g : Nat → Nat) (n : Nat) :
    nsum (fun k => f k + g k) n = nsum f n + nsum g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [nsum, ih]
    omega

def conv (n a b : Nat) : Nat :=
  nsum (fun k => choose k a * choose (n-k) b) (n+1)

/-- The hockey-stick/Vandermonde one-rank identity, with all arguments
    arbitrary nonnegative integers. -/
theorem fixed_rank_convolution (n a b : Nat) :
    conv n a b = choose (n+1) (a+b+1) := by
  induction n generalizing a b with
  | zero =>
    cases a <;> cases b <;> simp [conv, nsum, choose]
  | succ n ih =>
    cases b with
    | zero =>
      have h : nsum (fun k => choose k a * choose (n+1-k) 0) (n+1) = conv n a 0 := by
        unfold conv
        apply nsum_congr
        intro k hk
        simp
      simp only [conv, nsum] at h ⊢
      -- Use the recurrence on the last summand and Pascal's identity.
      change nsum (fun k => choose k a * choose (n+1-k) 0) (n+1) +
          choose (n+1) a * choose (n+1-(n+1)) 0 = choose (n+2) (a+0+1)
      have h' : nsum (fun k => choose k a * choose (n+1-k) 0) (n+1) = conv n a 0 := by
        unfold conv
        apply nsum_congr
        intro k hk
        simp
      rw [h', ih]
      simp only [choose_zero, Nat.mul_one, Nat.add_zero]
      rw [show choose (n+2) (a+1) = choose (n+1) a + choose (n+1) (a+1) from rfl]
      omega
    | succ b =>
      have hh : nsum (fun k => choose k a * choose (n+1-k) (b+1)) (n+1) =
          conv n a b + conv n a (b+1) := by
        unfold conv
        rw [← nsum_add]
        apply nsum_congr
        intro k hk
        have hs : n+1-k = (n-k)+1 := by omega
        rw [hs, choose, Nat.mul_add]
      change nsum (fun k => choose k a * choose (n+1-k) (b+1)) (n+1) +
          choose (n+1) a * choose (n+1-(n+1)) (b+1) = choose (n+2) (a+(b+1)+1)
      rw [hh, ih, ih]
      simp only [Nat.sub_self, choose_zero_succ, Nat.mul_zero, Nat.add_zero]
      rw [show a+(b+1)+1 = (a+b+1)+1 by omega, choose]
      congr 1 <;> omega

/-- The small-q stock bound at Q=64GM is strictly below one quarter.
    The exact rational upper bound 824/3969 uses no rounding. -/
theorem small_q_constant : 4*824 < 3969 := by decide

theorem small_q_factor_two_constant : 34 < 63 := by decide

theorem large_q_constant (t : Nat) (ht : 2 ≤ t) : 4*3^t < 8^t := by
  obtain ⟨s,hs⟩ : ∃ s, t=s+2 := ⟨t-2, by omega⟩
  rw [hs, Nat.pow_add, Nat.pow_add]
  have h : 3^s ≤ 8^s := Nat.pow_le_pow_left (by decide : 3 ≤ 8) s
  have hp : 0 < 8^s := Nat.pow_pos (by decide : 0 < 8)
  calc
    4*(3^s*3^2) = 36*3^s := by omega
    _ ≤ 36*8^s := Nat.mul_le_mul_left 36 h
    _ < 64*8^s := by omega
    _ = 8^s*8^2 := by omega

/-- Two-digit-band header and complementary low-lane ranks remain strictly
    inside the available length, with at least h+1 on either side. -/
theorem asymmetric_header_ranks (L h t r j : Nat)
    (hl : 16*(h+t+2) ≤ L) (hr : r ≤ h+t)
    (hj₁ : L/2-r-1 ≤ j) (hj₂ : j ≤ L/2-r-1+t-1+h) :
    h+1 ≤ j ∧ j+h+1 ≤ L-r-2 ∧ r+2 ≤ L/2 ∧ j < L := by omega

/-- If a suffix has at most r b's, it cannot contain a length-H header with
    r+1 b's.  This is the exact rare/balanced separation. -/
theorem header_rank_separation (r b suffix : Nat) (hb : r+1 ≤ b) :
    ¬ b+suffix ≤ r := by omega

#print axioms nsum_congr
#print axioms nsum_add
#print axioms fixed_rank_convolution
#print axioms small_q_constant
#print axioms small_q_factor_two_constant
#print axioms large_q_constant
#print axioms asymmetric_header_ranks
#print axioms header_rank_separation

end DensityShift24
