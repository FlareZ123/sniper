import Std

/-! Model-II half-minus-two obstruction. The analytic paper supplies the
finite-field geometry, derivative products, and power-of-two cardinalities.
Here the actual algebraic bridge to a linearized quadratic, its kernel
polynomial, and the missing-pair obstruction are checked for arbitrary types. -/
namespace ModelIIHalf30
open Lean.Grind

section Algebra
variable {F : Type} [Field F]
variable (char2 : ∀ x : F, x+x=0)

/-- From the projected derivative factorization, after clearing the missing
intercept polynomial, two normalized projection factors agree. -/
theorem common_factor (u w alpha beta p r : F) (hu : u ≠ 0)
    (h1 : w=alpha*u*p) (h2 : w=beta*u*r) : alpha*p=beta*r := by
  have he : u*(alpha*p)=u*(beta*r) := by grind
  have h := congrArg (fun z : F => u⁻¹*z) he
  simpa only [← Semiring.mul_assoc, Field.inv_mul_cancel hu, Semiring.one_mul] using h

include char2

/-- Two distinct normalized slopes cannot cancel both quadratic terms. -/
theorem quadratic_part_nonzero (b c alpha beta : F) (hb : b ≠ c)
    (ha : alpha ≠ 0) (hy : alpha+beta=0)
    (hx : alpha*b^2+beta*c^2=0) : False := by
  have hab : alpha=beta := by
    have e : alpha+beta=beta+beta := by rw [hy, char2]
    grind
  have hsq : b^2=c^2 := by
    have hsum : alpha*(b^2+c^2)=0 := by grind
    have h0 := congrArg (fun z : F => alpha⁻¹*z) hsum
    rw [← Semiring.mul_assoc, Field.inv_mul_cancel ha, Semiring.one_mul, Semiring.mul_zero] at h0
    have e : b^2+c^2=c^2+c^2 := by rw [h0, char2]
    grind
  have hs : (b+c)^2=0 := by
    rw [Semiring.pow_two]
    have hbc : b*c+c*b=0 := by rw [CommSemiring.mul_comm c b, char2]
    have hbc' : b*b=c*c := by simpa [Semiring.pow_two] using hsq
    grind
  have hbc0 : b+c=0 := by
    by_cases hz : b+c=0
    · exact hz
    · have h := congrArg (fun z : F => (b+c)⁻¹*z) hs
      rw [Semiring.pow_two, ← Semiring.mul_assoc,
        Field.inv_mul_cancel hz, Semiring.one_mul, Semiring.mul_zero] at h
      exact h
  apply hb
  have e : b+c=c+c := by rw [hbc0, char2]
  grind

/-- The two missing-root factors produce precisely a linearized quadratic
in x,y; this is the expansion used to place the base set on a parabola. -/
theorem expand_quadratic (b c alpha beta tb tc db dc x y : F)
    (h : alpha*((y+b*x)^2+tb*(y+b*x)+db)=
      beta*((y+c*x)^2+tc*(y+c*x)+dc)) :
    (alpha*b^2+beta*c^2)*x^2+(alpha+beta)*y^2+
      (alpha*tb*b+beta*tc*c)*x+(alpha*tb+beta*tc)*y+
      (alpha*db+beta*dc)=0 := by
  have e1 : (y+b*x)^2=y^2+b^2*x^2 := by
    rw [Semiring.pow_two]
    have hcross : y*(b*x)+(b*x)*y=0 := by rw [CommSemiring.mul_comm (b*x) y, char2]
    grind
  have e2 : (y+c*x)^2=y^2+c^2*x^2 := by
    rw [Semiring.pow_two]
    have hcross : y*(c*x)+(c*x)*y=0 := by rw [CommSemiring.mul_comm (c*x) y, char2]
    grind
  rw [e1,e2] at h
  have hh : alpha*(y^2+b^2*x^2+tb*(y+b*x)+db)+
      beta*(y^2+c^2*x^2+tc*(y+c*x)+dc)=0 := by rw [h,char2]
  grind

/-- The square of the change in the type label on an affine parabola is
an actual degree-four linearized polynomial, not a heuristic dimension bound. -/
theorem type_kernel_poly (p q r s t u : F)
    (h : u^2=(p*t+q*t^2)^2+(r*t+s*t^2)) :
    u^2=q^2*t^4+(p^2+s)*t^2+r*t := by
  have hcross : (p*t)*(q*t^2)+(q*t^2)*(p*t)=0 := by
    rw [CommSemiring.mul_comm (q*t^2) (p*t),char2]
  have h4 : t^2*t^2=t^4 := by rw [← Semiring.pow_add]
  have he : (p*t+q*t^2)^2=p^2*t^2+q^2*t^4 := by
    rw [Semiring.pow_two]
    grind
  rw [he] at h
  grind
end Algebra

