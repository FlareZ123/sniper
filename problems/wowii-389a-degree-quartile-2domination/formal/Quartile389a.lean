import Std

/-! Arithmetic reductions for the ceil-quartile version of WOWII 389a.
The graph-theoretic hypotheses are stated in the accompanying proof, not
encoded or asserted as axioms here. All inequalities are exact integers. -/
namespace Quartile389a

-- n + 8m <= 4(a + mq) is the degree-multiplicity quartile bound for q >= 3.
-- 216g <= 36n + 180a + 1625m is the alteration estimate with p = 1/6.
theorem high_quartile (n a m q g : Nat) (hm : 2 <= m) (hq : 19 <= q)
    (hcount : n + 8*m <= 4*(a+m*q))
    (halt : 216*g <= 36*n + 180*a + 1625*m) :
    g + 1 <= m*(q+a) := by
  have hqmul : 19*m <= m*q := by
    simpa [Nat.mul_comm] using Nat.mul_le_mul_left m hq
  have hamul : 2*a <= m*a := Nat.mul_le_mul_right a hm
  rw [Nat.mul_add]
  omega

-- For min degree >= 5, use p = 1/4 and the infinite tail from degree 5.
theorem high_min_degree (n m q g : Nat) (hm : 0 < m)
    (hcount : n+16*m <= 4*(m*q))
    (halt : 1024*g <= 256*n+2673*m) : g+1 <= m*q := by
  omega

-- Same p = 1/4, tail from degree 3; covers many graphs having low degrees.
theorem low_degree_count (n a m q g : Nat)
    (hcount : n+8*m <= 4*(a+m*q))
    (halt : 64*g <= 16*n+48*a+243*m)
    (hmargin : 64*(m*a) > 112*a+115*m) : g+1 <= m*(q+a) := by
  rw [Nat.mul_add]
  omega

-- Maximum-cut bound, with low-degree vertices included in both parts.
theorem quartile_one (n a m g : Nat) (hm : 2 <= m) (ha : 1 <= a)
    (hn : n <= 4*a) (hn' : n <= 4*m) (hcut : 2*g <= n+a) :
    g+1 <= m*(1+a) := by
  rw [Nat.mul_add, Nat.mul_one]
  by_cases h : a = 1
  · simp [h] at *
    omega
  · have h2 : 2 <= a := by omega
    have hma : m*2 <= m*a := Nat.mul_le_mul_left m h2
    have hma2 : 2*a <= m*a := Nat.mul_le_mul_right a hm
    -- With a >= 2, 2*m*a >= 2*m+2*a (m,a >= 2).
    have hp : (m-2)*a >= (m-2)*2 := Nat.mul_le_mul_left (m-2) h2
    have hh : (m-2)*a+2*a = m*a := by
      rw [← Nat.add_mul]
      congr 1
      omega
    have hh' : (m-2)*2+4 = 2*m := by omega
    omega

theorem quartile_two (n a m g : Nat) (hm : 2 <= m)
    (ha : a <= 2*m) (hn : n <= 4*a) (hcut : 2*g <= n+a) :
    g+1 <= m*(2+a) := by
  have hma : 2*a <= m*a := Nat.mul_le_mul_right a hm
  rw [Nat.mul_add, Nat.mul_two]
  omega

-- The only possible exception at q=3 is M=2,a=4,n=24.
theorem quartile_three (n a m g : Nat) (hm : 2 <= m)
    (ha : a <= 2*m) (hn : n <= 4*(a+m)) (hcut : 2*g <= n+a) :
    g+1 <= m*(3+a) ∨ (m=2 ∧ a=4 ∧ n=24) := by
  rw [Nat.mul_add]
  have he : m*3 = 3*m := Nat.mul_comm _ _
  rw [he]
  by_cases h : m=2
  · subst m
    omega
  · have hm3 : 3 <= m := by omega
    have hma : 3*a <= m*a := Nat.mul_le_mul_right a hm3
    omega

-- delta >= 4; q=4,5 are immediate by max cut.
theorem min_four_small_quartile (n m q g : Nat) (hm : 0 < m)
    (hq : q=4 ∨ q=5) (hn : n+12*m <= 4*(m*q))
    (hcut : 2*g <= n) : g+1 <= m*q := by
  rcases hq with h|h <;> subst q <;> omega

-- p=1/3, tail t^4(4+4)=128/81, q=6.
theorem min_four_quartile_six (n m g : Nat) (hm : 0 < m)
    (hn : n <= 12*m) (halt : 81*g <= 27*n+128*m) : g+1 <= 6*m := by omega

-- p=3/10, tail (7/10)^4(4+14/3)=31213/15000.
theorem min_four_quartile_seven (n m g : Nat) (hm : 0 < m)
    (hn : n <= 16*m) (halt : 15000*g <= 4500*n+31213*m) : g+1 <= 7*m := by omega

-- p=1/5, tail (4/5)^4(4+8)=3072/625, q >= 13.
theorem min_four_high_quartile (n m q g : Nat) (hm : 0 < m) (hq : 13 <= q)
    (hn : n+12*m <= 4*(m*q)) (halt : 625*g <= 125*n+3072*m) :
    g+1 <= m*q := by
  have hmq : 13*m <= m*q := by
    simpa [Nat.mul_comm] using Nat.mul_le_mul_left m hq
  omega

end Quartile389a

#print axioms Quartile389a.high_quartile
#print axioms Quartile389a.high_min_degree
#print axioms Quartile389a.low_degree_count
#print axioms Quartile389a.quartile_one
#print axioms Quartile389a.quartile_two
#print axioms Quartile389a.quartile_three
#print axioms Quartile389a.min_four_small_quartile
#print axioms Quartile389a.min_four_quartile_six
#print axioms Quartile389a.min_four_quartile_seven
#print axioms Quartile389a.min_four_high_quartile
