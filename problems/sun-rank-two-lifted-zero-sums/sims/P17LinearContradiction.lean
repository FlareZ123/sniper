import P17AdmissibleProfile72
open P17AdmissibleProfile72

namespace P17LinearContradiction

def carrySum (c : Nat → Int) (ids : List Nat) : Int :=
  ids.foldl (fun s i => s + c i) 0

def rowResidual (c : Nat → Int) (r : Row) : Int :=
  carrySum c r.indices - (r.rhsX : Int)

def weightedResidual (c : Nat → Int) : Int :=
  rows.foldl (fun s r => s + (r.weight : Int) * rowResidual c r) 0

def coeffSumExact (t : Nat) : Nat :=
  rows.foldl (fun s r => s + r.weight * r.indices.count t) 0

def rhsSumExact : Nat :=
  rows.foldl (fun s r => s + r.weight * r.rhsX) 0

def variableTerm (c : Nat → Int) : Int :=
  (List.range 21).foldl (fun s i => s + c i * (coeffSumExact i : Int)) 0

def allRowsEq (c : Nat → Int) : Prop :=
  ∀ r ∈ rows, 17 ∣ rowResidual c r

example : rhsSumExact = 1231 := by native_decide
example : (List.range 21).all (fun i => coeffSumExact i % 17 == 0) = true := by native_decide

theorem weightedResidual_dvd (c : Nat → Int) (h : allRowsEq c) :
    17 ∣ weightedResidual c := by
  have aux : ∀ (rs : List Row) (acc : Int),
      (∀ r ∈ rs, 17 ∣ rowResidual c r) → 17 ∣ acc →
      17 ∣ rs.foldl (fun s r => s + (r.weight : Int) * rowResidual c r) acc := by
    intro rs
    induction rs with
    | nil =>
        intro acc hrows hacc
        simpa using hacc
    | cons r rs ih =>
        intro acc hrows hacc
        have hr : 17 ∣ rowResidual c r := hrows r (by simp)
        have htail : ∀ r' ∈ rs, 17 ∣ rowResidual c r' := by
          intro r' hmem
          exact hrows r' (by simp [hmem])
        have hacc' : 17 ∣ acc + (r.weight : Int) * rowResidual c r :=
          dvd_add hacc (dvd_mul_of_dvd_right hr _)
        exact ih (acc + (r.weight : Int) * rowResidual c r) htail hacc'
  exact aux rows 0 h (by norm_num)

theorem variableTerm_dvd (c : Nat → Int) : 17 ∣ variableTerm c := by
  have aux : ∀ (is : List Nat) (acc : Int),
      (∀ i ∈ is, 17 ∣ (coeffSumExact i : Int)) → 17 ∣ acc →
      17 ∣ is.foldl (fun s i => s + c i * (coeffSumExact i : Int)) acc := by
    intro is
    induction is with
    | nil =>
        intro acc hcoeff hacc
        simpa using hacc
    | cons i is ih =>
        intro acc hcoeff hacc
        have hi : 17 ∣ (coeffSumExact i : Int) := hcoeff i (by simp)
        have htail : ∀ j ∈ is, 17 ∣ (coeffSumExact j : Int) := by
          intro j hmem
          exact hcoeff j (by simp [hmem])
        have hacc' : 17 ∣ acc + c i * (coeffSumExact i : Int) :=
          dvd_add hacc (dvd_mul_of_dvd_right hi _)
        exact ih (acc + c i * (coeffSumExact i : Int)) htail hacc'
  have hall : (List.range 21).all (fun i => coeffSumExact i % 17 == 0) = true := by
    native_decide
  have hcoeff : ∀ i ∈ List.range 21, 17 ∣ (coeffSumExact i : Int) := by
    intro i hi
    have hmod : coeffSumExact i % 17 = 0 := by
      have hall' := (List.all_eq_true.mp hall) i hi
      simpa using hall'
    omega
  exact aux (List.range 21) 0 hcoeff (by norm_num)

theorem weightedResidual_eq (c : Nat → Int) :
    weightedResidual c = variableTerm c - (rhsSumExact : Int) := by
  simp [weightedResidual, rowResidual, carrySum, variableTerm, coeffSumExact,
    rhsSumExact, rows]
  omega

theorem noCarrySolution (c : Nat → Int) (h : allRowsEq c) : False := by
  have hw : 17 ∣ weightedResidual c := weightedResidual_dvd c h
  have hv : 17 ∣ variableTerm c := variableTerm_dvd c
  rw [weightedResidual_eq] at hw
  have h1231 : 17 ∣ (1231 : Int) := by
    have := dvd_sub hv hw
    simpa [rhsSumExact, rows] using this
  norm_num at h1231

#print axioms noCarrySolution
end P17LinearContradiction
