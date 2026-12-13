import Lean

namespace Additive32

theorem binomial_first (b n : Nat) :
    b^(n+1)+(n+1)*b^n ≤ (b+1)^(n+1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have h := Nat.mul_le_mul_right (b+1) ih
    calc
      b^(n.succ+1)+(n.succ+1)*b^n.succ
          = (b^(n+1)+(n+1)*b^n)*(b+1) - (n+1)*b^n := by
            simp only [Nat.succ_eq_add_one, Nat.pow_succ, Nat.add_mul,
              Nat.mul_add, Nat.mul_one, Nat.one_mul, Nat.mul_assoc]
            omega
      _ ≤ (b^(n+1)+(n+1)*b^n)*(b+1) := Nat.sub_le _ _
      _ ≤ (b+1)^(n+1)*(b+1) := h
      _ = (b+1)^(n.succ+1) := (Nat.pow_succ (b+1) (n+1)).symm

theorem doubled_smaller (b c q : Nat) (hb : 0 < b) (hbc : b<c)
    (hq : c≤q) : 2*b^q < c^q := by
  obtain ⟨n, rfl⟩ : ∃ n, q=n+1 := ⟨q-1, by omega⟩
  have hp : 0 < b^n := Nat.pow_pos hb
  have h := Nat.mul_lt_mul_of_pos_right (show b<n+1 by omega) hp
  have hh := binomial_first b n
  have h2 := Nat.pow_le_pow_left (show b+1≤c by omega) (n+1)
  have hprod : b*b^n = b^(n+1) := by rw [Nat.pow_succ, Nat.mul_comm]
  rw [hprod] at h
  omega

theorem strict_order (a b c : Nat) (ha : 0<a) (hb : 0<b) (hc : 0<c)
    (he : a^(a+b)+b^(b+c)=c^(c+a)) :
    (b<c ∧ c<a) ∨ (a<b ∧ b<c) := by
  have hA : 0<a^(a+b) := Nat.pow_pos ha
  have hB : 0<b^(b+c) := Nat.pow_pos hb
  have hC : 0<c^(c+a) := Nat.pow_pos hc
  have hbc : b<c := by
    by_cases h : b<c
    · exact h
    · exfalso
      have hbge : c≤b := by omega
      by_cases hab : a≤b
      · have h1 := Nat.pow_le_pow_left hbge (c+a)
        have h2 := Nat.pow_le_pow_right hb (show c+a≤b+c by omega)
        omega
      · have h1 := Nat.pow_le_pow_left (show c≤a by omega) (c+a)
        have h2 := Nat.pow_le_pow_right ha (show c+a≤a+b by omega)
        omega
  by_cases hab : a<b
  · exact Or.inr ⟨hab,hbc⟩
  · apply Or.inl
    refine ⟨hbc,?_⟩
    by_cases hn : c<a
    · exact hn
    · exfalso
      have hac : a≤c := by omega
      have hc2 : 2≤c := by omega
      have h1 := Nat.pow_le_pow_left hac (a+b)
      have h2 := Nat.pow_le_pow_right hc (show a+b≤c+a-1 by omega)
      have hh : c^(c+a-1)*c=c^(c+a) := by
        rw [← Nat.pow_succ]
        congr 1 <;> omega
      have h3 := Nat.mul_le_mul_left (c^(c+a-1)) hc2
      rw [hh] at h3
      have h4 : 2*a^(a+b)≤c^(c+a) := by
        rw [Nat.mul_comm _ 2] at h3
        exact Nat.le_trans (Nat.mul_le_mul_left 2 (Nat.le_trans h1 h2)) h3
      have h5 := doubled_smaller b c (b+c) hb hbc (by omega)
      have h6 := Nat.pow_le_pow_right hc (show b+c≤c+a by omega)
      omega

-- Arithmetic exclusions when all bases are even, after the valuation
-- argument has given exactly two minima including the right side.
theorem all_even_orderI_left (a b c alpha gamma : Nat)
    (hb : 0<b) (hc : c<a) (_hg : 0<gamma) (hα : 2≤alpha)
    (hγ : gamma=1) : alpha*(a+b) ≠ gamma*(c+a) := by
  rw [hγ, Nat.one_mul]
  intro he
  have h := Nat.mul_le_mul_right (a+b) hα
  omega

theorem all_even_orderII_right (a b c gamma : Nat)
    (ha : 0<a) (hbc : b<c) (hg : 2≤gamma) : b+c ≠ gamma*(c+a) := by
  intro he
  have h := Nat.mul_le_mul_right (c+a) hg
  omega

-- The divisibility contradiction for the primitive divisor in ordering I.
theorem primitive_divisor_I (a b q beta ell t : Nat)
    (hb : 0<b) (hbq : b<q) (hbeta : 0<beta) (hbetab : beta≤b)
    (hA : a=(beta-1)*q+b) (hell : q<ell)
    (hrem : ell%q=1) (ht : a=ell*t) (htpos : 0<t) : False := by
  have hq : 0<q := by omega
  have hlt : a<beta*q := by
    have hh : beta*q=(beta-1)*q+q := by
      calc
        beta*q = (beta-1+1)*q := by rw [show beta-1+1=beta by omega]
        _ = (beta-1)*q+q := by rw [Nat.add_mul,Nat.one_mul]
    omega
  have htq : q*t < ell*t := Nat.mul_lt_mul_of_pos_right hell htpos
  have ht' : t<beta := by
    by_cases h : t<beta
    · exact h
    · exfalso
      have hle := Nat.mul_le_mul_left q (show beta≤t by omega)
      rw [Nat.mul_comm q beta] at hle
      omega
  have ha_mod : a%q=b := by
    rw [hA, Nat.mul_comm (beta-1) q, Nat.add_comm]
    rw [Nat.add_mul_mod_self_left]
    exact Nat.mod_eq_of_lt hbq
  have ht_mod : a%q=t := by
    rw [ht, ← Nat.mod_mul_mod, hrem, Nat.one_mul]
    exact Nat.mod_eq_of_lt (by omega)
  omega

#print axioms binomial_first
#print axioms doubled_smaller
#print axioms strict_order
#print axioms all_even_orderI_left
#print axioms all_even_orderII_right
#print axioms primitive_divisor_I

end Additive32
