import Lean
set_option maxHeartbeats 3000000

namespace FullMeridian5

-- The coefficient identities below concern rho = r^2 (major radius squared).
-- For F=(w-2m.X+c)^2+4rho(e.X-e.m)^2-rho,
-- c=|m|^2-1/4-rho.  Let alpha+beta=1, delta=m1-m2.
-- s=c3-alpha*c1-beta*c2.  Trace of the quadratic comparison
-- and the midpoint identity give the two scalar equations used here.
theorem shift_identity (a b d2 r1 r2 r3 s : Rat)
    (hc : s = -a*b*d2-r3+a*r1+b*r2)
    (ht : r3 = a*r1+b*r2+a*b*d2-3*s/2) :
    s=4*a*b*d2 := by grind

-- Same center: the trace gives the radius-squared weighted mean.
-- Evaluate the centered constant coefficient to get strict convexity.
def centeredConstant (rho : Rat) : Rat := (1/4+rho)^2-rho

theorem centered_convexity (a b r1 r2 r3 : Rat)
    (hw : a+b=1) (hr : r3=a*r1+b*r2) :
    a*centeredConstant r1+b*centeredConstant r2-centeredConstant r3 =
      a*b*(r1-r2)^2 := by
  unfold centeredConstant
  grind

structure Vec where
  x : Rat
  y : Rat
  z : Rat
  deriving DecidableEq

def dot (u v : Vec) : Rat := u.x*v.x+u.y*v.y+u.z*v.z

def cross (u v : Vec) : Vec :=
  ⟨u.y*v.z-u.z*v.y,u.z*v.x-u.x*v.z,u.x*v.y-u.y*v.x⟩

def normSq (u : Vec) : Rat := dot u u

def zero : Vec := ⟨0,0,0⟩

theorem square_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Rat.mul_nonneg hx hx
  · have hn : 0 ≤ -x := by grind
    have hp := Rat.mul_nonneg hn hn
    grind

theorem square_pos (x : Rat) (hx : x ≠ 0) : 0 < x*x := by
  by_cases hp : 0 < x
  · exact Rat.mul_pos hp hp
  · have hn : 0 < -x := by grind
    have hm := Rat.mul_pos hn hn
    grind

theorem norm_nonneg (u : Vec) : 0 ≤ normSq u := by
  rcases u with ⟨x,y,z⟩
  unfold normSq dot
  have hx := square_nonneg x
  have hy := square_nonneg y
  have hz := square_nonneg z
  grind

theorem norm_pos (u : Vec) (hu : u ≠ zero) : 0 < normSq u := by
  rcases u with ⟨x,y,z⟩
  unfold normSq dot
  unfold zero at hu
  have hx := square_nonneg x
  have hy := square_nonneg y
  have hz := square_nonneg z
  by_cases h1 : x = 0
  · by_cases h2 : y = 0
    · have h3 : z ≠ 0 := by intro he; apply hu; simp [h1,h2,he]
      have hp := square_pos z h3
      grind
    · have hp := square_pos y h2
      grind
  · have hp := square_pos x h1
    grind

theorem cross_perp_left (u v : Vec) : dot u (cross u v)=0 := by
  rcases u with ⟨x,y,z⟩; rcases v with ⟨p,q,r⟩
  unfold dot cross
  grind

theorem cross_perp_right (u v : Vec) : dot v (cross u v)=0 := by
  rcases u with ⟨x,y,z⟩; rcases v with ⟨p,q,r⟩
  unfold dot cross
  grind

theorem lagrange (u v : Vec) :
    normSq u*normSq v-(dot u v)^2=normSq (cross u v) := by
  rcases u with ⟨x,y,z⟩; rcases v with ⟨p,q,r⟩
  unfold normSq dot cross
  grind

theorem cauchy (u v : Vec) : (dot u v)^2 ≤ normSq u*normSq v := by
  have h := lagrange u v
  have hn := norm_nonneg (cross u v)
  grind

-- The scalar quadratic coefficient identity evaluated at a common
-- perpendicular of e1,e2.  If the centers differ this is impossible.
theorem distinct_centers_contradiction (a b r3 : Rat) (delta v : Vec)
    (ha : 0<a) (hb : 0<b) (hr : 0≤r3)
    (hd : delta ≠ zero) (hv : v ≠ zero)
    (e3 : Vec)
    (h : r3*(dot e3 v)^2 = a*b*(dot delta v)^2 - 2*a*b*normSq delta*normSq v) : False := by
  have hdpos := norm_pos delta hd
  have hvpos := norm_pos v hv
  have hab : 0 < a*b := Rat.mul_pos ha hb
  have hn : 0 < normSq delta*normSq v := Rat.mul_pos hdpos hvpos
  have hprod : 0 < (a*b)*(normSq delta*normSq v) := Rat.mul_pos hab hn
  have hcs := cauchy delta v
  have hs : 0 ≤ (dot e3 v)^2 := by
    have hp := square_nonneg (dot e3 v)
    grind
  have hl : 0 ≤ r3*(dot e3 v)^2 := Rat.mul_nonneg hr hs
  have hle : (a*b)*(dot delta v)^2 ≤ (a*b)*(normSq delta*normSq v) := by
    exact Rat.mul_le_mul_of_nonneg_left hcs (Rat.le_of_lt hab)
  grind

