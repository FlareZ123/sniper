import Std

/- The doubled-coefficient generator for a=4A. Its norm is 4 A^2 p^2.
   The algebraic integer omega satisfies omega^2=b omega+A b p. -/
theorem doubledGeneratorNorm (A p b C : Int)
    (hC : C = b*(4*A*p+b)) :
    (2*A*p+b)^2-C = 4*A^2*p^2 := by grind

/- Multiplication by A p + omega in the integral basis (1,omega).
   This identity is valid without a field hypothesis. -/
theorem integralBasisNormStep (A p b C x y : Int)
    (hC : C = b*(4*A*p+b)) :
    let x' := A*p*x+A*b*p*y
    let y' := x+(A*p+b)*y
    (2*x'+b*y')^2-C*y'^2 = A^2*p^2*((2*x+b*y)^2-C*y^2) := by
  dsimp
  grind

/- Odd U,V,M,bv and same-parity doubled coefficients imply both
   normalized coordinate numerators are even. -/
theorem doubledNumeratorEven (M U V A B bv : Int)
    (hm : M % 2 = 1) (hu : U % 2 = 1) (hv : V % 2 = 1)
    (hb : bv % 2 = 1) (hp : A % 2 = B % 2) :
    (M*U*B-V*A) % 2 = 0 ∧ (U*A-bv*V*B) % 2 = 0 := by
  constructor <;> simp [Int.sub_emod, Int.mul_emod, hm, hu, hv, hb, hp]

/- For the normalized generator a=4, the coefficients mod 2 cycle as
   (1,0),(1,1),(0,1). This checks the transition on the three states. -/
theorem parityCycle (x y : Int)
    (h : (x%2=1 ∧ y%2=0) ∨ (x%2=1 ∧ y%2=1) ∨ (x%2=0 ∧ y%2=1)) :
    ((x+y)%2=1 ∧ x%2=1) ∨ ((x+y)%2=0 ∧ x%2=1) ∨ ((x+y)%2=1 ∧ x%2=0) := by
  rcases h with h | h | h <;> simp [Int.add_emod, h.1, h.2]

/- Eliminate W/d from the exact inverse-coordinate norm. The resulting
   identity implies d divides B^2 D^2 (C-M^2), even for doubled coefficients. -/
theorem commonFactorNormIdentity
    (d w D M C A B V y z P kappa : Int)
    (hw : w ≠ 0)
    (hn : (D*M*z)^2-C*y^2 = -D^2*w^2*(C-M^2))
    (hb : A^2-C*B^2 = kappa^2*d^2*w^2*P^2)
    (hi : D*M*B*z-A*y = kappa*d*w^2*V) :
    B^2*D^2*(C-M^2) = -d*(kappa*V*(D*M*B*z+A*y)+kappa^2*d*y^2*P^2) := by
  have h0 : w^2*(B^2*D^2*(C-M^2)+d*(kappa*V*(D*M*B*z+A*y)+kappa^2*d*y^2*P^2)) = 0 := by
    calc
      _ = (D*M*B*z-A*y)*(D*M*B*z+A*y) - B^2*((D*M*z)^2-C*y^2) + y^2*(A^2-C*B^2) := by
        rw [hi,hn,hb]; grind
      _ = 0 := by grind
  have hw2 : w^2 ≠ 0 := by
    intro h
    have h1 : w*w = 0 := by simpa [Int.pow_succ] using h
    exact hw ((Int.mul_eq_zero.mp h1).elim id id)
  have he := (Int.mul_eq_zero.mp h0).resolve_left hw2
  grind

/- Explicit Bezout witness: cancellation of the unit BD modulo d. -/
theorem commonFactorCancellation (d B D C M w k l : Int)
    (h : B^2*D^2*(C-M^2) = d*w)
    (hBez : B*D*k+d*l=1) : d ∣ C-M^2 := by
  refine ⟨k^2*w+(2*l-d*l^2)*(C-M^2), ?_⟩
  grind

#print axioms doubledGeneratorNorm
#print axioms integralBasisNormStep
#print axioms doubledNumeratorEven
#print axioms parityCycle
#print axioms commonFactorNormIdentity
#print axioms commonFactorCancellation
