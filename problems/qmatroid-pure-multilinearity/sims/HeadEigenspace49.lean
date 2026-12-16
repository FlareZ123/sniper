import Std
open Lean.Grind

namespace HeadEigenspace49

-- The cubic obstruction works in every field of characteristic two.
theorem cubicMoment {K : Type} [CommRing K] [IsCharP K 2] (r : K) :
    1 + r^3 + (1+r)^3 = r*(1+r) := by grind

theorem cubicNonzero {K : Type} [Field K] [IsCharP K 2]
    (r : K) (h0 : r ≠ 0) (h1 : r ≠ 1) :
    1 + r^3 + (1+r)^3 ≠ 0 := by
  rw [cubicMoment]
  have h : 1+r ≠ 0 := by
    intro hz
    have he : r=1 := by grind
    exact h1 he
  grind

-- A coordinate description of the mixed exterior-square operator.
def delta {K I : Type} [Zero K] [One K] [DecidableEq I] (i j : I) : K :=
  if i=j then 1 else 0

def mixed {K I : Type} [CommRing K] [DecidableEq I]
    (R : I → I → K) (i j a b : I) : K :=
  delta a i * R b j + delta b i * R a j +
    R a i * delta b j + R b i * delta a j

-- For each of the three eigenbasis columns, any off-diagonal entry is
-- isolated by a wedge with a different eigenbasis vector.
theorem isolateOffDiag {K I : Type} [CommRing K] [DecidableEq I]
    (R : I → I → K) (i j a : I) (hij : i ≠ j) (hai : a ≠ i) (haj : a ≠ j)
    (h : mixed R i j a j = 0) : R a i = 0 := by
  simp [mixed, delta, hij, Ne.symm hij, hai, haj, Ne.symm hai, Ne.symm haj] at h
  grind

theorem isolateDiag {K I : Type} [CommRing K] [IsCharP K 2] [DecidableEq I]
    (R : I → I → K) (i j : I) (hij : i ≠ j)
    (h : mixed R i j i j = 0) : R i i = R j j := by
  have he : R j j + R i i = 0 := by
    simp [mixed, delta, hij, Ne.symm hij] at h
    grind
  grind

-- It is enough to use exactly three independent eigenvectors, after a basis change.
def three {I : Type} (i0 i1 i2 x : I) : Prop := x=i0 ∨ x=i1 ∨ x=i2

theorem thirdIndex {I : Type} [DecidableEq I] (i0 i1 i2 i a : I)
    (h01 : i0 ≠ i1) (h02 : i0 ≠ i2) (h12 : i1 ≠ i2)
    (hi : three i0 i1 i2 i) : ∃ j, three i0 i1 i2 j ∧ i ≠ j ∧ a ≠ j := by
  rcases hi with h | h | h
  · subst i
    by_cases ha : a=i1
    · exact ⟨i2, Or.inr (Or.inr rfl), h02, by simpa [ha] using h12⟩
    · exact ⟨i1, Or.inr (Or.inl rfl), h01, ha⟩
  · subst i
    by_cases ha : a=i0
    · exact ⟨i2, Or.inr (Or.inr rfl), h12, by simpa [ha] using h02⟩
    · exact ⟨i0, Or.inl rfl, Ne.symm h01, ha⟩
  · subst i
    by_cases ha : a=i0
    · exact ⟨i1, Or.inr (Or.inl rfl), Ne.symm h12, by simpa [ha] using h01⟩
    · exact ⟨i0, Or.inl rfl, Ne.symm h02, ha⟩

