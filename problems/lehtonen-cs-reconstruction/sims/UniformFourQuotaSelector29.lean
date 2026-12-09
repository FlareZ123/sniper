import Std

namespace UniformFourQuotaSelector29

-- The exact one-coordinate cap for a quota loss budget, all b >= 1.
theorem quotaCap (b r z p : Nat) (hb : 1 ≤ b) :
    z ≤ (r+(b-1)*z)/b + p ↔ z ≤ r+b*p := by
  have hb' : 0 < b := by omega
  by_cases hp : z ≤ p
  · have hm := Nat.mul_le_mul_right p hb
    simp only [Nat.one_mul] at hm
    constructor
    · intro _
      exact Nat.le_trans hp (Nat.le_trans hm (Nat.le_add_left _ _))
    · intro _
      exact Nat.le_trans hp (Nat.le_add_left _ _)
  · have hz : p ≤ z := by omega
    have hbz : z ≤ b*z := by
      simpa only [Nat.one_mul] using Nat.mul_le_mul_right z hb
    have hbp : b*p ≤ b*z := Nat.mul_le_mul_left b hz
    have h1 : (z-p)*b = b*z-b*p := by
      rw [Nat.mul_sub_right_distrib, Nat.mul_comm z b, Nat.mul_comm p b]
    have h2 : (b-1)*z = b*z-z := by rw [Nat.mul_sub_right_distrib, Nat.one_mul]
    constructor
    · intro h
      have hd : z-p ≤ (r+(b-1)*z)/b := by omega
      have hm := (Nat.le_div_iff_mul_le hb').mp hd
      rw [h1,h2] at hm
      omega
    · intro h
      have hm : (z-p)*b ≤ r+(b-1)*z := by rw [h1,h2]; omega
      have hd := (Nat.le_div_iff_mul_le hb').mpr hm
      omega

-- Residual quota after reserving a b-block and a distinct unit.
theorem reserveFour (a c : Nat) (ha : 4 ≤ a) (hc : 0 < c) :
    (a-4)/4+(c-1)/4 + 1 + (if c%4=0 then 1 else 0) = a/4+c/4 := by
  split <;> omega

-- A positive-remainder recipient gains one; a maximal-remainder donor keeps quota.
theorem moveFour (a c : Nat) (ha : 4 ≤ a) (hc : 0 < c%4) :
    (a-3)/4+(c+3)/4 = a/4+c/4+(if a%4=3 then 1 else 0) := by
  split <;> omega

private theorem zeroProduct (p a : Nat) (hp : 0 < p) (h : p*a=0) : a=0 := by
  rcases Nat.mul_eq_zero.mp h with h | h <;> omega

-- s=1: the second row has all six possible residual variables with positive
-- coefficients; the third row has no other residual variable.
theorem selectorOne (D u a b c d e f pa pb pc pd pe pf qa qb qc qd qe qf : Nat)
    (hD : 0<D) (hpa : 0<pa) (hpb : 0<pb) (hpc : 0<pc)
    (hpd : 0<pd) (hpe : 0<pe) (hpf : 0<pf)
    (r0 : u=D) (r1 : u+pa*a+pb*b+pc*c+pd*d+pe*e+pf*f=D)
    (r2 : qa*a+qb*b+qc*c+qd*d+qe*e+qf*f=D) : False := by
  have ha := zeroProduct pa a hpa (by omega)
  have hb := zeroProduct pb b hpb (by omega)
  have hc := zeroProduct pc c hpc (by omega)
  have hd := zeroProduct pd d hpd (by omega)
  have he := zeroProduct pe e hpe (by omega)
  have hf := zeroProduct pf f hpf (by omega)
  simp [ha,hb,hc,hd,he,hf] at r2
  omega

-- s=2: subtract row (0,1,4,4;1) from (0,3,3,3;1).
theorem selectorTwo (D u v a b c d e pa pb pc pd pe qa qb qc qd qe : Nat)
    (hD : 0<D) (hpa : 2<pa) (hpb : 0<pb) (hpc : 0<pc)
    (hpd : 0<pd) (hpe : 0<pe)
    (r0 : u+2*a+v=D) (r1 : u+pa*a+pb*b+v+pc*c+pd*d+pe*e=D)
    (r2 : qa*a+qb*b+qc*c+qd*d+qe*e=D) : False := by
  have hdiff : pa*a = 2*a+(pa-2)*a := by
    rw [← Nat.add_mul]
    congr 1
    omega
  have ha := zeroProduct (pa-2) a (by omega) (by omega)
  have hb := zeroProduct pb b hpb (by omega)
  have hc := zeroProduct pc c hpc (by omega)
  have hd := zeroProduct pd d hpd (by omega)
  have he := zeroProduct pe e hpe (by omega)
  simp [ha,hb,hc,hd,he] at r2
  omega

-- s=3: row (0,0,3,3;1) dominates (0,2,2,2;1); then the two
-- residual equations force 3a=D and 3(m-4)a <= D.
theorem selectorThree (m D u v a b c d e f pc qb qc rb rc : Nat)
    (hm : 6≤m) (hD : 0<D) (hpc : 3*(m-1)<pc)
    (r0 : v+(m-1)*d+e+3*(m-1)*c=D)
    (r1 : v+2*(m-1)*b+2*(m-1)*d+2*e+pc*c+(m-1)*f=D)
    (r2 : 3*a+qb*b+qc*c=D)
    (r3 : u+3*(m-4)*a+rb*b+rc*c=D) : False := by
  have hdiff : pc*c = 3*(m-1)*c+(pc-3*(m-1))*c := by
    rw [← Nat.add_mul]
    congr 1
    omega
  have hdbl : 2*(m-1)*d = (m-1)*d+(m-1)*d := by
    rw [← Nat.add_mul, ← Nat.two_mul]
  have hb := zeroProduct (2*(m-1)) b (by omega) (by omega)
  have hc := zeroProduct (pc-3*(m-1)) c (by omega) (by omega)
  have hd := zeroProduct (m-1) d (by omega) (by omega)
  have he : e=0 := by omega
  have hf := zeroProduct (m-1) f (by omega) (by omega)
  simp [hb,hc] at r2 r3
  have hma : 6 ≤ 3*(m-4) := by omega
  have hm6 := Nat.mul_le_mul_right a hma
  omega

#print axioms quotaCap
#print axioms reserveFour
#print axioms moveFour
#print axioms selectorOne
#print axioms selectorTwo
#print axioms selectorThree

end UniformFourQuotaSelector29
