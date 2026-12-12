import Std
namespace WignerIndependent114
open Lean.Grind
set_option linter.unusedSimpArgs false
structure Q (F : Type) where
  x : F
  t : F
  r : F
  s : F

theorem ext {A B : Q F} (hx : A.x=B.x) (ht : A.t=B.t) (hr : A.r=B.r) (hs : A.s=B.s) : A=B := by
  cases A; cases B; simp_all

def mul [CommRing F] (a b : Q F) : Q F :=
  ⟨a.x*b.x-a.t*b.t+a.r*b.r+a.s*b.s,
   a.x*b.t+a.t*b.x+a.r*b.s-a.s*b.r,
   a.x*b.r+a.r*b.x+a.t*b.s-a.s*b.t,
   a.x*b.s+a.s*b.x+a.r*b.t-a.t*b.r⟩
def norm [CommRing F] (q : Q F) := q.x*q.x+q.t*q.t-q.r*q.r-q.s*q.s
def rot [CommRing F] (x t : F) : Q F := ⟨x,t,0,0⟩
def boost [CommRing F] (r s : F) : Q F := ⟨1,0,r,s⟩
def spin [CommRing F] (q : Q F) := q.x*q.x+q.t*q.t
def scale [CommRing F] (k : F) (q : Q F) : Q F := ⟨k*q.x,k*q.t,k*q.r,k*q.s⟩
def halfSpread [Field F] (q : Q F) := (q.t*q.t-q.r*q.r-q.s*q.s)*(norm q)⁻¹

theorem norm_mul [CommRing F] (a b : Q F) : norm (mul a b)=norm a*norm b := by
  simp [norm,mul]; grind

theorem boost_product [CommRing F] (r s u v : F) :
  mul (boost r s) (boost u v)=⟨1+r*u+s*v,r*v-s*u,r+u,s+v⟩ := by
  apply ext <;> simp [mul,boost] <;> grind

theorem product_spin [CommRing F] (r s u v : F) :
    spin (mul (boost r s) (boost u v)) =
       1+2*(r*u+s*v)+(r*r+s*s)*(u*u+v*v) := by
  rw [boost_product]; simp [spin]; grind

-- The rational factors are defined without square roots; rotation is projective.
def rightR [Field F] (q : Q F) := (q.x*q.r+q.t*q.s)*(spin q)⁻¹
def rightS [Field F] (q : Q F) := (q.x*q.s-q.t*q.r)*(spin q)⁻¹
def leftR [Field F] (q : Q F) := (q.x*q.r-q.t*q.s)*(spin q)⁻¹
def leftS [Field F] (q : Q F) := (q.x*q.s+q.t*q.r)*(spin q)⁻¹

theorem right_polar [Field F] (q : Q F) (h : spin q≠0) :
    mul (boost (rightR q) (rightS q)) (rot q.x q.t)=q := by
  have hi := Field.mul_inv_cancel h
  apply ext <;> simp [mul,boost,rot,rightR,rightS,spin] at * <;> grind

theorem left_polar [Field F] (q : Q F) (h : spin q≠0) :
    mul (rot q.x q.t) (boost (leftR q) (leftS q))=q := by
  have hi := Field.mul_inv_cancel h
  apply ext <;> simp [mul,boost,rot,leftR,leftS,spin] at * <;> grind

theorem right_unique [Field F] (q : Q F) (a b x t : F)
    (h : spin q≠0) (he : mul (boost a b) (rot x t)=q) :
    x=q.x ∧ t=q.t ∧ a=rightR q ∧ b=rightS q := by
  have hx := congrArg Q.x he; have ht := congrArg Q.t he
  have hr := congrArg Q.r he; have hs := congrArg Q.s he
  simp [mul,boost,rot] at hx ht hr hs
  have hix := Field.mul_inv_cancel h
  simp [rightR,rightS,spin] at *
  grind

