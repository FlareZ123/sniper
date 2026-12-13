import Lean
open Lean.Grind Std
namespace AiryConcavity3

-- Algebraic derivation from consecutive discrete product differences.
theorem product_difference {R : Type} [CommRing R]
    (s a u up vm v vp : R)
    (h1 : s*u+a*(vm+v)=1)
    (h2 : (s+v+vp)*up+(a+u)*(v+vp)=1) :
    s*(u-up)+a*(vm-vp)=(u+up)*(v+vp) := by grind

-- Eliminate v_{n-1}-v_{n+1}.  All denominator clearing is explicit.
theorem curvature_equation {R : Type} [CommRing R]
    (sm s a u up um upp vm v vp : R)
    (hprod : s*(u-up)+a*(vm-vp)=(u+up)*(v+vp))
    (hvm : sm*vm=um+u)
    (hv : s*v=u+up)
    (hvp : (sm+vm+2*v+vp)*vp=up+upp) :
    sm*s*(u-up)+a*((um-u)+2*(u-up)+(up-upp))+
      a*vp*(vm+2*v+vp)=sm*s*v*(v+vp) := by
  have hdiff : sm*(vm-vp)=(um-u)+2*(u-up)+(up-upp)+vp*(vm+2*v+vp) := by grind
  have hm := congrArg (fun z : R => sm*z) hprod
  grind

-- k is nonnegative, with each row sum at most 1/3.
def K {R : Type} [CommRing R] (k c : Nat → R) (n : Nat) : R :=
  k n * (c (n-1)+c (n+1))

theorem square_recurrence {R : Type} [CommRing R]
    (k c f : Nat → R) (h : ∀ n, f n=c n+K k c n) (n : Nat) :
    c n = f n-K k f n+K k (K k c) n := by
  unfold K
  rw [h n, h (n-1), h (n+1)]
  simp only [K]
  grind

section Ordered
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
open OrderedRing

-- If m≤0 is a common lower bound, then Kc≥m/3.
theorem K_lower (k c : Nat → R) (m : R)
    (hm : m≤0) (hk0 : ∀ n, 0≤k n) (hk1 : ∀ n, 6*k n≤1)
    (hc : ∀ n, m≤c n) (n : Nat) : m/3≤K k c n := by
  have hs : 2*m≤c (n-1)+c (n+1) := by grind
  have h1 := mul_le_mul_of_nonneg_left hs (hk0 n)
  have h2 := mul_le_mul_of_nonpos_right (hk1 n) hm
  unfold K
  grind

-- Positivity of the squared resolvent, using only the ordinary infimum
-- property for the bounded sequence c. In the application R is the reals.
theorem curvature_positive (k c f : Nat → R) (m : R)
    (hk0 : ∀ n, 0≤k n) (hk1 : ∀ n, 6*k n≤1)
    (h : ∀ n, f n=c n+K k c n)
    (hg : ∀ n, 0<f n-K k f n)
    (hm : ∀ n, m≤c n)
    (hinf : ∀ r : R, (∀ n, r≤c n) → r≤m) :
    ∀ n, 0<c n := by
  have hc : 0≤m := by
    by_cases hn : 0≤m
    · exact hn
    have hmn : m≤0 := by grind
    have h1 := K_lower k c m hmn hk0 hk1 hm
    have hm3 : m/3≤0 := by grind
    have h2 := K_lower k (K k c) (m/3) hm3 hk0 hk1 h1
    have hlo : ∀ n, (m/3)/3≤c n := by
      intro n
      have hs := square_recurrence k c f h n
      have ht := hg n
      have hb := h2 n
      grind
    have hh := hinf _ hlo
    grind
  intro n
  have hp : ∀ i, 0≤K k c i := by
    intro i
    unfold K
    have h0 := hk0 i
    have h1 := hm (i-1)
    have h2 := hm (i+1)
    have h3 : 0≤c (i-1)+c (i+1) := by grind
    exact mul_nonneg h0 h3
  have hk : 0≤K k (K k c) n := by
    change 0≤k n*(K k c (n-1)+K k c (n+1))
    apply mul_nonneg (hk0 n)
    have h1 := hp (n-1)
    have h2 := hp (n+1)
    grind
  have hs := square_recurrence k c f h n
  have ht := hg n
  grind
end Ordered

-- Rational inequalities in the uniform large-coordinate estimate.
theorem contraction_bound :
    (63:Rat)/12800*(1-((51:Rat)/100)^8)/(1-(51:Rat)/100)
      +(3:Rat)/10*((51:Rat)/100)^8 < (3:Rat)/250 := by grind

theorem range_bound :
    1+((5:Rat)/256+(6:Rat)/250)/((1:Rat)/3-(3:Rat)/250)<(8:Rat)/7 := by grind

theorem denominator_bound : ((129:Rat)/128)^8 < (107:Rat)/100 := by grind

theorem slope_ratio_bound : (8:Rat)/7*((107:Rat)/100)<(5:Rat)/4 := by grind

theorem h_bound : (129:Rat)/1028 < (13:Rat)/100 := by grind

theorem tail_positive : 2-8*((13:Rat)/100)*((5:Rat)/4)^2>0 := by grind

theorem small_index_w_bound : (20:Rat)/23-(7:Rat)/11>(1:Rat)/5 ∧
    (15:Rat)/11-(26:Rat)/23>(1:Rat)/5 := by grind

theorem large_index_w_numerator (n : Nat) (hn : 3≤n) :
    10*n+1 < 4*n*n := by
  have h : n*n≥3*n := Nat.mul_le_mul_right n hn
  have h2 : 4*n*n=4*(n*n) := Nat.mul_assoc 4 n n
  omega

#print axioms product_difference
#print axioms curvature_equation
#print axioms square_recurrence
#print axioms K_lower
#print axioms curvature_positive
#print axioms contraction_bound
#print axioms range_bound
#print axioms denominator_bound
#print axioms slope_ratio_bound
#print axioms h_bound
#print axioms tail_positive
#print axioms small_index_w_bound
#print axioms large_index_w_numerator
end AiryConcavity3
