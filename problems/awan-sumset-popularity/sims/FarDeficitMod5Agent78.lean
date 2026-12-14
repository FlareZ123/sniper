import Std

/-!
The arithmetic core of the far-deficit unlistedness obstruction.

For B(n) = binom (n + 4) 4 we have
  24 * B(n) = (n+1)(n+2)(n+3)(n+4).
The theorem `binom4_mod_five` formalizes the residue consequence of this
identity. In particular B(n) is 0 or 1 modulo 5, and B(n)=1 modulo 5
when 5 divides n. Hence twice such a B(n) cannot be another B-value.
The product identity itself is the usual factorial formula for binomial
coefficients and is kept as an explicit hypothesis here.
-/

def prod4 (n : Nat) : Nat := (n+1)*(n+2)*(n+3)*(n+4)

theorem prod4_mod_five (n : Nat) :
    prod4 n % 5 = if n % 5 = 0 then 4 else 0 := by
  have hr : n % 5 = 0 ∨ n % 5 = 1 ∨ n % 5 = 2 ∨ n % 5 = 3 ∨ n % 5 = 4 := by omega
  rcases hr with h0 | h1 | h2 | h3 | h4
  · simp [prod4, Nat.mul_mod, Nat.add_mod, h0]
  · simp [prod4, Nat.mul_mod, Nat.add_mod, h1]
  · simp [prod4, Nat.mul_mod, Nat.add_mod, h2]
  · simp [prod4, Nat.mul_mod, Nat.add_mod, h3]
  · simp [prod4, Nat.mul_mod, Nat.add_mod, h4]

theorem binom4_mod_five (n b : Nat)
    (h : 24 * b = prod4 n) :
    b % 5 = if n % 5 = 0 then 1 else 0 := by
  have hp := prod4_mod_five n
  have hm : (24 * b) % 5 = prod4 n % 5 := by rw [h]
  have h24 : 24 % 5 = 4 := by decide
  have hm' : (4 * (b % 5)) % 5 = prod4 n % 5 := by
    calc
      (4 * (b % 5)) % 5 = ((24 % 5) * (b % 5)) % 5 := by rw [h24]
      _ = (24 * b) % 5 := by simp [Nat.mul_mod, h24]
      _ = prod4 n % 5 := hm
  have hb : b % 5 < 5 := Nat.mod_lt _ (by decide)
  have hcases : b % 5 = 0 ∨ b % 5 = 1 ∨ b % 5 = 2 ∨ b % 5 = 3 ∨ b % 5 = 4 := by omega
  by_cases hn : n % 5 = 0
  · have hp' : prod4 n % 5 = 4 := by simpa [hn] using hp
    rw [hp'] at hm'
    rcases hcases with h0 | h1 | h2 | h3 | h4
    · rw [h0] at hm'
      simp at hm'
    · simpa [hn] using h1
    · rw [h2] at hm'
      simp at hm'
    · rw [h3] at hm'
      simp at hm'
    · rw [h4] at hm'
      simp at hm'
  · have hp' : prod4 n % 5 = 0 := by simpa [hn] using hp
    rw [hp'] at hm'
    rcases hcases with h0 | h1 | h2 | h3 | h4
    · simpa [hn] using h0
    · rw [h1] at hm'
      simp at hm'
    · rw [h2] at hm'
      simp at hm'
    · rw [h3] at hm'
      simp at hm'
    · rw [h4] at hm'
      simp at hm'

theorem twice_binom4_not_binom4 (a b Ba Bb : Nat)
    (ha : a % 5 = 0)
    (haFactor : 24 * Ba = prod4 a)
    (hbFactor : 24 * Bb = prod4 b) :
    2 * Ba ≠ Bb := by
  have hBa := binom4_mod_five a Ba haFactor
  have hBb := binom4_mod_five b Bb hbFactor
  rw [ha] at hBa
  simp at hBa
  intro heq
  have heqmod : (2 * Ba) % 5 = Bb % 5 := by rw [heq]
  have hleft : (2 * Ba) % 5 = 2 := by simp [Nat.mul_mod, hBa]
  rw [hleft] at heqmod
  by_cases hb0 : b % 5 = 0
  · rw [hb0] at hBb
    simp at hBb
    omega
  · rw [if_neg hb0] at hBb
    omega
