import Lean

/-!
Conditional arithmetic formalization for the 21-core, carry-four family.
The hypothesis hcover is the integer form of the activation-cover estimate
after the binomial-tail union bound.  This file does not formalize the
combinatorial activation-cover theorem or the state/core construction.
-/

def fact : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n

def binom : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, k + 1 => 0
  | n + 1, 0 => 1
  | n + 1, k + 1 => binom n k + binom n (k + 1)

theorem twice_choose_21_11 : 2 * binom 21 11 = 705432 := by
  decide

theorem pow9_mono (s : Nat) (hs : 9 ≤ s) : 9 ^ 9 ≤ s ^ 9 := by
  have hmono : ∀ n : Nat, 9 ^ n ≤ s ^ n := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
        calc
          9 ^ (n + 1) = 9 ^ n * 9 := by simp [pow_succ]
          _ ≤ s ^ n * s := Nat.mul_le_mul ih hs
          _ = s ^ (n + 1) := by simp [pow_succ]
  exact hmono 9

theorem mixed_family_scalar (s : Nat) (hs : 9 ≤ s) :
    705432 * (21 * s + 20) * (21 * s + 19) ≤ s ^ 11 := by
  have h1 : 9 * (21 * s + 20) ≤ 209 * s := by omega
  have h2 : 9 * (21 * s + 19) ≤ 208 * s := by omega
  have h81 : 81 = 9 * 9 := by decide
  have hprod :
      81 * (21 * s + 20) * (21 * s + 19) ≤ 209 * 208 * s * s := by
    calc
      81 * (21 * s + 20) * (21 * s + 19) =
          (9 * (21 * s + 20)) * (9 * (21 * s + 19)) := by
            rw [h81]
            simp [Nat.mul_assoc]
      _ ≤ (209 * s) * (208 * s) := Nat.mul_le_mul h1 h2
      _ = 209 * 208 * s * s := by
            simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  have hc : 705432 * 209 * 208 ≤ 9 ^ 11 := by decide
  have hp : 9 ^ 9 ≤ s ^ 9 := pow9_mono s hs
  have hstep1 :
      705432 * 209 * 208 * s * s ≤ 9 ^ 11 * s * s := by
    simpa [Nat.mul_assoc] using Nat.mul_le_mul_right (s * s) hc
  have h9 : 9 ^ 11 = 81 * 9 ^ 9 := by decide
  have hstep2 : 9 ^ 11 * s * s ≤ 81 * s ^ 11 := by
    calc
      9 ^ 11 * s * s = 81 * (9 ^ 9 * (s * s)) := by
        rw [h9]
        simp [Nat.mul_assoc]
      _ ≤ 81 * (s ^ 9 * (s * s)) :=
        Nat.mul_le_mul_left 81 (Nat.mul_le_mul_right (s * s) hp)
      _ = 81 * s ^ 11 := by simp [pow_succ, Nat.mul_assoc]
  have hfinal :
      81 * (705432 * (21 * s + 20) * (21 * s + 19)) ≤ 81 * s ^ 11 := by
    calc
      81 * (705432 * (21 * s + 20) * (21 * s + 19)) =
          705432 * (81 * (21 * s + 20) * (21 * s + 19)) := by
            simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
      _ ≤ 705432 * (209 * 208 * s * s) :=
        Nat.mul_le_mul_left 705432 hprod
      _ = 705432 * 209 * 208 * s * s := by simp [Nat.mul_assoc]
      _ ≤ 9 ^ 11 * s * s := hstep1
      _ ≤ 81 * s ^ 11 := hstep2
  exact Nat.le_of_mul_le_mul_left (by decide : 0 < 81) hfinal

theorem fact_two_step (n : Nat) :
    fact (n + 2) = (n + 2) * (n + 1) * fact n := by
  change fact (Nat.succ (Nat.succ n)) = _
  simp [fact, Nat.mul_assoc]

/-- The final factorial comparison, conditional on the activation-cover
    estimate after clearing its denominator. -/
theorem mixed_family_factorial_bound (s N : Nat) (hs : 9 ≤ s)
    (hcover : s ^ 11 * N ≤ 705432 * fact (21 * s + 20)) :
    N ≤ fact (21 * s + 18) := by
  have hnum := mixed_family_scalar s hs
  have hfact :
      fact (21 * s + 20) =
        (21 * s + 20) * (21 * s + 19) * fact (21 * s + 18) := by
    have harg : 21 * s + 20 = (21 * s + 18) + 2 := by omega
    rw [harg]
    simpa [Nat.add_assoc] using fact_two_step (21 * s + 18)
  have hmul :
      705432 * (21 * s + 20) * (21 * s + 19) * fact (21 * s + 18) ≤
        s ^ 11 * fact (21 * s + 18) :=
    Nat.mul_le_mul_right (fact (21 * s + 18)) hnum
  have hupper :
      705432 * fact (21 * s + 20) ≤ s ^ 11 * fact (21 * s + 18) := by
    rw [hfact]
    simpa [Nat.mul_assoc] using hmul
  have hchain :
      s ^ 11 * N ≤ s ^ 11 * fact (21 * s + 18) :=
    le_trans hcover hupper
  have hspos : 0 < s := by omega
  exact Nat.le_of_mul_le_mul_left (Nat.pow_pos hspos) hchain
