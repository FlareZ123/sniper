import Std
namespace RatioLift67

-- A certificate for the change of a weighted carry under one lifted multiplier.
theorem carry_step (b beta c : Int) (hc : c = 1-beta) :
  -2*beta*b-b*(b-1)+2*b-4*c*b = -b*b-b+2*beta*b := by
  subst c
  grind

-- Summing over the lower unit residues: the analytic bridge supplies the three
-- modular moments and the sum of the step certificates. This checks the
-- division-free elimination yielding the nonzero 1/16 variation.
theorem carry_sum (p B B2 H D : Int)
    (hB : p ∣ B) (hB2 : p ∣ B2) (hH : p ∣ 8*H-1)
    (hD : p ∣ 4*D+B2+B-2*H) : p ∣ 16*D-1 := by
  have h1 := Int.dvd_mul_of_dvd_right (b := (4 : Int)) hD
  have h2 := Int.dvd_mul_of_dvd_right (b := (4 : Int)) (Int.dvd_add hB2 hB)
  have h3 := Int.dvd_add (Int.dvd_sub h1 h2) hH
  have heq : 4*(4*D+B2+B-2*H)-4*(B2+B)+(8*H-1)=16*D-1 := by grind
  exact heq ▸ h3

-- The endpoint corrections are independent of the two multipliers, so
-- A1-A0 = q*D modulo p where D is the weighted carry difference.
theorem force_digit (p q A0 A1 D : Int)
    (h0 : p ∣ A0) (h1 : p ∣ A1) (hD : p ∣ 16*D-1)
    (hstep : p ∣ A1-A0-q*D) : p ∣ q := by
  have h := Int.dvd_sub (Int.dvd_sub h1 h0) hstep
  have heq : (A1-A0)-(A1-A0-q*D)=q*D := by grind
  have hqD : p ∣ q*D := heq ▸ h
  have hA := Int.dvd_mul_of_dvd_right (b := (16 : Int)) hqD
  have hB := Int.dvd_mul_of_dvd_right (b := q) hD
  have heq2 : 16*(q*D)-q*(16*D-1)=q := by grind
  exact heq2 ▸ Int.dvd_sub hA hB

theorem lift_modulus (p h k e q : Int) (hk : k = q*h+e)
    (hq : p ∣ q) : p*h ∣ k-e := by
  obtain ⟨z,hz⟩ := hq
  refine ⟨z, ?_⟩
  grind

theorem terminal (n k e : Int) (_hn : 0 < n) (hk0 : 2 ≤ k) (hk1 : k ≤ n-4)
    (he0 : -3 ≤ e) (he1 : e ≤ 1) (h : n ∣ k-e) : False := by
  have hl : 0 ≤ k-e := by omega
  have hu : k-e < n := by omega
  have hz : (k-e)%n = 0 := Int.emod_eq_zero_of_dvd h
  rw [Int.emod_eq_of_lt hl hu] at hz
  omega

-- Triangular counts: the exact number of choices of j for a given t,u is
-- constant modulo p when the lift modulus h is a multiple of p*m.
theorem slack_shift (p m K S Q T : Int) (hm : 0 < m) :
  (K-S-m*p*Q*T)/m = (K-S)/m-p*Q*T := by
  have h := Int.sub_ediv_of_dvd (a := K-S) (b := m*p*Q*T) (c := m) (by
    refine ⟨p*Q*T,?_⟩; grind)
  have heq : (m*p*Q*T)/m = p*Q*T := by
    have hprod : m*p*Q*T = (p*Q*T)*m := by grind
    rw [hprod, Int.mul_ediv_cancel _ (by omega : m ≠ 0)]
  rw [heq] at h
  exact h

#print axioms carry_step
#print axioms carry_sum
#print axioms force_digit
#print axioms lift_modulus
#print axioms terminal
#print axioms slack_shift
end RatioLift67
