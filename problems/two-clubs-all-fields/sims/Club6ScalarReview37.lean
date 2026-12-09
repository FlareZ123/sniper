import Lean
open Lean.Grind

/-! Independent algebraic core of the degree-four Wronskian obstruction
and discriminant projection for the rank-six two-club proof.
The factorization of irreducible sextics over finite fields, the root
bound and Hasse--Weil argument are mathematical lemmas in the companion
manuscript, not asserted as Lean axioms. -/
namespace Club6ScalarReview37
variable {F : Type} [Field F]

def cubic (a b c x : F) : F := x^3+a*x^2+b*x+c
def derivative (a b x : F) : F := 3*x^2+2*a*x+b

def wronskian (a b c d e f x : F) : F :=
  cubic d e f x * derivative a b x - cubic a b c x * derivative d e x

-- The degree-five term cancels, even in characteristic three.
theorem wronskianDegreeFour (a b c d e f x : F) :
    wronskian a b c d e f x =
      (d-a)*x^4+2*(e-b)*x^3+(a*e-b*d-3*c+3*f)*x^2+
      2*(a*f-c*d)*x+b*f-c*e := by
  simp [wronskian,cubic,derivative]
  grind

-- At a simple root of one of two coprime cubics the Wronskian is nonzero.
theorem wronskianAtSimpleRoot (a b c d e f x : F)
    (hroot : cubic a b c x=0) (hother : cubic d e f x ≠ 0)
    (hsimple : derivative a b x ≠ 0) :
    wronskian a b c d e f x ≠ 0 := by
  simp [wronskian,hroot]
  grind

-- If the hypothetical square root splits the sextic into conjugate cubics,
-- the first derivative of the sum of those factors forces W(a)=0.
theorem firstJetForcesWronskian (q0 q1 r0 r1 theta : F)
    (h12 : (12:F) ≠ 0) (htheta : theta ≠ 0)
    (hjet : (20:F)*(q1*r0+q0*r1) =
      (20+12*theta)*r0*q1+(20-12*theta)*q0*r1) :
    r0*q1-q0*r1=0 := by
  have hz : (12*theta)*(r0*q1-q0*r1)=0 := by grind
  grind

-- Constant norm of the multiplier c = 20 + 12 sqrt(3).
theorem factorMultiplierNorm (theta : F) (ht : theta^2=3) :
    (20+12*theta)*(20-12*theta)=-(32:F) := by grind

-- The scalar family has nonzero parameter exactly when the discriminant
-- is a square (zero allowed). Multiplication by 2 clears all divisions.
def scalarDiscriminant (A B C d k : F) : F := (C+2*k*d^3)^2+32*A*B

theorem discriminantForward (A B C d k v : F)
    (h : 4*B*v^2-(C+2*k*d^3)*v-2*A=0) :
    (8*B*v-(C+2*k*d^3))^2 = scalarDiscriminant A B C d k := by
  simp [scalarDiscriminant]
  grind

private theorem eightNe (h2 : (2:F) ≠ 0) : (8:F) ≠ 0 := by
  have h : (8:F)*((2:F)⁻¹)^3=1 := by
    calc
      _ = ((2:F)*(2:F)⁻¹)^3 := by grind only
      _ = 1 := by rw [Field.mul_inv_cancel h2]; grind only
  intro hz
  rw [hz] at h
  grind only

private theorem sixteenNe (h2 : (2:F) ≠ 0) : (16:F) ≠ 0 := by
  have h : (16:F)*((2:F)⁻¹)^4=1 := by
    calc
      _ = ((2:F)*(2:F)⁻¹)^4 := by grind only
      _ = 1 := by rw [Field.mul_inv_cancel h2]; grind only
  intro hz
  rw [hz] at h
  grind only

private theorem thirtyTwoNe (h2 : (2:F) ≠ 0) : (32:F) ≠ 0 := by
  have h : (32:F)*((2:F)⁻¹)^5=1 := by
    calc
      _ = ((2:F)*(2:F)⁻¹)^5 := by grind only
      _ = 1 := by rw [Field.mul_inv_cancel h2]; grind only
  intro hz
  rw [hz] at h
  grind only

theorem discriminantReverse (A B C d k z v : F)
    (h2 : (2:F) ≠ 0) (hA : A ≠ 0) (hB : B ≠ 0)
    (hz : z^2=scalarDiscriminant A B C d k)
    (hv : 8*B*v=z+C+2*k*d^3) :
    v≠0 ∧ 4*B*v^2-(C+2*k*d^3)*v-2*A=0 := by
  simp [scalarDiscriminant] at hz
  have h8 : (8:F) ≠ 0 := eightNe h2
  have h16 : (16:F) ≠ 0 := sixteenNe h2
  have h32 : (32:F) ≠ 0 := thirtyTwoNe h2
  constructor
  · intro hv0
    subst v
    grind
  · have hs : (8*B*v-(C+2*k*d^3))^2=z^2 := by grind
    have he : (16*B)*(4*B*v^2-(C+2*k*d^3)*v-2*A)=0 := by grind
    grind

theorem discriminantIff (A B C d k : F)
    (h2 : (2:F) ≠ 0) (hA : A ≠ 0) (hB : B ≠ 0) :
    (∃ v:F, v≠0 ∧ 4*B*v^2-(C+2*k*d^3)*v-2*A=0) ↔
    (∃ z:F, z^2=scalarDiscriminant A B C d k) := by
  constructor
  · rintro ⟨v, _, h⟩
    exact ⟨_,discriminantForward A B C d k v h⟩
  · rintro ⟨z,hz⟩
    have h8 : (8:F) ≠ 0 := eightNe h2
    have h8B : 8*B ≠ 0 := by grind
    let v := (z+C+2*k*d^3)/(8*B)
    have hv : 8*B*v=z+C+2*k*d^3 := by dsimp [v]; grind
    exact ⟨v,discriminantReverse A B C d k z v h2 hA hB hz hv⟩

-- Match the scaled discriminant equation with the actual reciprocal family.
theorem scalarProjectionEquation (A B C d k v iv t : F)
    (ht : 2*t=1) (hi : v*iv=1) :
    2*B*v-A*iv-t*C=k*d^3 ↔
      4*B*v^2-(C+2*k*d^3)*v-2*A=0 := by
  constructor <;> intro h <;> grind

#print axioms wronskianDegreeFour
#print axioms wronskianAtSimpleRoot
#print axioms firstJetForcesWronskian
#print axioms factorMultiplierNorm
#print axioms discriminantForward
#print axioms discriminantReverse
#print axioms discriminantIff
#print axioms scalarProjectionEquation
end Club6ScalarReview37
