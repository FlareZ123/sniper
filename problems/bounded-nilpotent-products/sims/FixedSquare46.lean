import Std
open Lean.Grind

/-! Core ring identities for the fixed prime-power square-zero bound.
The ambient local ring is p-torsion-free; the reduction modulo p has
comparable principal ideals. Divisibility is represented by explicit witnesses.
The localization, DVR and Briancon-Skoda bridges are proved in the manuscript. -/
namespace FixedSquare46
variable {R : Type} [CommRing R]
def D (n x : R) : Prop := ∃ y : R, x = n*y

theorem dadd {n x y : R} (hx : D n x) (hy : D n y) : D n (x+y) := by
  obtain ⟨a,ha⟩ := hx
  obtain ⟨b,hb⟩ := hy
  exact ⟨a+b, by grind⟩

theorem dmul {n x : R} (hx : D n x) (y : R) : D n (x*y) := by
  obtain ⟨a,ha⟩ := hx
  exact ⟨a*y, by grind⟩

theorem dcanc {n m x : R} (inj : ∀ a b : R, n*a=n*b → a=b)
    (h : D (n*m) (n*x)) : D m x := by
  obtain ⟨a,ha⟩ := h
  exact ⟨a, inj _ _ (by grind)⟩

theorem chainProduct (p g h l : R) (gh : D p (g*h^2)) (gl : D p (g*l^2))
    (comp : (∃ c v : R, l=c*h+p*v) ∨ (∃ c v : R, h=c*l+p*v)) : D p (g*h*l) := by
  obtain ⟨a,ha⟩ := gh
  obtain ⟨b,hb⟩ := gl
  rcases comp with ⟨c,v,hv⟩ | ⟨c,v,hv⟩
  · exact ⟨c*a+g*h*v, by grind⟩
  · exact ⟨c*b+g*l*v, by grind⟩

theorem chainTwisted (p h u v lam : R) (hu : D p (h*u^2)) (hv : D p (h*(v^2+lam*u*v)))
    (comp : (∃ c w : R, v=c*u+p*w) ∨
      (∃ t w a : R, u=t*v+p*w ∧ a*(1+lam*t)=1)) : D p (h*u*v) := by
  obtain ⟨b,hb⟩ := hu
  obtain ⟨c,hc⟩ := hv
  rcases comp with ⟨s,w,hw⟩ | ⟨t,w,a,hw,ha⟩
  · exact ⟨s*b+h*u*w, by grind⟩
  · have eq : h*v^2 = p*(a*(c-lam*h*w*v)) := by grind
    exact ⟨t*(a*(c-lam*h*w*v))+h*w*v, by grind⟩

theorem e2 (p g y z c d h l : R) (hg : D (p^2) (g^2))
    (hy : y=c*g+p*h) (hz : z=d*g+p*l) : D (p^2) (g*y*z) := by
  obtain ⟨a,ha⟩ := hg
  exact ⟨c*d*g*a+c*a*l*p+d*a*h*p+g*h*l, by grind⟩

theorem e3Residual (p g y c h : R) (hg : D (p^3) (g^2))
    (hy : D (p^3) (y^2)) (eq : y=c*g+p*h)
    (inj : ∀ a b : R, p^2*a=p^2*b → a=b) : D p (g*h^2) := by
  obtain ⟨a,ha⟩ := hg
  obtain ⟨b,hb⟩ := hy
  refine ⟨g*b-c^2*g*a-2*c*p*h*a, inj _ _ ?_⟩
  grind

theorem e3 (p g y z c d h l : R) (hg : D (p^3) (g^2))
    (hy : y=c*g+p*h) (hz : z=d*g+p*l) (hhl : D p (g*h*l)) : D (p^3) (g*y*z) := by
  obtain ⟨a,ha⟩ := hg
  obtain ⟨b,hb⟩ := hhl
  exact ⟨c*d*g*a+c*a*l*p+d*a*h*p+b, by grind⟩

