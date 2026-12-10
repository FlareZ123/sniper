/-
Arithmetic core for the Laffey--Sambale sharpening of the fixed-class
p-group homomorphism bound. The group-theoretic inputs (the lower-central
exponent lemma and Laffey--Sambale order bounds) are stated in the accompanying
review manuscript; this file checks the resulting exponent arithmetic.
Lean 4.36.0-rc2, Std only.
-/
import Std

namespace FixedClassLaffey57

def choose2 (r : Nat) : Nat := r * (r - 1) / 2

def oddOrderExponent (m r : Nat) : Nat := m * r + choose2 r

def evenOrderExponent (m r : Nat) : Nat := m * r + r + choose2 r

theorem choose2_mono {r R : Nat} (h : r ≤ R) : choose2 r ≤ choose2 R := by
  unfold choose2
  exact Nat.div_le_div_right (Nat.mul_le_mul h (Nat.sub_le_sub_right h 1))

theorem oddOrderExponent_mono (m : Nat) {r R : Nat} (h : r ≤ R) :
    oddOrderExponent m r ≤ oddOrderExponent m R := by
  unfold oddOrderExponent
  exact Nat.add_le_add (Nat.mul_le_mul_left m h) (choose2_mono h)

theorem evenOrderExponent_mono (m : Nat) {r R : Nat} (h : r ≤ R) :
    evenOrderExponent m r ≤ evenOrderExponent m R := by
  unfold evenOrderExponent
  apply Nat.add_le_add
  · exact Nat.add_le_add (Nat.mul_le_mul_left m h) h
  · exact choose2_mono h

theorem pow_mono (x y n : Nat) (hxy : x ≤ y) : x ^ n ≤ y ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
      rw [Nat.pow_succ, Nat.pow_succ]
      exact Nat.mul_le_mul ih hxy

theorem divisor_exponent_le
    (p n v B : Nat) (hp : 1 < p) (hn : 0 < n)
    (hdiv : p ^ v ∣ n) (hbound : n ≤ p ^ B) : v ≤ B := by
  have hpow_le : p ^ v ≤ n := Nat.le_of_dvd hn hdiv
  by_cases hv : v ≤ B
  · exact hv
  · have hv' : B < v := Nat.lt_of_not_ge hv
    have hpow_lt : p ^ B < p ^ v := Nat.pow_lt_pow_right hp hv'
    omega

theorem valuation_bound_of_order_bound
    (p a B n v : Nat) (hp : 1 < p) (hn : 0 < n)
    (hdiv : p ^ v ∣ n)
    (hcount : n ≤ (p ^ B) ^ a) : v ≤ a * B := by
  have hbound : n ≤ p ^ (a * B) := by
    calc
      n ≤ (p ^ B) ^ a := hcount
      _ = p ^ (B * a) := by rw [← Nat.pow_mul]
      _ = p ^ (a * B) := by congr 1 <;> exact Nat.mul_comm B a
  exact divisor_exponent_le p n v (a * B) hp hn hdiv hbound

theorem odd_fixed_class_bound
    (p a e c rL r n v : Nat) (hp : 1 < p) (hn : 0 < n)
    (hr : rL ≤ r)
    (hdiv : p ^ v ∣ n)
    (hcount : n ≤ (p ^ (oddOrderExponent (e * c) rL)) ^ a) :
    v ≤ a * oddOrderExponent (e * c) r := by
  have hB := oddOrderExponent_mono (e * c) hr
  have hbase : p ^ (oddOrderExponent (e * c) rL) ≤
      p ^ (oddOrderExponent (e * c) r) :=
    Nat.pow_le_pow_right (by omega) hB
  have hcount' : n ≤ (p ^ (oddOrderExponent (e * c) r)) ^ a :=
    Nat.le_trans hcount (Nat.pow_le_pow_left hbase a)
  exact valuation_bound_of_order_bound p a (oddOrderExponent (e * c) r)
    n v hp hn hdiv hcount'

theorem even_fixed_class_bound
    (a e c rL r n v : Nat) (hn : 0 < n)
    (hr : rL ≤ r)
    (hdiv : 2 ^ v ∣ n)
    (hcount : n ≤ (2 ^ (evenOrderExponent (e * c) rL)) ^ a) :
    v ≤ a * evenOrderExponent (e * c) r := by
  have hB := evenOrderExponent_mono (e * c) hr
  have hbase : 2 ^ (evenOrderExponent (e * c) rL) ≤
      2 ^ (evenOrderExponent (e * c) r) :=
    Nat.pow_le_pow_right (by omega) hB
  have hcount' : n ≤ (2 ^ (evenOrderExponent (e * c) r)) ^ a :=
    Nat.le_trans hcount (Nat.pow_le_pow_left hbase a)
  exact valuation_bound_of_order_bound 2 a (evenOrderExponent (e * c) r)
    n v (by omega) hn hdiv hcount'

theorem odd_stable_class_bound
    (p a e rL r n v : Nat) (hp : 1 < p) (hn : 0 < n)
    (hr : rL ≤ r)
    (hdiv : p ^ v ∣ n)
    (hcount : n ≤ (p ^ (oddOrderExponent e rL)) ^ a) :
    v ≤ a * oddOrderExponent e r := by
  have hB := oddOrderExponent_mono e hr
  have hbase : p ^ (oddOrderExponent e rL) ≤ p ^ (oddOrderExponent e r) :=
    Nat.pow_le_pow_right (by omega) hB
  have hcount' : n ≤ (p ^ (oddOrderExponent e r)) ^ a :=
    Nat.le_trans hcount (Nat.pow_le_pow_left hbase a)
  exact valuation_bound_of_order_bound p a (oddOrderExponent e r)
    n v hp hn hdiv hcount'

theorem even_abelian_stable_bound
    (a e rL r n v : Nat) (hn : 0 < n)
    (hr : rL ≤ r)
    (hdiv : 2 ^ v ∣ n)
    (hcount : n ≤ (2 ^ (evenOrderExponent e rL)) ^ a) :
    v ≤ a * evenOrderExponent e r := by
  have hB := evenOrderExponent_mono e hr
  have hbase : 2 ^ (evenOrderExponent e rL) ≤ 2 ^ (evenOrderExponent e r) :=
    Nat.pow_le_pow_right (by omega) hB
  have hcount' : n ≤ (2 ^ (evenOrderExponent e r)) ^ a :=
    Nat.le_trans hcount (Nat.pow_le_pow_left hbase a)
  exact valuation_bound_of_order_bound 2 a (evenOrderExponent e r)
    n v (by omega) hn hdiv hcount'

end FixedClassLaffey57
