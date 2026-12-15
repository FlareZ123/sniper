import Std

/-! Scalar certificates for the residual-fixed-excess theorem.  The group,
module, and Macaulay identifications are analytic in the companion proof. -/
namespace ResidualFixedExcess19
abbrev F3 := Fin 3

private theorem twiceTwice : forall a : F3, 2 * (2*a) = a := by decide
private theorem selfNegative : forall a : F3, a = 2*a -> a = 0 := by decide

/-- The first two indices of a compatible tuple tensor are symmetric,
while the first and third are skew. Such a tensor vanishes. -/
theorem mixedSymmetryVanishing {I : Type} (P : I -> I -> I -> F3)
    (hs : forall i j k, P i j k = P j i k)
    (ha : forall i j k, P i j k = 2 * P k j i) :
    forall i j k, P i j k = 0 := by
  intro i j k
  apply selfNegative
  calc
    P i j k = P j i k := hs i j k
    _ = 2 * P k i j := ha j i k
    _ = 2 * P i k j := by rw [hs k i j]
    _ = 2 * (2 * P j k i) := by rw [ha i k j]
    _ = P j k i := twiceTwice _
    _ = P k j i := hs j k i
    _ = 2 * P i j k := ha k j i

/-- One distinguished action direction may fail the skew condition
when both outer indices equal it. Vanishing still holds whenever the
first two indices are not distinguished. -/
theorem mixedSymmetryExceptOne {I : Type} (P : I -> I -> I -> F3) (d : I)
    (hs : forall i j k, P i j k = P j i k)
    (ha : forall i j k, i ≠ d ∨ k ≠ d -> P i j k = 2 * P k j i)
    (i j k : I) (hi : i ≠ d) (hj : j ≠ d) : P i j k = 0 := by
  apply selfNegative
  calc
    P i j k = P j i k := hs i j k
    _ = 2 * P k i j := ha j i k (Or.inl hj)
    _ = 2 * P i k j := by rw [hs k i j]
    _ = 2 * (2 * P j k i) := by rw [ha i k j (Or.inl hi)]
    _ = P j k i := twiceTwice _
    _ = P k j i := hs j k i
    _ = 2 * P i j k := ha k j i (Or.inr hi)

/-- A rank-two Jordan block has equal kernel and image.  Written in
coordinates, this is the assertion needed to identify the top quotient. -/
def J (v : F3 × F3) : F3 × F3 := (0, v.1)
theorem jordanKernelIff : forall a b : F3,
    J (a,b) = (0,0) ↔ (a,b) = J (b,0) := by decide

/-- A square-zero operator with rank-one coefficient family; commuting
mixed actions force the other direction's top coordinate to vanish. -/
theorem jordanMixedTop : forall a b : F3,
    J (a,b) = (0,0) -> a = 0 := by decide

/-- Scaled Macaulay ratio, given the exact two binomial identities for
m=T_t+v and M=M_2(m). -/
theorem macaulayRatio (t v m M : Nat) (ht : 1 ≤ t) (hv : v ≤ t)
    (hm : 2*m = t*(t+1)+2*v)
    (hM : 6*M = t*(t+1)*(t+2)+3*v*(v+1)) : 2*M ≤ m*(t+1) := by
  have h₁ : 2*(t+2) ≤ 3*(t+1) := by omega
  have h₂ : v+1 ≤ t+1 := Nat.add_le_add_right hv 1
  have h₃ := Nat.mul_le_mul_left (t*(t+1)) h₁
  have h₄ := Nat.mul_le_mul_left (6*v) h₂
  have h₅ := Nat.add_le_add h₃ h₄
  have h₆ : 2*(6*M) ≤ (3*(2*m))*(t+1) := by
    rw [hm,hM]
    simpa [Nat.mul_add, Nat.add_mul, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h₅
  have h₇ : 12*M ≤ 6*(m*(t+1)) := by
    simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h₆
  omega

/-- The triangular parameter is at most u for a shadow of 2u+1
when u>=2. The ratio then gives M_2(2u+1)<=u^2+2u. -/
theorem shadowMiddleBound (u t M : Nat) (hu : 2 ≤ u)
    (ht : t*(t+1) ≤ 2*(2*u+1))
    (hr : 2*M ≤ (2*u+1)*(t+1)) : M ≤ u*u+2*u := by
  have htu : t ≤ u := by
    by_cases h : t ≤ u
    · exact h
    · have hl : u+1 ≤ t := by omega
      have hm : (u+1)*(u+2) ≤ t*(t+1) := Nat.mul_le_mul hl (Nat.add_le_add_right hl 1)
      have he : (u+1)*(u+2) > 2*(2*u+1) := by
        obtain ⟨d,rfl⟩ : ∃ d : Nat, u = d+2 := ⟨u-2, by omega⟩
        simp only [Nat.add_mul, Nat.mul_add]
        omega
      omega
  have hh : (2*u+1)*(t+1) ≤ (2*u+1)*(u+1) := Nat.mul_le_mul_left (2*u+1) (Nat.add_le_add_right htu 1)
  have he : (2*u+1)*(u+1) ≤ 2*(u*u+2*u) := by
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_assoc, Nat.mul_one, Nat.one_mul]
    omega
  omega

