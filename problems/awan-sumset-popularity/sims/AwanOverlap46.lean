import Lean
namespace AwanOverlap46

def P (x : Int) := (x+1)*(x+2)*(x+3)
def B6 (x : Int) := if 0 <= x then P x else 0
def F6 (e x : Int) := B6 x-B6 (x-e)
def Q6 (d e x : Int) := B6 x-B6 (x-d)-B6 (x-e)+B6 (x-d-e)

theorem quadratic_increment (e x : Int) :
    4*(P x-P (x-e))=e*(3*(2*x+4-e)^2+e^2-4) := by
  simp [P]
  grind

theorem tetrahedral_pair (x y : Int) :
    P x+P y=(x+y+4)*((x+2)^2-(x+2)*(y+2)+(y+2)^2-1) := by
  simp [P]
  grind

theorem increment_step (x : Int) : P (x+1)-P x=3*(x+2)*(x+3) := by
  simp [P]
  grind

theorem clipped_Q (d e z : Int) (hz : z<d) (he : 0<e) :
    Q6 d e z=F6 e z := by
  have h1 : ¬ d <= z := by omega
  have h2 : ¬ e <= z-d := by omega
  simp [Q6,F6,B6,h1,h2]

theorem double_clipped_Q (d e z : Int) (hz : z<d) (hz' : z<e) (he : 0<e) :
    Q6 d e z=B6 z := by
  rw [clipped_Q d e z hz he]
  have h1 : ¬ e <= z := by omega
  simp [F6,B6,h1]

theorem recover_theta_r (h X Y p H d e J z r theta : Int)
    (hx : X=h-p-d) (hy : Y=h-H-J*e) (hz : z=h-H-r)
    (ht : theta=H-p+r) :
    X=z+theta-d ∧ Y=z+r-J*e := by omega

theorem weighted_dimensions (d e p H J h X Y : Int)
    (hd : 0<=d) (he : 0<=e) (hp : J*d<=p) (hH : e<=H)
    (hX : X=h-(p+d)) (hY : Y=h-(H+J*e)) :
    d*(h-Y)<=p*e+d*H ∧ e*(h-X)<=p*e+d*H := by
  have h1 := Int.mul_nonneg (show 0<=p-J*d by omega) he
  have h2 := Int.mul_nonneg hd (show 0<=H-e by omega)
  have eq1 : p*e+d*H-d*(h-Y)=(p-J*d)*e := by rw [hY]; grind
  have eq2 : p*e+d*H-e*(h-X)=d*(H-e) := by rw [hX]; grind
  omega

theorem one_inactive_caps (h d e z Y p H r theta kappa s : Int)
    (hp : d<=p) (hz : z=h-p-theta) (ht : 1<=theta)
    (hY : Y=h-H-e) (hr : r=h-H-z) (hs : s=d+e-kappa)
    (hrs : r<=s) (hy : 0<=Y) (hX : z+theta-d<0) :
    kappa<=2*d ∧ kappa<=h-Y-1 := by omega

theorem inactive_pair_weight (K d V : Int)
    (hK : 0<=K) (hd : 0<=d) (_hV : 0<=V) (h1 : K<=2*d) (h2 : K<=V) :
    K*K<=2*d*V := by
  have ha := Int.mul_nonneg hK (show 0<=2*d-K by omega)
  have hb := Int.mul_nonneg (show 0<=2*d by omega) (show 0<=V-K by omega)
  grind

theorem two_inactive_caps (d e z theta r : Int)
    (hz : 0<=z) (ht : z+theta-d<0) (hr : z+r-e<0) :
    theta<d ∧ r<e := by omega

theorem difference_factor (x y : Int) :
    (x^3-x)-(y^3-y)=(x-y)*(x*x+x*y+y*y-1) := by
  grind

theorem critical_shift (c y : Int) :
    (c+y)^3-(c+y)-(c^3-c)=(3*c*c-1)*y+y*y*(3*c+y) := by
  grind

#print axioms quadratic_increment
#print axioms tetrahedral_pair
#print axioms increment_step
#print axioms clipped_Q
#print axioms double_clipped_Q
#print axioms recover_theta_r
#print axioms weighted_dimensions
#print axioms one_inactive_caps
#print axioms inactive_pair_weight
#print axioms two_inactive_caps
#print axioms difference_factor
#print axioms critical_shift
end AwanOverlap46
