import Std

namespace ChowlaPolynomial118

/-- Top-degree character isolation: if h distinct target characters must each
occur among at most h summands, their character list is exactly the target list,
up to permutation. No minimum-rate or positivity comparison is needed here. -/
theorem boundedCharacterCover (targets terms : List Nat)
    (hd : targets.Nodup)
    (hc : ∀ a ∈ targets, a ∈ terms)
    (hl : terms.length ≤ targets.length) : terms.Perm targets := by
  induction targets generalizing terms with
  | nil =>
    have hzero : terms.length ≤ 0 := hl
    have he : terms.length = 0 := Nat.eq_zero_of_le_zero hzero
    have ht : terms = [] := List.length_eq_zero_iff.mp he
    rw [ht]
  | cons a ts ih =>
    obtain ⟨hna, hnd⟩ := List.nodup_cons.mp hd
    have ha : a ∈ terms := hc a (by simp)
    have hlen := List.length_erase_of_mem ha
    have hcover : ∀ b ∈ ts, b ∈ terms.erase a := by
      intro b hb
      have hne : b ≠ a := by intro h; subst b; exact hna hb
      exact (List.mem_erase_of_ne hne).2 (hc b (by simp [hb]))
    have hlt : (terms.erase a).length ≤ ts.length := by
      simp only [List.length_cons] at hl
      omega
    exact (List.perm_cons_erase ha).trans ((ih (terms.erase a) hnd hcover hlt).cons a)

/-- In particular, the character multiset has no repeated character or excess
term, even when some other arithmetic character components might cancel. -/
theorem boundedCharacterNodup (targets terms : List Nat)
    (hd : targets.Nodup) (hc : ∀ a ∈ targets, a ∈ terms)
    (hl : terms.length ≤ targets.length) :
    terms.Nodup ∧ terms.length = targets.length := by
  have hp := boundedCharacterCover targets terms hd hc hl
  exact ⟨hp.nodup_iff.mpr hd, hp.length_eq⟩

/-- Total wave-factor budget when each target character is used at least once. -/
theorem noRoomForExtras (h used extra : Nat) (hused : h ≤ used)
    (hbudget : used+extra ≤ h) : used=h ∧ extra=0 := by omega

/-- The two paths from the three distinct endpoint sectors have independent
boundaries. This is the finite incidence calculation underlying the even case. -/
def indicator (v w : Nat) : Int := if v=w then 1 else 0

def boundary (source target vertex : Nat) : Int :=
  indicator vertex target - indicator vertex source

theorem independentPathBoundaries (s e t : Nat) (hse : s ≠ e)
    (het : e ≠ t) (hst : s ≠ t) (a b : Int)
    (h : ∀ v, a*boundary e t v+b*boundary s e v=0) : a=0 ∧ b=0 := by
  have ht := h t
  have hs := h s
  simp [boundary, indicator, Ne.symm het, Ne.symm hst, hse, hst] at ht hs
  omega

/-- Lower-term exponent indices can be repeated to represent a multi-index.
The S inverse-power integrals and polynomial power J satisfy the exact degree
budget S+J=D*K. The centered condition is essential for S>=K. -/
def inversePower (D : Nat) (js : List Nat) : Nat := (js.map (fun j => D-j)).sum

theorem centeredDegreeBudget (D : Nat) (js : List Nat)
    (h : ∀ j ∈ js, 1 ≤ j ∧ j < D) :
    js.length ≤ inversePower D js ∧
    js.sum ≤ (D-1)*js.length ∧
    inversePower D js + js.sum = D*js.length := by
  induction js with
  | nil => simp [inversePower]
  | cons a js ih =>
    obtain ⟨ha1,haD⟩ := h a (by simp)
    have hrest : ∀ j ∈ js, 1 ≤ j ∧ j < D := by
      intro j hj
      exact h j (by simp [hj])
    obtain ⟨hi1,hi2,hi3⟩ := ih hrest
    simp only [inversePower, List.map_cons, List.sum_cons, List.length_cons] at *
    constructor
    · omega
    constructor
    · rw [Nat.mul_add, Nat.mul_one]
      omega
    · rw [Nat.mul_add, Nat.mul_one]
      omega

/-- Any nonempty centered lower-term multi-index has positive polynomial
power, which allows extracting a factor with extra 1/m endpoint decay. -/
theorem positiveLowerPower (js : List Nat) (hn : js ≠ [])
    (h : ∀ j ∈ js, 1 ≤ j) : 1 ≤ js.sum := by
  cases js with
  | nil => contradiction
  | cons a js =>
    have ha := h a (by simp)
    simp
    omega

/-- Rational centering and lattice dilation preserve residue congruences
exactly. In particular distinct old residue classes stay distinct. -/
theorem translatedResidueCongruence (L B M n a : Int) (hL : L ≠ 0) :
    (L*n+B) % (L*M) = (L*a+B) % (L*M) ↔ n%M=a%M := by
  rw [Int.emod_eq_emod_iff_emod_sub_eq_zero, Int.emod_eq_emod_iff_emod_sub_eq_zero]
  have he : (L*n+B)-(L*a+B)=L*(n-a) := by grind
  rw [he]
  constructor
  · intro h
    have hd : L*M ∣ L*(n-a) := Int.dvd_of_emod_eq_zero h
    exact Int.emod_eq_zero_of_dvd ((Int.mul_dvd_mul_iff_left hL).mp hd)
  · intro h
    have hd : M ∣ n-a := Int.dvd_of_emod_eq_zero h
    exact Int.emod_eq_zero_of_dvd ((Int.mul_dvd_mul_iff_left hL).mpr hd)

/-- The jet-growth contradiction when one differential relation would remove
one function's arbitrarily high jets after adjoining one DA parameter. -/
theorem jetGrowthContradiction (M N r s : Nat) (hM : 1 ≤ M)
    (hN : (M-1)*r+s+1 < N) :
    (M-1)*(N+r+1)+s+2 < M*(N+1) := by
  have h0 : M=(M-1)+1 := by omega
  calc
    (M-1)*(N+r+1)+s+2 = (M-1)*(N+1)+(M-1)*r+s+2 := by grind
    _ < (M-1)*(N+1)+(N+1) := by omega
    _ = M*(N+1) := by grind

#print axioms boundedCharacterCover
#print axioms boundedCharacterNodup
#print axioms noRoomForExtras
#print axioms independentPathBoundaries
#print axioms centeredDegreeBudget
#print axioms positiveLowerPower
#print axioms translatedResidueCongruence
#print axioms jetGrowthContradiction

end ChowlaPolynomial118
