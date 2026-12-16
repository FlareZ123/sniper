import Std

namespace NoMaximalLine5

-- The cost of the no-maximal-line recurrence at even order p^(2m).
theorem evenExponent (m : Nat) (hm : 2 ≤ m) :
    (2*m-2) + (m-2)^2 = (m-1)^2+1 := by
  obtain ⟨a, rfl⟩ : ∃ a : Nat, m = a+2 := ⟨m-2, by omega⟩
  simp [Nat.add_mul, Nat.mul_add, Nat.pow_two]
  omega

-- At odd order p^(2m+1), centralizers have order at most p^(2m-2).
theorem oddExponent (m : Nat) (hm : 3 ≤ m) :
    (2*m-1) + ((m-2)^2+1) = (m-1)^2+3 := by
  obtain ⟨a, rfl⟩ : ∃ a : Nat, m = a+2 := ⟨m-2, by omega⟩
  simp [Nat.add_mul, Nat.mul_add, Nat.pow_two]
  omega

-- Equality forces a contradiction with the class-two-centralizer bound.
theorem classTwoCentralizerExponent (m : Nat) (hm : 2 ≤ m) :
    (2*m-1) + (m-2)^2 = (m-1)^2+2 := by
  obtain ⟨a, rfl⟩ : ∃ a : Nat, m = a+2 := ⟨m-2, by omega⟩
  simp [Nat.add_mul, Nat.mul_add, Nat.pow_two]
  omega

-- A square-plus-three offset lies strictly between the preceding odd
-- nonextraspecial maximum and its unique square extremal value.
theorem squarePlusThreeGap (k : Nat) (hk : 2 ≤ k) :
    k^2 + 2 < k^2 + 3 ∧ k^2+3 < (k+1)^2 := by
  constructor
  · omega
  · simp [Nat.pow_two, Nat.add_mul, Nat.mul_add]
    omega

-- The witness M_5 * M_2^(k-1) has the claimed target order.
theorem squarePlusThreeOrder (k : Nat) (hk : 1 ≤ k) :
    1+5+2*(k-1) = 2*k+4 := by omega

-- If the sum of N terms each of magnitude at most B equals NB,
-- each term has magnitude B.  Here the positive-magnitude version;
-- the integer signed statement follows by the triangle inequality.
theorem saturatingSum (xs : List Nat) (B : Nat)
    (hb : ∀ x ∈ xs, x ≤ B) (h : xs.sum = xs.length * B) :
    ∀ x ∈ xs, x = B := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha : a ≤ B := hb a (by simp)
    have htail : ∀ x ∈ xs, x ≤ B := fun x hx => hb x (by simp [hx])
    have hle : xs.sum ≤ xs.length * B := by
      clear h ih ha hb
      induction xs with
      | nil => simp
      | cons x ys i =>
        have hx := htail x (by simp)
        have hys := i (fun y hy => htail y (by simp [hy]))
        simp [List.sum_cons, Nat.succ_mul]
        omega
    simp [List.sum_cons, Nat.succ_mul] at h
    have heq : xs.sum = xs.length * B := by omega
    intro x hx
    simp at hx
    rcases hx with rfl | hx
    · omega
    · exact ih htail heq x hx

#print axioms evenExponent
#print axioms oddExponent
#print axioms classTwoCentralizerExponent
#print axioms squarePlusThreeGap
#print axioms squarePlusThreeOrder
#print axioms saturatingSum

end NoMaximalLine5
