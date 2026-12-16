import Std
namespace EnColCollision4

theorem twoStep (P : Nat -> Prop) (h0 : P 0) (h1 : P 1)
    (step : forall n, P n -> P (n+1) -> P (n+2)) (n : Nat) : P n := by
  have both : forall m, And (P m) (P (m+1)) := by
    intro m
    induction m with
    | zero => exact And.intro h0 h1
    | succ m ih => exact And.intro ih.2 (step m ih.1 ih.2)
  exact (both n).1

/-- Continuant specialized at a characteristic root pair u,v. -/
def p (u v : Int) : Nat -> Int
  | 0 => 1
  | 1 => u+v
  | n+2 => (u+v)*p u v (n+1)-u*v*p u v n

theorem p_diff (u v : Int) (n : Nat) :
    (u-v)*p u v n = u^(n+1)-v^(n+1) := by
  induction n using twoStep with
  | h0 => simp [p, Int.pow_succ]
  | h1 => simp [p, Int.pow_succ]; grind
  | step n h0 h1 =>
    rw [show p u v (n+2)=(u+v)*p u v (n+1)-u*v*p u v n by rfl]
    calc
      (u-v)*((u+v)*p u v (n+1)-u*v*p u v n) =
          (u+v)*((u-v)*p u v (n+1))-u*v*((u-v)*p u v n) := by grind
      _ = (u+v)*(u^(n+2)-v^(n+2))-u*v*(u^(n+1)-v^(n+1)) := by rw [h0,h1]
      _ = u^(n+3)-v^(n+3) := by simp only [Int.pow_succ]; grind

theorem p_trace (u v : Int) (n : Nat) :
    u^(n+1)+v^(n+1) = 2*p u v (n+1)-(u+v)*p u v n := by
  induction n using twoStep with
  | h0 => simp [p]; grind
  | h1 => simp [p, Int.pow_succ]; grind
  | step n h0 h1 =>
    rw [show p u v (n+3)=(u+v)*p u v (n+2)-u*v*p u v (n+1) by rfl]
    have hp : p u v (n+2)=(u+v)*p u v (n+1)-u*v*p u v n := rfl
    calc
      u^(n+3)+v^(n+3) = (u+v)*(u^(n+2)+v^(n+2))-u*v*(u^(n+1)+v^(n+1)) := by
        simp only [Int.pow_succ]; grind
      _ = 2*((u+v)*p u v (n+2)-u*v*p u v (n+1))-(u+v)*p u v (n+2) := by
        rw [h1,h0,hp]
        clear h0 h1 hp
        grind

def D (u v : Int) (n : Nat) : Int := p u v (n+1)-u*v*p u v n

theorem D_diff (u v : Int) (n : Nat) :
    (u-v)*D u v n = (1-v)*u^(n+2)-(1-u)*v^(n+2) := by
  unfold D
  calc
    (u-v)*(p u v (n+1)-u*v*p u v n) =
        (u-v)*p u v (n+1)-u*v*((u-v)*p u v n) := by grind
    _ = (1-v)*u^(n+2)-(1-u)*v^(n+2) := by
      rw [p_diff, p_diff]
      simp only [Int.pow_succ]
      grind

/-- In the independent-product specialization k=n+1 the s*z^(k+1)
    term equals the displayed sum of two powers. No distinct-root hypothesis. -/
theorem independent_product_value (u v : Int) (n : Nat) :
    (1-u*v)*D u v n - ((1-v)*u^(n+2)+(1-u)*v^(n+2))
      - 2*u*v*(1-u)*(1-v)*p u v n = (1-u)*(1-v)*D u v n := by
  have h := p_trace u v n
  have h' := p_trace u v (n+1)
  have hp : p u v (n+2) = (u+v)*p u v (n+1)-u*v*p u v n := rfl
  have hs : (1-v)*u^(n+2)+(1-u)*v^(n+2) =
      (u^(n+2)+v^(n+2))-u*v*(u^(n+1)+v^(n+1)) := by
    simp only [Int.pow_succ]; grind
  rw [hs,h',h,hp]
  unfold D
  grind

/-- The cross-multiplied identity for the independent single-colour density difference. -/
theorem density_diff (d1 d2 k : Int) :
    d2*(1+k*d1)-d1*(1+k*d2)=d2-d1 := by grind

/-- Effective products K_1 K_2 expressed without selecting a square-root branch. -/
theorem effective_K (u v k : Int) :
    (1+k*(1-u))*(1+k*(1-v)) = 1+k*(2-u-v)+k^2*(1-u)*(1-v) := by grind

/-- Factorization of the general affine Laurent kernel (after clearing t). -/
theorem kernel_factor (h r t : Int) :
    h*(1+r^2)*t-h*r*(t^2+1)=h*(1-r*t)*(t-r) := by grind

theorem kernel_discriminant (h r : Int) :
    (h*(1+r^2))^2-4*(h*r)^2=(h*(1-r^2))^2 := by grind

#print axioms p_diff
#print axioms p_trace
#print axioms D_diff
#print axioms independent_product_value
#print axioms density_diff
#print axioms effective_K
#print axioms kernel_factor
#print axioms kernel_discriminant
end EnColCollision4
