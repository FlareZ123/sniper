import Std

/-! Quadratic area and Lorentz tangent identities for convex triangular-
lattice support polygons. The manuscript proves the real geometric and
compactness bridge; these are exact integer polynomial certificates. -/
namespace Rigidity90

def area (a b c d : Int) : Int := 2*a*b-c*c-d*d

def derivative (a b c d u v s t : Int) : Int :=
  2*b*u+2*a*v-2*c*s-2*d*t

theorem area_expand (a b c d u v s t m : Int) :
    area (a+m*u) (b+m*v) (c+m*s) (d+m*t) =
      area a b c d+m*derivative a b c d u v s t+m*m*area u v s t := by
  unfold area derivative
  grind

-- The three-square weighted Cauchy identity.
theorem weighted_cauchy_identity (A C D u s t : Int) :
    (A*A+2*C*C+2*D*D)*(u*u+2*(s*s)+2*(t*t))-(A*u+2*C*s+2*D*t)^2 =
      2*(A*s-C*u)^2+2*(A*t-D*u)^2+4*(C*t-D*s)^2 := by grind

-- The mixed-area first derivative zero forces a direction into the
-- negative-definite tangent plane of the positive Lorentz cone.
theorem tangent_identity (a b c d u v s t : Int)
    (hd : derivative a b c d u v s t=0) :
    -2*(a+b)^2*area u v s t =
      2*area a b c d*((u-v)^2+2*(s*s)+2*(t*t))
      +2*((a-b)*s-c*(u-v))^2+2*((a-b)*t-d*(u-v))^2
      +4*(c*t-d*s)^2 := by
  have h : (a+b)*(u+v)=(a-b)*(u-v)+2*c*s+2*d*t := by
    unfold derivative at hd
    grind
  have hh : ((a+b)*(u+v))^2=((a-b)*(u-v)+2*c*s+2*d*t)^2 := by rw [h]
  have hc := weighted_cauchy_identity (a-b) c d (u-v) s t
  unfold area at *
  grind

-- In the zero first-derivative subspace, the quadratic coefficient is
-- nonpositive, with equality precisely in zero shape direction.
theorem tangent_negative (a b c d u v s t : Int)
    (hA : 0<area a b c d) (hab : 0<a+b)
    (hd : derivative a b c d u v s t=0) : area u v s t≤0 := by
  have h := tangent_identity a b c d u v s t hd
  have h1 : 0≤(u-v)^2 := Int.sq_nonneg _
  have h2 : 0≤s*s := by simpa [Int.pow_succ] using Int.sq_nonneg s
  have h3 : 0≤t*t := by simpa [Int.pow_succ] using Int.sq_nonneg t
  have h4 : 0≤((a-b)*s-c*(u-v))^2 := Int.sq_nonneg _
  have h5 : 0≤((a-b)*t-d*(u-v))^2 := Int.sq_nonneg _
  have h6 : 0≤(c*t-d*s)^2 := Int.sq_nonneg _
  have h7 : 0≤2*area a b c d*((u-v)^2+2*(s*s)+2*(t*t)) := by
    apply Int.mul_nonneg <;> omega
  by_cases hn : area u v s t≤0
  · exact hn
  · have h8 : 0<(a+b)*(a+b) := Int.mul_pos hab hab
    have h9 : 0<((a+b)*(a+b))*area u v s t := Int.mul_pos h8 (by omega)
    grind

