import Std

/-! Core algebra for the elementary-abelian rank profile theorem.
Group constructions, prime binomial divisibility and finite-field counting
are proved analytically in the manuscript. This file checks polynomial
congruence, zero extension, offset representation, and triangular uniqueness. -/
namespace ElementaryProfile53

def epiPoly (q x : Int) : Nat -> Int
  | 0 => 1
  | j+1 => epiPoly q x j * (x - q ^ j)

theorem epi_poly_zero_above_rank (q : Int) (d j : Nat) (h : d < j) :
    epiPoly q (q ^ d) j = 0 := by
  induction j with
  | zero => omega
  | succ j ih =>
    by_cases hd : d < j
    · simp [epiPoly, ih hd]
    · have he : d = j := by omega
      simp [epiPoly, he]

theorem epi_poly_congruent (q x y M : Int) (j : Nat) (hxy : M ∣ x-y) :
    M ∣ epiPoly q x j - epiPoly q y j := by
  induction j with
  | zero => simp [epiPoly]
  | succ j ih =>
    have h1 : M ∣ (epiPoly q x j - epiPoly q y j) * (x-q^j) :=
      Int.dvd_trans ih (Int.dvd_mul_right _ _)
    have h2 : M ∣ epiPoly q y j * (x-y) :=
      Int.dvd_trans hxy (Int.dvd_mul_left _ _)
    have he : epiPoly q x (j+1) - epiPoly q y (j+1) =
        (epiPoly q x j - epiPoly q y j) * (x-q^j) + epiPoly q y j * (x-y) := by
      simp only [epiPoly, Int.sub_mul, Int.mul_sub]
      omega
    rw [he]
    exact Int.dvd_add h1 h2

/-- Finite polynomial written as a list of coefficient/exponent pairs. -/
def evalTerms (terms : List (Int × Nat)) (x : Int) : Int :=
  (terms.map fun t => t.1 * x ^ t.2).sum

def evalOffsets (terms : List (Int × Nat)) (x : Int) : Int :=
  (terms.map fun t => t.1 * (x ^ t.2 - 1)).sum

theorem polynomial_offset_representation (terms : List (Int × Nat)) (x : Int) :
    evalTerms terms x = evalTerms terms 1 + evalOffsets terms x := by
  induction terms with
  | nil => simp [evalTerms, evalOffsets]
  | cons t ts ih =>
    cases t with
    | mk a j =>
      simp only [evalTerms, evalOffsets, List.map_cons, List.sum_cons, Int.one_pow,
        Int.mul_one, Int.mul_sub]
      have hi := ih
      simp only [evalTerms, evalOffsets, Int.one_pow, Int.mul_one, Int.mul_sub] at hi
      omega

theorem normalized_polynomial_offset (terms : List (Int × Nat)) (x : Int)
    (h : evalTerms terms 1 = 1) : evalTerms terms x = 1 + evalOffsets terms x := by
  rw [polynomial_offset_representation, h]

/-- The diagonal-one triangular transform has a unique inverse, even over
integers modulo M (divisibility expressed without quotient types). -/
def lowerSum (B : Nat -> Nat -> Int) (v : Nat -> Int) (d : Nat) : Int :=
  ((List.range d).map fun j => B d j * v j).sum

theorem lower_sum_difference_dvd (B : Nat -> Nat -> Int) (u v : Nat -> Int)
    (M : Int) (d : Nat) (h : ∀ j, j < d -> M ∣ u j-v j) :
    M ∣ lowerSum B u d - lowerSum B v d := by
  unfold lowerSum
  have listLemma : ∀ (js : List Nat), (∀ j, j ∈ js -> M ∣ u j-v j) ->
      M ∣ (js.map fun j => B d j * u j).sum - (js.map fun j => B d j * v j).sum := by
    intro js
    induction js with
    | nil => simp
    | cons j js ih =>
      intro hj
      have hhead : M ∣ B d j * (u j-v j) :=
        Int.dvd_trans (hj j (by simp)) (Int.dvd_mul_left _ _)
      have htail := ih (fun i hi => hj i (by simp [hi]))
      simp only [List.map_cons, List.sum_cons]
      have he : B d j * u j + (js.map fun i => B d i * u i).sum -
          (B d j * v j + (js.map fun i => B d i * v i).sum) =
          B d j * (u j-v j) +
          ((js.map fun i => B d i * u i).sum - (js.map fun i => B d i * v i).sum) := by
        rw [Int.mul_sub]
        omega
      rw [he]
      exact Int.dvd_add hhead htail
  exact listLemma (List.range d) (fun j hj => h j (List.mem_range.mp hj))

theorem unitriangular_congruence_inverse (B : Nat -> Nat -> Int)
    (u v : Nat -> Int) (M : Int)
    (h : ∀ d, M ∣ (u d + lowerSum B u d) - (v d + lowerSum B v d)) :
    ∀ d, M ∣ u d-v d := by
  intro d
  induction d using Nat.strongRecOn with
  | ind d ih =>
    have hl := lower_sum_difference_dvd B u v M d ih
    have ht := Int.dvd_sub (h d) hl
    have he : (u d + lowerSum B u d) - (v d + lowerSum B v d) -
        (lowerSum B u d - lowerSum B v d) = u d-v d := by omega
    rwa [he] at ht

/-- For q=2, forbidden prime 3, odd elementary ranks share a diagonal
profile: their common evaluation node is 2 modulo 3. -/
theorem binary_odd_rank_example (d : Nat) (h : d % 2 = 1) :
    2 ^ d % 3 = 2 := by
  induction d with
  | zero => omega
  | succ d ih =>
    have he : d % 2 = 0 := by omega
    have evenPower : ∀ n : Nat, n % 2 = 0 -> 2 ^ n % 3 = 1 := by
      intro n hn
      have hEq : n = 2 * (n/2) := by omega
      have hp : (4 : Nat) ^ (n/2) % 3 = 1 := by
        rw [Nat.pow_mod]
        simp
      have hnPow : 2 ^ n = 4 ^ (n/2) := by
        calc
          2 ^ n = 2 ^ (2*(n/2)) := congrArg (fun k : Nat => 2^k) hEq
          _ = 4 ^ (n/2) := by rw [Nat.pow_mul]
      rwa [hnPow]
    rw [Nat.pow_succ, Nat.mul_mod, evenPower d he]

#print axioms epi_poly_zero_above_rank
#print axioms epi_poly_congruent
#print axioms polynomial_offset_representation
#print axioms normalized_polynomial_offset
#print axioms lower_sum_difference_dvd
#print axioms unitriangular_congruence_inverse
#print axioms binary_odd_rank_example

end ElementaryProfile53
