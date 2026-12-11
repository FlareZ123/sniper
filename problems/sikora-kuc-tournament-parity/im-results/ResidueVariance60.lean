import Std

namespace ResidueVariance60

def fact : Nat -> Nat
  | 0 => 1
  | n+1 => (n+1) * fact n

def stride (n : Nat) : Nat := (n+1)*(n+2)*(n+3)*(n+4)

theorem fact_pos (n : Nat) : 0 < fact n := by
  induction n with
  | zero => decide
  | succ n ih => exact Nat.mul_pos (Nat.succ_pos n) ih

theorem fact_stride (n : Nat) : fact (n+4) = stride n * fact n := by
  simp [fact, stride, Nat.mul_assoc, Nat.mul_left_comm]

theorem stride_mono (n m : Nat) (h : n ≤ m) : stride n ≤ stride m := by
  unfold stride
  exact Nat.mul_le_mul (Nat.mul_le_mul (Nat.mul_le_mul (by omega) (by omega)) (by omega)) (by omega)

/-- Cross-multiplied log-concavity of a Poisson mass restricted to one
    residue class modulo four (the common power of the rate cancels). -/
theorem factorial_stride_logconcave (n : Nat) :
    fact (n+4) * fact (n+4) ≤ fact n * fact (n+8) := by
  have h := fact_stride (n+4)
  change fact (n+8) = stride (n+4) * fact (n+4) at h
  rw [h]
  calc
    fact (n+4) * fact (n+4) = stride n * fact n * fact (n+4) :=
      congrArg (fun z => z * fact (n+4)) (fact_stride n)
    _ ≤ stride (n+4) * fact n * fact (n+4) :=
      Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (stride_mono n (n+4) (by omega)))
    _ = fact n * (stride (n+4) * fact (n+4)) := by ac_rfl

def tilt (r : Nat) : Nat := if r=0 then 1 else 2

theorem tilt_pos (r : Nat) : 0 < tilt r := by
  unfold tilt; split <;> decide

theorem tilt_le_two (r : Nat) : tilt r ≤ 2 := by
  unfold tilt; split <;> decide

/-- Empty samples get weight one, nonempty samples weight two. The
    exceptional first weight preserves the stride-four log-concavity. -/
theorem tilted_stride_logconcave (r : Nat) :
    tilt r * tilt (r+8) * (fact (r+4) * fact (r+4)) ≤
      tilt (r+4) * tilt (r+4) * (fact r * fact (r+8)) := by
  have h4 : r+4 ≠ 0 := by omega
  have h8 : r+8 ≠ 0 := by omega
  have ha : tilt r * 2 ≤ 2*2 := Nat.mul_le_mul_right _ (tilt_le_two r)
  simpa only [tilt,h4,h8,ite_false] using
    Nat.mul_le_mul ha (factorial_stride_logconcave r)

/-- Bound the first stride-four denominator uniformly for residues 0,...,3. -/
theorem residue_stride_le (r : Nat) (h : r<4) : stride r ≤ 840 := by
  have hr : r≤3 := by omega
  exact Nat.le_trans (stride_mono r 3 hr) (by decide)

/-- In a list of scaled module masses, the combined mass of entries
    below threshold t is at most number-of-modules times t. -/
def smallMass (t : Nat) : List Nat -> Nat
  | [] => 0
  | x::xs => (if x<t then x else 0)+smallMass t xs

theorem smallMass_le (t : Nat) (xs : List Nat) : smallMass t xs ≤ xs.length * t := by
  induction xs with
  | nil => simp [smallMass]
  | cons x xs ih =>
    have h : (if x<t then x else 0) ≤ t := by split <;> omega
    simp only [smallMass,List.length_cons,Nat.succ_mul]
    omega

def bigMass (t : Nat) : List Nat -> Nat
  | [] => 0
  | x::xs => (if x<t then 0 else x)+bigMass t xs

theorem mass_partition (t : Nat) (xs : List Nat) :
    smallMass t xs + bigMass t xs = xs.sum := by
  induction xs with
  | nil => simp [smallMass,bigMass]
  | cons x xs ih =>
    simp only [smallMass,bigMass,List.sum_cons]
    by_cases h : x<t <;> simp [h] <;> omega

theorem bigMass_lower (t : Nat) (xs : List Nat) :
    xs.sum - xs.length*t ≤ bigMass t xs := by
  have h := smallMass_le t xs
  have hp := mass_partition t xs
  omega

#print axioms fact_pos
#print axioms fact_stride
#print axioms stride_mono
#print axioms factorial_stride_logconcave
#print axioms tilt_pos
#print axioms tilt_le_two
#print axioms tilted_stride_logconcave
#print axioms residue_stride_le
#print axioms smallMass_le
#print axioms mass_partition
#print axioms bigMass_lower

end ResidueVariance60
