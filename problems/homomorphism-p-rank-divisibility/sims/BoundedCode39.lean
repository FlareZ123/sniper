import Std

namespace BoundedCode39

-- The deficit B-b of a large step is less than b itself.
theorem large_delta (Q B b : Nat) (hQ : 4 <= Q) (hb : b <= B)
    (hl : Q*(B-b) < B) : B-b < b := by
  have h := Nat.mul_le_mul_right (B-b) (show 2 <= Q by omega)
  omega

-- A recent dependent column must exclude a factor whose exponent is
-- much larger than the possible deficit of a large step.
theorem missing_exponent (Q B b m : Nat) (hQ : 4 <= Q) (hQB : Q <= B)
    (hb : b <= B) (hl : Q*(B-b) < B) (hm : 16*B < Q*m) :
    B-m+1 < b := by
  by_cases h : B-m+1 < b
  · exact h
  · have hd := large_delta Q B b hQ hb hl
    have hmb : m <= B-b+1 := by omega
    have hmul := Nat.mul_le_mul_left Q hmb
    rw [Nat.mul_add, Nat.mul_one] at hmul
    omega

-- Rewriting the large-step inequality in scaled-budget form.
theorem large_scaled (Q B b : Nat) (hb : b <= B) :
    Q*(B-b) < B ↔ Q*B < Q*b+B := by
  have h := congrArg (fun x : Nat => Q*x) (show (B-b)+b=B by omega)
  rw [Nat.mul_add] at h
  omega

-- If the valuation does not increase beyond the previous budget B,
-- the next step cannot be large relative to B+b.
theorem next_base_small (Q B b : Nat) (hQ : 4 <= Q) (hb : b <= B)
    (hl : Q*(B-b) < B) : Q*B <= (Q-1)*(B+b) := by
  have hhalf := large_delta Q B b hQ hb hl
  have h4 := Nat.mul_le_mul_right b hQ
  have hsub : (Q-1)*(B+b)+(B+b)=Q*(B+b) := by
    have h := congrArg (fun x : Nat => x*(B+b)) (show (Q-1)+1=Q by omega)
    simpa [Nat.add_mul] using h
  have hsum := Nat.mul_add Q B b
  omega

-- If a dependency excludes a factor of length m, the extra valuation
-- is at most B+b-m+1, also too small for a next large step.
theorem next_missing_small (Q B b m : Nat) (hQ : 4 <= Q)
    (hQB : Q <= B) (hb : b <= B) (hmB : m <= B)
    (hm : 16*B < Q*m) : Q*(B+b-m+1) <= (Q-1)*(B+b) := by
  have hsum : Q*(B+b-m+1)+Q*m=Q*(B+b)+Q := by
    have h := congrArg (fun x : Nat => Q*x)
      (show (B+b-m+1)+m=B+b+1 by omega)
    simpa [Nat.mul_add] using h
  have hsub : (Q-1)*(B+b)+(B+b)=Q*(B+b) := by
    have h := congrArg (fun x : Nat => x*(B+b)) (show (Q-1)+1=Q by omega)
    simpa [Nat.add_mul] using h
  omega

-- Recent budget growth <= M, where M=2^k. Q=32M supplies margin.
theorem recent_missing (M B0 B b : Nat) (hM : 0 < M)
    (hB : B <= M*B0) (hb : B0 < 2*b) : 16*B < (32*M)*b := by
  have h1 := Nat.mul_le_mul_left 16 hB
  have h2 := Nat.mul_lt_mul_of_pos_left hb hM
  have h3 := Nat.mul_lt_mul_of_pos_left h2 (by decide : 0 < (16:Nat))
  have he : 16*(M*(2*b))=(32*M)*b := by
    calc
      _ = (16*2)*(M*b) := by ac_rfl
      _ = _ := by simp [Nat.mul_assoc]
  rw [he] at h3
  omega

-- Modulo 2 the positive mixed state sum is odd, whereas the correction
-- coefficient c=p-1 is even; exact low-part cancellation is impossible.
theorem odd_correction (u c z : Nat) (hu : u % 2 = 1) (hc : c % 2 = 0) :
    u ≠ c*z := by
  intro h
  rw [h, Nat.mul_mod, hc] at hu
  simp at hu

-- Scaled multiplicative budget factor for a small step.
theorem small_budget (Q B b : Nat) (hQ : 1 <= Q)
    (hs : Q*b <= (Q-1)*B) : Q*(B+b) <= (2*Q-1)*B := by
  have h1 : (Q-1)*B+Q*B=(2*Q-1)*B := by
    rw [← Nat.add_mul]
    congr 1
    omega
  rw [Nat.mul_add, ← h1]
  omega

#print axioms large_delta
#print axioms missing_exponent
#print axioms large_scaled
#print axioms next_base_small
#print axioms next_missing_small
#print axioms recent_missing
#print axioms odd_correction
#print axioms small_budget

end BoundedCode39
