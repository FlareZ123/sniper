import Lean

namespace SharedShearCycle39

-- The arithmetic carry after an ordinary prefix and a cyclic block.
theorem geom_telescopes (x n : Nat) (hx : 0 < x) :
    (x - 1) * ((List.range n).map (fun i => x ^ i)).sum + 1 = x ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.range_succ, List.map_append, List.sum_append]
    simp only [List.map_singleton, List.sum_cons, List.sum_nil, Nat.add_zero]
    rw [Nat.mul_add, Nat.add_right_comm, ih]
    rw [Nat.pow_succ, Nat.mul_comm (x^n) x]
    have he : x = (x-1)+1 := by omega
    calc
      x^n+(x-1)*x^n = ((x-1)+1)*x^n := by rw [Nat.add_mul, Nat.one_mul]; omega
      _ = x*x^n := by rw [← he]

-- The finite-field enumeration gives the two coefficients 1 and p-1.
theorem cycle_carry (p x L : Nat) (hp : 0 < p) (hx : 0 < x) :
    1 + (p-1)*x^L + (x-1)*((List.range L).map (fun i => x^i)).sum = p*x^L := by
  have h := geom_telescopes x L hx
  have h' : (p-1)*x^L + x^L = p*x^L := by
    calc
      (p-1)*x^L + x^L = ((p-1)+1)*x^L := by rw [Nat.add_mul, Nat.one_mul]
      _ = p*x^L := by congr 1; omega
  omega

-- Rank budget: one short coordinate shared across a cycle.
theorem exact_rank_budget (p d k s q : Nat) (hp : 3 <= p)
    (hs : s <= d) (hq : q <= s) :
    k + (p-1)*(d-s) + s + q <= k + (p-1)*d := by
  have hd : d = (d-s)+s := by omega
  have h2 : 2*s <= (p-1)*s := by
    exact Nat.mul_le_mul_right s (by omega)
  have he : (p-1)*d = (p-1)*(d-s)+(p-1)*s := by
    calc
      (p-1)*d = (p-1)*((d-s)+s) := congrArg (fun x => (p-1)*x) hd
      _ = _ := Nat.mul_add _ _ _
  omega

-- Exact normalized carry exponent relative to the old floor-rank bound.
theorem rank_saving (p d : Nat) (hp : 1 <= p) (hd : 1 <= d) :
    (p*d-1)/p = d-1 := by
  have h : p*d-1 = p*(d-1)+(p-1) := by
    have h' : d = (d-1)+1 := by omega
    calc
      p*d-1 = p*((d-1)+1)-1 := by rw [← h']
      _ = p*(d-1)+(p-1) := by rw [Nat.mul_add, Nat.mul_one]; omega
  rw [h, Nat.mul_add_div hp]
  simp [Nat.div_eq_of_lt (by omega : p-1 < p)]

#print axioms geom_telescopes
#print axioms cycle_carry
#print axioms exact_rank_budget
#print axioms rank_saving
end SharedShearCycle39
