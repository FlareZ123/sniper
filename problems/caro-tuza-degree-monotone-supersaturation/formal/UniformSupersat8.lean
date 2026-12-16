import Std

set_option warningAsError true
set_option maxHeartbeats 1000000

namespace UniformSupersat8

-- A quantitative version of the elementary difference-of-powers estimate.
theorem pow_gap (a q p : Nat) (h : a ≤ q) :
    q^(p+1) ≤ a^(p+1) + (p+1)*(q-a)*q^p := by
  have hqa : a + (q-a) = q := Nat.add_sub_of_le h
  induction p with
  | zero => simp [hqa]
  | succ p ih =>
    have hp : a^(p+1) ≤ q^(p+1) := Nat.pow_le_pow_left h _
    calc
      q^(p+1+1) = q^(p+1)*q := by rw [Nat.pow_succ]
      _ ≤ (a^(p+1)+(p+1)*(q-a)*q^p)*q := Nat.mul_le_mul_right q ih
      _ = a^(p+1)*q + (p+1)*(q-a)*q^(p+1) := by
        rw [Nat.add_mul, Nat.pow_succ q p]
        ac_rfl
      _ = a^(p+1)*a + a^(p+1)*(q-a) + (p+1)*(q-a)*q^(p+1) := by
        conv => lhs; lhs; rw [← hqa, Nat.mul_add]
      _ ≤ a^(p+1)*a + q^(p+1)*(q-a) + (p+1)*(q-a)*q^(p+1) :=
        Nat.add_le_add_right (Nat.add_le_add_left (Nat.mul_le_mul_right (q-a) hp) _) _
      _ = a^(p+1+1) + (p+1+1)*(q-a)*q^(p+1) := by
        rw [Nat.pow_succ a (p+1), Nat.add_mul, Nat.add_mul, Nat.one_mul]
        grind

-- The excess-one special case costs at most one extra unit of budget.
theorem excess_budget (k B t m l E D : Nat)
    (hk : 1 ≤ k) (hB : B = max 2 k)
    (ht : t = k+m+l) (hD : t+E = B+D) (hpos : 1 ≤ D) :
    m+l+E ≤ 2*D := by
  by_cases h : k ≤ 2
  · have hb : B = 2 := hB.trans (Nat.max_eq_left h)
    omega
  · have hb : B = k := hB.trans (Nat.max_eq_right (by omega))
    omega

-- The difference between the reference part size and the no-deletion capacity
-- is controlled by the excess budget, rather than by the total number of edits.
theorem capacity_gap (r M X m l E D : Nat)
    (hD : 1 ≤ D) (hX : X ≤ r*r+l)
    (hbudget : m+l+E ≤ 2*D) (hcap : X+2*m ≤ M) :
    M+r-(M-X-2*m) ≤ (r*r+r+4)*D := by
  have hh : M+r-(M-X-2*m) = r+X+2*m := by omega
  rw [hh]
  have h1 : r+X+2*m ≤ r*r+r+4*D := by omega
  have h2 : r*r+r ≤ (r*r+r)*D := by
    simpa using Nat.mul_le_mul_left (r*r+r) hD
  rw [Nat.add_mul]
  omega

-- Arithmetic transfer: if the total weighted path contribution is W,
-- dropping a bounded exceptional population only costs a controlled error.
theorem transfer (a q p W L P : Nat)
    (h : a ≤ q) (hlower : W*a^(p+1) ≤ P+L*a^p) :
    W*q^(p+1) ≤ P+(W*(p+1)*(q-a)+L)*q^p := by
  have ha : a^p ≤ q^p := Nat.pow_le_pow_left h _
  calc
    W*q^(p+1) ≤ W*(a^(p+1)+(p+1)*(q-a)*q^p) :=
      Nat.mul_le_mul_left W (pow_gap a q p h)
    _ = W*a^(p+1)+W*(p+1)*(q-a)*q^p := by
      rw [Nat.mul_add]; ac_rfl
    _ ≤ P+L*a^p+W*(p+1)*(q-a)*q^p := Nat.add_le_add_right hlower _
    _ ≤ P+L*q^p+W*(p+1)*(q-a)*q^p :=
      Nat.add_le_add_right (Nat.add_le_add_left (Nat.mul_le_mul_left L ha) P) _
    _ = P+(W*(p+1)*(q-a)+L)*q^p := by rw [Nat.add_mul]; ac_rfl

-- An excess weighted edge forces a strict contradiction once the reference
-- capacity exceeds the coefficient of the entire deficit.
theorem final_contradiction (q p W B D C P : Nat)
    (hD : 0 < D) (hq : C < q) (hW : W = B+D)
    (hupper : P ≤ B*q^(p+1))
    (hlower : W*q^(p+1) ≤ P + C*D*q^p) : False := by
  have hp : 0 < q^p := Nat.pow_pos (by omega)
  have hd : C*D < q*D := Nat.mul_lt_mul_of_pos_right hq hD
  have hd' : C*D*q^p < q*D*q^p := Nat.mul_lt_mul_of_pos_right hd hp
  have hr : q*D*q^p = D*q^(p+1) := by rw [Nat.pow_succ]; ac_rfl
  rw [hr] at hd'
  rw [hW, Nat.add_mul] at hlower
  omega

#print axioms pow_gap
#print axioms excess_budget
#print axioms capacity_gap
#print axioms transfer
#print axioms final_contradiction
end UniformSupersat8
