import Std

namespace ComponentPrimitive1

/-- The two shifted unordered pairs force both overlapping residues. -/
theorem overlapBoth {α : Type} (a b c d e : α)
    (h1 : (a=c ∧ b=d) ∨ (a=d ∧ b=c))
    (h2 : (b=d ∧ c=e) ∨ (b=e ∧ c=d)) : a=c ∧ b=d := by
  rcases h1 with h | h
  · exact h
  · have hb : b=d := by
      rcases h2 with k | k
      · exact k.1
      · exact h.2.trans k.2
    exact ⟨h.1.trans (hb.symm.trans h.2), hb⟩

/-- Congruences from the two individual scalar-background diagonals. -/
theorem individualShift (P x y z : Int) (h1 : P ∣ x-y) (h2 : P ∣ y-z) :
    P ∣ x-z := by
  have h := Int.dvd_add h1 h2
  have he : x-y+(y-z)=x-z := by omega
  rwa [he] at h

/-- An elementary product-bound induction for any list of factors. -/
theorem prod_ge_pow (xs : List Nat) (k : Nat)
    (h : ∀ x ∈ xs, k ≤ x) : k ^ xs.length ≤ xs.prod := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha : k ≤ a := h a (by simp)
    have ht : ∀ x ∈ xs, k ≤ x := fun x hx => h x (by simp [hx])
    simpa [Nat.pow_succ, Nat.mul_comm] using Nat.mul_le_mul ha (ih ht)

/-- Three distinct odd prime bases already beat a factor of four per axis. -/
theorem radicalBound (a b c : Nat) (xs : List Nat)
    (ha : 3 ≤ a) (hb : 5 ≤ b) (hc : 7 ≤ c)
    (ht : ∀ x ∈ xs, 4 ≤ x) : 4^(3+xs.length) < a*b*c*xs.prod := by
  have hbase : 64 < a*b*c := by
    have h := Nat.mul_le_mul (Nat.mul_le_mul ha hb) hc
    omega
  have htail := prod_ge_pow xs 4 ht
  have hpos : 0 < 4^xs.length := Nat.pow_pos (by decide)
  calc
    4^(3+xs.length) = 64*4^xs.length := by rw [Nat.pow_add]
    _ < a*b*c*4^xs.length := Nat.mul_lt_mul_of_pos_right hbase hpos
    _ ≤ a*b*c*xs.prod := Nat.mul_le_mul_left _ htail

/-- If all omitted factors are supplied in full, the retained factors win. -/
theorem retainedBound (a : Nat) (xs : List Nat) (ha : 3 ≤ a)
    (ht : ∀ x ∈ xs, 2 ≤ x) : 2^(1+xs.length) < (a::xs).prod := by
  have htail := prod_ge_pow xs 2 ht
  have hpos : 0 < 2^xs.length := Nat.pow_pos (by decide)
  calc
    2^(1+xs.length) = 2*2^xs.length := by rw [Nat.pow_add]
    _ < a*2^xs.length := Nat.mul_lt_mul_of_pos_right (by omega) hpos
    _ ≤ (a::xs).prod := by simpa using Nat.mul_le_mul_left a htail

/-- Product comparison behind the component averaging argument, at c=3. -/
theorem threeFactorAverage (A B C a b c : Nat)
    (hA : a*A ≤ B*C) (hB : b*B ≤ A*C) (hC : c*C ≤ A*B) :
    (a*b*c)*(A*B*C) ≤ (A*B*C)^2 := by
  have hh := Nat.mul_le_mul (Nat.mul_le_mul hA hB) hC
  calc
    (a*b*c)*(A*B*C) = (a*A)*(b*B)*(c*C) := by ac_rfl
    _ ≤ (B*C)*(A*C)*(A*B) := hh
    _ = (A*B*C)^2 := by rw [Nat.pow_succ, Nat.pow_one]; ac_rfl

#print axioms overlapBoth
#print axioms individualShift
#print axioms prod_ge_pow
#print axioms radicalBound
#print axioms retainedBound
#print axioms threeFactorAverage

end ComponentPrimitive1