theorem left_unique [Field F] (q : Q F) (a b x t : F)
    (h : spin q≠0) (he : mul (rot x t) (boost a b)=q) :
    x=q.x ∧ t=q.t ∧ a=leftR q ∧ b=leftS q := by
  have hx := congrArg Q.x he; have ht := congrArg Q.t he
  have hr := congrArg Q.r he; have hs := congrArg Q.s he
  simp [mul,boost,rot] at hx ht hr hs
  have hix := Field.mul_inv_cancel h
  simp [leftR,leftS,spin] at *
  grind

theorem right_boost_norm [Field F] (q : Q F) (h : spin q≠0) :
    norm (boost (rightR q) (rightS q)) = norm q*(spin q)⁻¹ := by
  have hprod := norm_mul (boost (rightR q) (rightS q)) (rot q.x q.t)
  rw [right_polar q h] at hprod
  have hi := Field.mul_inv_cancel h
  simp [norm,rot,spin] at *
  grind

theorem left_boost_norm [Field F] (q : Q F) (h : spin q≠0) :
    norm (boost (leftR q) (leftS q)) = norm q*(spin q)⁻¹ := by
  have hprod := norm_mul (rot q.x q.t) (boost (leftR q) (leftS q))
  rw [left_polar q h] at hprod
  have hi := Field.mul_inv_cancel h
  simp [norm,rot,spin] at *
  grind

def hasRightPolar [Field F] (q : Q F) : Prop :=
  ∃ a b x t : F, norm (boost a b)≠0 ∧ norm (rot x t)≠0 ∧ mul (boost a b) (rot x t)=q

def hasLeftPolar [Field F] (q : Q F) : Prop :=
  ∃ a b x t : F, norm (boost a b)≠0 ∧ norm (rot x t)≠0 ∧ mul (rot x t) (boost a b)=q

theorem right_polar_iff [Field F] (q : Q F) :
    hasRightPolar q ↔ spin q≠0 ∧ norm q≠0 := by
  constructor
  · rintro ⟨a,b,x,t,hb,hr,he⟩
    have hp := norm_mul (boost a b) (rot x t)
    rw [he] at hp
    have hx := congrArg Q.x he; have ht := congrArg Q.t he
    simp [mul,boost,rot] at hx ht
    have hspin : spin q=norm (rot x t) := by simp [spin,norm,rot,← hx,← ht]; grind
    constructor
    · rw [hspin]; exact hr
    · rw [hp]; intro hh; exact (Field.of_mul_eq_zero hh).elim hb hr
  · rintro ⟨hs,hn⟩
    refine ⟨rightR q,rightS q,q.x,q.t,?_,?_,right_polar q hs⟩
    · rw [right_boost_norm q hs]
      intro hz; have h := Field.mul_inv_cancel hs
      exact (Field.of_mul_eq_zero hz).elim hn (by intro hi; rw [hi] at h; grind [Field.zero_ne_one])
    · have hrot : norm (rot q.x q.t)=spin q := by simp [norm,rot,spin]; grind
      rw [hrot]; exact hs

theorem left_polar_iff [Field F] (q : Q F) :
    hasLeftPolar q ↔ spin q≠0 ∧ norm q≠0 := by
  constructor
  · rintro ⟨a,b,x,t,hb,hr,he⟩
    have hp := norm_mul (rot x t) (boost a b)
    rw [he] at hp
    have hx := congrArg Q.x he; have ht := congrArg Q.t he
    simp [mul,boost,rot] at hx ht
    have hspin : spin q=norm (rot x t) := by simp [spin,norm,rot,← hx,← ht]; grind
    constructor
    · rw [hspin]; exact hr
    · rw [hp]; intro hh; exact (Field.of_mul_eq_zero hh).elim hr hb
  · rintro ⟨hs,hn⟩
    refine ⟨leftR q,leftS q,q.x,q.t,?_,?_,left_polar q hs⟩
    · rw [left_boost_norm q hs]
      intro hz; have h := Field.mul_inv_cancel hs
      exact (Field.of_mul_eq_zero hz).elim hn (by intro hi; rw [hi] at h; grind [Field.zero_ne_one])
    · have hrot : norm (rot q.x q.t)=spin q := by simp [norm,rot,spin]; grind
      rw [hrot]; exact hs

