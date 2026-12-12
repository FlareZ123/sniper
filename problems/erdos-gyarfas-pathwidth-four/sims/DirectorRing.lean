import Std

namespace DirectorRing

/-- The arithmetic interface: every crossing cycle has one contribution
    in [a,b] per gadget. -/
theorem sum_bounds (xs : List Nat) (a b : Nat)
    (h : ∀ x ∈ xs, a ≤ x ∧ x ≤ b) :
    xs.length * a ≤ xs.sum ∧ xs.sum ≤ xs.length * b := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, a ≤ y ∧ y ≤ b := by
      intro y hy
      exact h y (by simp [hy])
    have hh := ih ht
    simp only [List.length_cons, List.sum_cons, Nat.add_mul, Nat.one_mul]
    omega

/-- Strictly between consecutive powers of two is sufficient. -/
theorem between_avoids (n k : Nat) (hl : 2^k < n)
    (hu : n < 2^(k+1)) : ∀ j : Nat, n ≠ 2^j := by
  intro j hj
  by_cases hk : j ≤ k
  · have h := Nat.pow_le_pow_right (by decide : 0 < 2) hk
    omega
  · have hk' : k+1 ≤ j := by omega
    have h := Nat.pow_le_pow_right (by decide : 0 < 2) hk'
    omega

theorem ring_avoids (xs : List Nat) (a b k : Nat)
    (h : ∀ x ∈ xs, a ≤ x ∧ x ≤ b)
    (hl : 2^k < xs.length*a) (hu : xs.length*b < 2^(k+1)) :
    ∀ j : Nat, xs.sum ≠ 2^j := by
  have hs := sum_bounds xs a b h
  exact between_avoids xs.sum k (by omega) (by omega)

/-- Choose t=floor(P/a)+1. An explicit positive slack is sufficient
    to place the entire t-fold sum between P and 2P. -/
theorem choose_copies (a b P : Nat) (ha : 0 < a)
    (hgap : a*b < P*(2*a-b)) (hb : b ≤ 2*a) :
    ∃ t : Nat, P < t*a ∧ t*b < 2*P := by
  let t := P/a+1
  have hr := Nat.mod_lt P ha
  have hd := Nat.mod_add_div P a
  have ht : P < t*a := by
    dsimp [t]
    rw [Nat.add_mul, Nat.one_mul, Nat.mul_comm (P/a) a]
    omega
  have hta : t*a ≤ P+a := by
    dsimp [t]
    rw [Nat.add_mul, Nat.one_mul, Nat.mul_comm (P/a) a]
    omega
  have hm := Nat.mul_le_mul_right b hta
  have hp : P*b+a*b < 2*P*a := by
    rw [Nat.mul_sub, ← Nat.mul_assoc, Nat.mul_comm P 2] at hgap
    have hpb := Nat.mul_le_mul_left P hb
    rw [← Nat.mul_assoc, Nat.mul_comm P 2] at hpb
    omega
  have hmul : (t*b)*a < (2*P)*a := by
    change (t*a)*b ≤ (P+a)*b at hm
    rw [Nat.add_mul P a b] at hm
    calc
      (t*b)*a = (t*a)*b := Nat.mul_right_comm t b a
      _ ≤ P*b+a*b := hm
      _ < (2*P)*a := hp
  exact ⟨t, ht, Nat.lt_of_mul_lt_mul_right hmul⟩

#print axioms sum_bounds
#print axioms between_avoids
#print axioms ring_avoids
#print axioms choose_copies
end DirectorRing
