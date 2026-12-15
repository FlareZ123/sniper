import Std

namespace TensorSelector133

abbrev Tuple (k d : Nat) := Fin k → Fin d

def replace (x : Tuple k d) (a : Fin k) (j : Fin d) : Tuple k d :=
  fun b => if b = a then j else x b

@[simp] theorem replace_at (x : Tuple k d) (a : Fin k) (j : Fin d) :
    replace x a j a = j := by simp [replace]

@[simp] theorem replace_else (x : Tuple k d) (a b : Fin k) (j : Fin d) (h : b ≠ a) :
    replace x a j b = x b := by simp [replace, h]

theorem replace_inj_on_slice (x z : Tuple k d) (a : Fin k) (j : Fin d)
    (h : x a = z a) (he : replace x a j = replace z a j) : x = z := by
  funext b
  by_cases hb : b = a
  · subst b; exact h
  · have hh := congrFun he b
    simpa [replace, hb] using hh

noncomputable def basis (x : Tuple k d) (c : Int) : Tuple k d → Int := by
  classical
  exact fun z => if z = x then c else 0

def transAt (a : Fin k) (i j : Fin d) (c : Int)
    (v : Tuple k d → Int) : Tuple k d → Int :=
  fun z => if z a = i then v z + c * v (replace z a j) else v z

theorem basis_difference (x : Tuple k d) (a : Fin k) (j : Fin d) (c : Int) :
    ∀ z, transAt a (x a) j 1 (basis (replace x a j) c) z -
      basis (replace x a j) c z = basis x c z := by
  classical
  intro z
  by_cases h : z a = x a
  · by_cases he : replace z a j = replace x a j
    · have hzx : z = x := replace_inj_on_slice z x a j h he
      subst z
      simp [transAt, basis]
      omega
    · have hzx : z ≠ x := fun hzx => he (congrArg (fun z => replace z a j) hzx)
      simp [transAt, basis, h, he, hzx]
  · have hzx : z ≠ x := fun hzx => h (congrArg (fun z => z a) hzx)
    simp [transAt, basis, h, hzx]

theorem invariant_coordinate (a : Fin k) (i j : Fin d) (c : Int)
    (v : Tuple k d → Int) (z : Tuple k d) (h : z a ≠ i) :
    transAt a i j c v z = v z := by simp [transAt, h]

theorem nonfirst_column (d : Nat) (hd : 3 ≤ d) (i : Fin d) :
    ∃ j : Fin d, j ≠ i ∧ j.val ≠ 0 := by
  let j1 : Fin d := ⟨1, by omega⟩
  let j2 : Fin d := ⟨2, by omega⟩
  by_cases hi : i = j1
  · refine ⟨j2, ?_, by simp [j2]⟩
    intro he
    have hv := congrArg Fin.val (he.trans hi)
    simp [j1, j2] at hv
  · exact ⟨j1, Ne.symm hi, by simp [j1]⟩

theorem nonfirst_factor (x z : Tuple k d) (hne : x ≠ z) :
    ∃ a : Fin k, x a ≠ z a := by
  classical
  by_cases hh : ∃ a : Fin k, x a ≠ z a
  · exact hh
  · exfalso
    apply hne
    funext a
    by_cases h : x a = z a
    · exact h
    · exact False.elim (hh ⟨a, h⟩)

theorem distinct_code_factor (b c : Fin k → Bool) (hne : b ≠ c) :
    ∃ a : Fin k, b a ≠ c a := by
  classical
  by_cases hh : ∃ a : Fin k, b a ≠ c a
  · exact hh
  · exfalso
    apply hne
    funext a
    by_cases h : b a = c a
    · exact h
    · exact False.elim (hh ⟨a, h⟩)

end TensorSelector133

#print axioms TensorSelector133.replace_inj_on_slice
#print axioms TensorSelector133.basis_difference
#print axioms TensorSelector133.invariant_coordinate
#print axioms TensorSelector133.nonfirst_column
#print axioms TensorSelector133.nonfirst_factor
#print axioms TensorSelector133.distinct_code_factor
