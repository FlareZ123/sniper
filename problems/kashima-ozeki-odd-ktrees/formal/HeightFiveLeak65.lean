import Std
namespace HeightFiveLeak65

-- The leaf representatives at each occupied face are bounded by U.
theorem sum_pow_le (ds : List Nat) (u : Nat) (hu : ∀ d ∈ ds, d ≤ u) :
    (ds.map (fun d => 2^d)).sum ≤ ds.length * 2^u := by
  induction ds with
  | nil => simp
  | cons d ds ih =>
    have hd : d ≤ u := hu d (by simp)
    have hb : 2^d ≤ 2^u := Nat.pow_le_pow_right (by decide : 0 < 2) hd
    have ht : ∀ j ∈ ds, j ≤ u := by
      intro j hj; exact hu j (by simp [hj])
    have hi := ih ht
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

-- A nonrobust height-three branch satisfies the displayed necessary inequality.
-- For the newly covered k range, a crude bound already supplies many witnesses.
theorem witnesses_28_33 (k r h : Nat) (hk : 28 ≤ k ∧ k ≤ 33)
    (hr : r ≤ 5) (hh : h ≤ k-r)
    (cover : 2^h ≤ 1+k-r+h+r*32) : 4 ≤ k-r-h := by
  by_cases h8 : 8 ≤ h
  · have he : 256 ≤ 2^h := Nat.pow_le_pow_right (by decide : 0 < 2) h8
    omega
  · omega

-- Form of the arithmetic bridge used in the proof, with actual face occupancies.
theorem witnesses_from_distribution (k h : Nat) (ds : List Nat)
    (hk : 28 ≤ k ∧ k ≤ 33) (hr : ds.length ≤ 5)
    (hh : h ≤ k-ds.length) (hu : ∀ d ∈ ds, d ≤ 5)
    (cover : 2^h ≤ 1+k-ds.length+h+(ds.map (fun d => 2^d)).sum) :
    4 ≤ k-ds.length-h := by
  apply witnesses_28_33 k ds.length h hk hr hh
  have hs := sum_pow_le ds 5 hu
  change (ds.map (fun d => 2^d)).sum ≤ ds.length * 32 at hs
  omega

-- Natural-number Bernoulli inequality, used to compensate one inactive
-- face bit by one selected visible representative in every represented branch.
theorem bernoulli_mul (b n : Nat) : b * (b+1)^n ≥ (b+n)*b^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.pow_succ, Nat.pow_succ]
    calc
      (b+(n+1))*(b^n*b) = ((b+n+1)*b)*b^n := by
        rw [← Nat.add_assoc]
        ac_rfl
      _ ≤ ((b+n)*(b+1))*b^n := by
        apply Nat.mul_le_mul_right
        simp only [Nat.mul_add, Nat.one_mul, Nat.add_mul, Nat.mul_one]
        omega
      _ = ((b+n)*b^n)*(b+1) := by ac_rfl
      _ ≤ (b * (b+1)^n) * (b+1) := Nat.mul_le_mul_right _ ih
      _ = b * ((b+1)^n * (b+1)) := by rw [Nat.mul_assoc]

theorem compensate (b : Nat) (hb : 0 < b) : 2*b^b ≤ (b+1)^b := by
  have h := bernoulli_mul b b
  have h' : b*(2*b^b) ≤ b*(b+1)^b := by
    simpa [Nat.two_mul, Nat.add_mul, Nat.mul_add] using h
  exact Nat.le_of_mul_le_mul_left h' hb

#print axioms bernoulli_mul
#print axioms compensate
#print axioms sum_pow_le
#print axioms witnesses_28_33
#print axioms witnesses_from_distribution
end HeightFiveLeak65
