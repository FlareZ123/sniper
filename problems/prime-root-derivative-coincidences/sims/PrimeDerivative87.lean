import Std

namespace PrimeDerivative87

def floorDiv (a d : Int) : Int := a / d
def ceilDiv (a d : Int) : Int := -((-a) / d)

theorem floor_bound (a d : Int) (hd : 0 < d) : floorDiv a d * d ≤ a := by
  exact Int.ediv_mul_le a (by omega)

theorem ceil_bound (a d : Int) (hd : 0 < d) : a ≤ ceilDiv a d * d := by
  have h := floor_bound (-a) d hd
  unfold floorDiv at h
  unfold ceilDiv
  rw [Int.neg_mul]
  omega

-- The C++ truncating quotient/remainder correction gives the Euclidean floor.
theorem trunc_floor (a d q r : Int) (hd : 0 < d) (he : q*d+r=a)
    (hrl : -d < r) (hrh : r < d) :
    floorDiv a d = q - (if r < 0 then 1 else 0) := by
  unfold floorDiv
  by_cases h : r < 0
  · simp only [if_pos h]
    have he' : (r+d)+d*(q-1)=a := by
      rw [Int.mul_sub, Int.mul_one, Int.mul_comm d q]
      omega
    exact ((Int.ediv_emod_unique hd).mpr ⟨he', by omega, by omega⟩).1
  · simp only [if_neg h, Int.sub_zero]
    have he' : r+d*q=a := by rw [Int.mul_comm d q, Int.add_comm]; exact he
    exact ((Int.ediv_emod_unique hd).mpr ⟨he', by omega, hrh⟩).1

-- A rational interval is represented by a numerator and a positive common
-- denominator Q. Bounds refer to the already fixed-point-scaled numerator.
theorem positive_update (a b Q d l u L U : Int) (hQ : 0 < Q) (hd : 0 < d)
    (ha : l*Q ≤ a) (ha' : a ≤ u*Q) (hb : L*Q ≤ b) (hb' : b ≤ U*Q) :
    (l + floorDiv L d)*(Q*d) ≤ a*d+b ∧
      a*d+b ≤ (u + ceilDiv U d)*(Q*d) := by
  have h1 := Int.mul_le_mul_of_nonneg_right ha (Int.le_of_lt hd)
  have h2 := Int.mul_le_mul_of_nonneg_right ha' (Int.le_of_lt hd)
  have h3 := Int.mul_le_mul_of_nonneg_right (floor_bound L d hd) (Int.le_of_lt hQ)
  have h4 := Int.mul_le_mul_of_nonneg_right (ceil_bound U d hd) (Int.le_of_lt hQ)
  rw [Int.mul_assoc, Int.mul_comm d Q] at h3 h4
  rw [Int.mul_assoc] at h1 h2
  simp only [Int.add_mul]
  omega

theorem negative_update (a b Q d l u L U : Int) (hQ : 0 < Q) (hd : 0 < d)
    (ha : l*Q ≤ a) (ha' : a ≤ u*Q) (hb : L*Q ≤ b) (hb' : b ≤ U*Q) :
    (l - ceilDiv U d)*(Q*d) ≤ a*d-b ∧
      a*d-b ≤ (u - floorDiv L d)*(Q*d) := by
  have h1 := Int.mul_le_mul_of_nonneg_right ha (Int.le_of_lt hd)
  have h2 := Int.mul_le_mul_of_nonneg_right ha' (Int.le_of_lt hd)
  have h3 := Int.mul_le_mul_of_nonneg_right (floor_bound L d hd) (Int.le_of_lt hQ)
  have h4 := Int.mul_le_mul_of_nonneg_right (ceil_bound U d hd) (Int.le_of_lt hQ)
  rw [Int.mul_assoc, Int.mul_comm d Q] at h3 h4
  rw [Int.mul_assoc] at h1 h2
  simp only [Int.sub_mul]
  omega

theorem positive_cert (a Q l : Int) (hQ : 0 < Q) (hl : 0 < l) (h : l*Q ≤ a) : 0 < a := by
  exact Int.lt_of_lt_of_le (Int.mul_pos hl hQ) h

theorem negative_cert (a Q u : Int) (hQ : 0 < Q) (hu : u < 0) (h : a ≤ u*Q) : a < 0 := by
  have hm := Int.mul_lt_mul_of_pos_right hu hQ
  simp only [Int.zero_mul] at hm
  exact Int.lt_of_le_of_lt h hm

def tailStep (d : Int) (a : Nat → Int) : Nat → Int
  | 0 => d*a 0
  | r+1 => d*a (r+1) + a r

def tailSteps (ds : List Int) (a : Nat → Int) : Nat → Int :=
  ds.foldl (fun x d => tailStep d x) a

theorem positive_step (d : Int) (a : Nat → Int) (R : Nat) (hd : 0 < d)
    (ha : ∀ r ≤ R, 0 < a r) : ∀ r ≤ R, 0 < tailStep d a r := by
  intro r hr
  cases r with
  | zero => exact Int.mul_pos hd (ha 0 hr)
  | succ k =>
    have h1 := Int.mul_pos hd (ha (k+1) hr)
    have h2 := ha k (by omega)
    simp only [tailStep]
    omega

theorem positive_tail (ds : List Int) (a : Nat → Int) (R : Nat)
    (hd : ∀ d ∈ ds, 0 < d) (ha : ∀ r ≤ R, 0 < a r) :
    ∀ r ≤ R, 0 < tailSteps ds a r := by
  induction ds generalizing a with
  | nil => exact ha
  | cons d ds ih =>
    have hpos : 0 < d := hd d (by simp)
    have hrest : ∀ d' ∈ ds, 0 < d' := by
      intro d' hm; exact hd d' (by simp [hm])
    exact ih (tailStep d a) hrest (positive_step d a R hpos ha)

#print axioms floor_bound
#print axioms ceil_bound
#print axioms trunc_floor
#print axioms positive_update
#print axioms negative_update
#print axioms positive_cert
#print axioms negative_cert
#print axioms positive_step
#print axioms positive_tail

end PrimeDerivative87
