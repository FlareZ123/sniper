import Std
namespace AffineNorm72

def C (a b p : Int) : Int := b*(a*p+b)
def J (a b p : Int) : Int := (3*a+b)*p+2*b
def F (a b p m T : Int) : Int :=
  2*(T^2-C a b p)+m*((p+2)*C a b p-J a b p*T)+p*a*(a*p+b)*m^2
def U (a b p m T : Int) : Int := 4*T-m*J a b p
def V (p m : Int) : Int := 4-m*(p+2)

theorem affine_norm_identity (a b p m T : Int) :
    (U a b p m T)^2-C a b p*(V p m)^2 =
      8*F a b p m T-m^2*p^2*a*(b*p-a-2*b) := by
  simp [U,V,F,C,J]; grind

theorem discriminant_identity (a b p m : Int) :
    C a b p*(V p m)^2-m^2*p^2*a*(b*p-a-2*b) =
      m^2*((a^2+6*a*b+b^2)*p^2+4*b*(a+b)*p+4*b^2)
        -8*C a b p*m*(p+2)+16*C a b p := by
  simp [C,V]; grind

theorem odd_generator_norm (a b p : Int) :
    (a*p+2*b)^2-4*C a b p = a^2*p^2 := by
  simp [C]; grind

theorem even_generator_norm (s b p : Int) :
    (s*p+b)^2-C (2*s) b p = s^2*p^2 := by
  simp [C]; grind

theorem product_identity (c u v A B : Int) :
    (u*B-v*A)*(u*B+v*A)=(u^2-c*v^2)*B^2-v^2*(A^2-c*B^2) := by grind

theorem coefficient_identity (c u v A B : Int) :
    (u*A-v*c*B)*B=A*(u*B-v*A)+v*(A^2-c*B^2) := by grind

theorem norm_product (c u v A B : Int) :
    (u*A-v*c*B)^2-c*(u*B-v*A)^2=(u^2-c*v^2)*(A^2-c*B^2) := by grind

def AB (c x y : Int) : Nat → Int × Int
  | 0 => (1,0)
  | n+1 => let (A,B) := AB c x y n; (x*A+c*y*B,y*A+x*B)

theorem norm_step (c x y A B : Int) :
    (x*A+c*y*B)^2-c*(y*A+x*B)^2=(x^2-c*y^2)*(A^2-c*B^2) := by grind

theorem power_norm (c x y : Int) (n : Nat) :
    (AB c x y n).1^2-c*(AB c x y n).2^2=(x^2-c*y^2)^n := by
  induction n with
  | zero => simp [AB]
  | succ n ih =>
    change (x*(AB c x y n).1+c*y*(AB c x y n).2)^2-
      c*(y*(AB c x y n).1+x*(AB c x y n).2)^2=(x^2-c*y^2)^(n+1)
    rw [norm_step,ih,Int.pow_succ]
    grind

theorem p_branch_difference (a b p s t A B : Int) (h : a*t=2*s) :
    ((s*p+t*b)*A+C a b p*t*B)-b*(t*A+(s*p+t*b)*B) =
      p*s*(A+b*B) := by
  simp [C]; grind

theorem p_branch_sum (a b p s t A B : Int) :
    ((s*p+t*b)*A+C a b p*t*B)+b*(t*A+(s*p+t*b)*B) =
      2*t*b*(A+b*B)+p*(s*(A+b*B)+a*b*t*B) := by
  simp [C]; grind

theorem first_coefficient_mod (c x y d : Int) (n : Nat) (hc : ∃ k : Int,c=d*k) :
    ∃ z : Int,(AB c x y n).1=x^n+d*z := by
  obtain ⟨k,hk⟩:=hc
  induction n with
  | zero => exact ⟨0,by simp [AB]⟩
  | succ n ih =>
    obtain ⟨z,hz⟩:=ih
    refine ⟨x*z+k*y*(AB c x y n).2,?_⟩
    simp only [AB,Int.pow_succ]
    rw [hz,hk]
    grind

theorem normalized_division_identity (c u v A B P X Y d W Q : Int)
    (hP : P ≠ 0)
    (hX : u*A-v*c*B=P*X) (hY : u*B-v*A=P*Y)
    (h1 : u^2-c*v^2= -d^2*P*Q) (h2 : A^2-c*B^2=P*W^2) :
    X^2-c*Y^2= -d^2*W^2*Q := by
  have h := norm_product c u v A B
  rw [hX,hY,h1,h2] at h
  have hz : P^2*(X^2-c*Y^2+d^2*W^2*Q)=0 := by grind
  have hz' : P^2 ≠ 0 := by
    simp [Int.pow_succ,hP]
  have he := (Int.mul_eq_zero.mp hz).resolve_left hz'
  grind

theorem norm_gap_identity (c X Y d W M delta Q : Int)
    (hY : Y=d*W+delta) (hC : c-Q=M^2)
    (hN : X^2-c*Y^2= -d^2*W^2*Q) :
    X^2-(d*W*M)^2=c*delta*(2*d*W+delta) := by grind

#print axioms affine_norm_identity
#print axioms discriminant_identity
#print axioms odd_generator_norm
#print axioms even_generator_norm
#print axioms product_identity
#print axioms coefficient_identity
#print axioms norm_product
#print axioms norm_step
#print axioms power_norm
#print axioms p_branch_difference
#print axioms p_branch_sum
#print axioms first_coefficient_mod
#print axioms normalized_division_identity
#print axioms norm_gap_identity
end AffineNorm72
