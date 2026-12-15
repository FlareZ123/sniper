import Std

namespace ScherbakFixedACert39

-- Exact integer Barrett reduction for 0 <= x < N and positive p.
-- The C++ implementation specializes N=2^32 and x=a*b with a,b<p<=10000.
theorem barrett (x N p : Nat) (hp : 0 < p) (hx : x < N) :
    let m := N / p
    let q := x*m / N
    let r := x-q*p
    q*p ≤ x ∧ r < 2*p ∧ (if p ≤ r then r-p else r) = x % p := by
  dsimp only
  let m := N/p
  let q := x*m/N
  change q*p ≤ x ∧ x-q*p < 2*p ∧ (if p ≤ x-q*p then x-q*p-p else x-q*p) = x%p
  have hN : 0 < N := by omega
  have hmp : m*p ≤ N := Nat.div_mul_le_self N p
  have hmp' : N < (m+1)*p := (Nat.div_lt_iff_lt_mul hp).mp (by omega : N/p < m+1)
  have hq : q*N ≤ x*m := Nat.div_mul_le_self (x*m) N
  have hq' : x*m < (q+1)*N := (Nat.div_lt_iff_lt_mul hN).mp (by omega : x*m/N < q+1)
  have hupper : (q*p)*N ≤ x*N := calc
    (q*p)*N = (q*N)*p := by grind
    _ ≤ (x*m)*p := Nat.mul_le_mul_right p hq
    _ = x*(m*p) := by grind
    _ ≤ x*N := Nat.mul_le_mul_left x hmp
  have hlow : q*p ≤ x := Nat.le_of_mul_le_mul_right hupper hN
  have hlarge : x*N < ((q+2)*p)*N := calc
    x*N ≤ x*((m+1)*p) := Nat.mul_le_mul_left x (Nat.le_of_lt hmp')
    _ = (x*m)*p+x*p := by grind
    _ < ((q+1)*N)*p+N*p := Nat.add_lt_add (Nat.mul_lt_mul_of_pos_right hq' hp) (Nat.mul_lt_mul_of_pos_right hx hp)
    _ = ((q+2)*p)*N := by grind
  have hlarge' : x < (q+2)*p := Nat.lt_of_mul_lt_mul_right hlarge
  have he : (q+2)*p = q*p+2*p := by grind
  have hr : x-q*p < 2*p := by omega
  have hrepr : x-q*p+p*q=x := by
    rw [Nat.mul_comm p q]
    omega
  have hmod : (x-q*p)%p=x%p := by
    calc
      (x-q*p)%p = (x-q*p+p*q)%p := (Nat.add_mul_mod_self_left (x-q*p) p q).symm
      _ = x%p := congrArg (fun y => y%p) hrepr
  refine ⟨hlow,hr,?_⟩
  split
  next h =>
    rw [←hmod, Nat.mod_eq_sub_mod h, Nat.mod_eq_of_lt (by omega)]
  next h =>
    rw [←hmod, Nat.mod_eq_of_lt (by omega)]

-- Residual window 5<=b<=383 and b+1<=c<5(b+3).
set_option maxRecDepth 10000 in
theorem a4_count : (List.range 379).foldl (fun s i => s+4*(i+5)+14) 0 = 299410 := by decide

theorem a4_top : 24*4^2-1 = (383:Nat) := by decide

theorem a4_max_c : 5*(4+383-1)-1 = (1929:Nat) := by decide

#print axioms barrett
#print axioms a4_count
#print axioms a4_top
#print axioms a4_max_c
end ScherbakFixedACert39
