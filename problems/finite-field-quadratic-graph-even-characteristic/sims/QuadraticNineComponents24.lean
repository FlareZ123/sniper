import Std
open Lean.Grind

namespace QuadraticNineComponents24

def Q {K : Type} [CommRing K] (x y : K) : K := x*x+x*y+y*y

theorem triangle_level {K : Type} [Field K] (x y : K) (h2 : (2 : K)=0) :
    Q x y = Q y (x+y) ∧ Q x y = Q (x+y) x := by
  simp [Q]
  grind

theorem zero_line {K : Type} [Field K] (r x : K) (hr : r*r+r+1=0) :
    Q x (r*x)=0 := by
  simp [Q]
  grind

theorem scale_level {K : Type} [Field K] (a x y : K) :
    Q (a*x) (a*y) = a*a*Q x y := by
  simp [Q]
  grind

-- x,y independent over the coefficient subfield F; this is exactly
-- the uniqueness argument for a triangle on three prescribed F4 lines.
theorem unique_triangle {K : Type} [Field K] (F : K → Prop)
    (x y a b c : K) (h2 : (2 : K)=0)
    (ha : F a) (hb : F b) (hc : F c)
    (hadd : ∀ u v, F u → F v → F (u+v))
    (hind : ∀ u v, F u → F v → u*x+v*y=0 → u=0 ∧ v=0)
    (hs : a*x+b*y=c*(x+y)) (hQ : Q x y=1)
    (hQ' : Q (a*x) (b*y)=1) : a=1 ∧ b=1 ∧ c=1 := by
  have hrel : (a+c)*x+(b+c)*y=0 := by grind
  obtain ⟨h1,h2'⟩ := hind (a+c) (b+c) (hadd _ _ ha hc) (hadd _ _ hb hc) hrel
  have ha' : a=c := by grind
  have hb' : b=c := by grind
  rw [ha',hb',scale_level,hQ] at hQ'
  grind

theorem inverse_trace_identity {K : Type} [Field K] (u : K)
    (h2 : (2 : K)=0) (hu : u≠0) (hu1 : u+1≠0) :
    (u+u⁻¹)⁻¹=(u+1)⁻¹+(u+1)⁻¹*(u+1)⁻¹ := by
  have hsq : (u+1)*(u+1) ≠ 0 := by grind
  have hn : u+u⁻¹ ≠ 0 := by grind
  grind

theorem three_reciprocal_sum {K : Type} [Field K] (r u : K)
    (h2 : (2 : K)=0) (hr : r*r+r+1=0)
    (h0 : 1+u≠0) (h1 : 1+r*u≠0) (h2' : 1+r*r*u≠0)
    (h3 : 1+u*u*u≠0) :
    (1+u)⁻¹+(1+r*u)⁻¹+(1+r*r*u)⁻¹=(1+u*u*u)⁻¹ := by
  have hr3 : r*r*r=1 := by grind
  have hp : (1+u)*(1+r*u)*(1+r*r*u)=1+u*u*u := by grind
  have hn : (1+r*u)*(1+r*r*u)+(1+u)*(1+r*r*u)+(1+u)*(1+r*u)=1 := by grind
  grind

theorem trace_identity {K : Type} [Field K] (tau : K → K) (f : K)
    (hadd : ∀ x y, tau (x+y)=tau x+tau y)
    (hsq : ∀ x, tau (x*x)=tau x*tau x) :
    tau (f+f*f)=tau f+tau f*tau f := by rw [hadd,hsq]

theorem f4_absolute_trace {K : Type} [Field K] (z : K)
    (h2 : (2 : K)=0) (hz : z*z*z*z=z) :
    z*z+z=0 ∨ z*z+z=1 := by grind

theorem f4_trace_zero {K : Type} [Field K] (z : K)
    (h2 : (2 : K)=0) : z*z+z=0 ↔ z=0 ∨ z=1 := by
  constructor <;> intro h <;> grind

theorem f4_trace_one {K : Type} [Field K] (z r : K)
    (h2 : (2 : K)=0) (hr : r*r+r+1=0) :
    z*z+z=1 ↔ z=r ∨ z=r*r := by
  constructor <;> intro h <;> grind

-- Character indicator expansion, avoiding division in the formal statement.
theorem character_indicator (a b c : Int)
    (ha : a=1 ∨ a= -1) (hb : b=1 ∨ b= -1) (hc : c=1 ∨ c= -1) :
    (1-a)*(1-b)*(1-c) = if a= -1 ∧ b= -1 ∧ c= -1 then 8 else 0 := by
  rcases ha with h|h <;> rcases hb with i|i <;> rcases hc with j|j <;> simp [h,i,j]

theorem character_expansion (a b c : Int) :
    (1-a)*(1-b)*(1-c) = 1-(a+b+c)+(a*b+a*c+b*c)-a*b*c := by grind

theorem count_numerator (n e a c : Int) :
    (n-3)-3*(-1-2*e)+3*(-2-a)-(-1-2*c) = n-5+6*e-3*a+2*c := by omega

def recTrace (a : Int) : Nat → Int
  | 0 => 2
  | 1 => -a
  | k+2 => -a * recTrace a (k+1) - 4 * recTrace a k

def numerator (k : Nat) : Int :=
  4^k-5+6*(-1)^k-3*recTrace 3 k+2*recTrace 1 k

theorem first_counts : List.map numerator [1,2,3,4,5,6,7,8] =
    [0,0,48,384,720,4224,17136,63744] := by decide

theorem lower_positive (m : Int) (hm : m ≥ 16) : m*m-11-10*m>0 := by
  have h : m*(m-10) ≥ 16*6 := by
    have h1 : m*6 ≥ 16*6 := by omega
    have h2 : m*(m-10) ≥ m*6 := by
      exact Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
    omega
  grind

#print axioms triangle_level
#print axioms zero_line
#print axioms scale_level
#print axioms unique_triangle
#print axioms inverse_trace_identity
#print axioms three_reciprocal_sum
#print axioms trace_identity
#print axioms f4_absolute_trace
#print axioms f4_trace_zero
#print axioms f4_trace_one
#print axioms character_indicator
#print axioms character_expansion
#print axioms count_numerator
#print axioms first_counts
#print axioms lower_positive
end QuadraticNineComponents24