/-- At u>=9 the triangular parameter is at most u-4, giving a
stronger quadratic upper bound for the Macaulay shadow. -/
theorem shadowLargeBound (u t M : Nat) (hu : 9 ≤ u)
    (ht : t*(t+1) ≤ 2*(2*u+1))
    (hr : 2*M ≤ (2*u+1)*(t+1)) : M ≤ (u-1)*(u-1) := by
  obtain ⟨d,rfl⟩ : ∃ d : Nat, u = d+9 := ⟨u-9, by omega⟩
  have htu : t ≤ d+5 := by
    by_cases h : t ≤ d+5
    · exact h
    · have hl : d+6 ≤ t := by omega
      have hm : (d+6)*(d+7) ≤ t*(t+1) := Nat.mul_le_mul hl (Nat.add_le_add_right hl 1)
      have he : (d+6)*(d+7) > 2*(2*(d+9)+1) := by
        simp only [Nat.add_mul, Nat.mul_add]
        omega
      omega
  have hh : (2*(d+9)+1)*(t+1) ≤ (2*(d+9)+1)*(d+6) := Nat.mul_le_mul_left (2*(d+9)+1) (Nat.add_le_add_right htu 1)
  have hsub : d+9-1=d+8 := by omega
  rw [hsub]
  have he : (2*(d+9)+1)*(d+6) ≤ 2*((d+8)*(d+8)) := by
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_assoc, Nat.mul_one]
    omega
  omega

/-- Square-budget comparison: decreasing a rank by u costs at least
u^2+2u in its square, when the lower rank is positive. -/
theorem rankSquareBudget (h u : Nat) (hh : 1 ≤ h) :
    h*h+(u*u+2*u) ≤ (h+u)*(h+u) := by
  have hm := Nat.mul_le_mul_right u hh
  simp only [Nat.add_mul, Nat.mul_add]
  rw [Nat.mul_comm u h]
  omega

/-- Positive parts of a fixed sum have sum of squares no more than
one plus the square of the sum minus one. -/
theorem positivePartsSquare (h v : Nat) (hh : 1 ≤ h) (hv : 1 ≤ v) :
    h*h+v*v ≤ (h+v-1)*(h+v-1)+1 := by
  obtain ⟨a,rfl⟩ : ∃ a : Nat, h=a+1 := ⟨h-1, by omega⟩
  obtain ⟨b,rfl⟩ : ∃ b : Nat, v=b+1 := ⟨v-1, by omega⟩
  have hs : a+1+(b+1)-1=a+b+1 := by omega
  rw [hs]
  simp only [Nat.add_mul, Nat.mul_add]
  omega

