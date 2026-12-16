import Lean
namespace ScherbakPell94

-- h=1: final residual discriminant at ambient degree = rank+2.
theorem top_discriminant (b L : Int) :
  let d := b+L+1
  let K := d-1
  d*((b+1)^2-4*K)-(b-1)^2*K = (b-(2*L+1))^2-8*L*(L+1) := by
  dsimp
  grind

theorem pell_equiv (u v : Int) :
  (2*v)^2-2*(u^2-1) = -2*(u^2-2*v^2-1) := by grind

-- A positive nontrivial solution descends to a smaller nonnegative one.
theorem descent_bounds (u v : Int) (hu : 0 < u) (hv : 0 < v)
    (hp : u^2-2*v^2=1) : 0 < 3*u-4*v ∧ 0 ≤ 3*v-2*u ∧ 3*v-2*u < v := by
  have hv2 : 2 ≤ v := by
    by_cases h : 2 ≤ v
    · exact h
    · have he : v=1 := by omega
      subst v
      by_cases h2 : u≤1
      · have he2 : u=1 := by omega
        subst u
        grind
      · have h3 := Int.mul_nonneg (show 0 ≤ u-2 by omega) (show 0 ≤ u+2 by omega)
        grind
  have hpos : 0 < 3*u-4*v := by
    by_cases h : 0 < 3*u-4*v
    · exact h
    · have h2 := Int.mul_nonneg (show 0 ≤ 4*v-3*u by omega) (show 0 ≤ 4*v+3*u by omega)
      have h3 := Int.mul_nonneg (show 0 ≤ v by omega) (show 0 ≤ v by omega)
      grind
  have hnonneg : 0 ≤ 3*v-2*u := by
    by_cases h : 0 ≤ 3*v-2*u
    · exact h
    · have h2 := Int.mul_pos (show 0 < 2*u-3*v by omega) (show 0 < 2*u+3*v by omega)
      have h3 := Int.mul_nonneg (show 0 ≤ v-2 by omega) (show 0 ≤ v+2 by omega)
      grind
  have huv : v < u := by
    by_cases h : v < u
    · exact h
    · have h2 := Int.mul_nonneg (show 0 ≤ v-u by omega) (show 0 ≤ v+u by omega)
      have h3 := Int.mul_nonneg (show 0 ≤ v by omega) (show 0 ≤ v by omega)
      grind
  exact ⟨hpos,hnonneg,by omega⟩

-- Exact forward and reverse Pell transformations preserve the quadratic form.
theorem step_invariant (u v : Int) :
  (3*u+4*v)^2-2*(2*u+3*v)^2 = u^2-2*v^2 := by grind

theorem descent_invariant (u v : Int) :
  (3*u-4*v)^2-2*(3*v-2*u)^2 = u^2-2*v^2 := by grind

theorem descent_inverse (u v : Int) :
  3*(3*u-4*v)+4*(3*v-2*u)=u ∧
  2*(3*u-4*v)+3*(3*v-2*u)=v := by omega

def pell : Nat → Int × Int
  | 0 => (1,0)
  | n+1 => let (u,v) := pell n; (3*u+4*v,2*u+3*v)

theorem pell_valid (n : Nat) : (pell n).1^2-2*(pell n).2^2=1 := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp only [pell]
    rw [step_invariant]
    exact ih

theorem first_three : pell 1=(3,2) ∧ pell 2=(17,12) ∧ pell 3=(99,70) := by decide

#print axioms top_discriminant
#print axioms pell_equiv
#print axioms descent_bounds
#print axioms step_invariant
#print axioms descent_invariant
#print axioms descent_inverse
#print axioms pell_valid
#print axioms first_three
end ScherbakPell94