/-- If an affine binary set contains a point a and two independent translated
points b,c, the fourth point has the xor of their trace labels. A binary
linear functional cannot be zero only at a and one at all other points. -/
theorem affine_trace_obstruction {A : Type} (add : A → A → A) (tr : A → Bool)
    (lin : ∀ x y, tr (add x y) = (tr x != tr y))
    (a b c d : A) (hd : d=add (add a b) c)
    (ha : tr a=false) (hb : tr b=true) (hc : tr c=true) (hD : tr d=true) : False := by
  rw [hd,lin,lin,ha,hb,hc] at hD
  contradiction

/-- Exactly the translates of the two removed points can be unpaired under
a free involution that does not exchange the removed points. -/
theorem missing_pair_involution {A : Type} (C : A → Prop) (s : A → A)
    (invol : ∀ x, s (s x)=x) (fixed : ∀ x, s x≠x)
    (closed : ∀ x, C x → C (s x))
    (p q : A) (hp : C p) (hq : C q) (hne : p≠q) (hno : s p≠q) :
    let B := fun x => C x ∧ x≠p ∧ x≠q
    B (s p) ∧ B (s q) ∧ s p≠s q ∧
      (∀ x, B x → (¬ B (s x) ↔ x=s p ∨ x=s q)) := by
  dsimp
  have hno' : s q≠p := by
    intro h
    have e := congrArg s h
    rw [invol] at e
    exact hno e.symm
  refine ⟨⟨closed p hp,fixed p,hno⟩,⟨closed q hq,hno',fixed q⟩,?_,?_⟩
  · intro h
    have e := congrArg s h
    rw [invol,invol] at e
    exact hne e
  · intro x hx
    constructor
    · intro hn
      by_cases h1 : s x=p
      · left
        have e := congrArg s h1
        rw [invol] at e
        exact e
      · right
        by_cases h2 : s x=q
        · have e := congrArg s h2
          rw [invol] at e
          exact e
        · exact False.elim (hn ⟨closed x hx.1,h1,h2⟩)
    · intro h hB
      rcases h with h|h
      · rw [h,invol] at hB
        exact hB.2.1 rfl
      · rw [h,invol] at hB
        exact hB.2.2 rfl

/-- A power-of-two preimage containing m-2 points, but of size at most m,
must have size m when m is a power of two at least 8. -/
theorem half_preimage_size (e f : Nat) (he : 3≤e)
    (hlo : 2^e-2≤2^f) (hhi : 2^f≤2^e) : 2^f=2^e := by
  have hfe : f≤e := by
    by_cases h : f≤e
    · exact h
    · have hlt : 2^e < 2^f := Nat.pow_lt_pow_right (by decide) (by omega)
      omega
  by_cases h : f=e
  · rw [h]
  · have hlt : f+1≤e := by omega
    have hpow : 2^(f+1)≤2^e := Nat.pow_le_pow_right (by decide) hlt
    rw [Nat.pow_succ] at hpow
    have hmin : 8≤2^e := by
      have hh := Nat.pow_le_pow_right (by decide : 0<2) he
      exact hh
    omega

/-- The symmetric power sum recurrence in characteristic two used to
convert homogeneous moments into all ordered-pair moments. -/
theorem symmetric_power_rec {F : Type} [Field F] (char2 : ∀ x : F, x+x=0)
    (a b : F) (n : Nat) :
    a^(n+2)+b^(n+2)=(a+b)*(a^(n+1)+b^(n+1))+(a*b)*(a^n+b^n) := by
  have h1 : a^(n+2)=a*a^(n+1) := by
    rw [show n+2=(n+1)+1 by omega, Semiring.pow_succ, CommSemiring.mul_comm]
  have h2 : b^(n+2)=b*b^(n+1) := by
    rw [show n+2=(n+1)+1 by omega, Semiring.pow_succ, CommSemiring.mul_comm]
  have h3 : a^(n+1)=a^n*a := Semiring.pow_succ a n
  have h4 : b^(n+1)=b^n*b := Semiring.pow_succ b n
  have h5 : a*b*a^n+a*b*a^n=0 := char2 _
  have h6 : a*b*b^n+a*b*b^n=0 := char2 _
  grind

/-- Four-point vanishing on the even-sum function space forces a
symmetric binary edge matrix with zero diagonal to be a cut. -/
theorem cut_from_four_point {A : Type} (D : A → A → Bool) (o : A)
    (sym : ∀ x y, D x y=D y x) (diag : ∀ x, D x x=false)
    (four : ∀ x y, ((D x y != D x o) != (D o y != D o o))=false) :
    ∀ x y, D x y=(D x o != D y o) := by
  intro x y
  have h := four x y
  rw [diag,sym o y] at h
  cases h1 : D x y <;> cases h2 : D x o <;> cases h3 : D y o <;>
    simp [h1,h2,h3] at h ⊢

#print axioms common_factor
#print axioms quadratic_part_nonzero
#print axioms expand_quadratic
#print axioms type_kernel_poly
#print axioms affine_trace_obstruction
#print axioms missing_pair_involution
#print axioms half_preimage_size
#print axioms symmetric_power_rec
#print axioms cut_from_four_point
end ModelIIHalf30