-- The actual literal two-boost Wigner half spread, with every denominator.
theorem wigner_half_spread [Field F] (r s u v : F) :
    let q := mul (boost r s) (boost u v)
    halfSpread (rot q.x q.t) =
      (r*v-s*u)*(r*v-s*u)*(1+2*(r*u+s*v)+(r*r+s*s)*(u*u+v*v))⁻¹ := by
  dsimp
  have hp := product_spin r s u v
  have hq := boost_product r s u v
  rw [hq] at hp ⊢
  simp [halfSpread,rot,norm,spin] at *
  rw [hp]
  have hz : (0:F)*0=0 := by grind
  simp [hz]
  grind

-- Sharp prescribed-magnitude bound identity and rational conic discriminant.
theorem magnitude_identity [CommRing F] (r s u v : F) :
    (r*u+s*v)*(r*u+s*v)+(r*v-s*u)*(r*v-s*u)=
      (r*r+s*s)*(u*u+v*v) := by grind

theorem sharp_gap [CommRing F] (c d m : F) (h : d*d+c*c=m) :
    m*(1+2*d+m)-c*c=(d+m)*(d+m) := by grind

theorem anchor_discriminant [CommRing F] (k d c m : F) (h : d*d+c*c=m) (hk : c=k*(1+d)) :
    ((1+k*k)*d+k*k)*((1+k*k)*d+k*k)=m-(1-m)*k*k := by grind

-- Explicit rational realization: no density or square root is needed. The
-- scaled first boost a=(1+2 k^2)/(2(1+k^2)) has exactly the positive slack below.
theorem realization_slack [CommRing F] (k : F) :
    (1+2*k*k)*(1+2*k*k)-4*k*k*(1+k*k)=1 := by grind

theorem realization_upper [CommRing F] (k : F) :
    2*(1+k*k)-(1+2*k*k)=1 := by grind

theorem realize_anchor [Field F] (k a : F) (ha : a≠0) (hk : 1+k*k≠0) :
    let u := (-k*k)*(a*(1+k*k))⁻¹
    let v := k*(a*(1+k*k))⁻¹
    let q := mul (boost a 0) (boost u v)
    q.x=(1+k*k)⁻¹ ∧ q.t=k*(1+k*k)⁻¹ ∧
      (u*u+v*v)*a*a*(1+k*k)=k*k := by
  have hprod : a*(1+k*k)≠0 := by
    intro h; exact (Field.of_mul_eq_zero h).elim ha hk
  have hi := Field.mul_inv_cancel hprod
  have hi2 := Field.mul_inv_cancel hk
  dsimp
  rw [boost_product]
  constructor
  · grind
  constructor
  · grind
  · grind

theorem rat_square_nonneg (k : Rat) : 0 ≤ k*k := by
  rcases Rat.le_total (a:=0) (b:=k) with h|h
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -k := by grind
    have hh := Rat.mul_nonneg hn hn
    grind

