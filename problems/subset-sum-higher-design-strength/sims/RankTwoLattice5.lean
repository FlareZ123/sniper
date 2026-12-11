import Std
namespace RankTwoLattice5

theorem reduce_preserves (a b x y u v i j : Int) :
  (i+a*j)*x+j*(u-a*x)=i*x+j*u ∧
  (i+a*j)*y+j*(v-a*y)=i*y+j*v := by grind

theorem reduce_inverse (a x y u v i j : Int) :
  (i-a*j)*x+j*u=i*x+j*(u-a*x) ∧
  (i-a*j)*y+j*v=i*y+j*(v-a*y) := by grind

theorem determinant (a x y u v : Int) :
  x*(v-a*y)-y*(u-a*x)=x*v-y*u := by grind

theorem cramer (x y u v i j : Int) :
  -y*(i*x+j*u)+x*(i*y+j*v)=j*(x*v-y*u) ∧
  v*(i*x+j*u)-u*(i*y+j*v)=i*(x*v-y*u) := by grind

theorem residual_strip (a b q k r z : Int) (h : r=a*k-q*z) :
  q*z-(a*k+b)=-r-b := by omega

#print axioms reduce_preserves
#print axioms reduce_inverse
#print axioms determinant
#print axioms cramer
#print axioms residual_strip
end RankTwoLattice5