theorem e4Residual (g y c h : R) (hg : D 16 (g^2))
    (hy : D 16 (y^2)) (eq : y=c*g+2*h)
    (inj : ∀ a b : R, 4*a=4*b → a=b) : D 4 (h^2+c*g*h) := by
  obtain ⟨a,ha⟩ := hg
  obtain ⟨b,hb⟩ := hy
  exact ⟨b-c^2*a, inj _ _ (by grind)⟩

theorem e4Square (g h c : R) (hg : D 2 (g^2)) (hh : D 2 (h^2+c*g*h))
    (comp : (∃ a b : R, h=a*g+2*b) ∨
      (∃ t v u : R, g=t*h+2*v ∧ u*(1+c*t)=1)) : D 2 (h^2) := by
  obtain ⟨a,ha⟩ := hg
  obtain ⟨b,hb⟩ := hh
  rcases comp with ⟨s,w,hw⟩ | ⟨t,v,u,hv,hu⟩
  · exact ⟨s^2*a+2*w^2+2*s*g*w, by grind⟩
  · exact ⟨u*(b-c*v*h), by grind⟩

theorem e4Product (g y z c d h l w v : R) (hg : D 16 (g^2))
    (hy : y=c*g+2*h) (hz : z=d*g+2*l) (hl : l=w*h+2*v)
    (hh : D 4 (h^2+c*g*h)) (hgh : D 2 (g*h)) : D 16 (g*y*z) := by
  obtain ⟨a,ha⟩ := hg
  obtain ⟨b,hb⟩ := hh
  obtain ⟨t,ht⟩ := hgh
  have hh2 : g*h^2=4*(g*b-4*c*h*a) := by grind
  refine ⟨c*d*g*a+2*c*a*l+2*d*a*h+w*(g*b-4*c*h*a)+t*v, ?_⟩
  calc
    g*y*z = g^2*(c*d*g+2*c*l+2*d*h)+4*(w*(g*h^2)+2*(g*h)*v) := by
      clear ha hb ht hh2
      grind
    _ = _ := by rw [ha,hh2,ht]; clear hy hz hl hb; grind

theorem e5Residual (g y c h : R) (hg : D 32 (g^2))
    (hy : D 32 (y^2)) (eq : y=c*g+2*h)
    (inj : ∀ a b : R, 4*a=4*b → a=b) : D 8 (h^2+c*g*h) := by
  obtain ⟨a,ha⟩ := hg
  obtain ⟨b,hb⟩ := hy
  exact ⟨b-c^2*a, inj _ _ (by grind)⟩

theorem e5DeepResidual (g y c u : R) (hg : D 32 (g^2))
    (hy : D 32 (y^2)) (eq : y=c*g+4*u)
    (inj : ∀ a b : R, 16*a=16*b → a=b) : D 2 (g*u^2) := by
  obtain ⟨a,ha⟩ := hg
  obtain ⟨b,hb⟩ := hy
  exact ⟨g*b-c^2*g*a-8*c*u*a, inj _ _ (by grind)⟩

theorem e5DeepProduct (g y z c d u v : R) (hg : D 32 (g^2))
    (hy : y=c*g+4*u) (hz : z=d*g+4*v) (huv : D 2 (g*u*v)) : D 32 (g*y*z) := by
  obtain ⟨a,ha⟩ := hg
  obtain ⟨b,hb⟩ := huv
  exact ⟨c*d*g*a+4*c*a*v+4*d*a*u+b, by grind⟩

-- Ring-only sublemmas isolate the small algebraic contexts.
theorem gh2eq (g h c G H : R) (hG : g^2=32*G) (hH : h^2+c*g*h=8*H) :
    g*h^2=8*(g*H-4*c*h*G) := by grind

theorem h2eq (g h c t u a H : R) (hH : h^2+c*g*h=8*H)
    (hg : g=t*h+2*u) (ha : a*(1+c*t)=1) : h^2=8*a*H-2*a*c*u*h := by
  have eq : (1+c*t)*h^2=8*H-2*c*u*h := by clear ha; grind
  calc
    h^2 = a*((1+c*t)*h^2) := by clear hH hg eq; grind
    _ = _ := by rw [eq]; clear hH hg ha eq; grind

