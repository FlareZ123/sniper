import Std
open Lean

/-! Exact scalar core for Agent60's rank-three weighted obstruction and planar
three-point martingale contact argument. Analytic transport and Laplace
asymptotics are proved in the accompanying manuscripts, not formalized here. -/
namespace SectionFrontierAgent60

section Field
variable {F : Type} [Grind.Field F]

theorem contact_cubic (s t a b c d e f : F)
    (h1 : s*s = a*s+b*t+c) (h2 : s*t = d*s+e*t+f) :
    s*s*s-(a+e)*s*s+(a*e-c-b*d)*s+c*e-b*f=0 := by
  have h : (s-e)*(s*s-a*s-c)=b*(d*s+f) := by grind
  grind

theorem contact_unique_t (s t u a b c : F) (hb : b ≠ 0)
    (h1 : s*s = a*s+b*t+c) (h2 : s*s = a*s+b*u+c) : t=u := by grind

theorem contact_exceptional_unique (s t u d e f : F) (hs : s ≠ e)
    (h1 : s*t = d*s+e*t+f) (h2 : s*u = d*s+e*u+f) : t=u := by grind

theorem quadratic_two_values (a c x y z : F)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (hx : x*x-a*x-c=0) (hy : y*y-a*y-c=0) (hz : z*z-a*z-c=0) :
    False := by
  have h1 : (x-y)*(x+y-a)=0 := by grind
  have h2 : (x-z)*(x+z-a)=0 := by grind
  have h3 : x+y-a=0 := by grind
  have h4 : x+z-a=0 := by grind
  grind

theorem monic_cubic_four_roots (a b c x y z w : F)
    (hxy : x ≠ y) (hxz : x ≠ z) (hxw : x ≠ w)
    (hyz : y ≠ z) (hyw : y ≠ w) (hzw : z ≠ w)
    (hx : x*x*x+a*x*x+b*x+c=0)
    (hy : y*y*y+a*y*y+b*y+c=0)
    (hz : z*z*z+a*z*z+b*z+c=0)
    (hw : w*w*w+a*w*w+b*w+c=0) : False := by
  have h1 : (x-y)*(x*x+x*y+y*y+a*(x+y)+b)=0 := by grind
  have h2 : (x-z)*(x*x+x*z+z*z+a*(x+z)+b)=0 := by grind
  have h3 : (x-w)*(x*x+x*w+w*w+a*(x+w)+b)=0 := by grind
  have h4 : x*x+x*y+y*y+a*(x+y)+b=0 := by grind
  have h5 : x*x+x*z+z*z+a*(x+z)+b=0 := by grind
  have h6 : x*x+x*w+w*w+a*(x+w)+b=0 := by grind
  have h7 : (y-z)*(x+y+z+a)=0 := by grind
  have h8 : (y-w)*(x+y+w+a)=0 := by grind
  have h9 : x+y+z+a=0 := by grind
  have h10 : x+y+w+a=0 := by grind
  grind

end Field

-- The explicit B3 vertex. Rational unit facet normals are rows M_i / D_i.
theorem normals_unit_and_ordered :
    (1911:Rat)^2+840^2+80^2=2089^2 ∧
    (9987:Rat)^2+600^2+400^2=10013^2 ∧
    (1711:Rat)^2+1520^2+40^2=2289^2 ∧
    (1911:Rat)>840 ∧ (840:Rat)>80 ∧
    (9987:Rat)>600 ∧ (600:Rat)>400 ∧
    (1711:Rat)>1520 ∧ (1520:Rat)>40 := by grind

theorem gradient_at_321 :
    (1:Rat)/3 + 6/(9-4)+6/(9-1)=137/60 ∧
    (1:Rat)/2 + 4/(4-9)+4/(4-1)=62/60 ∧
    (1:Rat)+2/(1-9)+2/(1-4)=5/60 := by grind

theorem normal_matrix_determinant :
    (1911:Int)*(600*40-400*1520)
      -840*(9987*40-400*1711)+80*(9987*1520-600*1711)
    =255600000 := by grind

def l1 : Rat := 17600326360/15336000000
def l2 : Rat := 9725827160/15336000000
def l3 : Rat := 12329286480/15336000000

theorem positive_gradient_decomposition :
    0<l1 ∧ 0<l2 ∧ 0<l3 ∧
    l1*(1911/2089)+l2*(9987/10013)+l3*(1711/2289)=137/60 ∧
    l1*(840/2089)+l2*(600/10013)+l3*(1520/2289)=62/60 ∧
    l1*(80/2089)+l2*(400/10013)+l3*(40/2289)=5/60 := by grind [l1,l2,l3]

def vx : Rat := 320400000/255600000
def vy : Rat := 69120000/255600000
def vz : Rat := -1704960000/255600000

theorem bad_vertex_direction :
    (1911*vx+840*vy+80*vz)/2089=1 ∧
    (9987*vx+600*vy+400*vz)/10013=1 ∧
    (1711*vx+1520*vy+40*vz)/2289=1 ∧
    vx+vy+vz<0 ∧ -(vx+vy+vz)/(l1+l2+l3)>19/10 := by
  unfold vx vy vz l1 l2 l3
  grind

theorem normalized_ray_l1_bounds :
    (901353600:Rat)/8425240 <110 ∧
    (96955200:Rat)/971320 <110 ∧
    (453902400:Rat)/5386320 <110 := by grind

theorem quantitative_error_gap :
    (2:Rat)*50*110^2*12 < 100000000000 ∧
    (384:Rat)*50*110^3/100000000000 <19/10 := by grind

end SectionFrontierAgent60

#print axioms SectionFrontierAgent60.contact_cubic
#print axioms SectionFrontierAgent60.contact_unique_t
#print axioms SectionFrontierAgent60.contact_exceptional_unique
#print axioms SectionFrontierAgent60.quadratic_two_values
#print axioms SectionFrontierAgent60.monic_cubic_four_roots
#print axioms SectionFrontierAgent60.normals_unit_and_ordered
#print axioms SectionFrontierAgent60.gradient_at_321
#print axioms SectionFrontierAgent60.normal_matrix_determinant
#print axioms SectionFrontierAgent60.positive_gradient_decomposition
#print axioms SectionFrontierAgent60.bad_vertex_direction
#print axioms SectionFrontierAgent60.normalized_ray_l1_bounds
#print axioms SectionFrontierAgent60.quantitative_error_gap
