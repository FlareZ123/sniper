import Std

namespace ReverseCode23

-- The line operator S = sum of all nonidentity translations on a p-line
-- has S^2 = (p-2) S + (p-1) I.  This is its scalar recurrence after
-- adding c = p-1 to the zero-syndrome weight.
theorem repeatLineExpansion (c X Y z u u' : Int) (h : z = Y*u' - u) :
    u + (z + X*((c-1)*z + c*X*u) - c*c*X) =
      Y*u' - (c-1)*X*u - c*c*X + (c-1)*X*Y*u' + c*X*X*u := by
  grind

-- Dividing the constant c^2 X by p^w changes X to Xdiv;
-- the low term is exactly the first line of the carry expansion.
theorem repeatLineExpansionDiv (c X Xdiv Y z u u' : Int) (h : z = Y*u' - u) :
    u + (z + X*((c-1)*z + c*X*u) - c*c*Xdiv) =
      Y*u' - (c-1)*X*u - c*c*Xdiv + (c-1)*X*Y*u' + c*X*X*u := by
  grind

theorem repeatUnitGrowth (p P u : Nat) (hp : 3 <= p) (hP : p <= P) (_hu : 0 < u) :
    u < (p-2)*P*u + (p-1)^2 := by
  have h : 1 <= (p-2)*P := by
    have h1 : 1 <= p-2 := by omega
    calc
      1 <= P := by omega
      _ = 1*P := by simp
      _ <= (p-2)*P := Nat.mul_le_mul_right P h1
  have h2 : u <= (p-2)*P*u := by
    simpa using Nat.mul_le_mul_right u h
  have h3 : 0 < (p-1)^2 := by
    exact Nat.pow_pos (by omega)
  omega

theorem repeatNumeratorUnit (p P u : Nat) (hp : 3 <= p) (hP : p ∣ P) :
    ((p-2)*P*u + (p-1)^2) % p = 1 := by
  obtain ⟨q,hq⟩ := hP
  rw [hq]
  have he : (p-1)^2 = p*(p-2)+1 := by
    have h1 : p-1+1=p := by omega
    have h2 : p-2+2=p := by omega
    grind
  rw [he]
  have h : (p-2)*(p*q)*u + (p*(p-2)+1) = p*((p-2)*q*u+(p-2))+1 := by grind
  rw [h, Nat.add_mod, Nat.mul_mod]
  simp [Nat.mod_eq_of_lt (by omega : 1 < p)]

-- The free-coordinate low coefficient cannot vanish: the original
-- sum is 1 mod c, and every p-power is 1 mod c.
theorem freeUnitNotSquare (c u : Nat) (_hc : 2 <= c) (hu : u % c = 1) : u ≠ c*c := by
  intro h
  rw [h, Nat.mul_mod, Nat.mod_self] at hu
  simp at hu

-- At a free large step the expression is (u-c^2)+cXu.
theorem freeStepIdentity (c X u : Int) :
    X*u+c*X*(X*u-c) = X*((u-c*c)+c*X*u) := by grind

-- Positive/negative integers of magnitude less than a modulus cannot
-- be distinct congruent residues in [0,M), or nonzero multiples in (-M,M).
theorem smallResidueUnique (M u v : Nat) (_hM : 0 < M) (hu : u < M) (hv : v < M)
    (h : u % M = v % M) : u=v := by
  simpa [Nat.mod_eq_of_lt hu, Nat.mod_eq_of_lt hv] using h

theorem smallMultipleZero (M E k : Int) (hM : 0 < M) (h1 : -M < E) (h2 : E < M)
    (h : E = M*k) : E=0 := by
  by_cases hk : k=0
  · simp [h,hk]
  · have hs : k <= -1 ∨ 1 <= k := by omega
    rcases hs with hs|hs
    · have h' : M*k <= M*(-1) := Int.mul_le_mul_of_nonneg_left hs (by omega)
      omega
    · have h' : M*1 <= M*k := Int.mul_le_mul_of_nonneg_left hs (by omega)
      omega

-- One newly exposed coordinate costs at most a doubling.  Each extra
-- coordinate can be charged a 3/4 loss, in this integer-scaled form.
theorem supportLoss (s : Nat) (hs : 1 <= s) :
    (s+1)*2^(s-1) <= 2*3^(s-1) := by
  obtain ⟨n,rfl⟩ : ∃ n, s=n+1 := ⟨s-1, by omega⟩
  simp only [Nat.add_sub_cancel]
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Nat.pow_succ, Nat.pow_succ]
    have hstep : (n+1+1+1)*2 <= (n+1+1)*3 := by omega
    have h := Nat.mul_le_mul_right (2^n) hstep
    have h' := Nat.mul_le_mul_right 3 (ih (by omega))
    grind

-- A free step followed by a jump of size s costs at most (s+2),
-- hence one extra 3/4 loss beyond the jump's ordinary exposure loss.
theorem freePairLoss (s : Nat) :
    (s+2)*2^s <= 2*3^s := by
  have h := supportLoss (s+1) (by omega)
  simpa [Nat.add_assoc] using h

-- The suffix factor 2^{-q} can pay a loss exponent at most 3q/2.
theorem suffixLossBase : 4^3 <= (2^2)*3^3 := by decide

#print axioms repeatLineExpansion
#print axioms repeatLineExpansionDiv
#print axioms repeatUnitGrowth
#print axioms repeatNumeratorUnit
#print axioms freeUnitNotSquare
#print axioms freeStepIdentity
#print axioms smallResidueUnique
#print axioms smallMultipleZero
#print axioms supportLoss
#print axioms freePairLoss
#print axioms suffixLossBase
end ReverseCode23