theorem gheq (g h c t u a H : R) (hh : h^2=8*a*H-2*a*c*u*h)
    (hg : g=t*h+2*u) (ha : a*(1+c*t)=1) : g*h=8*t*a*H+2*a*u*h := by
  calc
    g*h = t*h^2+2*u*h := by clear hh ha; grind
    _ = _ := by rw [hh]; clear hh hg; grind

theorem guheq (g h c t u a G H : R) (hG : g^2=32*G)
    (gh : g*h=8*t*a*H+2*a*u*h) (ha : a*(1+c*t)=1)
    (inj2 : ∀ a b : R, 2*a=2*b → a=b) :
    g*u*h=4*(4*G*h*(1+c*t)-g*t*H) := by
  apply inj2
  clear inj2
  have q : g^2*h=g*(8*t*a*H+2*a*u*h) := by clear hG ha; grind
  rw [hG] at q
  clear hG gh
  have q2 := congrArg (fun x : R => (1+c*t)*x) q
  clear q
  grind

theorem uuheq (g h c t u a G H : R) (gh : g*h=8*t*a*H+2*a*u*h)
    (guh : g*u*h=4*(4*G*h*(1+c*t)-g*t*H)) (ha : a*(1+c*t)=1)
    (inj2 : ∀ a b : R, 2*a=2*b → a=b) :
    h*u^2=2*((4*G*h*(1+c*t)-g*t*H)*(1+c*t)-2*t*H*u) := by
  apply inj2
  clear inj2
  have q : g*u*h=u*(8*t*a*H+2*a*u*h) := by clear guh ha; grind
  rw [guh] at q
  clear guh gh
  have q2 := congrArg (fun x : R => (1+c*t)*x) q
  clear q
  grind

theorem h3eq (g h c H A : R) (hH : h^2+c*g*h=8*H) (hh : g*h^2=8*A) :
    h^3=8*(h*H-c*A) := by grind

theorem hvveq (g h l d a c t u w v H L A K : R)
    (hl : l=w*h+2*v) (hL : l^2+d*g*l=8*L)
    (hh : h^2=8*a*H-2*a*c*u*h) (gh : g*h=8*t*a*H+2*a*u*h)
    (ghh : g*h^2=8*A) (hhh : h^3=8*K)
    (inj4 : ∀ a b : R, 4*a=4*b → a=b) :
    h*(v^2+(d*a)*u*v)=2*(h*L-w^2*K-4*w*a*H*v-d*w*A-2*d*t*a*H*v+w*a*c*u*h*v) := by
  apply inj4
  clear inj4
  have q : h*(l^2+d*g*l)=w^2*h^3+4*w*h^2*v+4*h*v^2+d*w*(g*h^2)+2*d*(g*h)*v := by
    clear hL hh gh ghh hhh
    grind
  rw [hL,hhh,ghh,hh,gh] at q
  clear hl hL hh gh ghh hhh
  grind

theorem shallowProduct (g y z c d h l w v a t G H A b u : R)
    (hG : g^2=32*G) (hy : y=c*g+2*h) (hz : z=d*g+2*l) (hl : l=w*h+2*v)
    (ghh : g*h^2=8*A) (gh : g*h=8*t*a*H+2*a*u*h) (hb : h*u*v=2*b) :
    D 32 (g*y*z) := by
  refine ⟨c*d*g*G+2*c*G*l+2*d*G*h+w*A+2*t*a*H*v+a*b, ?_⟩
  calc
    g*y*z = g^2*(c*d*g+2*c*l+2*d*h)+4*(w*(g*h^2)+2*(g*h)*v) := by
      clear hG ghh gh hb
      grind
    _ = _ := by
      rw [hG,ghh,gh]
      clear hG hy hz hl ghh gh
      grind