-- The physical (strict open-disc) rational realization, not merely a formal
-- polynomial identity.  Both boost norms are positive and q.x is nonzero.
theorem realize_rational_physical (k : Rat) :
  ∃ a u v : Rat, 0 < a ∧ a*a < 1 ∧ u*u+v*v < 1 ∧
    let q := mul (boost a 0) (boost u v)
    q.x≠0 ∧ q.t=k*q.x ∧ (k≠0 → q.t≠0) := by
  let D := 1+k*k
  have hks := rat_square_nonneg k
  have hD : 0 < D := by dsimp [D]; grind
  have hDne : D≠0 := by grind
  have h2D : 0 < 2*D := by grind
  have h2Dne : 2*D≠0 := by grind
  let a := (1+2*k*k)*(2*D)⁻¹
  have haeq : a*(2*D)=1+2*k*k := by
    have hi := Rat.mul_inv_cancel _ h2Dne
    dsimp [a]
    grind
  have ha : 0 < a := by
    apply Rat.lt_of_mul_lt_mul_right (c:=2*D) _ (Rat.le_of_lt h2D)
    grind
  have ha1 : a < 1 := by
    apply Rat.lt_of_mul_lt_mul_right (c:=2*D) _ (Rat.le_of_lt h2D)
    dsimp [D] at *
    grind
  have ha2 : a*a < 1 := by
    have h := Rat.mul_lt_mul_of_pos_left ha1 ha
    grind
  have ha2pos : 0 < a*a := Rat.mul_pos ha ha
  have hp := Rat.mul_pos ha2pos hD
  have hh : (4*D)*(a*a*D-k*k)=1 := by
    have hh' : (a*(2*D))*(a*(2*D))=(1+2*k*k)*(1+2*k*k) := by rw [haeq]
    dsimp [D] at *
    grind
  have hslack : k*k<a*a*D := by
    have h4D : 0 < 4*D := by grind
    apply Rat.lt_of_mul_lt_mul_left (c:=4*D) _ (Rat.le_of_lt h4D)
    grind
  let u := (-k*k)*(a*D)⁻¹
  let v := k*(a*D)⁻¹
  have ha_ne : a≠0 := by grind
  have hreal := realize_anchor k a ha_ne hDne
  change (mul (boost a 0) (boost u v)).x=D⁻¹ ∧
    (mul (boost a 0) (boost u v)).t=k*D⁻¹ ∧
    (u*u+v*v)*a*a*D=k*k at hreal
  rcases hreal with ⟨hx,ht,hn⟩
  have huv : u*u+v*v<1 := by
    apply Rat.lt_of_mul_lt_mul_right (c:=a*a*D) _ (Rat.le_of_lt hp)
    grind
  have hi := Rat.mul_inv_cancel _ hDne
  have hix : D⁻¹≠0 := by intro h; rw [h] at hi; grind
  refine ⟨a,u,v,ha,ha2,huv,?_,?_,?_⟩
  · rwa [hx]
  · rw [hx,ht]
  · intro hk; rw [ht]; intro he; exact (Field.of_mul_eq_zero he).elim hk hix

theorem physical_product [CommRing F] (r s u v : F) :
  norm (mul (boost r s) (boost u v))=(1-r*r-s*s)*(1-u*u-v*v) := by
  rw [norm_mul]; simp [norm,boost]; grind

theorem rational_physical_polar (r s u v : Rat)
    (ha : r*r+s*s<1) (hb : u*u+v*v<1) :
    let q := mul (boost r s) (boost u v)
    0 < spin q ∧ 0 < norm (boost (rightR q) (rightS q)) ∧
      0 < norm (boost (leftR q) (leftS q)) ∧
      mul (boost (rightR q) (rightS q)) (rot q.x q.t)=q ∧
      mul (rot q.x q.t) (boost (leftR q) (leftS q))=q := by
  let q := mul (boost r s) (boost u v)
  have hnorm := physical_product r s u v
  have hn : 0<norm q := by
    change 0<norm (mul (boost r s) (boost u v))
    rw [hnorm]
    exact Rat.mul_pos (by grind) (by grind)
  have hs : 0 < spin q := by
    have hr := rat_square_nonneg q.r
    have ht := rat_square_nonneg q.s
    simp [norm,spin] at *
    grind
  have hne : spin q≠0 := by grind
  have hinv := Rat.inv_pos.mpr hs
  have hp := Rat.mul_pos hn hinv
  refine ⟨hs,?_,?_,right_polar q hne,left_polar q hne⟩
  · rwa [right_boost_norm q hne]
  · rwa [left_boost_norm q hne]

