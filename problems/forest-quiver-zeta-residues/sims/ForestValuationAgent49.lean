import Std

/- Arithmetic cores of Agent49's weighted rank-one forest-quiver lemma.
   These do not formalize tree-poset series or p-adic fields. -/
namespace ForestValuationAgent49

def doubleYNumerator (D E U V Z : Int) : Int :=
  D^3*E^3 - D^3*E^2*V*Z - D^2*E^3*U*Z + D^2*E^2*U*V*Z +
  D^2*E^2*U*Z^2 - D^2*E^2*U*Z + D^2*E^2*V*Z^2 -
  D^2*E^2*V*Z - D^2*E^2*Z^2 + D^2*E*V*Z^2 +
  D*E^2*U*Z^2 - D*E*U*V*Z^3

-- Clearing the seven common denominators and the two leaf denominators
-- in the four-term exact sum for the double-Y rational function.
theorem doubleYClearing (D E U V Z : Int) :
  (1-Z)*(D^2*E^2*(D-Z)*(E-Z)*(U-1)*(V-1) +
    D*E^2*(D-U)*(D-Z)*(V-1)*(D*E-Z) +
    E*D^2*(E-V)*(E-Z)*(U-1)*(D*E-Z)) +
    D*E*(D-U)*(D-Z)*(E-V)*(E-Z)*(D*E-Z) =
  (1-D)*(1-E)*doubleYNumerator D E U V Z := by
  unfold doubleYNumerator
  grind

-- Positive q-degree terms have strictly positive scaled p-adic valuation
-- whenever their t-degree is smaller than the total mass.
theorem positiveValuationBand (m f h s : Int)
    (hm : 0 < m) (hf : 0 < f) (hh : 1 <= h) (hs : s < m) :
    0 < f*(m*h-s) := by
  have hmh : m <= m*h := by
    have := Int.mul_le_mul_of_nonneg_left hh (Int.le_of_lt hm)
    simpa using this
  exact Int.mul_pos hf (by omega)

-- Negative connected ideal exponents: the complement has at least k
-- positive-mass components, and n>=2, k>=2.
theorem negativeExponentBand (m n k w : Int)
    (hm : 0 < m) (hn : 2 <= n) (hk : 2 <= k) (hw : k <= w) :
    m*(n-2)+2 <= m*((n-1)*(k-1)-1)+w := by
  have hr : 0 <= n-1 := by omega
  have hkk : 1 <= k-1 := by omega
  have h1 := Int.mul_le_mul_of_nonneg_left hkk hr
  have h2 : n-2 <= (n-1)*(k-1)-1 := by omega
  have h3 := Int.mul_le_mul_of_nonneg_left h2 (Int.le_of_lt hm)
  omega

-- Distinct source terms of the Laurent expansion cannot contribute to
-- its initial coefficient if the correction exponents strictly increase.
def coefficientAt (j : Int) (terms : List (Int × Int)) : Int :=
  (terms.map (fun x => if x.1 = j then x.2 else 0)).sum

theorem coefficientAtCons (j : Int) (x : Int × Int) (xs : List (Int × Int)) :
    coefficientAt j (x :: xs) = (if x.1 = j then x.2 else 0) + coefficientAt j xs := by
  simp [coefficientAt]

theorem coefficientAtAppend (j : Int) (a b : List (Int × Int)) :
    coefficientAt j (a ++ b) = coefficientAt j a + coefficientAt j b := by
  simp [coefficientAt, List.sum_append]

theorem coefficientAtAbove (j : Int) (terms : List (Int × Int))
    (h : ∀ x ∈ terms, j < x.1) : coefficientAt j terms = 0 := by
  induction terms with
  | nil => simp [coefficientAt]
  | cons x xs ih =>
    have hx : j < x.1 := h x (by simp)
    have hh : ∀ y ∈ xs, j < y.1 := by
      intro y hy
      exact h y (by simp [hy])
    have hne : x.1 ≠ j := by omega
    rw [coefficientAtCons, ih hh]
    simp [hne]

-- The two types of leading terms have signs +1 and -1, respectively.
def signedTerms (a b : List Int) : List (Int × Int) :=
  a.map (fun j => (j, 1)) ++ b.map (fun j => (j, -1))

theorem positiveCount (j : Int) (a : List Int) :
    coefficientAt j (a.map (fun s => (s, 1))) =
      (a.filter (fun s => s == j)).length := by
  induction a with
  | nil => simp [coefficientAt]
  | cons x xs ih =>
    by_cases h : x = j
    · simp [List.map_cons, coefficientAtCons, h, ih]
      omega
    · simp [List.map_cons, coefficientAtCons, h, ih]

theorem negativeCount (j : Int) (a : List Int) :
    coefficientAt j (a.map (fun s => (s, -1))) =
      -((a.filter (fun s => s == j)).length : Int) := by
  induction a with
  | nil => simp [coefficientAt]
  | cons x xs ih =>
    by_cases h : x = j
    · simp [List.map_cons, coefficientAtCons, h, ih]
      omega
    · simp [List.map_cons, coefficientAtCons, h, ih]

theorem initialSignedCount (j : Int) (a b corrections : List (Int × Int))
    (h : ∀ x ∈ corrections, j < x.1) :
    coefficientAt j (a ++ b ++ corrections) =
      coefficientAt j a + coefficientAt j b := by
  rw [coefficientAtAppend, coefficientAtAppend, coefficientAtAbove j corrections h]
  omega

theorem sourcePairInitial (j : Int) (a b : List Int)
    (corrections : List (Int × Int)) (h : ∀ x ∈ corrections, j < x.1) :
    coefficientAt j (signedTerms a b ++ corrections) =
      ((a.filter (fun s => s == j)).length : Int) -
      ((b.filter (fun s => s == j)).length : Int) := by
  rw [signedTerms, initialSignedCount j _ _ corrections h, positiveCount, negativeCount]
  omega

-- Root-branch valuation exclusion, in the scaled integral form used in
-- the proof: f*(m-M)*B >= f*(m-M)*d > M*m*v is incompatible with the
-- branch-ratio and low-degree constraints. No division is required.
theorem branchMassExclusion (m M f v d A B J : Int)
    (hm : 0 < m) (hM : 0 < M) (hMm : M < m) (hf : 0 < f)
    (_hd : 0 < d) (hB : d <= B) (hbound : B <= M*A)
    (hJ : J = m*A-B) (hlow : f*J <= m*v)
    (hstrict : M*m*v < f*(m-M)*d) : False := by
  have hma := Int.mul_le_mul_of_nonneg_left hbound (Int.le_of_lt hm)
  have hmul : (m-M)*B <= M*J := by
    subst J
    grind
  have h1 := Int.mul_le_mul_of_nonneg_left hmul (Int.le_of_lt hf)
  have h2 := Int.mul_le_mul_of_nonneg_left hlow (Int.le_of_lt hM)
  have h3 := Int.mul_le_mul_of_nonneg_left hB (by omega : 0 <= m-M)
  have h4 := Int.mul_le_mul_of_nonneg_left h3 (Int.le_of_lt hf)
  grind

end ForestValuationAgent49

#print axioms ForestValuationAgent49.doubleYClearing
#print axioms ForestValuationAgent49.positiveValuationBand
#print axioms ForestValuationAgent49.negativeExponentBand
#print axioms ForestValuationAgent49.sourcePairInitial
#print axioms ForestValuationAgent49.branchMassExclusion
