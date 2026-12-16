import Std

/-- The transverse Fourier matrix position of alias `ell` and input mode `j`.
    A nonzero integer period multiplier makes distinct aliases occupy
    disjoint matrix entries. -/
def aliasPosition (M : Int) (ell j : Int) : Int × Int :=
  (j + M * ell, j)

theorem aliasPosition_injective (M : Int) (hM : M ≠ 0) :
    Function.Injective (fun q : Int × Int => aliasPosition M q.1 q.2) := by
  intro a b h
  change (a.2 + M * a.1, a.2) = (b.2 + M * b.1, b.2) at h
  rcases Prod.mk.inj h with ⟨hout, hj⟩
  have hmul : M * a.1 = M * b.1 := by
    rw [hj] at hout
    exact Int.add_left_cancel hout
  have hell : a.1 = b.1 := Int.eq_of_mul_eq_mul_left hM hmul
  exact Prod.ext hell hj

/-- A fixed alias acts by a translated permutation of input modes. -/
theorem alias_output_injective (M ell : Int) :
    Function.Injective (fun j : Int => j + M * ell) := by
  intro j k h
  have : M * ell + j = M * ell + k := by simpa [Int.add_comm] using h
  exact Int.add_left_cancel this

/-- The same disjoint-offset fact in any finite transverse dimension. -/
def aliasPositionVec (m : Nat) (M : Int)
    (ell j : Fin m → Int) : (Fin m → Int) × (Fin m → Int) :=
  ((fun i => j i + M * ell i), j)

theorem aliasPositionVec_injective (m : Nat) (M : Int) (hM : M ≠ 0) :
    Function.Injective (fun q : (Fin m → Int) × (Fin m → Int) =>
      aliasPositionVec m M q.1 q.2) := by
  intro a b h
  change ((fun i => a.2 i + M * a.1 i), a.2) =
    ((fun i => b.2 i + M * b.1 i), b.2) at h
  rcases Prod.mk.inj h with ⟨hout, hj⟩
  have hell : a.1 = b.1 := by
    funext i
    have hi : a.2 i + M * a.1 i = b.2 i + M * b.1 i := congrFun hout i
    rw [congrFun hj i] at hi
    exact Int.eq_of_mul_eq_mul_left hM (Int.add_left_cancel hi)
  exact Prod.ext hell hj

#print axioms aliasPosition_injective
#print axioms alias_output_injective
#print axioms aliasPositionVec_injective
