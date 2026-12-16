import Std
import Init.Grind.Ring.Field
open Lean.Grind

/-! Algebraic and dimension-arithmetic core of the quadratic-extension
carrier obstruction. The subspace dimension formula and existence of a
linear subspace extending a prescribed span are used in the paper proof;
this file does not claim to formalize finite field linear algebra. -/
namespace QuadraticCarrier25
variable {K : Type} [Field K]

def carrier (F W : K → Prop) (c x : K) : Prop :=
  ∃ w, W w ∧ ∃ a, F a ∧ x = w + a*c

theorem normalize_external (F W : K → Prop) (c u v a b : K)
    (hv : v ≠ 0) (ha : F a) (hb : F b)
    (h1 : W v⁻¹) (h2 : W (u*v⁻¹))
    (hadd : ∀ x y, W x → W y → W (x+y))
    (hsmul : ∀ s x, F s → W x → W (s*x)) :
    carrier F W c (v⁻¹*(a+b*(u+v*c))) := by
  refine ⟨a*v⁻¹ + b*(u*v⁻¹), hadd _ _ (hsmul _ _ ha h1) (hsmul _ _ hb h2), b, hb, ?_⟩
  grind

theorem carrier_contains_base_pencil (F W : K → Prop) (c a b : K)
    (ha : F a) (hb : F b) (h1 : W 1)
    (hsmul : ∀ s x, F s → W x → W (s*x)) :
    carrier F W c (a+b*c) := by
  refine ⟨a*1, hsmul _ _ ha h1, b, hb, ?_⟩
  grind

theorem scaled_internal (F W : K → Prop) (r x a b : K)
    (ha : F a) (hb : F b) (hx : W x) (hr : W (r*x))
    (hadd : ∀ x y, W x → W y → W (x+y))
    (hsmul : ∀ s x, F s → W x → W (s*x)) :
    W (x*(a+b*r)) := by
  have h := hadd _ _ (hsmul _ _ ha hx) (hsmul _ _ hb hr)
  have he : x*(a+b*r)=a*x+b*(r*x) := by grind
  rw [he]
  exact h

-- h is the dimension chosen for the internal carrier.  When the
-- number of external pencils s is at most the number k of internal
-- pencils, all 1+2(s-1) prescribed elements fit in this carrier.
-- The strict inequality d < 2h makes every internal pencil fit by the
-- ordinary subspace dimension formula.
theorem carrier_budget (d k s : Nat) (hd : 1 ≤ d) (hs : 1 ≤ s)
    (hks : s ≤ k) (hdeg : d ≤ 2*(k+s)-3) :
    let h := min d (k+s-1)
    min d (2*s-1) ≤ h ∧ d < 2*h ∧ h+1 ≤ k+s := by
  dsimp
  omega

theorem quintic_four_budget : min 5 (2*2-1)=3 ∧ 5 < 2*3 ∧ 3+1=4 := by decide

end QuadraticCarrier25
#print axioms QuadraticCarrier25.normalize_external
#print axioms QuadraticCarrier25.carrier_contains_base_pencil
#print axioms QuadraticCarrier25.scaled_internal
#print axioms QuadraticCarrier25.carrier_budget
#print axioms QuadraticCarrier25.quintic_four_budget
