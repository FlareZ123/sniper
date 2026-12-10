import Std

namespace ForestCarry32

-- A residue coordinate with digits bounded by m: evaluation at base two.
def evalBits (cs : List Nat) : Nat :=
  match cs with
  | [] => 0
  | a :: as => a + 2 * evalBits as

-- The strict geometric bound, including the zero coefficient of P-1.
theorem eval_add_bound (cs : List Nat) (m : Nat)
    (hc : ∀ c ∈ cs, c ≤ m) : evalBits cs + m ≤ m * 2 ^ cs.length := by
  induction cs with
  | nil => simp [evalBits]
  | cons c cs ih =>
    have htail : ∀ t ∈ cs, t ≤ m := by
      intro t ht
      exact hc t (List.mem_cons_of_mem _ ht)
    have hhead : c ≤ m := hc c (by simp)
    have ht := Nat.mul_le_mul_left 2 (ih htail)
    simp only [evalBits, List.length_cons, Nat.pow_succ]
    rw [← Nat.mul_assoc]
    rw [Nat.mul_comm (m * 2 ^ cs.length) 2]
    omega

-- If every digit up through the last degree has carried, the remaining
-- positive carry is smaller than the original coefficient bound.
theorem carry_lt (cs : List Nat) (m c : Nat) (hm : 0 < m)
    (hc : ∀ a ∈ cs, a ≤ m) (he : evalBits cs = c * 2 ^ cs.length) : c < m := by
  have h := eval_add_bound cs m hc
  rw [he] at h
  by_cases hn : c < m
  · exact hn
  · have hmc : m ≤ c := by omega
    have hmul := Nat.mul_le_mul_right (2 ^ cs.length) hmc
    omega

-- A bit j of a carry <= 2^t+...+2^0 has exponent at most t.
theorem bit_index_bound (c j t : Nat) (hc : c < 2 ^ (t+1))
    (hj : 2 ^ j ≤ c) : j ≤ t := by
  by_cases h : j ≤ t
  · exact h
  · have hp := Nat.pow_le_pow_right (n:=2) (by decide : 0 < 2)
      (show t+1 ≤ j by omega)
    omega

-- All bits of a carry c<m are in the early window if d*t <= B.
theorem carry_window (B d b e j t : Nat) (hslack : B+d+2 ≤ b)
    (he : e ≤ B+d) (hbit : j ≤ t) (hdegree : d*t ≤ B) :
    d+e+d*j < 2*b := by
  have hj := Nat.mul_le_mul_left d hbit
  omega

-- For min(L,R)<=4 the carry is at most 3, hence at most two bits,
-- and B>=d suffices for the preceding degree-budget test.
theorem four_arm_window (B d b e j : Nat) (hB : d ≤ B)
    (hslack : B+d+2 ≤ b) (he : e ≤ B+d) (hj : j ≤ 1) :
    d+e+d*j < 2*b := by
  exact carry_window B d b e j 1 hslack he hj (by simpa using hB)

-- If both inner runs have one cut, the required prefix is 3*x^s,
-- which has two bits in one residue coordinate. A carry <=2 cannot do this.
theorem three_arm_no_two_bits (c : Nat) (h : c ≤ 2) :
    ¬ (c.testBit 0 = true ∧ c.testBit 1 = true) := by
  have hc : c=0 ∨ c=1 ∨ c=2 := by omega
  rcases hc with h0 | h1 | h2 <;> subst c <;> decide

-- Counting positive gaps by their active residues and the mass budget.
-- q is the number of cuts in the longer inner arm; k is the total number
-- of positive outer gaps; t = floor(B/d), with B>=d.
theorem hull_count (q t f k : Nat) (ht : 1 ≤ t)
    (hmass : (q+1)*(t+1) < f) (hgap : k ≤ q*(t+2)) :
    k+q+2 < 2*f := by
  have hq := Nat.mul_le_mul_left (q+1) (show 2 ≤ t+1 by omega)
  simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul] at hmass hgap hq
  omega

-- The quotient mass bound follows without rounding losses.
theorem mass_to_quotient (B d q f : Nat) (_hd : 0 < d)
    (hmass : (q+1)*(B+d) < f*d) : (q+1)*(B/d+1) < f := by
  have hb := Nat.div_mul_le_self B d
  have hb2 : (B/d+1)*d ≤ B+d := by
    rw [Nat.add_mul, Nat.one_mul]; omega
  have h := Nat.mul_le_mul_left (q+1) hb2
  rw [← Nat.mul_assoc] at h
  exact Nat.lt_of_mul_lt_mul_right (Nat.lt_of_le_of_lt h hmass)

#print axioms eval_add_bound
#print axioms carry_lt
#print axioms bit_index_bound
#print axioms carry_window
#print axioms four_arm_window
#print axioms three_arm_no_two_bits
#print axioms hull_count
#print axioms mass_to_quotient

end ForestCarry32
