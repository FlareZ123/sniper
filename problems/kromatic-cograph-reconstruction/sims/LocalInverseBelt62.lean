import Std

namespace LocalInverseBelt62

/-- The gate after cancelling the common U*C term; all rational parameters
    may be cleared by a common positive denominator before this lemma. -/
theorem gate_rearrange (C D X U B : Int) :
    C*(X+U+B) <= U*(C+D) <-> C*(X+B) <= U*D := by
  have h1 : C*(X+U+B) = C*(X+B)+C*U := by grind
  have h2 : U*(C+D) = U*D+C*U := by grind
  rw [h1,h2]
  omega

/-- Failure of the rational mass criterion forces the upper-edge first
    exponent to be less than twice the unbalanced tied mass. -/
theorem strict_first_mass (C D X U B : Int)
    (hC : 0<C) (hX : 0<X) (hU : 0<U) (hB : 0<=B)
    (hD : D<2*X) (hgate : C*(X+B)<=U*D) : C<2*U := by
  have hx : X<=X+B := by omega
  have h1 := Int.mul_le_mul_of_nonneg_left hx (show 0<=C by omega)
  have h2 := Int.mul_lt_mul_of_pos_left hD hU
  have h3 : C*X < (2*U)*X := by
    have he : U*(2*X) = (2*U)*X := by grind
    omega
  by_cases h : C<2*U
  · exact h
  · have hh : 2*U<=C := by omega
    have ht := Int.mul_le_mul_of_nonneg_right hh (show 0<=X by omega)
    omega

/-- Each biclique order is at most twice its larger-side size.  The same
    inequality holds for an arbitrary subcollection of the blocks. -/
theorem list_order_bound (xs : List (Nat × Nat))
    (h : ∀ t ∈ xs, t.2<=t.1) :
    (xs.map (fun t => t.1+t.2)).sum <= 2*(xs.map Prod.fst).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ t ∈ xs, t.2<=t.1 := by
      intro t ht; exact h t (by simp [ht])
    have hrest := ih ht
    simp only [List.map_cons,List.sum_cons]
    omega

/-- The left smaller endpoint contains at least one full largest side
    of every block; q>s makes its shifted coordinate strictly larger. -/
theorem strict_shift (A K q s D : Int) (hK : A<=K) (hq : s<q)
    (hD : D<=2*A) : D<2*(K-s+q) := by omega

/-- U>0 implies at least one genuinely unbalanced tied block; in that
    event its positive smaller side forces d>=2. -/
theorem unbalanced_side_size (d b : Nat) (hb : 0<b) (hbd : b<d) : 2<=d := by omega

/-- The exponent splitting used for the modulus on the first half of the
    radial path.  L clears the denominator of X_l; E=L*(X_l-U-db). -/
theorem path_exponent_split (L X U d b E : Int)
    (h : E=X-L*(U+d*b)) : X=E+L*U+L*d*b := by grind

/-- At the comparison radius, the majorant for the logarithmic derivative
    is exactly C; denominator clearing leaves this identity. -/
theorem derivative_budget (C D N : Int) (hN : N=C+D) : D*C=C*(N-C) := by grind

#print axioms gate_rearrange
#print axioms strict_first_mass
#print axioms list_order_bound
#print axioms strict_shift
#print axioms unbalanced_side_size
#print axioms path_exponent_split
#print axioms derivative_budget
end LocalInverseBelt62