-- The last equation after the common-center trace and constant comparison.
theorem equal_radii (a b r1 r2 r3 : Rat)
    (ha : 0<a) (hb : 0<b) (hw : a+b=1)
    (hr : r3=a*r1+b*r2)
    (hc : centeredConstant r3=a*centeredConstant r1+b*centeredConstant r2) : r1=r2 := by
  have hh := centered_convexity a b r1 r2 r3 hw hr
  have hab : 0<a*b := Rat.mul_pos ha hb
  grind

-- Existence of a common perpendicular for two rational vectors in dimension 3.
theorem common_perpendicular (u v : Vec) (hu : u ≠ zero) :
    ∃ k : Vec, k ≠ zero ∧ dot u k = 0 ∧ dot v k = 0 := by
  by_cases hc : cross u v = zero
  · rcases u with ⟨x,y,z⟩; rcases v with ⟨p,q,r⟩
    unfold cross zero at hc
    have h1 : y*r-z*q=0 := congrArg Vec.x hc
    have h2 : z*p-x*r=0 := congrArg Vec.y hc
    have h3 : x*q-y*p=0 := congrArg Vec.z hc
    by_cases hx : x=0
    · by_cases hy : y=0
      · have hz : z ≠ 0 := by intro h; apply hu; simp [zero,hx,hy,h]
        refine ⟨⟨1,0,0⟩, ?_, ?_, ?_⟩
        · intro h; have h0 := congrArg Vec.x h; change (1:Rat)=0 at h0; grind
        · simp [dot,hx] <;> grind
        · have hp : p=0 := by grind
          simp [dot,hp] <;> grind
      · refine ⟨⟨-y,x,0⟩, ?_, ?_, ?_⟩
        · intro h; have h0 := congrArg Vec.x h; change -y=0 at h0; grind
        · unfold dot; grind
        · unfold dot; grind
    · refine ⟨⟨-y,x,0⟩, ?_, ?_, ?_⟩
      · intro h; have h0 := congrArg Vec.y h; change x=0 at h0; contradiction
      · unfold dot; grind
      · unfold dot; grind
  · exact ⟨cross u v,hc,cross_perp_left u v,cross_perp_right u v⟩

-- Given the quadratic coefficient relation, a common perpendicular forces
-- the midpoint difference to vanish. No vector or positivity assumption is hidden.
theorem centers_must_agree (a b r1 r2 r3 : Rat) (delta e1 e2 e3 : Vec)
    (ha : 0<a) (hb : 0<b) (hr : 0≤r3) (hu : e1 ≠ zero)
    (hquad : ∀ v : Vec,
      r3*(dot e3 v)^2 = a*r1*(dot e1 v)^2+b*r2*(dot e2 v)^2+
        a*b*(dot delta v)^2-2*a*b*normSq delta*normSq v) : delta=zero := by
  by_cases hd : delta = zero
  · exact hd
  · exfalso
    obtain ⟨v,hv,hv1,hv2⟩ := common_perpendicular e1 e2 hu
    have h := hquad v
    rw [hv1,hv2] at h
    apply distinct_centers_contradiction a b r3 delta v ha hb hr hd hv e3
    grind

-- The cubic denominator has exactly one finite real zero; the quadratic
-- factor cannot vanish on the real axis. Rational model of the ordered-field proof.
theorem cubic_real_pole (r h q t : Rat) (hq : 0<q) :
    2*t*((r*t-h)^2+q*q)=0 ↔ t=0 := by
  have h1 := square_nonneg (r*t-h)
  have h2 := Rat.mul_pos hq hq
  constructor
  · intro ht
    have hp : 0 < (r*t-h)^2+q*q := by
      have he : (r*t-h)^2=(r*t-h)*(r*t-h) := by grind
      rw [he]
      grind
    by_cases hz : t=0
    · exact hz
    · have hp0 : ((r*t-h)^2+q*q) ≠ 0 := by grind
      grind
  · intro ht; grind

theorem cubic_pole_parameters (r h1 h2 q1 q2 : Rat)
    (hr : r ≠ 0) (hq1 : 0<q1) (hq2 : 0<q2)
    (hlin : -2*r*h1 = -2*r*h2)
    (hconst : h1*h1+q1*q1=h2*h2+q2*q2) : h1=h2 ∧ q1=q2 := by
  have hh : h1=h2 := by grind
  have hp : 0<q1+q2 := by grind
  grind

-- Circle rank-two equations leave no oblique plane in the physical range.
theorem no_oblique_circle (rho T : Rat)
    (hr : 0<rho) (hr4 : 4*rho<1) (hT : 0≤T) (hT1 : T<1)
    (h : T*(1-4*rho*(1-T))=0) : T=0 := by
  have h1 : 0<1-T := by grind
  have h2 : 1-T≤1 := by grind
  have h3 : (4*rho)*(1-T) ≤ (4*rho)*1 :=
    Rat.mul_le_mul_of_nonneg_left h2 (by grind)
  have hp : 0<1-4*rho*(1-T) := by grind
  have hn : 1-4*rho*(1-T) ≠ 0 := by grind
  grind

#print axioms shift_identity
#print axioms centered_convexity
#print axioms norm_pos
#print axioms cross_perp_left
#print axioms cross_perp_right
#print axioms lagrange
#print axioms cauchy
#print axioms distinct_centers_contradiction
#print axioms equal_radii
#print axioms common_perpendicular
#print axioms centers_must_agree
#print axioms cubic_real_pole
#print axioms cubic_pole_parameters
#print axioms no_oblique_circle
end FullMeridian5
