import Std

namespace PowerIntervals70

-- All-level, purely integral version of the two-child containment.
-- A=4k+1, previous even candidate j-2=2s, chosen j=2(s+1).
theorem universal_upper (n A s : Nat) (hn : n > 0)
    (hA : 4 * 12^n ≤ A)
    (hprev : 4 * (8*s+1)^n < A^(n+1))
    (hchosen : A^(n+1) ≤ 4 * (8*s+9)^n) :
    4 * (8*s+19)^n < (A+2)^(n+1) := by
  have hn0 : n ≠ 0 := by omega
  have hAp : 0 < A := by
    have := Nat.pow_pos (by decide : 0 < 12) (n := n)
    omega
  have hA3 : 3 ≤ A := by
    have := Nat.pow_pos (by decide : 0 < 12) (n := n)
    omega
  have hscale : 4 * (12*A)^n ≤ A^(n+1) := by
    rw [Nat.mul_pow, Nat.pow_succ]
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using Nat.mul_le_mul_right (A^n) hA
  have hpow : (12*A)^n ≤ (8*s+9)^n :=
    Nat.le_of_mul_le_mul_left (Nat.le_trans hscale hchosen) (by decide)
  have hlin : 12*A ≤ 8*s+9 := (Nat.pow_le_pow_iff_left hn0).1 hpow
  have hbase : 9*A ≤ 8*s+1 := by omega
  have hratio : (8*s+19)*A ≤ (8*s+1)*(A+2) := by
    have h1 := Nat.mul_le_mul_left 2 hbase
    simp only [Nat.mul_add, Nat.add_mul] at *
    omega
  have hrpow := Nat.pow_le_pow_left hratio n
  rw [Nat.mul_pow, Nat.mul_pow] at hrpow
  have hmul := Nat.mul_le_mul_left 4 hrpow
  have hstrict := Nat.mul_lt_mul_of_pos_right hprev (Nat.pow_pos (by omega : 0 < A+2) (n := n))
  have hchain : (4 * (8*s+19)^n) * A^n < A^(n+1) * (A+2)^n := by
    exact Nat.lt_of_le_of_lt (by simpa [Nat.mul_assoc] using hmul) hstrict
  rw [Nat.pow_succ A n] at hchain
  have hchain2 : A^n * (4 * (8*s+19)^n) < A^n * (A * (A+2)^n) := by
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hchain
  have hx := Nat.lt_of_mul_lt_mul_left hchain2
  rw [Nat.pow_succ]
  exact Nat.lt_trans hx (by
    simpa [Nat.mul_comm] using Nat.mul_lt_mul_of_pos_right (by omega : A < A+2) (Nat.pow_pos (by omega : 0 < A+2) (n := n)))


-- A threshold crossing has a consecutive false/true pair.
theorem crossing (P : Nat → Prop) [DecidablePred P] (h0 : ¬ P 0)
    (h : ∃ t, P t) : ∃ s, ¬ P s ∧ P (s+1) := by
  obtain ⟨t, ht⟩ := h
  induction t with
  | zero => exact False.elim (h0 ht)
  | succ t ih =>
    by_cases hpt : P t
    · exact ih hpt
    · exact ⟨t,hpt,ht⟩

-- Monotonicity and a constructive existence proof for the precise
-- least-even index. No real-root or numerical hypotheses are used.
theorem two_children (n k : Nat) (hn : 0 < n) (hk : 12^n ≤ k) :
    ∃ j : Nat, j % 2 = 0 ∧ 12^(n+1) ≤ j ∧
      (4*k+1)^(n+1) ≤ 4*(4*j+1)^n ∧
      (∀ i : Nat, i < j → i % 2 = 0 → 4*(4*i+1)^n < (4*k+1)^(n+1)) ∧
      4*(4*j+11)^n < (4*k+3)^(n+1) := by
  let A := 4*k+1
  have hA : 4*12^n ≤ A := by dsimp [A]; omega
  have h12 : 12 ≤ 12^n := by
    simpa using Nat.pow_le_pow_right (by decide : 0 < 12) (by omega : 1 ≤ n)
  have hAp : 4 < A := by omega
  let P (t : Nat) := A^(n+1) ≤ 4*(8*t+1)^n
  have h0 : ¬ P 0 := by
    dsimp [P]
    have hp : A ≤ A^(n+1) := by
      simpa using Nat.pow_le_pow_right (by omega : 0 < A) (by omega : 1 ≤ n+1)
    simp
    omega
  have hex : ∃ t, P t := by
    refine ⟨A^(n+1), ?_⟩
    dsimp [P]
    have hpos : 0 < 8*A^(n+1)+1 := by omega
    have hb : 8*A^(n+1)+1 ≤ (8*A^(n+1)+1)^n := by
      simpa using Nat.pow_le_pow_right hpos (by omega : 1 ≤ n)
    omega
  obtain ⟨s, hprev0, hchosen0⟩ := crossing P h0 hex
  have hprev : 4*(8*s+1)^n < A^(n+1) := by
    dsimp [P] at hprev0
    omega
  have hchosen : A^(n+1) ≤ 4*(8*s+9)^n := by
    dsimp [P] at hchosen0
    have e : 8*(s+1)+1 = 8*s+9 := by omega
    simpa [e] using hchosen0
  let j := 2*(s+1)
  have h1 : 4*j+1 = 8*s+9 := by dsimp [j]; omega
  have h2 : 4*j+11 = 8*s+19 := by dsimp [j]; omega
  have hscale : 4*(12*A)^n ≤ A^(n+1) := by
    rw [Nat.mul_pow, Nat.pow_succ]
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using Nat.mul_le_mul_right (A^n) hA
  have hpow : (12*A)^n ≤ (8*s+9)^n :=
    Nat.le_of_mul_le_mul_left (Nat.le_trans hscale hchosen) (by decide)
  have hlin : 12*A ≤ 8*s+9 := (Nat.pow_le_pow_iff_left (by omega : n ≠ 0)).1 hpow
  have hfloor : 12^(n+1) ≤ j := by
    rw [Nat.pow_succ]
    dsimp [A] at hlin
    dsimp [j]
    omega
  refine ⟨j, by dsimp [j]; omega, hfloor, ?_, ?_, ?_⟩
  · rw [h1]; exact hchosen
  · intro i hi heven
    have hbi : 4*i+1 ≤ 8*s+1 := by dsimp [j] at hi; omega
    exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_left 4 (Nat.pow_le_pow_left hbi n)) hprev
  · rw [h2]
    have h := universal_upper n A s hn hA hprev hchosen
    have e : A+2 = 4*k+3 := by dsimp [A]
    simpa [e] using h