-- The shallow branch: h has strictly greater residue ideal than g and l=w*h+2*v.
theorem e5Shallow (g y z c d h l t u w v a : R)
    (hg : D 32 (g^2)) (hy : y=c*g+2*h) (hz : z=d*g+2*l)
    (hh : D 8 (h^2+c*g*h)) (hl : D 8 (l^2+d*g*l))
    (hgth : g=t*h+2*u) (hlwh : l=w*h+2*v) (ha : a*(1+c*t)=1)
    (inj2 : ∀ a b : R, 2*a=2*b → a=b)
    (inj4 : ∀ a b : R, 4*a=4*b → a=b)
    (comp : (∃ r s : R, v=r*u+2*s) ∨
      (∃ t' w' a' : R, u=t'*v+2*w' ∧ a'*(1+d*a*t')=1)) : D 32 (g*y*z) := by
  obtain ⟨G,hG⟩ := hg
  obtain ⟨H,hH⟩ := hh
  obtain ⟨L,hL⟩ := hl
  let A := g*H-4*c*h*G
  have ghh : g*h^2=8*A := gh2eq g h c G H hG hH
  have hh_eq := h2eq g h c t u a H hH hgth ha
  have gh_eq := gheq g h c t u a H hh_eq hgth ha
  have guh := guheq g h c t u a G H hG gh_eq ha inj2
  have uuh := uuheq g h c t u a G H gh_eq guh ha inj2
  let K := h*H-c*A
  have hhh : h^3=8*K := h3eq g h c H A hH ghh
  have hvv := hvveq g h l d a c t u w v H L A K hlwh hL hh_eq gh_eq ghh hhh inj4
  obtain ⟨b,hb⟩ := chainTwisted 2 h u v (d*a) ⟨_,uuh⟩ ⟨_,hvv⟩ comp
  exact shallowProduct g y z c d h l w v a t G H A b u hG hy hz hlwh ghh gh_eq hb

-- Quotient-level hypotheses: residue principal ideals are linearly ordered;
-- in a strict reverse comparison the quotient coefficient is nonunit.
def LeResidue (p a b : R) : Prop := ∃ c v : R, a=c*b+p*v

def Chain (p : R) : Prop := ∀ a b : R, LeResidue p a b ∨ LeResidue p b a

def StrongChain (p : R) : Prop := ∀ a b c : R,
  LeResidue p b a ∨ (∃ t v u : R, a=t*b+p*v ∧ u*(1+c*t)=1)

theorem residueTrans {p a b c : R} (h1 : LeResidue p a b) (h2 : LeResidue p b c) : LeResidue p a c := by
  obtain ⟨r,u,hu⟩ := h1
  obtain ⟨s,v,hv⟩ := h2
  exact ⟨r*s,r*v+u,by grind⟩

theorem chain3 (p x y z : R) (ch : Chain p) :
    (LeResidue p y x ∧ LeResidue p z x) ∨
    (LeResidue p x y ∧ LeResidue p z y) ∨
    (LeResidue p x z ∧ LeResidue p y z) := by
  rcases ch x y with hxy | hyx
  · rcases ch y z with hyz | hzy
    · exact Or.inr (Or.inr ⟨residueTrans hxy hyz,hyz⟩)
    · exact Or.inr (Or.inl ⟨hxy,hzy⟩)
  · rcases ch x z with hxz | hzx
    · exact Or.inr (Or.inr ⟨hxz,residueTrans hyx hxz⟩)
    · exact Or.inl ⟨hyx,hzx⟩

theorem primitive3Base (p g y z : R) (ch : Chain p)
    (inj : ∀ a b : R, p^2*a=p^2*b → a=b)
    (hg : D (p^3) (g^2)) (hy : D (p^3) (y^2)) (hz : D (p^3) (z^2))
    (hyg : LeResidue p y g) (hzg : LeResidue p z g) : D (p^3) (g*y*z) := by
  obtain ⟨c,h,h1⟩ := hyg
  obtain ⟨d,l,h2⟩ := hzg
  have hh := e3Residual p g y c h hg hy h1 inj
  have hl := e3Residual p g z d l hg hz h2 inj
  exact e3 p g y z c d h l hg h1 h2 (chainProduct p g h l hh hl (ch l h))

theorem primitive3 (p x y z : R) (ch : Chain p)
    (inj : ∀ a b : R, p^2*a=p^2*b → a=b)
    (hx : D (p^3) (x^2)) (hy : D (p^3) (y^2)) (hz : D (p^3) (z^2)) : D (p^3) (x*y*z) := by
  rcases chain3 p x y z ch with h | h | h
  · exact primitive3Base p x y z ch inj hx hy hz h.1 h.2
  · obtain ⟨w,hw⟩ := primitive3Base p y x z ch inj hy hx hz h.1 h.2
    exact ⟨w,by grind⟩
  · obtain ⟨w,hw⟩ := primitive3Base p z x y ch inj hz hx hy h.1 h.2
    exact ⟨w,by grind⟩

theorem primitive4Base (g y z : R) (ch : Chain (2:R)) (sch : StrongChain (2:R))
    (inj : ∀ a b : R, 4*a=4*b → a=b)
    (hg : D 16 (g^2)) (hy : D 16 (y^2)) (hz : D 16 (z^2))
    (hyg : LeResidue 2 y g) (hzg : LeResidue 2 z g) : D 16 (g*y*z) := by
  obtain ⟨c,h,h1⟩ := hyg
  obtain ⟨d,l,h2⟩ := hzg
  have hh := e4Residual g y c h hg hy h1 inj
  have hl := e4Residual g z d l hg hz h2 inj
  have weaken (x : R) (h : D 16 x) : D 2 x := by
    obtain ⟨a,ha⟩ := h; exact ⟨8*a,by grind⟩
  have weaken4 (x : R) (h : D 4 x) : D 2 x := by
    obtain ⟨a,ha⟩ := h; exact ⟨2*a,by grind⟩
  have hgsq := weaken _ hg
  have hhsq := e4Square g h c hgsq (weaken4 _ hh) (sch g h c)
  have hlsq := e4Square g l d hgsq (weaken4 _ hl) (sch g l d)
  have oneD (x : R) (hx : D 2 x) : D 2 (1*x) := by
    obtain ⟨a,ha⟩ := hx
    exact ⟨a,by grind⟩
  have hgh' := chainProduct (2:R) 1 g h (oneD _ hgsq) (oneD _ hhsq) (ch h g)
  have hgl' := chainProduct (2:R) 1 g l (oneD _ hgsq) (oneD _ hlsq) (ch l g)
  have hgh : D 2 (g*h) := by obtain ⟨a,ha⟩ := hgh'; exact ⟨a,by grind⟩
  have hgl : D 2 (g*l) := by obtain ⟨a,ha⟩ := hgl'; exact ⟨a,by grind⟩
  rcases ch l h with ⟨w,v,hv⟩ | ⟨w,v,hv⟩
  · exact e4Product g y z c d h l w v hg h1 h2 hv hh hgh
  · obtain ⟨a,ha⟩ := e4Product g z y d c l h w v hg h2 h1 hv hl hgl
    exact ⟨a,by grind⟩

theorem primitive4 (x y z : R) (ch : Chain (2:R)) (sch : StrongChain (2:R))
    (inj : ∀ a b : R, 4*a=4*b → a=b)
    (hx : D 16 (x^2)) (hy : D 16 (y^2)) (hz : D 16 (z^2)) : D 16 (x*y*z) := by
  rcases chain3 2 x y z ch with h | h | h
  · exact primitive4Base x y z ch sch inj hx hy hz h.1 h.2
  · obtain ⟨w,hw⟩ := primitive4Base y x z ch sch inj hy hx hz h.1 h.2
    exact ⟨w,by grind⟩
  · obtain ⟨w,hw⟩ := primitive4Base z x y ch sch inj hz hx hy h.1 h.2
    exact ⟨w,by grind⟩

theorem primitive5ShallowBase (g y z c d h l : R) (sch : StrongChain (2:R))
    (inj2 : ∀ a b : R, 2*a=2*b → a=b) (inj4 : ∀ a b : R, 4*a=4*b → a=b)
    (hg : D 32 (g^2)) (hy : D 32 (y^2)) (hz : D 32 (z^2))
    (h1 : y=c*g+2*h) (h2 : z=d*g+2*l)
    (notle : ¬LeResidue 2 h g) (le : LeResidue 2 l h) : D 32 (g*y*z) := by
  rcases sch g h c with hbad | ⟨t,u,a,hgth,ha⟩
  · exact False.elim (notle hbad)
  · obtain ⟨w,v,hlwh⟩ := le
    exact e5Shallow g y z c d h l t u w v a hg h1 h2
      (e5Residual g y c h hg hy h1 inj4) (e5Residual g z d l hg hz h2 inj4)
      hgth hlwh ha inj2 inj4 (sch u v (d*a))

theorem primitive5Base (g y z : R) (ch : Chain (2:R)) (sch : StrongChain (2:R))
    (inj2 : ∀ a b : R, 2*a=2*b → a=b) (inj4 : ∀ a b : R, 4*a=4*b → a=b)
    (inj16 : ∀ a b : R, 16*a=16*b → a=b)
    (hg : D 32 (g^2)) (hy : D 32 (y^2)) (hz : D 32 (z^2))
    (hyg : LeResidue 2 y g) (hzg : LeResidue 2 z g) : D 32 (g*y*z) := by
  obtain ⟨c,h,h1⟩ := hyg
  obtain ⟨d,l,h2⟩ := hzg
  by_cases hh : LeResidue 2 h g
  · by_cases hl : LeResidue 2 l g
    · obtain ⟨r,u,hu⟩ := hh
      obtain ⟨s,v,hv⟩ := hl
      have yy : y=(c+2*r)*g+4*u := by clear hg hy hz inj2 inj4 inj16 ch sch; grind
      have zz : z=(d+2*s)*g+4*v := by clear hg hy hz inj2 inj4 inj16 ch sch; grind
      have uu := e5DeepResidual g y (c+2*r) u hg hy yy inj16
      have vv := e5DeepResidual g z (d+2*s) v hg hz zz inj16
      exact e5DeepProduct g y z (c+2*r) (d+2*s) u v hg yy zz (chainProduct 2 g u v uu vv (ch v u))
    · have hhl : LeResidue 2 h l := by
        rcases ch h l with h' | h'
        · exact h'
        · exact False.elim (hl (residueTrans h' hh))
      obtain ⟨a,ha⟩ := primitive5ShallowBase g z y d c l h sch inj2 inj4 hg hz hy h2 h1 hl hhl
      exact ⟨a,by clear inj2 inj4 inj16 ch sch; grind⟩
  · rcases ch l h with hl | hl
    · exact primitive5ShallowBase g y z c d h l sch inj2 inj4 hg hy hz h1 h2 hh hl
    · have hl' : ¬LeResidue 2 l g := fun h' => hh (residueTrans hl h')
      obtain ⟨a,ha⟩ := primitive5ShallowBase g z y d c l h sch inj2 inj4 hg hz hy h2 h1 hl' hl
      exact ⟨a,by clear inj2 inj4 inj16 ch sch; grind⟩

theorem primitive5 (x y z : R) (ch : Chain (2:R)) (sch : StrongChain (2:R))
    (inj2 : ∀ a b : R, 2*a=2*b → a=b) (inj4 : ∀ a b : R, 4*a=4*b → a=b)
    (inj16 : ∀ a b : R, 16*a=16*b → a=b)
    (hx : D 32 (x^2)) (hy : D 32 (y^2)) (hz : D 32 (z^2)) : D 32 (x*y*z) := by
  rcases chain3 2 x y z ch with h | h | h
  · exact primitive5Base x y z ch sch inj2 inj4 inj16 hx hy hz h.1 h.2
  · obtain ⟨w,hw⟩ := primitive5Base y x z ch sch inj2 inj4 inj16 hy hx hz h.1 h.2
    exact ⟨w,by clear inj2 inj4 inj16 ch sch; grind⟩
  · obtain ⟨w,hw⟩ := primitive5Base z x y ch sch inj2 inj4 inj16 hz hx hy h.1 h.2
    exact ⟨w,by clear inj2 inj4 inj16 ch sch; grind⟩

end FixedSquare46

#print axioms FixedSquare46.primitive3
#print axioms FixedSquare46.primitive4
#print axioms FixedSquare46.primitive5

namespace FixedSquare46
variable {R : Type} [CommRing R]

theorem primitive1 (p x y : R) (ch : Chain p) (hx : D p (x^2)) (hy : D p (y^2)) : D p (x*y) := by
  have oneD (x : R) (hx : D p x) : D p (1*x) := by
    obtain ⟨a,ha⟩ := hx
    exact ⟨a,by grind⟩
  obtain ⟨a,ha⟩ := chainProduct p 1 x y (oneD _ hx) (oneD _ hy) (ch y x)
  exact ⟨a,by grind⟩

theorem primitive2Base (p g y z : R) (hg : D (p^2) (g^2))
    (hyg : LeResidue p y g) (hzg : LeResidue p z g) : D (p^2) (g*y*z) := by
  obtain ⟨c,h,h1⟩ := hyg
  obtain ⟨d,l,h2⟩ := hzg
  exact e2 p g y z c d h l hg h1 h2

theorem primitive2 (p x y z : R) (ch : Chain p) (hx : D (p^2) (x^2))
    (hy : D (p^2) (y^2)) (hz : D (p^2) (z^2)) : D (p^2) (x*y*z) := by
  rcases chain3 p x y z ch with h | h | h
  · exact primitive2Base p x y z hx h.1 h.2
  · obtain ⟨w,hw⟩ := primitive2Base p y x z hy h.1 h.2
    exact ⟨w,by grind⟩
  · obtain ⟨w,hw⟩ := primitive2Base p z x y hz h.1 h.2
    exact ⟨w,by grind⟩

-- Literal truncated polynomial coefficients, over integers modulo n.
-- The list supplies coefficients of x^i, and the convolution computes
-- exactly the degree < M part of the polynomial product.
def coeff (a : List Int) (i : Nat) : Int := a[i]?.getD 0

def mulTrunc (n : Int) (m : Nat) (a b : List Int) : List Int :=
  (List.range m).map fun i => ((List.range (i+1)).map fun j => coeff a j * coeff b (i-j)).sum % n

def a3 : List Int := [0,0,0,0,0,1,0,0,0,0]
def b3 : List Int := [108,0,-18,0,6,0,1,0,0,0]
def c3 : List Int := [9,0,0,0,0,0,0,0,0,0]
def a2 : List Int := [0,0,0,0,0,0,0,1,0,0,0,0,0,0]
def b2 : List Int := [-160,0,32,0,-8,0,4,0,1,0,0,0,0,0]
def c2 : List Int := [8,0,0,0,0,0,0,0,0,0,0,0,0,0]
def zero (m : Nat) : List Int := List.replicate m 0

theorem oddWitness3 : mulTrunc 81 10 a3 a3 = zero 10 ∧
    mulTrunc 81 10 b3 b3 = zero 10 ∧ mulTrunc 81 10 c3 c3 = zero 10 ∧
    coeff (mulTrunc 81 10 (mulTrunc 81 10 a3 b3) c3) 9 = 54 := by decide

theorem evenWitness2 : mulTrunc 64 14 a2 a2 = zero 14 ∧
    mulTrunc 64 14 b2 b2 = zero 14 ∧ mulTrunc 64 14 c2 c2 = zero 14 ∧
    coeff (mulTrunc 64 14 (mulTrunc 64 14 a2 b2) c2) 13 = 32 := by decide

theorem oddDistinct : coeff a3 5 % 81 ≠ coeff b3 5 % 81 ∧
    coeff a3 5 % 81 ≠ coeff c3 5 % 81 ∧ coeff b3 6 % 81 ≠ coeff c3 6 % 81 := by decide

theorem evenDistinct : coeff a2 7 % 64 ≠ coeff b2 7 % 64 ∧
    coeff a2 7 % 64 ≠ coeff c2 7 % 64 ∧ coeff b2 8 % 64 ≠ coeff c2 8 % 64 := by decide

end FixedSquare46

#print axioms FixedSquare46.primitive1
#print axioms FixedSquare46.primitive2
#print axioms FixedSquare46.oddWitness3
#print axioms FixedSquare46.evenWitness2
#print axioms FixedSquare46.oddDistinct
#print axioms FixedSquare46.evenDistinct
