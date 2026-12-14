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
