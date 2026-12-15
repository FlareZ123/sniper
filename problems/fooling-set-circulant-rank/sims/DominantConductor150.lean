import Lean

/-! Arithmetic and opposite-slice lemmas for the dominant prime-power
conductor theorem. The Fourier/Galois and restriction arguments remain
analytic in dominant-cofactor-agent150.md. -/
namespace DominantConductor150

theorem forced_phi_ge (q f ell k : Nat)
    (hell : 3 <= ell) (hq : f+1 <= q)
    (h : q+ell*k <= (ell+1)*f+1) : k <= f := by
  rw [Nat.add_mul] at h
  by_cases hn : k <= f
  · exact hn
  · have h' : ell*(f+1) <= ell*k := Nat.mul_le_mul_left _ (by omega)
    rw [Nat.mul_add] at h'
    simp at h'
    omega

theorem pure_collision_loss (ell k f : Nat) (h : k <= f) :
    (ell-1)*k <= (ell-1)*f := Nat.mul_le_mul_left _ h

theorem odd_phi_gap (k f : Nat) (hk : k%2=1) (hf : f%2=0)
    (h : k <= f) : k+1 <= f := by omega

theorem single_three_loss (k f : Nat) (h : k+1 <= f) :
    2*k <= f+k-1 := by omega

theorem single_larger_loss (ell k f : Int) (he : 5 <= ell)
    (hk : 3 <= k) (hf : k <= f) :
    (ell-1)*k <= (ell-2)*(f+k-1) := by
  have ha : (ell-2)*(2*k-1) <= (ell-2)*(f+k-1) :=
    Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
  have hb : (ell-3)*2 <= (ell-3)*k :=
    Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
  have hc : ell-2 <= (ell-3)*k := by
    rw [Int.sub_mul] at hb
    omega
  calc
    (ell-1)*k <= (ell-2)*(2*k-1) := by
      grind
    _ <= (ell-2)*(f+k-1) := ha

theorem repeated_prime_loss (ell k m f : Int) (he : 3 <= ell)
    (hm : 1 <= m) (hk : ell*m <= k) (hf : k <= f) :
    (ell-1)*m <= (ell-2)*f := by
  have h3 : 3*m <= ell*m := Int.mul_le_mul_of_nonneg_right he (by omega)
  have h1 : (ell-1)*m <= (3*(ell-2))*m :=
    Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
  have h2 : (ell-2)*(3*m) <= (ell-2)*f :=
    Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
  calc
    (ell-1)*m <= (3*(ell-2))*m := h1
    _ = (ell-2)*(3*m) := by grind
    _ <= (ell-2)*f := h2

-- Algebraic dichotomy used when both opposite offsets are nonzero.
theorem paired_values (a b u v : Rat) (hu : u != 0) (hv : v != 0)
    (h : a*b=0) (h' : (a-u)*(b-v)=0) :
    (a=0 ∧ b=v) ∨ (a=u ∧ b=0) := by
  grind

theorem opposite_offsets (u v t r : Rat) (hr : r != 0)
    (h1 : u*t=r) (h2 : (-v)*t=r) : u = -v := by
  grind

#print axioms forced_phi_ge
#print axioms pure_collision_loss
#print axioms odd_phi_gap
#print axioms single_three_loss
#print axioms single_larger_loss
#print axioms repeated_prime_loss
#print axioms paired_values
#print axioms opposite_offsets
end DominantConductor150
