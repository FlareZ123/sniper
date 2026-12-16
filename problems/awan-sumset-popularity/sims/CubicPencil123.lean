import Std
namespace CubicPencil123
theorem completed_square (a b c d e g u v : Int)
    (h : a*u*u + b*u*v + c*v*v + d*u + e*v + g = 0) :
    (2*a*u+b*v+d)*(2*a*u+b*v+d) =
      (b*b-4*a*c)*v*v+(2*b*d-4*a*e)*v+d*d-4*a*g := by
  have h' := congrArg (fun x : Int => 4*a*x) h
  simp only [Int.mul_zero] at h'
  grind
theorem norm_identity (D E F U v : Int)
    (h : U*U=D*v*v+E*v+F) :
    (2*D*v+E)*(2*D*v+E)-4*D*U*U=E*E-4*D*F := by
  grind
theorem rank_one_pencil (A a b c : Int)
    (hA : A ≠ 0) (h0 : b*b-4*a*c=0) (h1 : 4*A*c=0) :
    b=0 ∧ c=0 := by
  have hc : c=0 := by
    have hh := Int.mul_eq_zero.mp h1
    rcases hh with hh | hh
    · have hhh := Int.mul_eq_zero.mp hh
      rcases hhh with hhh | hhh
      · omega
      · contradiction
    · exact hh
  subst c
  simp at h0
  exact ⟨Int.mul_eq_zero.mp h0 |>.elim id id, rfl⟩
theorem cubic_remainder_identity (A B p q r s t : Int) :
    A*A*A*(p*t*t*t+q*t*t+r*t+s) -
      (-p*B*B*B+q*A*B*B-r*A*A*B+s*A*A*A) =
      (A*t+B)*(p*(A*A*t*t-A*B*t+B*B)+q*(A*A*t-A*B)+r*A*A) := by
  grind
theorem common_divisor (A B p q r s t g : Int)
    (ha : g ∣ A*t+B) (hp : g ∣ p*t*t*t+q*t*t+r*t+s) :
    g ∣ -p*B*B*B+q*A*B*B-r*A*A*B+s*A*A*A := by
  obtain ⟨j, hj⟩ := ha
  obtain ⟨k, hk⟩ := hp
  refine ⟨A*A*A*k-j*(p*(A*A*t*t-A*B*t+B*B)+q*(A*A*t-A*B)+r*A*A), ?_⟩
  have h := cubic_remainder_identity A B p q r s t
  rw [hj, hk] at h
  grind
theorem affine_same_or_opposite (A B g t s x : Int)
    (hA : A ≠ 0)
    (ht : A*t+B=g*x ∨ A*t+B=-(g*x))
    (hs : A*s+B=g*x ∨ A*s+B=-(g*x)) :
    t=s ∨ A*(t+s)+2*B=0 := by
  rcases ht with ht|ht <;> rcases hs with hs|hs
  · left
    have h : A*(t-s)=0 := by grind
    have hh := Int.mul_eq_zero.mp h
    rcases hh with hh|hh
    · contradiction
    · omega
  · right; grind
  · right; grind
  · left
    have h : A*(t-s)=0 := by grind
    have hh := Int.mul_eq_zero.mp h
    rcases hh with hh|hh
    · contradiction
    · omega
theorem primitive_slope (b c g U V : Int)
    (hb : b = g*U) (hc : 2*c=g*V) :
    (2*c)*U=b*V := by grind
theorem discriminant_linear (A a b c t : Int) :
    b*b-4*(A*t+a)*c = (b*b-4*a*c)-(4*A*c)*t := by grind
#print axioms completed_square
#print axioms norm_identity
#print axioms rank_one_pencil
#print axioms cubic_remainder_identity
#print axioms common_divisor
#print axioms affine_same_or_opposite
#print axioms primitive_slope
#print axioms discriminant_linear
end CubicPencil123
