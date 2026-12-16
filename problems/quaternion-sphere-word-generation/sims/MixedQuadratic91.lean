import Lean
open Lean.Grind

set_option warningAsError true
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
namespace MixedQuadratic91

variable {K : Type} [Field K] [LE K] [LT K]
  [Std.IsLinearOrder K] [Std.LawfulOrderLT K] [OrderedRing K]

theorem sqpos {p : K} (hp : 0 < p) : 0 < p*p := by
  have h := OrderedRing.mul_lt_mul_of_pos_left (c := p) hp hp
  grind

theorem sqnonneg (p : K) : 0 <= p*p := by
  rcases Std.IsLinearOrder.le_total 0 p with h|h
  · by_cases hp : p = 0
    · grind
    · have hp' : 0 < p := by grind
      exact Std.le_of_lt (sqpos hp')
  · by_cases hp : p = 0
    · grind
    · have hp' : 0 < -p := by grind
      have hs := sqpos hp'
      grind

theorem gap_identity (r p : K) : (2*r-p)*(2*r-p)=4*r*(r-p)+p*p := by grind

theorem strict_gap_squared (r p : K) (hp : 0 < p) : 4*r*(r-p) < (2*r-p)*(2*r-p) := by
  have h := sqpos hp
  have he := gap_identity r p
  grind

theorem contradiction_of_cauchy (r p c : K) (hp : 0 < p) (h : 2*c=2*r-p)
    (hc : c*c <= r*(r-p)) : False := by
  have hgap := strict_gap_squared r p hp
  have hscaled : 4*(c*c) <= 4*(r*(r-p)) := by grind
  have hs : (2*c)*(2*c)=4*(c*c) := by grind
  rw [← h, hs] at hgap
  have he : 4*r*(r-p)=4*(r*(r-p)) := by grind
  rw [he] at hgap
  grind


/-- Two-dimensional Lagrange identity and Cauchy bound. -/
theorem cauchy2 (a b x y : K) : (a*x+b*y)*(a*x+b*y) <= (a*a+b*b)*(x*x+y*y) := by
  have h := sqnonneg (a*y-b*x)
  have he : (a*a+b*b)*(x*x+y*y)-(a*x+b*y)*(a*x+b*y) = (a*y-b*x)*(a*y-b*x) := by grind
  grind

theorem cauchy3 (a b c x y z : K) :
    (a*x+b*y+c*z)*(a*x+b*y+c*z) <= (a*a+b*b+c*c)*(x*x+y*y+z*z) := by
  have h1 := sqnonneg (a*y-b*x)
  have h2 := sqnonneg (a*z-c*x)
  have h3 := sqnonneg (b*z-c*y)
  have he : (a*a+b*b+c*c)*(x*x+y*y+z*z)-(a*x+b*y+c*z)*(a*x+b*y+c*z) =
      (a*y-b*x)*(a*y-b*x)+(a*z-c*x)*(a*z-c*x)+(b*z-c*y)*(b*z-c*y) := by grind
  grind

theorem cauchy4 (a b c d x y z w : K) :
    (a*x+b*y+c*z+d*w)*(a*x+b*y+c*z+d*w) <=
      (a*a+b*b+c*c+d*d)*(x*x+y*y+z*z+w*w) := by
  have h1 := sqnonneg (a*y-b*x)
  have h2 := sqnonneg (a*z-c*x)
  have h3 := sqnonneg (a*w-d*x)
  have h4 := sqnonneg (b*z-c*y)
  have h5 := sqnonneg (b*w-d*y)
  have h6 := sqnonneg (c*w-d*z)
  have he : (a*a+b*b+c*c+d*d)*(x*x+y*y+z*z+w*w)-
      (a*x+b*y+c*z+d*w)*(a*x+b*y+c*z+d*w) =
      (a*y-b*x)*(a*y-b*x)+(a*z-c*x)*(a*z-c*x)+(a*w-d*x)*(a*w-d*x)+
      (b*z-c*y)*(b*z-c*y)+(b*w-d*y)*(b*w-d*y)+(c*w-d*z)*(c*w-d*z) := by grind
  grind

/-- The gap used for rank 1 (coefficient of t^2 when Az=0). -/
theorem rank1_no_kernel (r s a b c x y z : K) (hp : 0 < s*r)
    (hb : a*a+b*b+c*c=r*r) (hc : x*x+y*y+z*z=1-s)
    (hm : 2*(a*x+b*y+c*z)=2*r-s*r) : False := by
  apply contradiction_of_cauchy r (s*r) (a*x+b*y+c*z) hp hm
  have h := cauchy3 a b c x y z
  rw [hb,hc] at h
  have he : r*r*(1-s)=r*(r-s*r) := by grind
  rwa [he] at h

/-- The gap used for rank 3 (coefficient of t^2 at a kernel vector of A). -/
theorem rank3_no_kernel (r p a b c d x y z w : K) (hp : 0 < p)
    (hb : a*a+b*b+c*c+d*d=r*(r-p)) (hc : x*x+y*y+z*z+w*w=1)
    (hm : 2*(a*x+b*y+c*z+d*w)=2*r-p) : False := by
  apply contradiction_of_cauchy r p (a*x+b*y+c*z+d*w) hp hm
  have h := cauchy4 a b c d x y z w
  rw [hb,hc] at h
  grind

/-- Every linear functional on a plane has a nonzero kernel vector. -/
theorem linear_kernel2 (a b : K) : ∃ x y : K, (x ≠ 0 ∨ y ≠ 0) ∧ a*x+b*y=0 := by
  by_cases ha : a=0
  · refine ⟨1,0,?_,?_⟩
    · have h := OrderedRing.zero_lt_one (R:=K)
      grind
    · grind
  · refine ⟨-b,a,Or.inr ha,?_⟩
    grind

/-- In rank 2 square-kernel case, take z with ell_z(z)=0 and |z|=1.
    The complex norm of A(z) is one; the coefficient equality contradicts
    Cauchy and the pure-y coefficient. -/
theorem rank2_square_contradiction (r p a b c d : K) (hp : 0 < p)
    (hA : a*a+b*b=1) (hC : c*c+d*d<=r*(r-p))
    (h : 2*(a*c+b*d)=2*r-p) : False := by
  apply contradiction_of_cauchy r p (a*c+b*d) hp h
  have hc := cauchy2 a b c d
  rw [hA] at hc
  grind

/-- In the radial-kernel case ell_z=0, use z in the kernel of b(y,.).
    This is exactly the resulting pure-y contradiction. -/
theorem rank2_radial_zero_contradiction (r p c d : K) (hp : 0<p)
    (hC : c*c+d*d<=r*(r-p)) (h : 2*c=2*r-p) : False := by
  apply contradiction_of_cauchy r p c hp h
  have h0 := sqnonneg d
  grind

/-- In the radial-kernel case ell_z != 0, compare coefficients of z1^2,z2^2
    and choose a nonzero y in the kernel of b2. -/
theorem rank2_radial_nonzero_contradiction (p gamma b1 : K) (hp : 0<p)
    (hg : gamma≠0) (h : b1*b1+p*(gamma*gamma)=0) : False := by
  have hgg : 0 < gamma*gamma := by
    have h0 := sqnonneg gamma
    rcases Std.IsLinearOrder.le_total 0 gamma with hn|hn
    · have hpos : 0<gamma := by grind
      exact sqpos hpos
    · have hpos : 0< -gamma := by grind
      have hs := sqpos hpos
      have he : (-gamma)*(-gamma)=gamma*gamma := by grind
      rwa [he] at hs
  have hprod := OrderedRing.mul_lt_mul_of_pos_left (c:=p) hgg hp
  have hpos : 0<p*(gamma*gamma) := by grind
  have h1 := sqnonneg b1
  grind

/-- All rank-two radial nonzero cases are impossible, without choosing y
    outside the theorem. D injective is encoded by positivity of p(y). -/
theorem rank2_radial_nonzero_family (p b1 : K → K → K) (a b gamma : K)
    (hg : gamma≠0) (hp : ∀ x y, (x≠0 ∨ y≠0) → 0<p x y)
    (h : ∀ x y, b1 x y*b1 x y+p x y*(gamma*gamma)=(a*x+b*y)*(a*x+b*y)) : False := by
  obtain ⟨x,y,hxy,hk⟩ := linear_kernel2 a b
  have he := h x y
  rw [hk] at he
  apply rank2_radial_nonzero_contradiction (p x y) gamma (b1 x y) (hp x y hxy) hg
  grind

/-- Rank 4, m=1: after coefficient comparison the norm of the even
    tangential component is strictly positive wherever v is nonzero. -/
theorem rank4_nullity1_positive (s r d a b c x y z C : K)
    (hs : 0<s) (hd : d=x*x+y*y+z*z) (hdef : s=r-d)
    (hA : a*a+b*b+c*c=s) (hC : C=r*s-(a*x+b*y+c*z)*(a*x+b*y+c*z)) :
    0<C := by
  have hc := cauchy3 a b c x y z
  rw [hA,← hd] at hc
  have hss := sqpos hs
  have he : r*s-s*d=s*s := by rw [hdef]; grind
  have hl : s*s<=C := by grind
  exact Std.lt_of_lt_of_le hss hl

/-- Recover Q.Lx=0 and the homogenized norm identity by adding and
    subtracting the equations at x and -x. This is the scalar coefficient
    bridge; the radial scaling of actual polynomials is separate. -/
theorem parity_split (qq ll ql R : K) (hp : qq+ll+2*ql=R)
    (hm : qq+ll-2*ql=R) : ql=0 ∧ qq+ll=R := by grind


/-- Explicit kernel vector for a real skew-symmetric 3x3 matrix. -/
theorem skew3_kernel (a b d : K) : ∃ x y z : K,
    (x≠0 ∨ y≠0 ∨ z≠0) ∧ a*y+b*z=0 ∧ -a*x+d*z=0 ∧ -b*x-d*y=0 := by
  by_cases h : a=0 ∧ b=0 ∧ d=0
  · refine ⟨1,0,0,?_,?_⟩
    · have h1 := OrderedRing.zero_lt_one (R:=K)
      grind
    · grind
  · refine ⟨d,-b,a,?_,?_⟩
    · grind
    · grind

/-- For the 2x2 scaled isometry M in rank 4, m=2, orthogonal columns
    of squared length s>0 force orthogonal rows of squared length s. -/
theorem scaled_orthogonal2 (a b c d s : K) (hs : 0<s)
    (h1 : a*a+c*c=s) (h2 : b*b+d*d=s) (h3 : a*b+c*d=0) :
    a*a+b*b=s ∧ c*c+d*d=s ∧ a*c+b*d=0 ∧ a*d-b*c≠0 := by
  let det := a*d-b*c
  have hdsq : det*det=s*s := by dsimp [det]; grind
  have hd : det≠0 := by
    intro h
    rw [h] at hdsq
    have hp := sqpos hs
    grind
  have he1 : (a*a+b*b-s)*det=0 := by dsimp [det]; grind
  have he2 : (c*c+d*d-s)*det=0 := by dsimp [det]; grind
  have he3 : (a*c+b*d)*det=0 := by dsimp [det]; grind
  have hr1 := (Field.of_mul_eq_zero he1).resolve_right hd
  have hr2 := (Field.of_mul_eq_zero he2).resolve_right hd
  have hr3 := (Field.of_mul_eq_zero he3).resolve_right hd
  refine ⟨?_,?_,hr3,hd⟩ <;> grind

/-- Rank 4, m=2: after choosing v in ker ell, no mixed block can
    satisfy the actual norm and tangency coefficient equations. Here
    (x,y)=Dv, (u,v)=C_E(v), (w,z)=C_F(v), r=|v|^2. -/
theorem rank4_nullity2_contradiction (a b c d s x y u v w z r : K)
    (hs : 0<s) (h1 : a*a+c*c=s) (h2 : b*b+d*d=s) (h3 : a*b+c*d=0)
    (h4 : a*w+c*z=0) (h5 : b*w+d*z=0)
    (h6 : u=-(a*x+c*y)) (h7 : v=-(b*x+d*y))
    (h8 : u*u+v*v+w*w+z*z=r*s) (h9 : s=r-(x*x+y*y)) : False := by
  obtain ⟨hr1,hr2,hr3,hd⟩ := scaled_orthogonal2 a b c d s hs h1 h2 h3
  have hw : w*(a*d-b*c)=0 := by grind
  have hz : z*(a*d-b*c)=0 := by grind
  have hw' := (Field.of_mul_eq_zero hw).resolve_right hd
  have hz' := (Field.of_mul_eq_zero hz).resolve_right hd
  have hnorm : u*u+v*v=s*(x*x+y*y) := by grind
  rw [hw',hz'] at h8
  have hsq : s*s=0 := by grind
  have hpos := sqpos hs
  grind

/-- Rank 4, m=3: skew A with squared singular values lambda,lambda,
    lambda,mu (mu positive and different) is impossible. The six entries
    a,b,c,d,e,f are those above the diagonal; all six off-diagonal entries
    of A^T A are zero. This explicit proof avoids using spectral theory. -/
theorem rank4_nullity3_contradiction (a b c d e f lam mu : K)
    (hmu : mu≠0) (hneq : lam≠mu)
    (h1 : a*a+b*b+c*c=lam) (h2 : a*a+d*d+e*e=lam)
    (h3 : b*b+d*d+f*f=lam) (h4 : c*c+e*e+f*f=mu)
    (h12 : b*d+c*e=0) (h13 : -a*d+c*f=0) (h14 : -a*e-b*f=0)
    (h23 : a*b+e*f=0) (h24 : a*c-d*f=0) (h34 : b*c+d*e=0) : False := by
  have hneq' : lam-mu≠0 := by grind
  have hc : c*(lam-mu)=0 := by grind
  have he : e*(lam-mu)=0 := by grind
  have hf : f*(lam-mu)=0 := by grind
  have hc' := (Field.of_mul_eq_zero hc).resolve_right hneq'
  have he' := (Field.of_mul_eq_zero he).resolve_right hneq'
  have hf' := (Field.of_mul_eq_zero hf).resolve_right hneq'
  grind

#print axioms sqpos
#print axioms sqnonneg
#print axioms gap_identity
#print axioms strict_gap_squared
#print axioms contradiction_of_cauchy
#print axioms cauchy2
#print axioms cauchy3
#print axioms cauchy4
#print axioms rank1_no_kernel
#print axioms rank3_no_kernel
#print axioms linear_kernel2
#print axioms rank2_square_contradiction
#print axioms rank2_radial_zero_contradiction
#print axioms rank2_radial_nonzero_contradiction
#print axioms rank2_radial_nonzero_family
#print axioms rank4_nullity1_positive
#print axioms parity_split
#print axioms skew3_kernel
#print axioms scaled_orthogonal2
#print axioms rank4_nullity2_contradiction
#print axioms rank4_nullity3_contradiction
end MixedQuadratic91