theorem tangent_zero (a b c d u v s t : Int)
    (hA : 0<area a b c d) (hab : 0<a+b)
    (hd : derivative a b c d u v s t=0)
    (hz : 0≤area u v s t) : u=0 ∧ v=0 ∧ s=0 ∧ t=0 := by
  have hh := tangent_negative a b c d u v s t hA hab hd
  have hz' : area u v s t=0 := by omega
  have h := tangent_identity a b c d u v s t hd
  rw [hz'] at h
  have h1 : 0≤(u-v)^2 := Int.sq_nonneg _
  have h2 : 0≤s*s := by simpa [Int.pow_succ] using Int.sq_nonneg s
  have h3 : 0≤t*t := by simpa [Int.pow_succ] using Int.sq_nonneg t
  have h4 : 0≤((a-b)*s-c*(u-v))^2 := Int.sq_nonneg _
  have h5 : 0≤((a-b)*t-d*(u-v))^2 := Int.sq_nonneg _
  have h6 : 0≤(c*t-d*s)^2 := Int.sq_nonneg _
  have h7 : (u-v)^2+2*(s*s)+2*(t*t)=0 := by
    by_cases hz2 : (u-v)^2+2*(s*s)+2*(t*t)=0
    · exact hz2
    · have hp : 0<(u-v)^2+2*(s*s)+2*(t*t) := by omega
      have h8 : 0<2*area a b c d*((u-v)^2+2*(s*s)+2*(t*t)) := by
        apply Int.mul_pos <;> omega
      omega
  have huv : (u-v)^2=0 := by omega
  have hs : s*s=0 := by omega
  have ht : t*t=0 := by omega
  have he : u=v := by
    have he' : (u-v)*(u-v)=0 := by simpa [Int.pow_succ] using huv
    rcases Int.mul_eq_zero.mp he' with he' | he' <;> omega
  have hs' : s=0 := by simpa using Int.mul_eq_zero.mp hs
  have ht' : t=0 := by simpa using Int.mul_eq_zero.mp ht
  subst v
  subst s
  subst t
  unfold area at hz'
  have hu : u*u=0 := by grind
  have hu' : u=0 := by simpa using Int.mul_eq_zero.mp hu
  simp [hu']

-- Exact total-area expansion along a feasible segment between two tilings.
-- If the midpoint also has total area at most the domain area then the
-- total quadratic coefficient cannot be negative. This is the scaled
-- midpoint identity used in the compactness proof.
theorem midpoint_sign (K L Q : Int) (hend : L+Q=0)
    (hmid : 4*K+2*L+Q≤4*K) : 0≤Q := by omega

-- Two equal-positive-area shapes whose Minkowski midpoint does not
-- increase area must have identical translation-invariant parameters.
theorem equal_midpoint_shape (a b c d A B C D : Int)
    (harea : area a b c d=area A B C D)
    (hK : 0<area a b c d) (hs : 0<a+b) (hS : 0<A+B)
    (hm : area (a+A) (b+B) (c+C) (d+D)≤4*area a b c d) :
    a=A ∧ b=B ∧ c=C ∧ d=D := by
  let X := (a+b)*(A+B)
  let Y := (a-b)*(A-B)+2*c*C+2*d*D+2*area a b c d
  let E := (a-b-(A-B))^2+2*((c-C)^2)+2*((d-D)^2)
  have hx : 0<X := Int.mul_pos hs hS
  have hxy : X≤Y := by
    dsimp [X,Y]
    unfold area at *
    grind
  have hneg : X^2-Y^2≤0 := by
    have H := Int.mul_nonneg (show 0≤Y-X by omega) (show 0≤Y+X by omega)
    grind
  have hid : X^2-Y^2 =
      2*area a b c d*E +
      2*((a-b)*C-c*(A-B))^2+2*((a-b)*D-d*(A-B))^2+4*(c*D-d*C)^2 := by
    dsimp [X,Y,E]
    unfold area at *
    grind
  have e1 : 0≤(a-b-(A-B))^2 := Int.sq_nonneg _
  have e2 : 0≤(c-C)^2 := Int.sq_nonneg _
  have e3 : 0≤(d-D)^2 := Int.sq_nonneg _
  have hEn : 0≤E := by dsimp [E]; omega
  have h1 : 0≤((a-b)*C-c*(A-B))^2 := Int.sq_nonneg _
  have h2 : 0≤((a-b)*D-d*(A-B))^2 := Int.sq_nonneg _
  have h3 : 0≤(c*D-d*C)^2 := Int.sq_nonneg _
  have hEz : E=0 := by
    by_cases hz : E=0
    · exact hz
    · have hp : 0<2*area a b c d*E := Int.mul_pos (by omega) (by omega)
      omega
  dsimp [E] at hEz
  have hDiff : a-b=A-B := by
    have he : (a-b-(A-B))^2=0 := by omega
    have hm : (a-b-(A-B))*(a-b-(A-B))=0 := by simpa [Int.pow_succ] using he
    rcases Int.mul_eq_zero.mp hm with hm | hm <;> omega
  have hc : c=C := by
    have he : (c-C)^2=0 := by omega
    have hm : (c-C)*(c-C)=0 := by simpa [Int.pow_succ] using he
    rcases Int.mul_eq_zero.mp hm with hm | hm <;> omega
  have hd : d=D := by
    have he : (d-D)^2=0 := by omega
    have hm : (d-D)*(d-D)=0 := by simpa [Int.pow_succ] using he
    rcases Int.mul_eq_zero.mp hm with hm | hm <;> omega
  have hsum : (a+b)^2=(A+B)^2 := by unfold area at harea; grind
  have hzero : (a+b-(A+B))*(a+b+(A+B))=0 := by grind
  have hab : a+b=A+B := by
    rcases Int.mul_eq_zero.mp hzero with hzero | hzero <;> omega
  exact ⟨by omega,by omega,hc,hd⟩

-- Distinct integer fractions a/n and b/m differ by at least 1/(nm).
-- This is the cross-multiplied scalar statement used in dyadic packing.
theorem distinct_fraction_gap (a b n m : Int) (hne : a*m≠b*n) :
    1≤a*m-b*n ∨ 1≤b*n-a*m := by omega

-- A nonperfect integer-area tiling cannot be a large multiple of another
-- bounded-positive-defect tiling.
theorem scale_bound (g d C : Int) (hg : 0<g) (hd : 0<d)
    (h : g*g*d≤C) : g*g≤C := by
  have hg2 : 0≤g*g := Int.mul_nonneg (by omega) (by omega)
  have hle := Int.mul_le_mul_of_nonneg_left (show 1≤d by omega) hg2
  simpa using Int.le_trans hle h

#print axioms equal_midpoint_shape
#print axioms distinct_fraction_gap
#print axioms scale_bound
#print axioms area_expand
#print axioms weighted_cauchy_identity
#print axioms tangent_identity
#print axioms tangent_negative
#print axioms tangent_zero
#print axioms midpoint_sign
end Rigidity90
