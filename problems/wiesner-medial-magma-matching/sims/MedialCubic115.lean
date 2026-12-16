import Std
open Lean.Grind

namespace MedialCubic115
variable {K : Type} [Field K]

def cube (x : K) := x*x*x

theorem cube_sub (x y : K) (h3 : (3 : K)=0) :
    cube (x-y) = cube x-cube y := by
  simp [cube]
  grind

theorem singular_scale (v s x : K) (hs : s≠0) :
    v*x-v*s*s*cube x = (v/s)*(s*x-cube (s*x)) := by
  simp [cube]
  grind

theorem normalized_hyperplane (v s t a b c : K) :
    a*v+b*(-v*s*s)+c*(-v*t*t) = v*(a-b*s*s-c*t*t) := by grind

theorem normalize_ratio (s l a b c : K) :
    s*(a-b*s*s-c*(l*s)*(l*s)) = a*s-(b+c*l*l)*cube s := by
  simp [cube]
  grind

theorem second_ratio (s l a b c : K) :
    (l*s)*(a-b*s*s-c*(l*s)*(l*s)) = (l*a)*s-(l*(b+c*l*l))*cube s := by
  simp [cube]
  grind

theorem first_trace_zero_unique (a b c l l' : K)
    (hc : c≠0) (h : cube a=b+c*l*l) (h' : cube a=b+c*l'*l') :
    l=l' ∨ l= -l' := by
  have hsq : l*l=l'*l' := by grind
  have hprod : (l-l')*(l+l')=0 := by grind
  grind

theorem second_trace_zero_equiv (a b c l : K) (hl : l≠0) :
    cube (l*a)=l*(b+c*l*l) ↔ b=(cube a-c)*l*l := by
  simp [cube]
  grind

theorem evaluation_difference (a x y : K) (h3 : (3:K)=0) :
    a*cube x-a*cube y=(a*x-a*y)*(x-y)*(x-y) := by
  grind [cube_sub x y h3, cube]

theorem evaluation_sum_identity (a b x y : K) (h3 : (3:K)=0) :
    (a+b)*(a+b)*(a*cube x+b*cube y)-cube (a*x+b*y) =
      a*b*(b-a)*(cube x-cube y) := by
  simp [cube]
  grind

theorem evaluation_sum_rigid (a b x y : K) (h3 : (3:K)=0)
    (ha : a≠0) (hb : b≠0) (hab : a≠b)
    (h : (a+b)*(a+b)*(a*cube x+b*cube y)=cube (a*x+b*y)) : x=y := by
  have hp : a*b*(b-a)*(cube x-cube y)=0 := by
    grind [evaluation_sum_identity a b x y h3]
  have he : cube x=cube y := by grind
  have hz : cube (x-y)=0 := by grind [cube_sub x y h3]
  simp [cube] at hz
  grind

theorem forced_trace_identity (z r : K) :
    z-r*cube z=z-r*z*z*z := by grind [cube]

theorem min_product_bound (x y cap : Nat) (hx : x≤cap) (hy : y≤cap) :
    x*y≤cap*min x y := by
  rcases Nat.le_total x y with h | h
  · rw [Nat.min_eq_left h]
    simpa [Nat.mul_comm] using Nat.mul_le_mul_right x hy
  · rw [Nat.min_eq_right h]
    exact Nat.mul_le_mul_right y hx

theorem repeated_pair_loss (cap a b da db : Nat)
    (ha : cap≤a+da) (hb : cap≤b+db) : cap≤min a b+da+db := by
  rcases Nat.le_total a b with h | h
  · rw [Nat.min_eq_left h]; omega
  · rw [Nat.min_eq_right h]; omega

#print axioms cube_sub
#print axioms singular_scale
#print axioms normalized_hyperplane
#print axioms normalize_ratio
#print axioms second_ratio
#print axioms first_trace_zero_unique
#print axioms second_trace_zero_equiv
#print axioms evaluation_difference
#print axioms evaluation_sum_identity
#print axioms evaluation_sum_rigid
#print axioms forced_trace_identity
#print axioms min_product_bound
#print axioms repeated_pair_loss
end MedialCubic115
