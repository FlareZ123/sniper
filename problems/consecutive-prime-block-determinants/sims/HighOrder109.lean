import Std

/-!
Exact arithmetic core for the high-effective-order part of a prime block.
If a nonzero gap in an interval of width W is divisible by h>W/2,
then the gap is exactly h. Consequently a fixed target has at most one
source at that gap in the interval.
-/

def primeDist (x y : Nat) : Nat := if x <= y then y - x else x - y

theorem primeDist_le_span {a b x y : Nat}
    (hax : a <= x) (hxb : x <= b) (hay : a <= y) (hyb : y <= b) :
    primeDist x y <= b - a := by
  unfold primeDist
  split <;> omega

theorem large_divisor_forces_exact_gap {a b x y h : Nat}
    (hax : a <= x) (hxb : x <= b) (hay : a <= y) (hyb : y <= b)
    (hne : x ≠ y) (hlarge : b - a < 2 * h)
    (hdvd : h ∣ primeDist x y) :
    primeDist x y = h := by
  have hbound := primeDist_le_span hax hxb hay hyb
  have hgap : 0 < primeDist x y := by
    unfold primeDist
    split <;> omega
  obtain ⟨k, hk⟩ := hdvd
  have hkpos : 0 < k := by
    rcases Nat.eq_zero_or_pos k with hk0 | hkpos
    · subst k
      simp at hk
      omega
    · exact hkpos
  have hklt : k < 2 := by
    by_cases hk2 : 2 <= k
    · have hmul : h * 2 <= h * k := Nat.mul_le_mul_left h hk2
      rw [hk] at hbound
      omega
    · omega
  have hkone : k = 1 := by omega
  rw [hk, hkone]
  simp

theorem unique_source_for_large_gap {a b y x1 x2 h : Nat}
    (hay : a <= y) (hyb : y <= b)
    (ha1 : a <= x1) (h1b : x1 <= b)
    (ha2 : a <= x2) (h2b : x2 <= b)
    (hne1 : x1 ≠ y) (hne2 : x2 ≠ y)
    (hlarge : b - a < 2 * h)
    (hdvd1 : h ∣ primeDist x1 y) (hdvd2 : h ∣ primeDist x2 y) :
    x1 = x2 := by
  have heq1 := large_divisor_forces_exact_gap ha1 h1b hay hyb hne1 hlarge hdvd1
  have heq2 := large_divisor_forces_exact_gap ha2 h2b hay hyb hne2 hlarge hdvd2
  by_cases h1 : x1 <= y <;> by_cases h2 : x2 <= y <;>
    simp [primeDist, h1, h2] at heq1 heq2 <;> omega

#print axioms large_divisor_forces_exact_gap
#print axioms unique_source_for_large_gap


-- General path-length uniqueness for an acyclic graph with unique predecessors.
inductive EndWalk {α : Type} (R : α → α → Prop) : Nat → α → α → Prop where
  | nil (a : α) : EndWalk R 0 a a
  | snoc {n : Nat} {a b c : α} (tail : EndWalk R n a b) (hbc : R b c) :
      EndWalk R (n + 1) a c

theorem unique_path_length_of_unique_predecessor_and_acyclic
    {α : Type} {R : α → α → Prop}
    (hpred : ∀ {x y z : α}, R x z → R y z → x = y)
    (hacyc : ∀ {n : Nat} {a : α}, 0 < n → ¬ EndWalk R n a a) :
    ∀ {n m : Nat} {a z : α}, EndWalk R n a z → EndWalk R m a z → n = m := by
  intro n
  induction n with
  | zero =>
      intro m a z p q
      cases p with
      | nil a =>
          cases m with
          | zero => rfl
          | succ m =>
              cases q with
              | snoc tail edge =>
                  have hc : EndWalk R (m + 1) a a := EndWalk.snoc tail edge
                  exact False.elim (hacyc (by omega) hc)
  | succ n ih =>
      intro m a z p q
      cases p with
      | snoc pTail pEdge =>
          cases m with
          | zero =>
              cases q with
              | nil a =>
                  have hc : EndWalk R (n + 1) a a := EndWalk.snoc pTail pEdge
                  exact False.elim (hacyc (by omega) hc)
          | succ m =>
              cases q with
              | snoc qTail qEdge =>
                  have hlast : _ = _ := hpred pEdge qEdge
                  subst hlast
                  have hn := ih pTail qTail
                  omega

#print axioms unique_path_length_of_unique_predecessor_and_acyclic


/-! Two distinct high-order targets whose effective orders both divide the
same source prime minus one must have a large common divisor. -/
theorem gcd_large_of_common_divisors {u v n w : Nat}
    (hw : 0 < w) (hu : w < 2 * u) (hv : w < 2 * v)
    (hupos : 0 < n) (hdu : u ∣ n) (hdv : v ∣ n) :
    w * w < 4 * (Nat.gcd u v * n) := by
  have huPos : 0 < 2 * u := by omega
  have hww : w * w < (2 * u) * (2 * v) := by
    have h1 : w * w < (2 * u) * w := Nat.mul_lt_mul_of_pos_right hu hw
    have h2 : (2 * u) * w < (2 * u) * (2 * v) := Nat.mul_lt_mul_of_pos_left hv huPos
    exact Nat.lt_trans h1 h2
  have hlcm : Nat.lcm u v ∣ n := Nat.lcm_dvd hdu hdv
  have hlcmle : Nat.lcm u v ≤ n := Nat.le_of_dvd hupos hlcm
  have hgcdlcm : Nat.gcd u v * Nat.lcm u v = u * v := Nat.gcd_mul_lcm u v
  have hprod : u * v ≤ Nat.gcd u v * n := by
    rw [← hgcdlcm]
    exact Nat.mul_le_mul_left (Nat.gcd u v) hlcmle
  have hscaled : 4 * (u * v) ≤ 4 * (Nat.gcd u v * n) := Nat.mul_le_mul_left 4 hprod
  have hfactor : (2 * u) * (2 * v) = 4 * (u * v) := by
    calc
      (2 * u) * (2 * v) = (2 * 2) * (u * v) := by simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      _ = 4 * (u * v) := by rfl
  rw [hfactor] at hww
  omega

#print axioms gcd_large_of_common_divisors
