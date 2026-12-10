import Std

/-! Arithmetic checks for the projective-incidence and unique-cubic
bounds. The geometry and truncated-ring proofs are in the manuscript. -/

theorem aggregate_p5 (B S : Int)
    (hB : B ≤ 3) (hS : S ≤ 3)
    (h : 4 * 31 * (25 * (13 + 4 * B) - 624) + 5 * 31 * S ≥ 4 * 156) : False := by
  omega

theorem aggregate_gap (p dPow B S : Int)
    (hp : p ≥ 5) (hd : dPow ≥ 5)
    (hB : B ≤ p - 3) (hS : S ≤ 3*dPow)
    (h : dPow * (p*p) - 1 - S ≤ dPow * (4*p-7 + (p-1)*B)) : False := by
  have h1 : 0 ≤ p-1 := by omega
  have h2 := Int.mul_le_mul_of_nonneg_left hB h1
  have h3 : 4*p-7+(p-1)*(p-3)=p*p-4 := by
    simp only [Int.mul_sub, Int.sub_mul, Int.one_mul]
    omega
  have h4 : 4*p-7+(p-1)*B ≤ p*p-4 := by omega
  have h5 := Int.mul_le_mul_of_nonneg_left h4 (show 0 ≤ dPow by omega)
  rw [Int.mul_sub] at h5
  omega

theorem majority_budget (p B k r : Nat)
    (hp : p-1 ≤ B) (hk : 1 ≤ k)
    (hr : r = B-(p-1)) (h : B ≤ k*r) : p-1 ≤ (k-1)*r := by
  have hsum : B = (p-1)+r := by omega
  have hprod : k*r = (k-1)*r+r := by
    have hh : k = (k-1)+1 := by omega
    calc
      k*r = ((k-1)+1)*r := congrArg (fun x : Nat => x*r) hh
      _ = (k-1)*r+r := by simp [Nat.add_mul]
  omega

theorem twelve_type_budget (p B : Nat)
    (hp : p-1 ≤ B) (h : B ≤ 12*(B-(p-1))) : p-1 ≤ 11*(B-(p-1)) := by
  exact majority_budget p B 12 (B-(p-1)) hp (by decide) rfl h

theorem equality_large_prime (p : Nat) (hp : 13 ≤ p)
    (h : p ≤ 12) : False := by omega

theorem saturation_factors (p B outside : Nat)
    (h : p-1 ≤ outside) (h2 : outside ≤ B) : p-1 ≤ B := by omega

#print axioms aggregate_p5
#print axioms aggregate_gap
#print axioms majority_budget
#print axioms twelve_type_budget
#print axioms equality_large_prime
#print axioms saturation_factors
