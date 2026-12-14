import Std

namespace Agent107ShearCode

-- A coordinate factor in the dual code sum has absolute value at most
-- F_i = 1+(p-1)p^b <= p^(b+1).
theorem factor_bound (p b : Nat) (hp : 1 <= p) :
    1 + (p-1)*p^b <= p^(b+1) := by
  have hpow : 1 <= p^b := Nat.one_le_pow _ _ hp
  rw [Nat.pow_succ]
  calc
    1 + (p-1)*p^b <= p^b+(p-1)*p^b := Nat.add_le_add_right hpow _
    _ = (1+(p-1))*p^b := by rw [Nat.add_mul, Nat.one_mul]
    _ = p*p^b := by
      have hh : 1+(p-1)=p := by omega
      exact congrArg (fun x => x*p^b) hh
    _ = p^b*p := Nat.mul_comm _ _

-- Each enlargement costs at most the valuation bound K+B. Hence at most
-- q enlargements (the supported dual subspace strictly increases) double
-- the accumulated exponent budget at most q times.
theorem doubling_budget (B : Nat → Nat) (K q : Nat)
    (h0 : B 0 = 0)
    (hstep : ∀ i, i < q → B (i+1) <= 2*B i+K) :
    ∀ i, i <= q → B i+K <= K*2^i := by
  intro i
  induction i with
  | zero => intro _; simp [h0]
  | succ i ih =>
    intro hi
    have hb := ih (by omega)
    have hs := hstep i (by omega)
    rw [Nat.pow_succ, ← Nat.mul_assoc]
    omega

-- The rank inequality t<=d gives p*t <= (p-1)*d+t.
theorem rank_budget (p d t r : Nat) (hp : 1 <= p) (ht : t <= d)
    (hr : (p-1)*d+t <= r) : p*t <= r := by
  have h := Nat.mul_le_mul_left (p-1) ht
  have heq : p = (p-1)+1 := by omega
  calc
    p*t = ((p-1)+1)*t := congrArg (fun x => x*t) heq
    _ = (p-1)*t+t := by rw [Nat.add_mul, Nat.one_mul]
    _ <= r := by omega

-- A socle code contains independent reductions of primitive relations,
-- so q = its dual dimension cannot exceed the remaining short rank.
theorem dual_budget (d k c q : Nat) (hkc : k <= c)
    (hcq : c+q=d) : q <= d-k := by omega

-- Exact binary geometric carry, valid for every base p and number of gates.
def carryProduct (p : Nat) : Nat → Nat
  | 0 => 1
  | d+1 => carryProduct p d * (1+p^(2^d))

theorem exact_carry (p : Nat) (hp : 1 <= p) (d : Nat) :
    1+(p-1)*carryProduct p d=p^(2^d) := by
  induction d with
  | zero => simp [carryProduct]; omega
  | succ d ih =>
    rw [carryProduct, ← Nat.mul_assoc]
    have he : (p-1)*carryProduct p d+1=p^(2^d) := by omega
    have hsum : (p-1)*carryProduct p d=p^(2^d)-1 := by omega
    rw [hsum, Nat.pow_succ, Nat.pow_mul]
    have hpw : 1 <= p^(2^d) := Nat.one_le_pow _ _ hp
    have hx : p^(2^d) = (p^(2^d)-1)+1 := by omega
    rw [Nat.pow_two]
    calc
      1+(p^(2^d)-1)*(1+p^(2^d))
          = 1 + (p^(2^d)-1) + (p^(2^d)-1)*p^(2^d) := by
            rw [Nat.mul_add, Nat.mul_one, Nat.add_assoc]
      _ = p^(2^d) + (p^(2^d)-1)*p^(2^d) := by omega
      _ = ((p^(2^d)-1)+1)*p^(2^d) := by
            rw [Nat.add_mul, Nat.one_mul, Nat.add_comm]
      _ = p^(2^d)*p^(2^d) := by rw [← hx]

#print axioms factor_bound
#print axioms doubling_budget
#print axioms rank_budget
#print axioms dual_budget
#print axioms exact_carry

end Agent107ShearCode
