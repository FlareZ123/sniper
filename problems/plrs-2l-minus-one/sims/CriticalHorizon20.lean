import Std

set_option maxHeartbeats 0
namespace CriticalHorizon20

-- All natural parameters. k is any dyadic ceiling for d+1.
theorem tail_scale (d k : Nat) (hk : d+1 ≤ 2^k) :
    (d+1)*2^d*16 ≤ 2^(d+k+4) := by
  have h := Nat.mul_le_mul_right (2^d*16) hk
  rw [Nat.pow_add, Nat.pow_add]
  have h16 : (2:Nat)^4=16 := by decide
  rw [h16]
  grind

-- The exact absolute value gate for |S_L(z)| at a small-modulus root.
theorem schinzel_gate : ((7 : Rat)/8)^4 > 1/2 ∧
    ((1 : Rat)-7/8)/2 = 1/16 := by decide +kernel

-- If q leading poles each have multiplicity at least s+1, the
-- root-degree budget is q*(s+1) <= d.  At K=4d the polynomial
-- value-count lower bound is strictly greater than the mean upper bound.
theorem repeated_pole_gate (d p q s : Nat) (hd : 1 ≤ d)
    (hp : 1 ≤ p) (hq : 1 ≤ q) (hs : 1 ≤ s)
    (hdeg : q*(s+1) ≤ d) :
    let K := 4*d
    p*K*(K-s) > 2*q*s*(p*K+d) := by
  dsimp
  have hqs : q*s ≤ d := by
    have he : q*(s+1)=q*s+q := by simp [Nat.mul_add]
    omega
  have hs' : s ≤ d := by
    have := Nat.le_mul_of_pos_left (s+1) hq
    omega
  have h1 : 3*d ≤ 4*d-s := by omega
  have h2 : p*(4*d) ≥ 4*d := Nat.le_mul_of_pos_left _ hp
  have h3 : 2*(p*(4*d)+d) < p*(4*d)*3 := by omega
  have h4 : 2*q*s ≤ 2*d := by
    rw [Nat.mul_assoc]
    exact Nat.mul_le_mul_left 2 hqs
  calc
    2*q*s*(p*(4*d)+d) ≤ 2*d*(p*(4*d)+d) := Nat.mul_le_mul_right _ h4
    _ = d*(2*(p*(4*d)+d)) := by grind
    _ < d*(p*(4*d)*3) := Nat.mul_lt_mul_of_pos_left h3 hd
    _ = p*(4*d)*(3*d) := by grind
    _ ≤ p*(4*d)*(4*d-s) := Nat.mul_le_mul_left _ h1

-- Exact remainder term when K values are divided into blocks of s
-- equal entries: 2s times the minimum sum exceeds K(K-s).
theorem polynomial_count_identity (a r s : Nat) (hr : r ≤ s) :
    let K := a*s+r
    s*s*a*(a-1)+2*s*a*r ≥ K*(K-s) := by
  dsimp
  by_cases ha : a=0
  · subst a
    simp [Nat.sub_eq_zero_of_le hr]
  · have ha' : 1 ≤ a := by omega
    obtain ⟨b,hb⟩ : ∃ b, a=b+1 := ⟨a-1, by omega⟩
    subst a
    have hK : s ≤ (b+1)*s+r := by
      rw [Nat.add_mul, Nat.one_mul]
      omega
    have he : (b+1)*s+r-s=b*s+r := by
      rw [Nat.add_mul, Nat.one_mul]
      omega
    rw [he]
    have he' : b+1-1=b := by omega
    rw [he']
    have hm := Nat.mul_le_mul_left r hr
    grind

#print axioms tail_scale
#print axioms schinzel_gate
#print axioms repeated_pole_gate
#print axioms polynomial_count_identity
end CriticalHorizon20
