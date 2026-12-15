import Std

namespace EndpointCone64

abbrev Factor := Nat × Nat

def wordEval : List Factor → Nat → Nat
  | [], _ => 1
  | (a,b) :: rest, x => (a + b*x) * wordEval rest x

def endpointFactors (C : Nat) : Nat → Nat → List Factor
  | 0, 0 => []
  | 0, _ + 1 => []
  | n + 1, 0 => (C,0) :: endpointFactors C n 0
  | n + 1, j + 1 => (0,C) :: endpointFactors C n j

theorem endpointFactors_length (C N j : Nat) (hj : j ≤ N) :
    (endpointFactors C N j).length = N := by
  induction N generalizing j with
  | zero =>
      have : j = 0 := Nat.eq_zero_of_le_zero hj
      subst j
      rfl
  | succ N ih =>
      cases j with
      | zero => simp [endpointFactors, ih]
      | succ j =>
          have hj' : j ≤ N := Nat.le_of_succ_le_succ hj
          simp [endpointFactors, ih j hj']

theorem endpoint_word_is_monomial (C N j x : Nat) (hj : j ≤ N) :
    wordEval (endpointFactors C N j) x = C^N * x^j := by
  induction N generalizing j with
  | zero =>
      have : j = 0 := Nat.eq_zero_of_le_zero hj
      subst j
      simp [endpointFactors, wordEval]
  | succ N ih =>
      cases j with
      | zero =>
          simp [endpointFactors, wordEval, ih 0 (Nat.zero_le N), Nat.pow_succ,
            Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc]
      | succ j =>
          have hj' : j ≤ N := Nat.le_of_succ_le_succ hj
          simp [endpointFactors, wordEval, ih j hj', Nat.pow_succ,
            Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc]

theorem every_monomial_ray_is_a_word (C N j : Nat) (hj : j ≤ N) :
    ∃ factors : List Factor, factors.length = N ∧
      ∀ x, wordEval factors x = C^N * x^j := by
  exact ⟨endpointFactors C N j, endpointFactors_length C N j hj,
    fun x => endpoint_word_is_monomial C N j x hj⟩

end EndpointCone64