theorem positive_scalar_from_circle (d c m : Rat) (h : d*d+c*c=m) (hm : m<1) : 0<1+d := by
  have hc := rat_square_nonneg c
  by_cases hn : 0<1+d
  · exact hn
  · have hd : 1≤-d := by grind
    have hmul := Rat.mul_le_mul_of_nonneg_right hd (by grind : 0≤-d)
    grind

theorem prescribed_magnitude_iff (r s B k : Rat)
    (ha : 0<r*r+s*s) (ha1 : r*r+s*s<1) (hb : 0≤B) (hb1 : B<1) :
    (∃ u v : Rat, u*u+v*v=B ∧ 0<1+r*u+s*v ∧ r*v-s*u=k*(1+r*u+s*v)) ↔
    ∃ e : Rat, e*e=(r*r+s*s)*B-(1-(r*r+s*s)*B)*k*k := by
  let A := r*r+s*s
  let m := A*B
  have hAne : A≠0 := by dsimp [A]; grind
  have hm : m<1 := by
    have h := Rat.mul_le_mul_of_nonneg_right (a:=A) (b:=1) (c:=B) (by dsimp [A]; grind) hb
    dsimp [m]
    grind
  constructor
  · rintro ⟨u,v,hmag,hpos,hk⟩
    let d := r*u+s*v
    let c := r*v-s*u
    have h := magnitude_identity r s u v
    rw [hmag] at h
    change d*d+c*c=m at h
    have he := anchor_discriminant k d c m h (by dsimp [c,d]; grind)
    exact ⟨(1+k*k)*d+k*k,he⟩
  · rintro ⟨e,he⟩
    let D := 1+k*k
    have hks := rat_square_nonneg k
    have hDne : D≠0 := by dsimp [D]; grind
    have hi := Rat.mul_inv_cancel _ hDne
    let d := (e-k*k)*D⁻¹
    let c := k*(1+d)
    have hde : D*d+k*k=e := by dsimp [d]; grind
    have hcircle : d*d+c*c=m := by
      change e*e=m-(1-m)*k*k at he
      have hh : D*(d*d+c*c-m)=0 := by
        have hs : (D*d+k*k)*(D*d+k*k)=m-(1-m)*k*k := by rw [hde,he]
        dsimp [D,c] at *
        grind
      exact (by have hz := (Field.of_mul_eq_zero hh).resolve_left hDne; grind)
    have hpos := positive_scalar_from_circle d c m hcircle hm
    let u := (r*d-s*c)*A⁻¹
    let v := (s*d+r*c)*A⁻¹
    have hAi := Rat.mul_inv_cancel _ hAne
    have hd : r*u+s*v=d := by dsimp [u,v,A] at *; grind
    have hc : r*v-s*u=c := by dsimp [u,v,A] at *; grind
    have hmag : u*u+v*v=B := by
      have h := magnitude_identity r s u v
      rw [hd,hc,hcircle] at h
      change m=A*(u*u+v*v) at h
      have hh : A*(u*u+v*v-B)=0 := by dsimp [m] at *; grind
      have hz := (Field.of_mul_eq_zero hh).resolve_left hAne
      grind
    exact ⟨u,v,hmag,by grind,by dsimp [c] at *; grind⟩

#print axioms rational_physical_polar
#print axioms prescribed_magnitude_iff
#print axioms realize_rational_physical
#print axioms right_polar_iff
#print axioms left_polar_iff
#print axioms right_unique
#print axioms left_unique
#print axioms right_boost_norm
#print axioms left_boost_norm
#print axioms wigner_half_spread
#print axioms magnitude_identity
#print axioms sharp_gap
#print axioms anchor_discriminant
#print axioms realization_slack
#print axioms realization_upper
#print axioms realize_anchor
end WignerIndependent114