-- A rational point t/d lies in the quarter-margin band at (n,k)
-- exactly when these integer inequalities hold (d>0).
def inBand (n k t d : Nat) : Prop :=
  (4*k+1)*d^n ≤ 4*t^n ∧ 4*t^n ≤ (4*k+3)*d^n

-- The integer transition comparisons are sufficient for containment,
-- not merely a necessary numerical proxy.
theorem containment (n k j t d : Nat)
    (hl : (4*k+1)^(n+1) ≤ 4*(4*j+1)^n)
    (hu : 4*(4*j+3)^n ≤ (4*k+3)^(n+1))
    (h : inBand (n+1) j t d) : inBand n k t d := by
  obtain ⟨hlc,huc⟩ := h
  have el : (d^(n+1))^n = (d^n)^(n+1) := by
    rw [← Nat.pow_mul, ← Nat.pow_mul, Nat.mul_comm]
  have et : (t^(n+1))^n = (t^n)^(n+1) := by
    rw [← Nat.pow_mul, ← Nat.pow_mul, Nat.mul_comm]
  have l1 := Nat.pow_le_pow_left hlc n
  rw [Nat.mul_pow, Nat.mul_pow, el, et] at l1
  have l2 := Nat.mul_le_mul_right ((d^n)^(n+1)) hl
  have l3 := Nat.mul_le_mul_left 4 l1
  have l4 : (4*k+1)^(n+1) * (d^n)^(n+1) ≤ 4^(n+1) * (t^n)^(n+1) := by
    rw [Nat.pow_succ 4 n]
    exact Nat.le_trans l2 (by simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using l3)
  have u1 := Nat.pow_le_pow_left huc n
  rw [Nat.mul_pow, Nat.mul_pow, el, et] at u1
  have u2 := Nat.mul_le_mul_right ((d^n)^(n+1)) hu
  have u3 := Nat.mul_le_mul_left 4 u1
  have u4 : 4^(n+1) * (t^n)^(n+1) ≤ (4*k+3)^(n+1) * (d^n)^(n+1) := by
    rw [Nat.pow_succ 4 n]
    exact Nat.le_trans (by simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using u3) u2
  constructor
  · apply (Nat.pow_le_pow_iff_left (by omega : n+1 ≠ 0)).1
    simpa [Nat.mul_pow] using l4
  · apply (Nat.pow_le_pow_iff_left (by omega : n+1 ≠ 0)).1
    simpa [Nat.mul_pow] using u4

-- Disjointness for two adjacent even bands at every level.
theorem bands_disjoint (n k j t d : Nat) (hd : d > 0) (hkj : k+2 ≤ j) :
    ¬ (inBand n k t d ∧ inBand n j t d) := by
  intro h
  obtain ⟨⟨_,hku⟩,⟨hjl,_⟩⟩ := h
  have hx := Nat.le_trans hjl hku
  have hlin := Nat.le_of_mul_le_mul_right hx (Nat.pow_pos hd (n := n))
  omega

-- Denominator 16^(N+1) is more than sufficiently fine for the
-- gap between even bands, for all positive N=m+1.
theorem bernoulli13_16 (m : Nat) : (13+3*m)*13^m ≤ 13*16^m := by
  induction m with
  | zero => decide
  | succ m ih =>
    have hcoef : (13+3*(m+1))*13 ≤ (13+3*m)*16 := by omega
    have h := Nat.mul_le_mul_right (13^m) hcoef
    have h' := Nat.mul_le_mul_right 16 ih
    rw [Nat.pow_succ, Nat.pow_succ]
    exact Nat.le_trans (by simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h)
      (by simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h')

theorem dyadic_gap (m : Nat) : 4*(m+1)*13^m < 3*16^(m+2) := by
  have hb := bernoulli13_16 m
  have hcoef : 3*(m+1) ≤ 13+3*m := by omega
  have h1 := Nat.le_trans (Nat.mul_le_mul_right (13^m) hcoef) hb
  have h2 := Nat.mul_le_mul_left 4 h1
  have hpos : 0 < 16^m := Nat.pow_pos (by decide : 0 < 16)
  have h3 : 3*(4*(m+1)*13^m) ≤ 52*16^m := by
    have e : 4*(13*16^m) = 52*16^m := by rw [← Nat.mul_assoc]
    rw [← e]
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h2
  rw [Nat.pow_succ, Nat.pow_succ]
  omega

#print axioms containment
#print axioms bands_disjoint
#print axioms bernoulli13_16
#print axioms dyadic_gap
#print axioms universal_upper
#print axioms crossing
#print axioms two_children
end PowerIntervals70
