import Std
open Lean.Grind

namespace MedialReciprocal63

structure Mat (K : Type) where
  a : K
  b : K
  c : K
  d : K
  deriving Repr

variable {K : Type} [Field K] [IsCharP K 2]

def mul (x y : Mat K) : Mat K :=
  ⟨x.a*y.a+x.b*y.c, x.a*y.b+x.b*y.d,
   x.c*y.a+x.d*y.c, x.c*y.b+x.d*y.d⟩

def ident : Mat K := ⟨1,0,0,1⟩
def trans (t : K) : Mat K := ⟨1,t,0,1⟩
def A (t : K) : Mat K := ⟨1+t,t*t,1,1+t⟩
def det (x : Mat K) : K := x.a*x.d+x.b*x.c
def trace (x : Mat K) : K := x.a+x.d
def triple (h k t : K) : Mat K := mul (mul (A (t+h)) (A t)) (A (t+k))

theorem A_det (t : K) : det (A t) = 1 := by
  simp [det,A]; grind

theorem A_involution (t : K) : mul (A t) (A t) = ident := by
  simp [mul,A,ident]; congr <;> grind

theorem triple_bottom (h k t : K) : (triple h k t).c = 1+h*k := by
  simp [triple,mul,A]; grind

theorem triple_trace (h k t : K) : trace (triple h k t) = h*k*(h+k) := by
  simp [trace,triple,mul,A]; grind

theorem triple_top_linear (h k t : K) :
    (triple h k t).a = (triple h k 0).a+(1+h*k)*t := by
  simp [triple,mul,A]; grind

theorem triple_right_linear (h k t : K) :
    (triple h k t).b = (triple h k 0).b+
      h*k*(h+k)*t+(1+h*k)*t*t := by
  simp [triple,mul,A]; grind

theorem triple_left_zero (k t : K) : triple 0 k t = A (t+k) := by
  simp [triple,mul,A]; congr <;> grind

theorem triple_right_zero (h t : K) : triple h 0 t = A (t+h) := by
  simp [triple,mul,A]; congr <;> grind

theorem triple_exception (t : K) : triple 1 1 t = trans 1 := by
  simp [triple,mul,A,trans]; congr <;> grind

theorem product_sum_root (h k h' k' : K)
    (hp : h*k=h'*k') (hs : h+k=h'+k') :
    (h'=h ∧ k'=k) ∨ (h'=k ∧ k'=h) := by
  have hz : (h'+h)*(h'+k)=0 := by grind
  have hz' : h'+h=0 ∨ h'+k=0 := by
    by_cases ha : h'+h=0
    · exact Or.inl ha
    · by_cases hb : h'+k=0
      · exact Or.inr hb
      · have hx := Field.mul_inv_cancel ha
        have hy := Field.mul_inv_cancel hb
        grind
  rcases hz' with hz'|hz' <;> grind

theorem exception_unique (h k : K) (hp : h*k=1) (hs : h+k=0) :
    h=1 ∧ k=1 := by
  have hh : h=k := by grind
  have hz : (h+1)*(h+1)=0 := by grind
  by_cases ha : h+1=0
  · grind
  · have hx := Field.mul_inv_cancel ha
    grind

theorem top_parameter_unique (h k t t' : K) (hc : 1+h*k ≠ 0)
    (he : (triple h k t).a=(triple h k t').a) : t=t' := by
  rw [triple_top_linear h k t,triple_top_linear h k t'] at he
  have hi := Field.mul_inv_cancel hc
  grind

theorem right_parameter_unique (h k t t' : K) (hc : 1+h*k=0)
    (ht : h*k*(h+k) ≠ 0)
    (he : (triple h k t).b=(triple h k t').b) : t=t' := by
  rw [triple_right_linear h k t,triple_right_linear h k t'] at he
  have hi := Field.mul_inv_cancel ht
  grind

theorem rectangle_bilinear (s t v w : K) :
    s*v+t*v+s*w+t*w=(s+t)*(v+w) := by grind

theorem fiber_energy_bound (q : Nat) (hq : 2 ≤ q) :
    q*(2*q-1)^2+q^2+2*(q^3-2*q^2) ≤ 6*q^3 := by
  have hq' : 1 ≤ q := by omega
  have h2 : 2*q^2 ≤ q^3 := by
    have h := Nat.mul_le_mul_right (q*q) hq
    grind
  have h1 : (2*q-1)^2 ≤ 4*q^2 := by
    have h := Nat.mul_le_mul (Nat.sub_le (2*q) 1) (Nat.sub_le (2*q) 1)
    grind
  have hq2 := Nat.mul_le_mul_left q h1
  have h3 : q*(4*q^2)=4*q^3 := by grind
  rw [h3] at hq2
  omega

#print axioms A_det
#print axioms A_involution
#print axioms triple_bottom
#print axioms triple_trace
#print axioms triple_top_linear
#print axioms triple_right_linear
#print axioms triple_left_zero
#print axioms triple_right_zero
#print axioms triple_exception
#print axioms product_sum_root
#print axioms exception_unique
#print axioms top_parameter_unique
#print axioms right_parameter_unique
#print axioms rectangle_bilinear
#print axioms fiber_energy_bound

end MedialReciprocal63
