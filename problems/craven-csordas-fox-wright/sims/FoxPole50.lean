import Std

set_option autoImplicit false
namespace FoxPole50

-- Denominator pole lattice covers the numerator pole lattice,
-- written without division. n is the positive numerator index;
-- j is the nonnegative reciprocal-gamma zero index.
def Covers (a c d : Rat) : Prop :=
  ∀ n : Nat, 0 < n → ∃ j : Nat, c * (n : Rat) = a * (d + 1 + (j : Rat))

-- The exact single-grid criterion on rational parameters.
theorem covers_iff (a c d : Rat) (ha : 0 < a) (hc : 0 < c) (hd : 0 ≤ d) :
    Covers a c d ↔ ∃ M D : Nat, 0 < M ∧ D < M ∧ c = a * (M : Rat) ∧ d = (D : Rat) := by
  constructor
  · intro h
    obtain ⟨i, hi⟩ := h 1 (by omega)
    obtain ⟨j, hj⟩ := h 2 (by omega)
    have hdiff : c = a * ((j : Rat) - (i : Rat)) := by grind
    have hij : i < j := by
      by_cases hlt : i < j
      · exact hlt
      · have hn' : (j : Rat) ≤ (i : Rat) := by exact_mod_cast (show j ≤ i by omega)
        have hn'' : 0 ≤ (i : Rat) - (j : Rat) := by grind
        have hh := Rat.mul_nonneg (Rat.le_of_lt ha) hn''
        grind
    let M := j-i
    have hM : 0 < M := by omega
    have castM : (M : Rat) = (j : Rat) - (i : Rat) := by
      have he : M+i=j := by omega
      have he' : (M : Rat) + (i : Rat) = (j : Rat) := by exact_mod_cast he
      grind
    have hcM : c = a * (M : Rat) := by grind
    have hdM : d + 1 + (i : Rat) = (M : Rat) := by
      have hh : a * (d + 1 + (i : Rat) - (M : Rat)) = 0 := by grind
      rcases Rat.mul_eq_zero.mp hh with hzero | hzero
      · grind
      · grind
    have hiM : i + 1 ≤ M := by
      by_cases hle : i+1 ≤ M
      · exact hle
      · have hn' : M < i+1 := by omega
        have hn'' : (M : Rat) < (i+1 : Nat) := by exact_mod_cast hn'
        grind
    let D := M-i-1
    have hD : D < M := by omega
    have he : D+i+1=M := by omega
    have he' : (D : Rat) + (i : Rat) + 1 = (M : Rat) := by exact_mod_cast he
    exact ⟨M,D,hM,hD,hcM,by grind⟩
  · intro h
    obtain ⟨M,D,hM,hD,hcM,hdD⟩ := h
    intro n hn
    have hmn : M ≤ M*n := by
      have h := Nat.mul_le_mul_left M (show 1 ≤ n by omega)
      simpa using h
    let j := M*n-D-1
    have he : D+1+j=M*n := by omega
    have he' : (D : Rat)+1+(j : Rat) = (M : Rat)*(n : Rat) := by exact_mod_cast he
    exact ⟨j,by grind⟩

-- If both numerator lattices are individually covered by the same
-- denominator lattice, they necessarily share a positive pole location.
-- At that point a single simple reciprocal-gamma zero cannot cancel both.
theorem covered_grids_overlap (a b c d : Rat)
    (ha : 0<a) (hb : 0<b) (hc : 0<c) (hd : 0≤d)
    (hA : Covers a c d) (hB : Covers b c d) :
    ∃ n m : Nat, 0<n ∧ 0<m ∧ b*(n : Rat)=a*(m : Rat) := by
  obtain ⟨M,D,hM,_,hcM,_⟩ := (covers_iff a c d ha hc hd).mp hA
  obtain ⟨N,E,hN,_,hcN,_⟩ := (covers_iff b c d hb hc hd).mp hB
  exact ⟨N,M,hN,hM,by grind⟩

end FoxPole50

#print axioms FoxPole50.covers_iff
#print axioms FoxPole50.covered_grids_overlap
