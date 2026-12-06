import Lean

namespace QuarticSeven12
open Lean.Grind

/-- The quadratic-in-base derivative of the cubic homogeneous part after
J=l^2*m*h is fixed, minus the depressed-quartic required coefficient. -/
theorem cubic_derivative_mismatch {K : Type} [Field K] (a b c x y z : K) :
    (c*(2*x*a*y+x*x*b)+b*(2*x*a*z+x*x*c)-a*(a*y*z+x*b*z+x*y*c))
        -3*b*c*x*x = -(a*y-b*x)*(a*z-c*x) := by
  grind

/-- The binary form in the rank-one quartic reduction is anisotropic at 7. -/
theorem rank_one_binary : forall s a : Fin 7,
    s*s+2*s*a+3*a*a=0 -> s=0 /\ a=0 := by decide

def pp (f : Fin 7 -> Fin 7) : Prop := forall x y, f x=f y -> x=y
instance (f : Fin 7 -> Fin 7) : Decidable (pp f) := by unfold pp; infer_instance

def quartic (a b t : Fin 7) : Fin 7 := t*t*t*t+a*t*t+b*t

def cubic (a t : Fin 7) : Fin 7 := t*t*t+a*t

theorem depressed_quartics : forall a b : Fin 7,
    pp (quartic a b) ↔ a=0 /\ (b=3 \/ b=4) := by decide

theorem depressed_cubics : forall a : Fin 7, Not (pp (cubic a)) := by decide

/-- No normalized symmetric linear part with the required nonzero
axis slope has the quartic permutation conditions on every slope. -/
theorem impossible_slice : forall A B C : Fin 7,
    A ≠ 0 -> Not (forall t : Fin 7, t ≠ 0 ->
      (A+2*B*t+C*t*t)*(A+2*B*t+C*t*t)=2*t*t) := by decide

/-- Actual normalized quartic graph secant in direction (1,t). -/
theorem normal_secant_formula {K : Type} [Field K] (A B C L x y t : K) :
  (A*(x+1)+B*(y+t)-(A*x+B*y))+
    t*(L*(x+1)^4+B*(x+1)+C*(y+t)-(L*x^4+B*x+C*y)) =
  A+2*B*t+C*t*t+L*t*((x+1)^4-x^4) := by grind

def delta (x : Fin 7) : Fin 7 :=
  6*((x+1)*(x+1)*(x+1)*(x+1)-x*x*x*x)

theorem bad_slope_collision : forall P t : Fin 7,
    t ≠ 0 -> P*P ≠ 2*t*t -> exists x : Fin 7, P+t*delta x=0 := by decide

theorem normalized_failure (A B C : Fin 7) : A=0 \/
    exists t x : Fin 7, t ≠ 0 /\ A+2*B*t+C*t*t+t*delta x=0 := by
  by_cases hA : A=0
  · exact Or.inl hA
  · apply Or.inr
    have hb := impossible_slice A B C hA
    have he : exists t : Fin 7, t ≠ 0 /\
        (A+2*B*t+C*t*t)*(A+2*B*t+C*t*t) ≠ 2*t*t := by
      apply Classical.byContradiction
      intro hn
      apply hb
      intro t ht
      apply Classical.byContradiction
      intro hq
      exact hn ⟨t,ht,hq⟩
    obtain ⟨t,ht,hq⟩ := he
    obtain ⟨x,hx⟩ := bad_slope_collision (A+2*B*t+C*t*t) t ht hq
    exact ⟨t,x,ht,hx⟩

#print axioms cubic_derivative_mismatch
#print axioms rank_one_binary
#print axioms depressed_quartics
#print axioms depressed_cubics
#print axioms impossible_slice
#print axioms normal_secant_formula
#print axioms bad_slope_collision
#print axioms normalized_failure
end QuarticSeven12
