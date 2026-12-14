import Std
set_option warningAsError true
set_option maxHeartbeats 0

/--
A rank-carry replaces two leaves of rank j-1 by one leaf of rank j.
The binary weight at the distinguished bias is preserved.
-/
def coinMass (xs : List Nat) : Nat := (xs.map (fun a => 2^a)).sum

theorem binary_carry_mass (pre suf : List Nat) (j : Nat) (hj : 0 < j) :
    coinMass (pre ++ [j-1, j-1] ++ suf) =
      coinMass (pre ++ [j] ++ suf) := by
  have hpow : 2^j = 2 * 2^(j-1) := by
    have hj' : j - 1 + 1 = j := Nat.sub_add_cancel (by omega)
    rw [← hj', Nat.pow_succ]
    simp [Nat.mul_comm]
  simp [coinMass, List.map_append, List.sum_append]
  rw [← Nat.add_assoc, ← Nat.two_mul (2^(j-1)), hpow]

/-- Every upward rank-carry reduces the number of codeword-orbits by one. -/
theorem binary_carry_count (pre suf : List Nat) (j : Nat) :
    (pre ++ [j-1, j-1] ++ suf).length =
      (pre ++ [j] ++ suf).length + 1 := by
  simp [List.length_append] <;> omega

/--
Exact all-bias drift of one rank-carry.  Here q=m/n, so the common
positive denominator n^k is suppressed.  The factor 3m-2n changes sign
at q=2/3.
-/
theorem rational_tilt_factor (m n : Int) (k j : Nat)
    (hj : 0 < j) (hjk : j ≤ k) :
    m^j * (n-m)^(k-j) - 2*m^(j-1)*(n-m)^(k-j+1) =
      m^(j-1)*(n-m)^(k-j)*(3*m-2*n) := by
  have hj' : j - 1 + 1 = j := Nat.sub_add_cancel (by omega)
  have hlin : m - 2*(n-m) = 3*m-2*n := by omega
  rw [← hj', Int.pow_succ, Int.pow_succ]
  have hsub : k - (j - 1 + 1) = k-j := by omega
  rw [hsub]
  let X := m^(j-1) * (n-m)^(k-j)
  calc
    (m^(j-1) * m) * (n-m)^(k-j) - 2*m^(j-1)*((n-m)^(k-j)*(n-m))
        = X * m - 2 * X * (n-m) := by
          simp [X, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
    _ = X * m - X * (2*(n-m)) := by
          congr 1
          calc
            2 * X * (n-m) = (2*X)*(n-m) := rfl
            _ = (X*2)*(n-m) := by rw [Int.mul_comm 2 X]
            _ = X*(2*(n-m)) := by rw [Int.mul_assoc]
    _ = X * (m - 2*(n-m)) := by rw [← Int.mul_sub]
    _ = X * (3*m-2*n) := by rw [hlin]
    _ = m^(j-1)*(n-m)^(k-j)*(3*m-2*n) := by rfl

theorem rational_tilt_nonpos (m n : Int) (k j : Nat)
    (hj : 0 < j) (hjk : j ≤ k) (hm : 0 ≤ m) (hmn : m ≤ n)
    (h : 3*m ≤ 2*n) :
    m^j * (n-m)^(k-j) - 2*m^(j-1)*(n-m)^(k-j+1) ≤ 0 := by
  rw [rational_tilt_factor m n k j hj hjk]
  have hX : 0 ≤ m^(j-1) * (n-m)^(k-j) := by
    apply Int.mul_nonneg
    · exact Int.pow_nonneg hm
    · exact Int.pow_nonneg (by omega)
  have hY : 3*m-2*n ≤ 0 := by omega
  exact Int.mul_nonpos_of_nonneg_of_nonpos hX hY

theorem rational_tilt_nonneg (m n : Int) (k j : Nat)
    (hj : 0 < j) (hjk : j ≤ k) (hm : 0 ≤ m) (hmn : m ≤ n)
    (h : 2*n ≤ 3*m) :
    0 ≤ m^j * (n-m)^(k-j) - 2*m^(j-1)*(n-m)^(k-j+1) := by
  rw [rational_tilt_factor m n k j hj hjk]
  have hX : 0 ≤ m^(j-1) * (n-m)^(k-j) := by
    apply Int.mul_nonneg
    · exact Int.pow_nonneg hm
    · exact Int.pow_nonneg (by omega)
  have hY : 0 ≤ 3*m-2*n := by omega
  exact Int.mul_nonneg hX hY

/-- Two length-2 rank-one words and one length-2 rank-two word
have the same distinguished (2/3,1/3)-weight. -/
example : 2^1 + 2^1 = 2^2 := by decide

/-- At q=1/2 the rank-carry drift is negative (common denominator 4). -/
example : (1:Int)^2 * (2-1)^0 - 2*1^1*(2-1)^1 = -1 := by decide

/-- At q=3/4 the rank-carry drift is positive (common denominator 16). -/
example : (3:Int)^2 * (4-3)^0 - 2*3^1*(4-3)^1 = 3 := by decide

inductive ValidRanks (k : Nat) : List Nat → Prop where
  | nil : ValidRanks k []
  | cons {j : Nat} {js : List Nat} :
      0 < j → j ≤ k → ValidRanks k js → ValidRanks k (j :: js)

def carryFactor (m n : Int) (k j : Nat) : Int :=
  m^(j-1) * (n-m)^(k-j)

def carryPotential (m n : Int) (k : Nat) (js : List Nat) : Int :=
  (js.map (carryFactor m n k)).sum

theorem carryFactor_nonneg (m n : Int) (k j : Nat)
    (hm : 0 ≤ m) (hmn : m ≤ n) :
    0 ≤ carryFactor m n k j := by
  apply Int.mul_nonneg
  · exact Int.pow_nonneg hm
  · exact Int.pow_nonneg (by omega)

theorem carryPotential_nonneg (m n : Int) (k : Nat) (js : List Nat)
    (hm : 0 ≤ m) (hmn : m ≤ n) (hjs : ValidRanks k js) :
    0 ≤ carryPotential m n k js := by
  induction hjs with
  | nil => simp [carryPotential]
  | @cons j js hj hjk htail ih =>
      simp [carryPotential]
      exact Int.add_nonneg (carryFactor_nonneg m n k j hm hmn) ih

def totalCarryDrift (m n : Int) (k : Nat) (js : List Nat) : Int :=
  carryPotential m n k js * (3*m-2*n)

theorem totalCarryDrift_nonpos (m n : Int) (k : Nat) (js : List Nat)
    (hm : 0 ≤ m) (hmn : m ≤ n) (hjs : ValidRanks k js)
    (h : 3*m ≤ 2*n) :
    totalCarryDrift m n k js ≤ 0 := by
  unfold totalCarryDrift
  exact Int.mul_nonpos_of_nonneg_of_nonpos
    (carryPotential_nonneg m n k js hm hmn hjs) (by omega)

theorem totalCarryDrift_nonneg (m n : Int) (k : Nat) (js : List Nat)
    (hm : 0 ≤ m) (hmn : m ≤ n) (hjs : ValidRanks k js)
    (h : 2*n ≤ 3*m) :
    0 ≤ totalCarryDrift m n k js := by
  unfold totalCarryDrift
  exact Int.mul_nonneg (carryPotential_nonneg m n k js hm hmn hjs) (by omega)
