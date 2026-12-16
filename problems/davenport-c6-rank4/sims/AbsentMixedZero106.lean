import Lean
open Lean.Grind
set_option linter.unusedVariables false
namespace AbsentMixedZero106

private theorem cancelLeft {K : Type} [Field K] (a b c : K) (ha : a≠0) (h : a*b=a*c) : b=c := by
  have i := Field.mul_inv_cancel ha
  grind

private theorem zeroProduct {K : Type} [Field K] (a b : K) (ha : a≠0) (h : a*b=0) : b=0 := by
  have i := Field.mul_inv_cancel ha
  grind

-- The D-transport combinations require no division by the off-diagonal entries.
theorem direction_factors {K : Type} [Field K]
    (X Y Z s U V p q k A B C x y z : K)
    (hk : k=X+Y+Z)
    (d1 : (Y-s-X)*A+(V*p-Y)*B+(s-Z)*C=0)
    (d3b : (s-Z)*A+(Z-V*p+X)*B+(Y-s-X)*C=0)
    (d2 : (U*q-X)*x+(X+s-Y)*y-(Z+s)*z=0)
    (d3c : (Z+Y-U*q)*x-(Z+s)*y+(X-Y+s)*z=0) :
    (k-2*X)*(x-y-z)=0 ∧ (k-2*Y)*(B-A-C)=0 := by
  constructor <;> grind

-- Q differences and the two relevant symmetry equations imply S*c=YC-Xz.
theorem third_coordinate {K : Type} [Field K] (h2 : (2:K)≠0)
    (S X Y c A C y z d : K)
    (h1 : S*(c+y-z)+X*z-d=0)
    (h2a : -S*A+(S+Y)*C-S*c-d=0)
    (h3 : -S*A+(S-Y)*C-S*y+(S+X)*z=0) : S*c=Y*C-X*z := by
  have h : 2*(S*c-Y*C+X*z)=0 := by grind
  grind

-- From here on S=0.  Both off-diagonal entries nonzero give the
-- eight displayed reduced identities of the note.
theorem reduced_identities {K : Type} [Field K] (h2 : (2:K)≠0)
    (U V p q t X Y Z a b c A B C x y z : K)
    (hp : p≠0) (hq : q≠0)
    (hX : X=(U-1)*p) (hY : Y=(V-1)*q) (hZ : Z=(V-U)*t)
    (s1 : t*(a-b)=X*z) (s2 : X*z=Y*C)
    (s3 : p*(b+y) = -X*z) (s4 : q*(A+a) = -Y*C)
    (s5 : X*c=Y*A+V*p*B) (s6 : Y*c=X*y+U*q*x)
    (s7 : V*p*B-V*t*(a-b)+Y*(c-a)=0)
    (s8 : V*t*(A-B+x-y)+V*p*B+Y*(x-z)=0)
    (s9 : V*t*(A-B)+U*t*(x-y)+Y*(A-C)+X*(y-z)=0)
    (d3 : Z*(x-y)+Y*(x-z)+X*z-U*q*x=0) :
    a= -A-(V-1)*C ∧ b= -y-(U-1)*z ∧ (X+Y)*c=X*z ∧
    Y*A+X*y=X*z ∧ V*p*B+U*q*x=0 := by
  have ha : a= -A-(V-1)*C := by
    have h : q*(a+A+(V-1)*C)=0 := by grind
    grind
  have hb : b= -y-(U-1)*z := by
    have h : p*(b+y+(U-1)*z)=0 := by grind
    grind
  have hc : (X+Y)*c=X*z := by grind
  have hcomb : Y*A+X*y-Y*C-(V*p*B+U*q*x)=0 := by grind
  have hd : 2*(Y*A+X*y-X*z)=0 := by grind
  have he : Y*A+X*y=X*z := by grind
  have hf : V*p*B+U*q*x=0 := by grind
  exact ⟨ha,hb,hc,he,hf⟩

-- Q=0, S=0. The columns for b' or c' must vanish.
theorem one_offdiag_zero {K : Type} [Field K]
    (U V p t X Z k a b c A B C x y z : K)
    (hV : V≠0) (hp : p≠0) (hk : k≠0)
    (hZ : Z=(V-U)*t) (hmean : k=X+Z)
    (h1 : X*z=0) (h2 : X*c=V*p*B) (h3 : X*y=0)
    (h4 : X*A+Z*C=X*c) (h5 : X*x+Z*z=0)
    (h6 : Z*(x-y)+X*z=0)
    (h7 : V*t*(A-B)+U*t*(x-y)+X*(y-z)=0) :
    (A=0 ∧ B=0 ∧ C=0) ∨ (x=0 ∧ y=0 ∧ z=0) := by
  by_cases hx : X=0
  · left
    have hz : Z≠0 := by grind
    have ht : t≠0 := by grind
    have hB : B=0 := by grind
    have hC : C=0 := by grind
    have hxy : x=y := by grind
    grind
  · right
    have hz : z=0 := by grind
    grind