/-- The exact small shadow values used in the critical-order cases.
The t,v pairs are the canonical binomial representations of 2u+1. -/
def smallShadow (t v : Nat) : Nat := t*(t+1)*(t+2)/6 + v*(v+1)/2
theorem smallShadowValues :
    smallShadow 2 0 = 4 ∧ smallShadow 2 2 = 7 ∧
    smallShadow 3 1 = 11 ∧ smallShadow 3 3 = 16 ∧
    smallShadow 4 1 = 21 ∧ smallShadow 4 3 = 26 ∧
    smallShadow 5 0 = 35 ∧ smallShadow 5 2 = 38 := by decide

/-- For a fixed cost at most six above rank k, ranks no larger than k
cannot have square plus residual cost exceeding k^2+6. -/
theorem criticalLowRankBudget (k s r : Nat) (hs : 1 ≤ s) (hsk : s ≤ k)
    (hr : r ≤ 2*(k-s)+6) : s*s+r ≤ k*k+6 := by
  have he : k=s+(k-s) := by omega
  have hb := rankSquareBudget s (k-s) hs
  rw [← he] at hb
  omega

/-- The large-u high-rank arithmetic. Here b is 1 or 2, the residual
fixed excess is one, and h+u=k+b. -/
theorem criticalHighRankLarge (k b h u q M : Nat)
    (hk : 5 ≤ k) (hb : b=1 ∨ b=2) (hh : 1 ≤ h) (hu : 5 ≤ u)
    (hs : h+u=k+b) (hq : q+2*b ≤ 5)
    (hm : M ≤ (u-1)*(u-1)+5) : q+h*h+M ≤ k*k+8 := by
  have hparts := positivePartsSquare h (u-1) hh (by omega)
  have hsum : h+(u-1)-1=k+b-2 := by omega
  rw [hsum] at hparts
  rcases hb with rfl | rfl
  · have hsub : k+1-2=k-1 := by omega
    rw [hsub] at hparts
    have hmul : (k-1)*(k-1) ≤ k*k := Nat.mul_le_mul (Nat.sub_le k 1) (Nat.sub_le k 1)
    have hstrict : (k-1)*(k-1)+1 ≤ k*k := by
      obtain ⟨a,rfl⟩ : ∃ a : Nat, k=a+1 := ⟨k-1, by omega⟩
      simp only [Nat.add_sub_cancel, Nat.add_mul, Nat.mul_add]
      omega
    omega
  · have hsub : k+2-2=k := by omega
    rw [hsub] at hparts
    omega

/-- The gap to the next square is at least nine for k>=5. -/
theorem squareGapOne (h k : Nat) (hk : 5 ≤ k) (hlt : h+1≤k) : h*h+9≤k*k := by
  have hm : h*h ≤ (k-1)*(k-1) := Nat.mul_le_mul (by omega) (by omega)
  have he : (k-1)*(k-1)+9≤k*k := by
    obtain ⟨a,rfl⟩ : ∃ a : Nat, k=a+5 := ⟨k-5, by omega⟩
    have hs : a+5-1=a+4 := by omega
    rw [hs]
    simp only [Nat.add_mul, Nat.mul_add]
    omega
  omega

/-- The gap over two ranks is at least sixteen for k>=5. -/
theorem squareGapTwo (h k : Nat) (hk : 5 ≤ k) (hlt : h+2≤k) : h*h+16≤k*k := by
  have hm : h*h ≤ (k-2)*(k-2) := Nat.mul_le_mul (by omega) (by omega)
  have he : (k-2)*(k-2)+16≤k*k := by
    obtain ⟨a,rfl⟩ : ∃ a : Nat, k=a+5 := ⟨k-5, by omega⟩
    have hs : a+5-2=a+3 := by omega
    rw [hs]
    simp only [Nat.add_mul, Nat.mul_add]
    omega
  omega

#print axioms mixedSymmetryVanishing
#print axioms mixedSymmetryExceptOne
#print axioms jordanKernelIff
#print axioms jordanMixedTop
#print axioms macaulayRatio
#print axioms shadowMiddleBound
#print axioms shadowLargeBound
#print axioms rankSquareBudget
#print axioms positivePartsSquare
#print axioms smallShadowValues
#print axioms criticalLowRankBudget
#print axioms criticalHighRankLarge
#print axioms squareGapOne
#print axioms squareGapTwo
end ResidualFixedExcess19
