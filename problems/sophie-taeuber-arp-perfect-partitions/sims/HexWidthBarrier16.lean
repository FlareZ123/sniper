import Lean

namespace HexWidthBarrier16

def sq (x : Int) : Int := x*x
def mass (x y c p : Int) : Int := 2*x*y-sq c-sq p
def polar (x y c p u v s t : Int) : Int := y*u+x*v-c*s-p*t

theorem sq_nonneg (x : Int) : 0<=sq x := by
  by_cases h : 0<=x
  · exact Int.mul_nonneg h h
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

-- A direct polynomial form of the supporting-hyperplane inequality.
theorem polar_identity (x y c p u v s t a : Int) :
    2*x*u*(polar x y c p u v s t-a)=
      sq u*(mass x y c p-a)+sq x*(mass u v s t-a)+
      a*sq (u-x)+sq (u*c-x*s)+sq (u*p-x*t) := by
  unfold mass polar sq
  grind

theorem polar_lower (x y c p u v s t a : Int)
    (hx : 0<x) (hu : 0<u) (ha : 0<=a)
    (h1 : a<=mass x y c p) (h2 : a<=mass u v s t) :
    a<=polar x y c p u v s t := by
  have hn1 := Int.mul_nonneg (sq_nonneg u) (Int.sub_nonneg.mpr h1)
  have hn2 := Int.mul_nonneg (sq_nonneg x) (Int.sub_nonneg.mpr h2)
  have hn3 := Int.mul_nonneg ha (sq_nonneg (u-x))
  have hn4 := sq_nonneg (u*c-x*s)
  have hn5 := sq_nonneg (u*p-x*t)
  have hi := polar_identity x y c p u v s t a
  have hpos : 0<2*x*u := Int.mul_pos (Int.mul_pos (by decide) hx) hu
  by_cases hn : a<=polar x y c p u v s t
  · exact hn
  · have hneg : polar x y c p u v s t-a<0 := by omega
    have hbad := Int.mul_neg_of_pos_of_neg hpos hneg
    omega

-- The polar linearization evaluated on a second longitudinal difference.
theorem width_subsolution (x y c p u v s t u' v' s' t' a d : Int)
    (hx : 0<x) (hu : 0<u) (hu' : 0<u') (ha : 0<=a)
    (h0 : a<=mass x y c p) (hb : mass x y c p<=a+d)
    (h1 : a<=mass u v s t) (h2 : a<=mass u' v' s' t') :
    -2*d<=polar x y c p u v s t+polar x y c p u' v' s' t'-2*mass x y c p := by
  have hl := polar_lower x y c p u v s t a hx hu ha h0 h1
  have hr := polar_lower x y c p u' v' s' t' a hx hu' ha h0 h2
  omega

-- Exact six-neighbor linearization and its maximum principle.
def op (x y c p a e w n s ne sw : Int) : Int :=
    (y-c)*(e-a)+(y-p)*(w-a)+(x-c)*(n-a)+(x-p)*(s-a)+c*(ne-a)+p*(sw-a)

theorem stencil_identity (x y c p a e w n s ne sw : Int) :
    op x y c p a e w n s ne sw=
      polar x y c p (e+w-2*a) (n+s-2*a) (e+n-ne-a) (w+s-sw-a) := by
  unfold op polar
  grind

theorem max_sign (x y c p a e w n s ne sw : Int)
    (hc : 0<=c) (hp : 0<=p) (hcx : c<=x) (hcy : c<=y)
    (hpx : p<=x) (hpy : p<=y)
    (he : e<=a) (hw : w<=a) (hn : n<=a) (hs : s<=a) (hne : ne<=a) (hsw : sw<=a) :
    op x y c p a e w n s ne sw<=0 := by
  have h1 := Int.mul_nonpos_of_nonneg_of_nonpos (Int.sub_nonneg.mpr hcy) (by omega : e-a<=0)
  have h2 := Int.mul_nonpos_of_nonneg_of_nonpos (Int.sub_nonneg.mpr hpy) (by omega : w-a<=0)
  have h3 := Int.mul_nonpos_of_nonneg_of_nonpos (Int.sub_nonneg.mpr hcx) (by omega : n-a<=0)
  have h4 := Int.mul_nonpos_of_nonneg_of_nonpos (Int.sub_nonneg.mpr hpx) (by omega : s-a<=0)
  have h5 := Int.mul_nonpos_of_nonneg_of_nonpos hc (by omega : ne-a<=0)
  have h6 := Int.mul_nonpos_of_nonneg_of_nonpos hp (by omega : sw-a<=0)
  unfold op
  omega

theorem product_barrier (x y c p f fm fp g gm gp : Int) :
    op x y c p (f*g) (fp*g) (fm*g) (f*gp) (f*gm) (fp*gp) (fm*gm)=
      y*g*(fp+fm-2*f)+x*f*(gp+gm-2*g)+c*(fp-f)*(gp-g)+p*(fm-f)*(gm-g) := by
  unfold op
  grind

