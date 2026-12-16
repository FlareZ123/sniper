import Std
set_option warningAsError true
open Lean.Grind
namespace InteriorReversible69

section Field
variable {F : Type} [Field F]

def B (l x y : F) : F := l / ((1+x)*(1+y))
def f (t x : F) : F := t/(1+x)
def finv (t x : F) : F := t/x-1

theorem binary_reversible_mul (l t x y : F) (ht : t ≠ 0)
    (hx : x ≠ 0) (hy : y ≠ 0) :
    B l (finv t x) (finv t y) = (l/t^2)*x*y := by
  unfold B finv
  grind

theorem scaled_mul_closed (K : F → Prop) (l t : F)
    (hl : l ≠ 0) (ht : t ≠ 0) (h0 : K 0)
    (hB : ∀ x y, K x → K y → 1+x ≠ 0 → 1+y ≠ 0 → K (B l x y))
    (hi : ∀ x, K x → x ≠ 0 → K (finv t x)) :
    ∀ x y, K (x/(l/t^2)) → K (y/(l/t^2)) → K ((x*y)/(l/t^2)) := by
  intro x y hx hy
  by_cases h : x=0
  · subst x
    have he : 0*y/(l/t^2) = (0:F) := by grind
    rw [he]; exact h0
  by_cases k : y=0
  · subst y
    have he : x*0/(l/t^2) = (0:F) := by grind
    rw [he]; exact h0
  have hb : l/t^2 ≠ 0 := by grind
  have hx' : x/(l/t^2) ≠ 0 := by grind
  have hy' : y/(l/t^2) ≠ 0 := by grind
  have u := hi _ hx hx'
  have v := hi _ hy hy'
  have hu : 1+finv t (x/(l/t^2)) ≠ 0 := by unfold finv; grind
  have hv : 1+finv t (y/(l/t^2)) ≠ 0 := by unfold finv; grind
  have w := hB _ _ u v hu hv
  rw [binary_reversible_mul l t _ _ ht hx' hy'] at w
  have eq : (l/t^2)*(x/(l/t^2))*(y/(l/t^2)) = (x*y)/(l/t^2) := by grind
  rw [eq] at w
  exact w

theorem conjugate_forward (b t x : F) (hb : b ≠ 0) (hx : x ≠ -b) :
    b*f t (x/b) = (b^2*t)/(x-(-b)) := by
  unfold f
  grind

theorem conjugate_inverse (b t x : F) (hb : b ≠ 0) (hx : x ≠ 0) :
    b*finv t (x/b) = -b+(b^2*t)/x := by
  unfold finv
  grind

theorem recover_c (a c x : F) (hx : x ≠ 0) :
    x*(a+c/x)=a*x+c := by grind

theorem small_inverse (a c x p : F) (hx : x ≠ 0) (hp : p ≠ 0) :
    p*(a+c/(x*p))=a*p+c/x := by grind

theorem large_inverse (a c x p : F) (hp : p ≠ 0)
    (hd : x*p ≠ a) :
    p*(c/(x*p-a))=c/(x-a/p) := by grind

theorem small_c_inverse (a c p : F) (hc : c ≠ 0) (hp : p ≠ 0) :
    p*(a+c/(c^2*p))=a*p+1/c := by grind

theorem large_c_inverse (a c p : F) (hc : c ≠ 0) (hp : p ≠ 0)
    (hd : c^2*p ≠ a) :
    p*(c/(c^2*p-a))=c/(c^2-a/p) := by grind

-- The analytic argument supplies roots near 1. This abstract result checks
-- the exact final closure obligation without presupposing addition.
theorem power_closed (P : F → Prop)
    (hMul : ∀ x y, P x → P y → P (x*y)) (hOne : P 1) :
    ∀ x, P x → ∀ n : Nat, P (x^n) := by
  intro x hx n
  induction n with
  | zero =>
    have he : x^0 = (1:F) := by grind
    rw [he]; exact hOne
  | succ n ih =>
    have he : x^(n+1)=x^n*x := by grind
    rw [he]
    exact hMul _ _ ih hx

theorem roots_generate (P : F → Prop) (hZero : P 0) (hOne : P 1)
    (hMul : ∀ x y, P x → P y → P (x*y))
    (hRoots : ∀ x, x ≠ 0 → ∃ y : F, ∃ n : Nat, P y ∧ y^n=x) :
    ∀ x, P x := by
  intro x
  by_cases hx : x=0
  · subst x; exact hZero
  · obtain ⟨y,n,hy,heq⟩ := hRoots x hx
    rw [← heq]
    exact power_closed P hMul hOne y hy n

end Field

section Maps
variable {X : Type} (P : X → Prop)

def Preserves (g : X → X) : Prop := ∀ x, P x → P (g x)

-- If H = p ∘ g and the inverse of H preserves P, extract the inverse of g.
theorem right_factor_inverse (p g h invh invg : X → X)
    (hp : Preserves P p) (hi : Preserves P invh)
    (hh : ∀ x, h x = p (g x))
    (hleft : ∀ x, invh (h x) = x) (hright : ∀ x, g (invg x) = x) :
    Preserves P invg := by
  intro x hx
  have he : invh (p x) = invg x := by
    have e := hleft (invg x)
    rw [hh, hright] at e
    exact e
  rw [← he]
  exact hi _ (hp _ hx)

-- If H = g ∘ p, use the same cancellation on the other side.
theorem left_factor_inverse (p g h invh invg : X → X)
    (hp : Preserves P p) (hi : Preserves P invh)
    (hh : ∀ x, h x = g (p x))
    (hright : ∀ x, h (invh x) = x) (hleft : ∀ x, invg (g x) = x) :
    Preserves P invg := by
  intro x hx
  have he : p (invh x) = invg x := by
    have e := congrArg invg (hright x)
    rw [hh, hleft] at e
    exact e
  rw [← he]
  exact hp _ (hi _ hx)

end Maps

#print axioms binary_reversible_mul
#print axioms scaled_mul_closed
#print axioms conjugate_forward
#print axioms conjugate_inverse
#print axioms recover_c
#print axioms small_inverse
#print axioms large_inverse
#print axioms small_c_inverse
#print axioms large_c_inverse
#print axioms power_closed
#print axioms roots_generate
#print axioms right_factor_inverse
#print axioms left_factor_inverse
end InteriorReversible69
