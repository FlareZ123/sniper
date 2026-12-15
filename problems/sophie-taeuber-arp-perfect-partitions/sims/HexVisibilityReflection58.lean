import Std
import Std.Tactic

namespace HexVisibilityReflection58

def reflectSite (a : Int) (i j : Int) : Int × Int := (i-j+a, 2*a-j)

theorem reflect_involution (a i j : Int) :
    reflectSite a (reflectSite a i j).1 (reflectSite a i j).2 = (i,j) := by
  simp [reflectSite]
  constructor <;> omega

theorem reflect_linear (a i j x y : Int) :
    (reflectSite a i j).1*x+(reflectSite a i j).2*(-x-y) =
      i*x+j*y-a*x-2*a*y := by
  simp [reflectSite]
  grind

theorem reflect_cut (a i j k : Int) :
    k < (reflectSite a i j).1 ↔ k+j-a < i := by
  simp [reflectSite]
  omega

theorem paired_offsets (a j : Int) : (j-a)+((2*a-j)-a)=0 := by omega

theorem reflected_step (a i j dx dy : Int) :
    (reflectSite a (i+dx) (j+dy)).1-(reflectSite a i j).1=dx-dy ∧
    (reflectSite a (i+dx) (j+dy)).2-(reflectSite a i j).2= -dy := by
  simp [reflectSite]
  constructor <;> omega

theorem mass_sum_bounds (xs : List Int) (A D : Int)
    (h : ∀ x ∈ xs, A ≤ x ∧ x ≤ A+D) :
    (xs.length : Int)*A ≤ xs.sum ∧ xs.sum ≤ (xs.length : Int)*(A+D) := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hs : ∀ y ∈ xs, A ≤ y ∧ y ≤ A+D := by
      intro y hy
      exact h y (by simp [hy])
    have hi := ih hs
    simp only [List.length_cons, List.sum_cons, Int.natCast_succ, Int.add_mul, Int.one_mul]
    omega

theorem equal_count_mass_bound (xs ys : List Int) (A D : Int)
    (hlen : xs.length = ys.length)
    (hx : ∀ x ∈ xs, A ≤ x ∧ x ≤ A+D)
    (hy : ∀ x ∈ ys, A ≤ x ∧ x ≤ A+D) :
    -(xs.length : Int)*D ≤ xs.sum-ys.sum ∧
      xs.sum-ys.sum ≤ (xs.length : Int)*D := by
  have bx := mass_sum_bounds xs A D hx
  have byy := mass_sum_bounds ys A D hy
  rw [← hlen] at byy
  rw [Int.mul_add] at bx byy
  grind

theorem cap_square_cancel (z q qnext : Int) :
    z*z-2*(q-qnext)*q+(q-qnext)*(q-qnext) = z*z+qnext*qnext-q*q := by
  grind

theorem square_diff (z t : Int) : z*z-t*t=(z-t)*(z+t) := by grind

theorem area_difference_scaled (A d d' c c' e e' X X' Y2 Y2' : Int)
    (h : X*Y2=A+d+c*c+e*e)
    (h' : X'*Y2'=A+d'+c'*c'+e'*e') :
    Y2*Y2'*(X-X') = A*(Y2'-Y2)+
       (d+c*c+e*e)*Y2'-(d'+c'*c'+e'*e')*Y2 := by
  grind

def barrier (h j : Int) : Int := j*(h-j)

theorem barrier_second (h j : Int) :
    barrier h (j+1)+barrier h (j-1)-2*barrier h j = -2 := by
  simp [barrier]
  grind

theorem barrier_divergence (h j a b : Int) :
    a*(barrier h (j+1)-barrier h j)+b*(barrier h (j-1)-barrier h j) =
      -(a+b)+(a-b)*(h-2*j) := by
  simp [barrier]
  grind

theorem endpoint_reconstruction (u v c d : Int) (hc : c=d) (hv : u-c=v-d) : u=v := by omega

theorem integer_closure (e : Int) (hl : -1<e) (hu : e<1) : e=0 := by omega

#print axioms reflect_involution
#print axioms reflect_linear
#print axioms reflect_cut
#print axioms paired_offsets
#print axioms reflected_step
#print axioms equal_count_mass_bound
#print axioms cap_square_cancel
#print axioms square_diff
#print axioms area_difference_scaled
#print axioms barrier_second
#print axioms barrier_divergence
#print axioms endpoint_reconstruction
#print axioms integer_closure

end HexVisibilityReflection58
