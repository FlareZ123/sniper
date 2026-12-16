import Std
namespace MooreDirection17

-- Counting two disjoint direction sets represented by membership bits.
def bcount (xs : List (Bool × Bool)) (side : Bool) : Nat :=
  (xs.map (fun p => if (if side then p.1 else p.2) then 1 else 0)).sum

theorem paired_direction_capacity (xs : List (Bool × Bool))
    (h : ∀ p ∈ xs, ¬ (p.1 = true ∧ p.2 = true)) :
    bcount xs true + bcount xs false ≤ xs.length := by
  induction xs with
  | nil => simp [bcount]
  | cons p ps ih =>
    have hp := h p (by simp)
    have hps : ∀ q ∈ ps, ¬ (q.1 = true ∧ q.2 = true) := by
      intro q hq
      exact h q (by simp [hq])
    have hi := ih hps
    rcases p with ⟨b,c⟩
    cases b <;> cases c <;> simp [bcount] at hp ⊢ hi <;> omega

theorem four_point_obstruction (xs : List (Bool × Bool)) (R : Nat)
    (hcap : ∀ p ∈ xs, ¬ (p.1 = true ∧ p.2 = true))
    (h1 : bcount xs true = R) (h2 : bcount xs false = R)
    (hlen : xs.length = 2*R-1) (hR : 0 < R) : False := by
  have h := paired_direction_capacity xs hcap
  omega

-- An all-occupied Hall cut leaves no slack except the computed X.
theorem maximum_deficit_full (R s h A C X : Nat)
    (_hR : 0 < R) (_hs : 1 ≤ s) (hmax : h = s-1)
    (hA : A ≤ R*(s-1)) (hC : C ≤ R*(s-1))
    (he : X + R*(s-1) + R*h = A+C) :
    A = R*(s-1) ∧ C = R*(s-1) ∧ X = 0 := by
  subst h
  omega

-- Exact polynomial identity yielding rho > B/(2a).
theorem trace_bound_identity (d ell s a : Int) :
    2*(2*d*(ell-1)*a*a + 2*s*ell*ell*(d+1)-4*s*ell-8*d*s*(ell-1))
      -s*(ell-1)*((2*d+1)*ell-4*d) =
    d*(4*a*a*(ell-1)+2*s*(ell-2)*(ell-3)) + s*ell*(3*ell-7) := by grind

theorem trace_bound_positive (d ell s a : Int)
    (hd : 1 ≤ d) (he : 3 ≤ ell) (hs : 2 ≤ s) :
    0 < 2*(2*d*(ell-1)*a*a + 2*s*ell*ell*(d+1)-4*s*ell-8*d*s*(ell-1))
      -s*(ell-1)*((2*d+1)*ell-4*d) := by
  rw [trace_bound_identity]
  have h1 : 0 ≤ a*a := by
    by_cases h : 0 ≤ a
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  have h2 : 0 ≤ 4*a*a*(ell-1) := by
    have hh : 0 ≤ (4*(a*a))*(ell-1) := Int.mul_nonneg (by omega) (by omega)
    have heq : 4*a*a*(ell-1) = (4*(a*a))*(ell-1) := by grind
    omega
  have h3 : 0 ≤ 2*s*(ell-2)*(ell-3) := by
    have hp : 0 ≤ 2*s*(ell-2) := Int.mul_nonneg (by omega) (by omega)
    exact Int.mul_nonneg hp (by omega)
  have h4 : 0 ≤ d*(4*a*a*(ell-1)+2*s*(ell-2)*(ell-3)) := Int.mul_nonneg (by omega) (by omega)
  have h5 : 0 < s*ell := Int.mul_pos (by omega) (by omega)
  have h6 : 0 < s*ell*(3*ell-7) := Int.mul_pos h5 (by omega)
  omega

#print axioms paired_direction_capacity
#print axioms four_point_obstruction
#print axioms maximum_deficit_full
#print axioms trace_bound_identity
#print axioms trace_bound_positive
end MooreDirection17
