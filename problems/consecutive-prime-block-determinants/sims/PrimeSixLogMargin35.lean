import Std.Tactic

set_option autoImplicit false

namespace PrimeSixLogMargin35

-- Auxiliary arithmetic for the logarithmic-slack width-six theorem.
-- The prime-order, valuation and cycle arguments are mathematical prose.
def zig : List Int → Int
  | [] => 0
  | x :: xs => x - zig xs

def ChainWithin : Int → Int → List Int → Prop
  | lo, hi, [] => lo ≤ hi
  | lo, hi, x :: xs => lo ≤ x ∧ ChainWithin x hi xs

theorem zig_bounds (xs : List Int) : ∀ lo hi : Int,
    0 ≤ lo → ChainWithin lo hi xs → lo - hi ≤ zig xs ∧ zig xs ≤ hi := by
  induction xs with
  | nil =>
    intro lo hi hlo h
    simp only [ChainWithin] at h
    simp only [zig]
    omega
  | cons x xs ih =>
    intro lo hi hlo h
    simp only [ChainWithin] at h
    obtain ⟨hlx, hrest⟩ := h
    have hb := ih x hi (by omega) hrest
    simp only [zig]
    omega

theorem signed_run_bound (xs : List Int) (K : Int) (h : ChainWithin 0 K xs)
    (s : Bool) : -K ≤ (if s then zig xs else -zig xs) ∧
      (if s then zig xs else -zig xs) ≤ K := by
  have hb := zig_bounds xs 0 K (by omega) h
  cases s <;> simp only [Bool.false_eq_true, if_false, if_true] <;> omega

theorem five_run_bootstrap (E T K d big a b c f g : Int)
    (hb : big ≤ E-T) (hd : d = big+a+b+c+f+g)
    (ha : a ≤ K) (hbb : b ≤ K) (hc : c ≤ K) (hf : f ≤ K) (hg : g ≤ K) :
    E-d ≥ T-5*K := by omega

theorem four_run_span (K d a b c f : Int) (hd : d = a+b+c+f)
    (ha : a ≤ K) (hb : b ≤ K) (hc : c ≤ K) (hf : f ≤ K) :
    2*d ≤ 8*K := by omega

theorem collinearity_first_exponent (L K E : Int)
    (he : E ≤ 3*L-7*K-32) :
    E+3*K-3*L ≤ -4*K-32 := by omega

theorem collinearity_upper_error (L K E emin : Int)
    (he : E ≤ 3*L-7*K-32) (hm : emin ≥ 2*L-K-2) :
    E-emin+K-L ≤ -5*K-30 := by omega

theorem collinearity_bootstrap_error (L K E emin : Int)
    (he : E ≤ 3*L-7*K-32) (hm : emin ≥ 2*L-6*K-2) :
    E-emin+K-L ≤ -30 := by omega

theorem square_low_forward (L K f : Int) (hf : f ≤ 3*L-7*K-32) :
    f+2*K-3*L ≤ -5*K-32 := by omega

theorem square_low_backward (L K h f : Int)
    (hh : h ≤ 3*L-7*K-32) (hf : f ≥ 2*L-K-2) :
    h-f-L ≤ -6*K-30 := by omega

theorem ternary_error_scaled (L K H u v : Int)
    (hH : H ≤ 6*L-14*K-64) (hu : 6*u ≤ H)
    (hspan : 6*(u-v) ≤ 8*K) :
    6*(2*u-v-L) ≤ -6*K-64 := by omega

theorem ternary_cofactor_error_scaled (L K H u : Int)
    (hH : H ≤ 6*L-14*K-64) (hu : 6*u ≤ H) :
    3*(K+2*u-2*L) ≤ -11*K-64 := by omega

#print axioms zig_bounds
#print axioms signed_run_bound
#print axioms five_run_bootstrap
#print axioms four_run_span
#print axioms collinearity_first_exponent
#print axioms collinearity_upper_error
#print axioms collinearity_bootstrap_error
#print axioms square_low_forward
#print axioms square_low_backward
#print axioms ternary_error_scaled
#print axioms ternary_cofactor_error_scaled

end PrimeSixLogMargin35