-- X,Y nonzero and both directional factors nonzero.  Eliminate without
-- dividing by X+Y: the two symmetry rows give VpB=Uqx=0.
theorem generic_branch {K : Type} [Field K] (h2 : (2:K)≠0) (h3 : (3:K)≠0)
    (U V p q X Y Z k c A B C x y z : K)
    (hU : U≠0) (hV : V≠0) (hp : p≠0) (hq : q≠0)
    (hX : X≠0) (hY : Y≠0) (hz : z≠0)
    (hk : k=X+Y+Z)
    (h1 : Y*C=X*z) (h2a : (X+Y)*c=X*z) (h3a : Y*A+X*y=X*z)
    (h4 : X*c=Y*A+V*p*B) (h5 : Y*c=X*y+U*q*x)
    (h6 : X*A+Y*B+Z*C=X*c) (h7 : X*x+Y*y+Z*z=Y*c)
    (h8 : B=A+C) (h9 : x=y+z) : False := by
  have he : 2*(k*X*z-X*Y*c)=0 := by grind
  have hh := zeroProduct (2:K) _ h2 he
  have hf : k*X*z=X*Y*c := by grind
  have hg : k*z=Y*c := by grind
  have hy : (X+Y)*y=Y*z := by grind
  have hv : (X+Y)*(V*p*B)=0 := by grind
  have hn : X+Y≠0 := by grind
  have hB : B=0 := by grind
  have hx : x=0 := by grind
  have hc : 3*X*z=0 := by grind
  grind

-- Both exceptional equalities k=2X=2Y.  VpB=XB and Uqx=Xx imply
-- B=x=0, whence T(a-b)=Xz contradicts (V-U)T=0.
theorem both_exceptional {K : Type} [Field K] (h2 : (2:K)≠0)
    (U V p q t X a b c A B C x y z : K)
    (hX : X≠0) (hz : z≠0)
    (hp : p≠0) (hq : q≠0)
    (h1 : X=(U-1)*p) (h2a : X=(V-1)*q) (h3 : (V-U)*t=0)
    (h4 : C=z) (h5 : 2*c=z) (h6 : A+y=z)
    (h7 : A+B=c) (h8 : x+y=c)
    (h9 : X*c=X*A+V*p*B) (h10 : X*c=X*y+U*q*x)
    (h11 : a= -A-(V-1)*C) (h12 : b= -y-(U-1)*z)
    (h13 : t*(a-b)=X*z) : False := by
  have hxb : x= -B := by grind
  have hb : B=0 := by
    by_cases hn : B=0
    · exact hn
    · have hV : V*p=X := by grind
      have hU : U*q=X := by grind
      have hV' : V=U-1 := by grind
      have hU' : U=V-1 := by grind
      grind
  have hab : a-b=(U-V)*z := by grind
  grind

-- Exactly one exceptional factor, normalize X=z=1, t0=Y/X.
-- The displayed scalar system is already contradictory over char !=2,3.
theorem single_exceptional_coordinates {K : Type} [Field K]
    (t A B C x y c : K) (ht : t≠0) (ht1 : t+1≠0)
    (h4 : t*C=1) (h5 : (1+t)*c=1) (h6 : t*A+y=1)
    (h9 : A+t*B+(1-t)*C=c) (h10 : x+t*y+1-t=t*c)
    (h11 : B=A+C) :
    (t+1)*(t+1)*(y-1)=1 ∧ (t+1)*(t+1)*B=t+2 ∧
      (t+1)*(t+1)*x= -(2*t+1) := by
  have hy : (t+1)*(t+1)*(y-1)=1 := by grind
  have hb : (t+1)*(t+1)*B=t+2 := by grind
  have hx : (t+1)*(t+1)*x= -(2*t+1) := by grind
  exact ⟨hy,hb,hx⟩

theorem single_exceptional_final {K : Type} [Field K]
    (U tau t a b y : K) (ht1 : t+1≠0)
    (hy : (t+1)*(t+1)*(y-1)=1)
    (hrel : U*(t*t-1)= -(t+2))
    (hTau : tau=t-1)
    (hab : t*(a-b)=(t+1)*y+(t-1)*(U-1))
    (h14 : tau*(a-b)=1) : False := by
  have hy' : (t+1)*((t+1)*y-(t+1))=1 := by grind
  have hU' : (t+1)*((t-1)*(U-1))= -(t+2)-(t*t-1) := by grind
  have hsum : (t+1)*((t+1)*y+(t-1)*(U-1)-1)=0 := by grind
  have hzero := zeroProduct (t+1) _ ht1 hsum
  have hsum' : (t+1)*y+(t-1)*(U-1)=1 := by grind
  grind

#print axioms direction_factors
#print axioms third_coordinate
#print axioms reduced_identities
#print axioms one_offdiag_zero
#print axioms generic_branch
#print axioms both_exceptional
#print axioms single_exceptional_coordinates
#print axioms single_exceptional_final
end AbsentMixedZero106