theorem eigenColumnsScalar {K I : Type} [CommRing K] [IsCharP K 2] [DecidableEq I]
    (R : I → I → K) (i0 i1 i2 : I)
    (h01 : i0 ≠ i1) (h02 : i0 ≠ i2) (h12 : i1 ≠ i2)
    (h : ∀ i j, three i0 i1 i2 i → three i0 i1 i2 j → i ≠ j →
        ∀ a b, mixed R i j a b = 0) :
    ∀ i, three i0 i1 i2 i → ∀ a, R a i = delta a i * R i0 i0 := by
  intro i hi a
  by_cases hai : a=i
  · subst a
    by_cases h0 : i=i0
    · subst i
      simp [delta]
      grind
    · have he := isolateDiag R i i0 h0 (h i i0 hi (Or.inl rfl) h0 i i0)
      simp [delta]
      grind
  · obtain ⟨j,hj,hij,haj⟩ := thirdIndex i0 i1 i2 i a h01 h02 h12 hi
    have he := isolateOffDiag R i j a hij hai haj (h i j hi hj hij a j)
    simp [delta,hai]
    grind

-- Literal 3x3 determinant in characteristic two.
def det3 {K : Type} [CommRing K]
    (a b c d e f g h i : K) : K :=
  a*e*i + b*f*g + c*d*h - c*e*g - b*d*i - a*f*h

theorem diagonalDet3 {K : Type} [CommRing K] (r : K) :
    det3 r 0 0 0 r 0 0 0 r = r^3 := by unfold det3; grind

-- After the exterior-square constraints, the cubic graph moment cannot vanish.
-- The nonzero-column hypotheses are consequences of invertibility of R and I+R.
theorem noThreeEigenvectors {K I : Type} [Field K] [IsCharP K 2] [DecidableEq I]
    (R : I → I → K) (i0 i1 i2 : I)
    (h01 : i0 ≠ i1) (h02 : i0 ≠ i2) (h12 : i1 ≠ i2)
    (h : ∀ i j, three i0 i1 i2 i → three i0 i1 i2 j → i ≠ j →
        ∀ a b, mixed R i j a b = 0)
    (hn0 : ∃ a, R a i0 ≠ 0)
    (hn1 : ∃ a, R a i0 + delta a i0 ≠ 0)
    (hc : 1 +
      det3 (R i0 i0) (R i0 i1) (R i0 i2) (R i1 i0) (R i1 i1) (R i1 i2)
        (R i2 i0) (R i2 i1) (R i2 i2) +
      det3 (1+R i0 i0) (R i0 i1) (R i0 i2) (R i1 i0) (1+R i1 i1) (R i1 i2)
        (R i2 i0) (R i2 i1) (1+R i2 i2) = 0) : False := by
  have hs := eigenColumnsScalar R i0 i1 i2 h01 h02 h12 h
  let r := R i0 i0
  have h0 : r ≠ 0 := by
    intro he
    obtain ⟨a,ha⟩ := hn0
    apply ha
    rw [hs i0 (Or.inl rfl) a]
    change delta a i0 * r = 0
    rw [he]
    grind
  have h1 : r ≠ 1 := by
    intro he
    obtain ⟨a,ha⟩ := hn1
    apply ha
    rw [hs i0 (Or.inl rfl) a]
    change delta a i0*r + delta a i0 = 0
    rw [he]
    grind
  have h00 : three i0 i1 i2 i0 := Or.inl rfl
  have h11 : three i0 i1 i2 i1 := Or.inr (Or.inl rfl)
  have h22 : three i0 i1 i2 i2 := Or.inr (Or.inr rfl)
  have d1 := hs i1 h11 i1
  have d2 := hs i2 h22 i2
  have e01 := hs i1 h11 i0
  have e02 := hs i2 h22 i0
  have e10 := hs i0 h00 i1
  have e12 := hs i2 h22 i1
  have e20 := hs i0 h00 i2
  have e21 := hs i1 h11 i2
  simp [delta,h01,h02,h12,Ne.symm h01,Ne.symm h02,Ne.symm h12] at d1 d2 e01 e02 e10 e12 e20 e21
  rw [d1,d2,e01,e02,e10,e12,e20,e21] at hc
  have hf : 1 + r^3 + (1+r)^3 = 0 := by
    unfold det3 at hc
    change 1 + r^3 + (1+r)^3 = 0
    dsimp [r]
    grind
  exact cubicNonzero r h0 h1 hf

#print axioms cubicMoment
#print axioms cubicNonzero
#print axioms eigenColumnsScalar
#print axioms noThreeEigenvectors
end HeadEigenspace49
