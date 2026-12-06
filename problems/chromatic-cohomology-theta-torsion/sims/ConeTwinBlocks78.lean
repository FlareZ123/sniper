import Std
open Lean.Grind
namespace ConeTwinBlocks78
variable {R : Type} [CommRing R]

-- Local basis change for the two terminal relations.
theorem terminal_change (a b e f : R) :
    b*(e+(b-a)*f)=b*e+b*(b-a)*f := by grind

-- The tensor normal forms use no localization and hold in rings with torsion.
theorem singleton (a b e f g : R) (he : b*e+b*(b-a)*f=0)
    (hg : b*g+b*(b-a)*f=0) : b*(e-g)=0 := by grind

theorem higher_step (a b e p g c : R) (hp : a*p=0)
    (he : b*e+b*(b-a)*p=0) (hn : b*p=c*(b*g)) :
    b*(e-(-b)*c*g)=0 := by grind

theorem tensor_a (a e g c : R) (he : a*e=0) (hg : a*g=0) :
    a*(e-c*g)=0 := by grind

theorem inverse_singleton (a b f g w : R) (ha : a*g=0)
    (hb : b*g+b*(b-a)*f=0) (hwa : a*w=0) (hwb : b*w=0) :
    a*(g+w)=0 ∧ b*(g+w)+b*(b-a)*f=0 := by grind

theorem inverse_higher (a b g c w v : R) (ha : a*g=0)
    (hwa : a*w=0) (hwb : b*w=0) (hvb : b*v=0) :
    a*((-b)*c*g+w)=0 ∧
      b*((-b)*c*g+w)+b*(b-a)*(c*g+v)=0 := by grind

-- Arbitrary-list-length derivation of the b-annihilation relation.
-- The list indexes an occupied subset; only the head deletion is needed
-- for the forward implication. The inverse above handles any deletion.
theorem tensor_chain (a b : R) (e : List Nat → R) (f g : R)
    (h0 : e []=f) (hg : b*g+b*(b-a)*f=0)
    (ha : ∀ i S, a*e (i::S)=0)
    (hb : ∀ i S, b*e (i::S)+b*(b-a)*e S=0)
    (i : Nat) (S : List Nat) :
    b*e (i::S)=(-b)^S.length*(b*g) := by
  induction S generalizing i with
  | nil =>
    have he := hb i []
    rw [h0] at he
    simp only [List.length_nil, Semiring.pow_zero, Semiring.one_mul]
    grind
  | cons j S ih =>
    have he := hb i (j::S)
    have hp := ha j S
    have hn := ih j
    simp only [List.length_cons, Semiring.pow_succ]
    grind

-- Companion recursion for the exact B[b]-module prior to imposing p(b).
theorem f_power_step (a b f g e e' : R) (k : Nat)
    (hf : b*f=a*f+g) (hg : b*g=-e) (ha : a*e=0)
    (he : b*e=e') :
    b*(a^(k+2)*f+a^(k+1)*g-e)=
      a^(k+3)*f+a^(k+2)*g-e' := by
  have h : a^(k+1)*e=0 := by
    rw [Semiring.pow_succ]
    grind
  rw [show k+3=(k+2)+1 by omega, Semiring.pow_succ]
  grind

-- The highest e-coordinate with a-annihilation imposes precisely p0*g.
theorem monic_elimination (a q p0 g e lower : R) (hq : a*q = -p0)
    (hl : a*lower=0) (he : e=q*g-lower) :
    a*e=0 ↔ p0*g=0 := by grind

theorem polynomial_remainder (a p0 p1 q u e0 e1 : R)
    (hp : p0+a*q=0) (hq : q=p1+a*u)
    (he0 : a*e0=0) (he1 : a*e1=0) :
    p0*e0+(p1-q)*e1=0 := by grind

-- Polynomial simplifications for the opposite-root C4 cancellation.
theorem cancel_free (L s V t : R) (hv : V=L+s) (h : V-t*L=1) :
    V^2+L^2*t*V-L*V^2=s*V := by grind

theorem cancel_bprime (L s V t : R) (hv : V=L+s) :
    t*(V^2-L^2)=s*t*(2*L+s) := by grind

theorem cancel_aprime (L s V t : R) (hv : V=L+s) (h : V-t*L=1) :
    t*V*(V^2-L^2)+s^2*(t+t^2)-L*(2*V*s*t+s^2*t^2)=
      s^2*(2*t+t^2) := by grind
end ConeTwinBlocks78
#print axioms ConeTwinBlocks78.terminal_change
#print axioms ConeTwinBlocks78.singleton
#print axioms ConeTwinBlocks78.higher_step
#print axioms ConeTwinBlocks78.tensor_a
#print axioms ConeTwinBlocks78.inverse_singleton
#print axioms ConeTwinBlocks78.inverse_higher
#print axioms ConeTwinBlocks78.tensor_chain
#print axioms ConeTwinBlocks78.f_power_step
#print axioms ConeTwinBlocks78.monic_elimination
#print axioms ConeTwinBlocks78.polynomial_remainder
#print axioms ConeTwinBlocks78.cancel_free
#print axioms ConeTwinBlocks78.cancel_bprime
#print axioms ConeTwinBlocks78.cancel_aprime
