import Std

/- Arithmetic core of the rank-deficient layer-cover bound.
The support inequality is a premise proved by the polynomial argument in prose.
No finite-field or graph-theoretic formalization is claimed here. -/
namespace Agent89

theorem one_add_le_pow (q n : Nat) (hq : 2 ≤ q) : n+1 ≤ q^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.pow_succ]
    calc
      n+1+1 ≤ 2*(n+1) := by omega
      _ ≤ 2*q^n := Nat.mul_le_mul_left 2 ih
      _ ≤ q^n*q := by
        rw [Nat.mul_comm 2 (q^n)]
        exact Nat.mul_le_mul_left (q^n) hq

theorem geom_bound (q n : Nat) (hq : 2 ≤ q) :
    1+(q-1)*(2*n+1) ≤ q^(n+1) := by
  induction n with
  | zero => simp; omega
  | succ n ih =>
    have hp : 2 ≤ q^(n+1) := by
      have := one_add_le_pow q (n+1) hq
      omega
    have hmul := Nat.mul_le_mul_left (q-1) hp
    have hq1 : q = 1+(q-1) := by omega
    have hstep : q^(n+1)*q = q^(n+1)+(q-1)*q^(n+1) := by
      calc
        q^(n+1)*q = q^(n+1)*(1+(q-1)) := congrArg (fun z => q^(n+1)*z) hq1
        _ = q^(n+1)+(q-1)*q^(n+1) := by rw [Nat.mul_add, Nat.mul_one, Nat.mul_comm (q^(n+1)) (q-1)]
    rw [Nat.pow_succ, hstep]
    have hex : (q-1)*(2*(n+1)+1) = (q-1)*(2*n+1)+(q-1)*2 := by
      rw [← Nat.mul_add]
      congr 1
    rw [hex]
    omega

theorem rank_deficient_bound (q m s h ell t : Nat)
    (hq : 2 ≤ q) (hs : 1 ≤ s) (hm : 2*s ≤ m) (hh : 1 ≤ h)
    (hsupp : q^((q-1)*(m-2*s)) ≤ h^(q-1)*q^ell)
    (hcount : ell+h*(q^s-1) ≤ t) : (q-1)*(m-1) ≤ t := by
  have hhpow : h ≤ q^(h-1) := by
    have := one_add_le_pow q (h-1) hq
    omega
  have hhp := Nat.pow_le_pow_left hhpow (q-1)
  rw [← Nat.pow_mul] at hhp
  have hp := Nat.mul_le_mul_right (q^ell) hhp
  rw [← Nat.pow_add] at hp
  have hpower := Nat.le_trans hsupp hp
  have hexp : (q-1)*(m-2*s) ≤ (h-1)*(q-1)+ell := by
    by_cases hn : (q-1)*(m-2*s) ≤ (h-1)*(q-1)+ell
    · exact hn
    · have hlt : (h-1)*(q-1)+ell < (q-1)*(m-2*s) := by omega
      have := Nat.pow_lt_pow_right (by omega : 1<q) hlt
      omega
  have hgeo : (q-1)*(2*s-1) ≤ q^s-1 := by
    have h1 : s-1+1 = s := by omega
    have h2 : 2*(s-1)+1 = 2*s-1 := by omega
    have g := geom_bound q (s-1) hq
    rw [h1,h2] at g
    omega
  have hz : q-1 ≤ q^s-1 := by
    have hs2 : 1 ≤ 2*s-1 := by omega
    have hmul := Nat.mul_le_mul_left (q-1) hs2
    rw [Nat.mul_one] at hmul
    omega
  have hmult := Nat.mul_le_mul_left (h-1) hz
  have hzsplit : h*(q^s-1) = (h-1)*(q^s-1)+(q^s-1) := by
    rw [← Nat.add_one_mul]
    congr 1
    omega
  have hsplit : (q-1)*(m-1) = (q-1)*(m-2*s)+(q-1)*(2*s-1) := by
    rw [← Nat.mul_add]
    congr 1
    omega
  omega

#print axioms rank_deficient_bound
end Agent89
