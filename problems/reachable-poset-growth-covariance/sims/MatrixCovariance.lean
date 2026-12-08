import Std

/-! Abstract noncommutative diamond cancellation and spectral-channel transport.
The matrix spectral theorem and poset interpretation are analytic. -/
namespace MatrixCovariance

section Mul
variable {M : Type} [Mul M] [OfNat M 1]
variable (assoc : ∀ a b c : M, (a*b)*c=a*(b*c))
variable (rightOne : ∀ a : M, a*1=a)
include assoc rightOne

theorem right_cancel_by_inverse {a b k kinv : M} (hki : k*kinv=1)
    (h : a*k=b*k) : a=b := by
  have hh := congrArg (fun x : M => x*kinv) h
  rw [assoc, assoc, hki, rightOne, rightOne] at hh
  exact hh

/-- The antichain prefix is invertible, so no inverse of a singular birth
weight is required. The two isolated diamonds turn the general diamond into
commutativity of the two weights. -/
theorem antichain_weights_commute {a b u v z zi k ki : M}
    (hz : z*zi=1) (hk : k*ki=1)
    (ha : (u*a)*k=(a*z)*k) (hb : (v*b)*k=(b*z)*k)
    (diamond : (b*(u*a))*k=(a*(v*b))*k) : a*b=b*a := by
  have ha' := right_cancel_by_inverse assoc rightOne hk ha
  have hb' := right_cancel_by_inverse assoc rightOne hk hb
  have hd := right_cancel_by_inverse assoc rightOne hk diamond
  rw [ha',hb',← assoc,← assoc] at hd
  exact (right_cancel_by_inverse assoc rightOne hz hd).symm

/-- A right-annihilation relation on a prefix transfers to every extension
with that prefix as a right-factor divisor of its history amplitude. -/
theorem right_factor_eq {a b h k s : M} (hh : a*h=b*h) (hs : s=h*k) : a*s=b*s := by
  rw [hs, ← assoc, ← assoc, hh]

variable (leftOne : ∀ a : M, 1*a=a)
include leftOne

/-- On a potentially singular history, the inverse normalizer agrees with
its canonical inverse whenever the normalizer agrees with the canonical
normalizer. Only the normalizers, not the history, are inverted. -/
theorem inverse_on_history {z zi h l li : M} (hz : zi*z=1) (hl : l*li=1)
    (eq : z*h=h*l) : zi*h=h*li := by
  calc
    zi*h = zi*(h*1) := by rw [rightOne]
    _ = zi*(h*(l*li)) := by rw [hl]
    _ = zi*((h*l)*li) := by rw [assoc]
    _ = zi*((z*h)*li) := by rw [eq]
    _ = (zi*(z*h))*li := (assoc zi (z*h) li).symm
    _ = ((zi*z)*h)*li := congrArg (fun x : M => x*li) (assoc zi z h).symm
    _ = h*li := by rw [hz,leftOne]

/-- Isolated birth transport over an arbitrary associative algebra.
The conclusion is a restricted right-ideal identity, not global equality. -/
theorem isolated_transport_on_history {z zi l li a h h' : M}
    (hz : z*zi=1) (hl : li*l=1) (hf : h=a*h')
    (diamond : zi*h=a*(h'*li)) : z*h=h*l := by
  have hInv : zi*h=h*li := by rw [diamond, ← assoc, ← hf]
  calc
    z*h = z*(h*1) := by rw [rightOne]
    _ = z*(h*(li*l)) := by rw [hl]
    _ = z*((h*li)*l) := by rw [assoc]
    _ = z*((zi*h)*l) := by rw [hInv]
    _ = (z*(zi*h))*l := (assoc z (zi*h) l).symm
    _ = ((z*zi)*h)*l := congrArg (fun x : M => x*l) (assoc z zi h).symm
    _ = h*l := by rw [hz,leftOne]

end Mul

/-- Every active channel of a composite history is active in the preceding
prefix and in any ideal of the prefix. This abstract product-support lemma
allows cancellation on active channels only. -/
theorem active_product {a b : Nat} : 0 < a*b ↔ 0<a ∧ 0<b := by
  constructor
  · intro h
    constructor
    · by_cases ha : a=0
      · simp [ha] at h
      · omega
    · by_cases hb : b=0
      · simp [hb] at h
      · omega
  · rintro ⟨ha,hb⟩
    exact Nat.mul_pos ha hb

theorem active_restriction {S : Type} (P Q : S → Prop) (h : ∀ x, P x → Q x)
    (f g : S → Rat) (eq : ∀ x, Q x → f x = g x) : ∀ x, P x → f x = g x := by
  intro x hx
  exact eq x (h x hx)

/-- After an isolated swap, equality on the image of the history determines
an operator on every nonzero spectral channel. -/
theorem image_eigenvector {V : Type} (F : V → V) (w v : V) (s t : V → V)
    (h : F (s v) = t (s v)) (hv : s v = w) : F w = t w := by
  rw [← hv]
  exact h

#print axioms right_cancel_by_inverse
#print axioms antichain_weights_commute
#print axioms right_factor_eq
#print axioms inverse_on_history
#print axioms isolated_transport_on_history
#print axioms active_product
#print axioms active_restriction
#print axioms image_eigenvector
end MatrixCovariance
