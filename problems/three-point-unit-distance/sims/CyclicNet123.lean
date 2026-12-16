import Std

set_option warningAsError true
set_option autoImplicit false

namespace CyclicNet123

/-- Concurrent-line parameters give additive Latin-square equations. -/
theorem concurrent_determinant (a b c : Rat) :
    -(c-b)+a = a+b-c := by grind

/-- Nonconcurrent coordinate-triangle parameters give multiplicative equations. -/
theorem triangle_determinant (a b c : Rat) :
    -(b*0-1*1)+a*(b*c-0*1) = 1+a*b*c := by grind

/-- Chord of the standard conic [1:t:t^2] through t and s. -/
theorem conic_chord (t s : Rat) :
    t*s-(t+s)*t+t*t=0 ∧ t*s-(t+s)*s+s*s=0 := by
  constructor <;> grind

/-- The projective matrix of the involution of the conic induced by
    projection from (a:b:c). Its square is scalar. -/
theorem conic_involution_matrix (a b c : Rat) :
    b*b-c*a = b*b-a*c ∧ b*(-c)+(-c)*(-b)=0 ∧
    a*b+(-b)*a=0 ∧ a*(-c)+(-b)*(-b)=b*b-a*c := by
  constructor
  · grind
  constructor
  · grind
  constructor <;> grind

/-- The standard conic chord relation is equivalent to the Möbius equation
    after cross multiplication. -/
theorem conic_chord_mobius (a b c t s : Rat)
    (h : a*t*s-b*(t+s)+c=0) : (a*t-b)*s=b*t-c := by grind

/-- Functional equation for any abelian group written additively. Rather
    than import Mathlib, use an explicit operation, inverse and zero.
    This gives the increment identity independently of geometry. -/
theorem additive_increment {G : Type} (add : G → G → G)
    (neg : G → G) (zero : G)
    (assoc : ∀ a b c, add (add a b) c = add a (add b c))
    (comm : ∀ a b, add a b = add b a)
    (id : ∀ a, add zero a = a)
    (inv : ∀ a, add (neg a) a = zero)
    (a b c d e : G)
    (h1 : add (add a b) c = zero)
    (h2 : add (add d b) e = zero) :
    add e (neg c) = add a (neg d) := by
  have cancel : ∀ x y, add x y = zero → y = neg x := by
    intro x y h
    calc
      y = add zero y := (id y).symm
      _ = add (add (neg x) x) y := by rw [inv]
      _ = add (neg x) (add x y) := assoc _ _ _
      _ = add (neg x) zero := by rw [h]
      _ = neg x := by rw [comm, id]
  have hc : neg c = add a b := (cancel c (add a b) (by rwa [comm])).symm
  have he : add (add d b) e = zero := h2
  calc
    add e (neg c) = add e (add a b) := by rw [hc]
    _ = add a (add b e) := by rw [← assoc, comm e a, assoc, comm e b]
    _ = add a (neg d) := by
      congr 1
      apply cancel
      rw [← assoc, he]

/-- A fixed label removes all but the torsion ambiguity in an equality
    a - p*b = a' - p*b'. Here the linear functional is modeled by its
    additivity and the fact that it kills p-dilates. -/
theorem dilate_label_collision {G V : Type} (subG : G → G → G)
    (subV : V → V → V) (scale : G → G) (phi : G → V) (zero : V)
    (pres : ∀ a b, phi (subG a b) = subV (phi a) (phi b))
    (kill : ∀ b, phi (scale b) = zero)
    (id : ∀ v, subV v zero = v)
    (a b a' b' : G)
    (h : subG a (scale b) = subG a' (scale b')) : phi a = phi a' := by
  have h' := congrArg phi h
  rw [pres, pres, kill, kill, id, id] at h'
  exact h'

/-- Exponent arithmetic in binary sum-of-dilates recurrence. -/
theorem binary_dilate_exponent (l : Nat) : (6*l+1)+3+3=6*(l+1)+1 := by omega

theorem energy_exponent (l : Nat) : 1+8*(6*l+1)=48*l+9 := by omega

#print axioms concurrent_determinant
#print axioms triangle_determinant
#print axioms conic_chord
#print axioms conic_involution_matrix
#print axioms conic_chord_mobius
#print axioms additive_increment
#print axioms dilate_label_collision
#print axioms binary_dilate_exponent
#print axioms energy_exponent
end CyclicNet123
