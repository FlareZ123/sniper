import Std
namespace LaurentResonance46

/-- An arbitrary finite shift support is bounded in absolute value by M. -/
def boundedWalk (M : Nat) (w : List Int) : Prop :=
  ∀ s ∈ w, s.natAbs ≤ M

theorem general_displacement (M : Nat) (w : List Int) (hw : boundedWalk M w) :
    w.sum.natAbs ≤ M*w.length := by
  induction w with
  | nil => simp
  | cons s w ih =>
    have hs : s.natAbs ≤ M := hw s (by simp)
    have htail : boundedWalk M w := by
      intro t ht
      exact hw t (by simp [ht])
    have hi := ih htail
    have ht := Int.natAbs_add_le s w.sum
    simp only [List.sum_cons, List.length_cons, Nat.mul_succ]
    omega

/-- A fixed truncation order is eventually too short to connect the two resonances. -/
theorem general_offdiag_exclusion (M cutoff : Nat) (m : Int) (w : List Int)
    (hw : boundedWalk M w) (hend : w.sum = m ∨ w.sum = -m)
    (hlen : w.length ≤ cutoff) (hgap : M*cutoff < m.natAbs) : False := by
  have h := general_displacement M w hw
  have hmul := Nat.mul_le_mul_left M hlen
  rcases hend with hpos | hneg
  · rw [hpos] at h
    omega
  · rw [hneg, Int.natAbs_neg] at h
    omega

/-- Exact algebra behind the zero-mean Riccati quasimode.
    U' is du and subtracting a constant does not change it. -/
theorem mean_removal (K U du V mu : Rat) :
    K*(U-mu)-du-(U-mu)*(U-mu)+V =
      (K*U-du-U*U+V)-K*mu+2*mu*U-mu*mu := by
  grind

/-- Diagonal multiplication at the other resonance, in relative coordinates.
    This identity explains why the centre calculation uses parameter -m. -/
theorem translated_diagonal (m j z : Int) :
    (j-m)*(j-m+(m+z)) = j*(j-m)+(j-m)*z := by
  grind

/-- Reversal plus reflection preserves each actual step, with its sign. -/
theorem reflected_reverse_step (x y : Int) :
    (-x)-(-y) = y-x := by omega

theorem reflected_diagonal (n k : Int) :
    (-n)*((-n)+(-k)) = n*(n+k) := by grind

/-- Scalar two-site elimination, stated without dividing by the first pivot. -/
theorem determinant_elimination (a b c d f : Rat) (h : a*f = a*d-c*b) :
    a*f = a*d-b*c := by
  rw [h]
  grind

/-- The order parity conversion from K=-ik is encoded by (-i)^2=-1.
    This is the real sign factor after pairing complex powers. -/
theorem paired_sign (L : Nat) (hL : 0 < L) :
    - ((-1 : Int)^L) * ((-1 : Int)^(L-1)) = 1 := by
  obtain ⟨j,rfl⟩ : ∃ j, L=j+1 := ⟨L-1, by omega⟩
  have hsq : ∀ j : Nat, ((-1 : Int)^j)*((-1 : Int)^j)=1 := by
    intro j
    induction j with
    | zero => decide
    | succ j ih =>
      simp only [Int.pow_succ]
      grind
  simp only [Nat.add_sub_cancel, Int.pow_succ]
  have h := hsq j
  grind

#print axioms general_displacement
#print axioms general_offdiag_exclusion
#print axioms mean_removal
#print axioms translated_diagonal
#print axioms reflected_reverse_step
#print axioms reflected_diagonal
#print axioms determinant_elimination
#print axioms paired_sign
end LaurentResonance46