-- Top wedge row in the decreasing, reflected height variable.
theorem top_boundary_mass (x zp z qp q p w : Int)
    (hx : x=zp-z) (hp : p=qp-q) (hw : w=zp-qp) :
    x*(zp+z-2*q)-sq p=2*x*w-sq (x-p) := by unfold sq at *; grind

theorem top_boundary_drop (x zp z qp q p w : Int)
    (hx : x=zp-z) (hp : p=qp-q) (hw : w=zp-qp) :
    z-q=w-(x-p) := by omega

theorem boundary_area_bounds (x y c : Int)
    (hx : 0<=x) (_hy : 0<=y) (hc : 0<=c) (hcx : c<=x) (hcy : c<=y) :
    x*y<=2*x*y-sq c ∧ 2*x*y-sq c<=2*x*y := by
  have h1 := Int.mul_nonneg hc (Int.sub_nonneg.mpr hcx)
  have h2 := Int.mul_nonneg hx (Int.sub_nonneg.mpr hcy)
  have h3 := sq_nonneg c
  unfold sq at *
  grind

theorem aspect_bound (x y c p b : Int)
    (_hx : 0<=x) (hc : 0<=c) (hp : 0<=p) (hcx : c<=x) (hpx : p<=x)
    (hm : mass x y c p<=b) : 2*x*y<=2*sq x+b := by
  have h1 := Int.mul_nonneg (by omega : 0<=x-c) (by omega : 0<=x+c)
  have h2 := Int.mul_nonneg (by omega : 0<=x-p) (by omega : 0<=x+p)
  unfold mass sq at *
  grind

-- Parallel polynomial obstruction, after clearing rational coefficient denominators.
theorem leading_current (d a an b bp : Int)
    (hk : b-bp=d*(d-1)*a)
    (hm : 2*b*(an-a)=sq d*(sq an+sq a)) :
    2*b*an-2*bp*a=sq d*sq an+(sq d+2*d*(d-1))*sq a := by
  unfold sq at *
  grind

theorem leading_bottom (d a b : Int)
    (hm : 2*b*a=sq d*sq a) : 2*b*a=sq d*sq a+(sq d+2*d*(d-1))*sq 0 := by
  simpa [sq] using hm

theorem coefficient_current_zero (h : Nat) (d : Int) (a J : Nat -> Int)
    (hd : 1<=d) (ha : a 0=0) (hJ0 : J 0=0) (hJh : J h=0)
    (hstep : forall j, j<h -> J (j+1)-J j=sq d*sq (a (j+1))+(sq d+2*d*(d-1))*sq (a j)) :
    forall j, j<=h -> a j=0 := by
  have hdpos : 0<sq d := Int.mul_pos (by omega) (by omega)
  have hcoef : 0<=sq d+2*d*(d-1) := by
    have h := Int.mul_nonneg (by omega : 0<=2*d) (by omega : 0<=d-1)
    have hs := sq_nonneg d
    omega
  have hm : forall j, j<h -> J j<=J (j+1) := by
    intro j hj
    have h1 := Int.mul_nonneg (Int.le_of_lt hdpos) (sq_nonneg (a (j+1)))
    have h2 := Int.mul_nonneg hcoef (sq_nonneg (a j))
    have he := hstep j hj
    omega
  have hn : forall j, j<=h -> 0<=J j := by
    intro j hj
    induction j with
    | zero => omega
    | succ j ih =>
      have h1 := ih (by omega)
      have h2 := hm j (by omega)
      omega
  have hu : forall j, j<=h -> J j<=0 := by
    intro j hj
    have hw : forall k, j+k<=h -> J j<=J (j+k) := by
      intro k hk
      induction k with
      | zero => simp
      | succ k ih =>
        have h1 := ih (by omega)
        have h2 := hm (j+k) (by omega)
        have he : j+(k+1)=j+k+1 := by omega
        rw [he]
        omega
    have hv := hw (h-j) (by omega)
    have he : j+(h-j)=h := by omega
    rw [he,hJh] at hv
    exact hv
  intro j hj
  cases j with
  | zero => exact ha
  | succ j =>
    have h1 := hn j (by omega)
    have h2 := hu (j+1) hj
    have h3 := hstep j (by omega)
    have h4 := Int.mul_nonneg hcoef (sq_nonneg (a j))
    by_cases hz : a (j+1)=0
    · exact hz
    · have hs : 0<sq (a (j+1)) := by
        by_cases hh : 0<a (j+1)
        · exact Int.mul_pos hh hh
        · have hh' : a (j+1)<0 := by omega
          exact Int.mul_pos_of_neg_of_neg hh' hh'
      have h5 := Int.mul_pos hdpos hs
      omega

#print axioms polar_identity
#print axioms polar_lower
#print axioms width_subsolution
#print axioms stencil_identity
#print axioms max_sign
#print axioms product_barrier
#print axioms top_boundary_mass
#print axioms top_boundary_drop
#print axioms boundary_area_bounds
#print axioms aspect_bound
#print axioms leading_current
#print axioms coefficient_current_zero

end HexWidthBarrier16
