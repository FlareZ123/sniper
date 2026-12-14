import Std

namespace NormCoordinateGrid26

-- Algebra for the two-coordinate norm and the composite quotient grid.
theorem norm_product (X Y A B C : Int) :
  (X*A-C*Y*B)^2-C*(X*B-Y*A)^2 = (X^2-C*Y^2)*(A^2-C*B^2) := by grind

theorem numerator_bridge (X V A B C : Int) :
  (X*A-C*V*B)*B-A*(X*B-V*A)=V*(A^2-C*B^2) := by grind

theorem coordinate_identity (M D Z Y C c t W : Int)
  (hm : M ≠ 0) (hd : D ≠ 0)
  (hc : c*C=M^2*D^2*t)
  (hn : (M*D*Z)^2-C*Y^2= -D^2*W^2*(C-M^2)) :
  c*(Z^2-W^2)=t*(Y^2-D^2*W^2) := by
  have h := congrArg (fun x : Int => c*x) hn
  have hh : M^2*D^2*(c*(Z^2-W^2)-t*(Y^2-D^2*W^2))=0 := by grind
  have h1 : M^2*D^2 ≠ 0 := by
    exact Int.mul_ne_zero (Int.pow_ne_zero hm) (Int.pow_ne_zero hd)
  have h2 := (Int.mul_eq_zero.mp hh).resolve_left h1
  omega

theorem gap_factor (c t Z W Y D delta : Int)
  (hy : Y=D*W+delta) (h : c*(Z^2-W^2)=t*(Y^2-D^2*W^2)) :
  c*(Z^2-W^2)=t*delta*(2*D*W+delta) := by grind

theorem divisor_reconstruction (c t Z W D delta J : Int)
  (ht : t ≠ 0) (hJ : Z^2-W^2=t*J)
  (h : c*(Z^2-W^2)=t*delta*(2*D*W+delta)) :
  c*J=delta*(2*D*W+delta) := by
  have hh : t*(c*J-delta*(2*D*W+delta))=0 := by grind
  have h0 := (Int.mul_eq_zero.mp hh).resolve_left ht
  omega

theorem complementary_resultant (a B D : Int) :
  (a+B)*(a+4*B)-9*B^2*(D-1)*(D-2) =
  (a+B*(3*D-2))*(a+B*(3*D-2)-3*B*(2*D-3)) := by grind

theorem complementary_resultant_dvd (a B D c : Int)
  (h0 : c ∣ (D-1)*(D-2)) (h1 : c ∣ a+B*(3*D-2)) :
  c ∣ (a+B)*(a+4*B) := by
  rcases h0 with ⟨x,hx⟩
  rcases h1 with ⟨y,hy⟩
  refine ⟨9*B^2*x+y*(a+B*(3*D-2)-3*B*(2*D-3)), ?_⟩
  have h := complementary_resultant a B D
  grind

def p2 (j k : Int) : Int := 64*j^4+64*j^3+16*j^2*k+16*j^2+8*j*k+k^2
def p1 (j k : Int) : Int := 320*j^4+288*j^3+88*j^2*k+64*j^2+40*j*k+6*k^2
def p0 (j k : Int) : Int := 912*j^4+1088*j^3+184*j^2*k+448*j^2+112*j*k+64*j+9*k^2+16*k

theorem direct_factor (j k : Int) :
  p2 j k+j*p1 j k+j^2*p0 j k =
    (k+12*j^2+4*j)*((3*j+1)^2*(k+12*j^2+4*j)-16*j^3*(2*j+1)) := by
  unfold p2 p1 p0
  grind

theorem flipped_factor (j k : Int) :
  p2 j k-(j+1)*p1 j k+(j+1)^2*p0 j k =
    (k+12*j^2+12*j+4)*((3*j+2)^2*(k+12*j^2+12*j+4)-16*(j+1)^3*(2*j+1)) := by
  unfold p2 p1 p0
  grind

theorem direct_substitution (j k p : Int) :
  j^2*(p2 j k*p^2+p1 j k*p+p0 j k)-(p2 j k+j*p1 j k+j^2*p0 j k) =
    (j*p-1)*(p2 j k*(j*p+1)+j*p1 j k) := by grind

theorem flipped_substitution (j k p : Int) :
  (j+1)^2*(p2 j k*p^2+p1 j k*p+p0 j k)-(p2 j k-(j+1)*p1 j k+(j+1)^2*p0 j k) =
    ((j+1)*p+1)*(p2 j k*((j+1)*p-1)+(j+1)*p1 j k) := by grind

-- Abstract cancellation: no primality or prime-power factorization assumed.
theorem composite_grid_cancel (D s h L n r q eps : Int)
  (h0 : D ∣ s*h) (h1 : D ∣ h*(s^2*h-L*n))
  (hu : r*L+q*D=1) (he : 2*s-3*n=eps) (heps : eps=1 ∨ eps= -1) : D ∣ h := by
  rcases h0 with ⟨x,hx⟩
  rcases h1 with ⟨y,hy⟩
  have hL : L*n*h=D*(x*x*D-y) := by grind
  have hn : n*h=D*(r*(x*x*D-y)+q*n*h) := by grind
  rcases heps with hplus | hminus
  · refine ⟨2*x-3*(r*(x*x*D-y)+q*n*h), ?_⟩
    grind
  · refine ⟨3*(r*(x*x*D-y)+q*n*h)-2*x, ?_⟩
    grind

#print axioms norm_product
#print axioms numerator_bridge
#print axioms coordinate_identity
#print axioms gap_factor
#print axioms divisor_reconstruction
#print axioms complementary_resultant
#print axioms complementary_resultant_dvd
#print axioms direct_factor
#print axioms flipped_factor
#print axioms direct_substitution
#print axioms flipped_substitution
#print axioms composite_grid_cancel
end NormCoordinateGrid26
