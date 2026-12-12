import Std
namespace CyclicRamanujan30

-- (2+1/p)^2 <= p and the Ramanujan/product ratio <= 7/10.
theorem factor_sqrt (p : Nat) (hp : 5 <= p) : (2*p+1)^2 <= p^3 := by
  have h : p = 5+(p-5) := by omega
  obtain ⟨x, hx⟩ : ∃ x : Nat, p=5+x := ⟨p-5,h⟩
  subst p
  grind

theorem factor_ratio (p : Nat) (hp : 5 <= p) :
    10*p*(p+1) <= 7*(p-1)*(2*p+1) := by
  obtain ⟨x,hx⟩ : ∃ x : Nat, p=5+x := ⟨p-5,by omega⟩
  subst p
  have h : 5+x-1=4+x := by omega
  rw [h]
  grind

theorem power_divisor_count (p a : Nat) (hp : 5 <= p) : (a+1)^2 <= p^a := by
  induction a with
  | zero => simp
  | succ a ih =>
    rw [Nat.pow_succ]
    have h : (a+1+1)^2 <= 5*(a+1)^2 := by grind
    have h1 := Nat.mul_le_mul_right ((a+1)^2) hp
    have h2 := Nat.mul_le_mul_right p ih
    grind

-- m >= 30 suffices for the squared root-free low margins.
theorem prime_low (m : Nat) (hm : 30 <= m) :
    m^2 < 2*(m-2)*(m-3) := by
  obtain ⟨x,hx⟩ : ∃ x : Nat, m=30+x := ⟨m-30,by omega⟩
  subst m
  have h : 30+x-2=28+x := by omega
  have h' : 30+x-3=27+x := by omega
  rw [h,h']
  grind

theorem prime_low_squared (m p : Nat) (hm : 30 <= m)
    (h : 4096*p^2 <= m^3) :
    1024*p^2*m < ((m-2)*(m-3))^2 := by
  have h1 := prime_low m hm
  have h2 : (m^2)^2 < (2*(m-2)*(m-3))^2 := Nat.pow_lt_pow_left h1 (by decide)
  have h3 := Nat.mul_le_mul_right m h
  grind

theorem prime_middle (m : Nat) (hm : 30 <= m) : 18*m^2 < m^3 := by
  have h := Nat.mul_lt_mul_of_pos_right (show 18 < m by omega) (Nat.pow_pos (show 0<m by omega) : 0<m^2)
  grind

theorem prime_high (m : Nat) (hm : 30 <= m) : 12*m^3 < m^4 := by
  have h := Nat.mul_lt_mul_of_pos_right (show 12 < m by omega) (Nat.pow_pos (show 0<m by omega) : 0<m^3)
  grind

theorem digit_low (m : Nat) (hm : 30 <= m) : 3*m^2 < 4*(m-2)*(m-3) := by
  obtain ⟨x,hx⟩ : ∃ x : Nat, m=30+x := ⟨m-30,by omega⟩
  subst m
  have h : 30+x-2=28+x := by omega
  have h' : 30+x-3=27+x := by omega
  rw [h,h']
  grind

theorem digit_mid (m : Nat) (hm : 31 <= m) : 30*m^2 < m^3 := by
  have h := Nat.mul_lt_mul_of_pos_right (show 30 < m by omega) (Nat.pow_pos (show 0<m by omega) : 0<m^2)
  grind

theorem digit_high (m : Nat) (hm : 30 <= m) : 24*(m+1) < m^2 := by
  obtain ⟨x,hx⟩ : ∃ x : Nat, m=30+x := ⟨m-30,by omega⟩
  subst m
  grind

-- Centered triangle arithmetic: all nonterminal even and odd cases.
theorem even_triangle_identity (p r : Int) :
    (p-2)*(r-2)-2*r*(r-1) = (p-2-(2*r+2))*(r-2)-4 := by grind

theorem odd_triangle_identity (r d e : Int) :
    (2*r+d-2)*(r-d+4-e)-2*r*(r+1) =
      r*(4-d-2*e)-(d-2)*(d-4)-e*(d-2) := by grind

theorem odd_triangle_negative (r d e : Int) (hr : 0 < r) (hd : 5 <= d) (he : 0 <= e) :
    r*(4-d-2*e)-(d-2)*(d-4)-e*(d-2) < 0 := by
  have h1 := Int.mul_neg_of_pos_of_neg hr (show 4-d-2*e < 0 by omega)
  have h2 := Int.mul_pos (show 0 < d-2 by omega) (show 0 < d-4 by omega)
  have h3 := Int.mul_nonneg he (show 0 <= d-2 by omega)
  omega

def triangle17 (e : Nat) : Nat :=
  ((List.range 6).filter (fun a => (3+17-((a+1)*e)%17)%17 <= 6-(a+1))).length

theorem triangle_exception : triangle17 2=1 ∧ triangle17 7=0 := by decide

-- The integer contrast at the last two-prime quotient-one case.
theorem terminal_minimal (p q : Nat) (hp : 1 <= p) (hq : p < q) :
    (p-1)*(q+1) < q^2-1 := by
  have h : p-1 < q-1 := by omega
  have h1 := Nat.mul_lt_mul_of_pos_right h (show 0<q+1 by omega)
  have hq1 : 1 <= q := by omega
  have hq2 := Nat.pow_le_pow_left hq1 2
  have h2 : (q-1)*(q+1)=q^2-1 := by grind
  omega

theorem terminal_nonminimal (p q : Nat) (hp : 5 <= p) (hq : p < q) :
    5*p^2 < p*q^2 := by
  have h := Nat.pow_lt_pow_left hq (by decide : 2 ≠ 0)
  have h1 := Nat.mul_lt_mul_of_pos_left h (show 0<p by omega)
  have h2 := Nat.mul_le_mul_right (p^2) hp
  grind

#print axioms factor_sqrt
#print axioms factor_ratio
#print axioms power_divisor_count
#print axioms prime_low
#print axioms prime_low_squared
#print axioms prime_middle
#print axioms prime_high
#print axioms digit_low
#print axioms digit_mid
#print axioms digit_high
#print axioms even_triangle_identity
#print axioms odd_triangle_identity
#print axioms odd_triangle_negative
#print axioms triangle_exception
#print axioms terminal_minimal
#print axioms terminal_nonminimal
end CyclicRamanujan30
