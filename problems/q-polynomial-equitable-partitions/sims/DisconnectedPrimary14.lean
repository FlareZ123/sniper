import Std

namespace DisconnectedPrimary14

/-- The two-step magnitude cycle closes with equality at odd period. -/
theorem oddCycle {α : Type} (f : Nat → α) (m : Nat)
    (hstep : ∀ k, f (k+2) = f k)
    (hclose : f (2*m+1) = f 0) : f 1 = f 0 := by
  have h : ∀ k, f (2*k+1) = f 1 := by
    intro k
    induction k with
    | zero => rfl
    | succ k ih =>
      have he : 2*(k+1)+1 = (2*k+1)+2 := by omega
      rw [he, hstep, ih]
  exact (h m).symm.trans hclose

/-- Overlap of two successive unordered residue pairs. -/
theorem overlap {α : Type} (a b c d e : α)
    (h1 : (a=c ∧ b=d) ∨ (a=d ∧ b=c))
    (h2 : (b=d ∧ c=e) ∨ (b=e ∧ c=d)) : a=c ∧ b=d := by
  rcases h1 with h | h
  · exact h
  · have hb : b=d := by
      rcases h2 with k | k
      · exact k.1
      · exact h.2.trans k.2
    exact ⟨h.1.trans (hb.symm.trans h.2), hb⟩

/-- A scalar degree-two seed makes the second root congruence oriented. -/
theorem traceCancel (P a b c d : Int)
    (hs : P ∣ a+b-c-d) (hb : P ∣ b-d) : P ∣ a-c := by
  have h := Int.dvd_sub hs hb
  have he : a+b-c-d-(b-d) = a-c := by omega
  rwa [he] at h

/-- Consecutive diagonal shifts give a two-step gap. -/
theorem twoStep (P a b c : Int) (h1 : P ∣ a-b) (h2 : P ∣ b-c) :
    P ∣ a-c := by
  have h := Int.dvd_add h1 h2
  have he : a-b+(b-c)=a-c := by omega
  rwa [he] at h

/-- An odd full primary divisor can cancel the scalar trace factor two. -/
theorem oddCancel (P k d : Int) (hP : P = 2*k+1)
    (hd : P ∣ 2*d) : P ∣ d := by
  obtain ⟨u, hu⟩ := hd
  refine ⟨d-k*u, ?_⟩
  calc
    d = P*d-k*(2*d) := by rw [hP, Int.add_mul, Int.one_mul, Int.mul_assoc]; rw [Int.mul_left_comm 2 k]; omega
    _ = P*d-k*(P*u) := by rw [hu]
    _ = P*(d-k*u) := by rw [Int.mul_sub, Int.mul_left_comm k P]

/-- Every retained primary factor beats a factor two. -/
theorem strictProduct (xs : List Nat) (hne : xs ≠ [])
    (h : ∀ x ∈ xs, 3 ≤ x) : 2^xs.length < xs.prod := by
  induction xs with
  | nil => contradiction
  | cons a xs ih =>
    have ha : 3 ≤ a := h a (by simp)
    have ht : ∀ x ∈ xs, 3 ≤ x := fun x hx => h x (by simp [hx])
    cases xs with
    | nil => simp; omega
    | cons b ys =>
      have hp := ih (by simp) ht
      simp only [List.length_cons, List.prod_cons] at ⊢
      rw [Nat.pow_succ]
      calc
        2 ^ (b::ys).length * 2 < (b::ys).prod * 2 := Nat.mul_lt_mul_of_pos_right hp (by decide)
        _ ≤ a * (b::ys).prod := by simpa [Nat.mul_comm] using Nat.mul_le_mul_right (b::ys).prod (show 2 ≤ a by omega)

/-- A nonzero integer gap cannot be both a multiple and shorter than divisor. -/
theorem shortMultiple (D x B : Nat) (hx : 0 < x) (hdiv : D ∣ x)
    (hbound : x ≤ B) (hshort : B < D) : False := by
  have h := Nat.le_of_dvd hx hdiv
  omega

#print axioms oddCycle
#print axioms overlap
#print axioms traceCancel
#print axioms twoStep
#print axioms oddCancel
#print axioms strictProduct
#print axioms shortMultiple
end DisconnectedPrimary14
