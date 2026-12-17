import EqualDiameterQuads142
open Lean.Grind Std EqualDiameterQuads142
namespace LeastWidthQuads142
set_option linter.unusedSectionVars false

/-! Ordered-field checks for the least-width proof. The intermediate-value,
compactness and connected-fiber arguments remain analytic. The predicate
below expresses the attained minimum of directional support widths, not a
proxy such as area or a designated altitude. -/
variable {R : Type} [Field R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

def dot (u p : Pt R) : R := u.1*p.1+u.2*p.2
def unit (u : Pt R) : Prop := u.1*u.1+u.2*u.2=1
def perp (u : Pt R) : Pt R := (-u.2,u.1)

def LeastWidth (K : Pt R → Prop) (w : R) : Prop :=
  0 ≤ w ∧
  (∃ u, unit u ∧ ∀ p q, K p → K q → dot u p-dot u q ≤ w) ∧
  (∀ u, unit u → ∃ p q, K p ∧ K q ∧ w ≤ dot u p-dot u q)

theorem width_mono (K J : Pt R → Prop) (w z : R)
    (hK : LeastWidth K w) (hJ : LeastWidth J z) (h : ∀ p, K p → J p) : w ≤ z := by
  obtain ⟨_,⟨u,hu,hup⟩,_⟩ := hJ
  obtain ⟨p,q,hp,hq,hw⟩ := hK.2.2 u hu
  have hz := hup p q (h p hp) (h q hq)
  grind

theorem width_unique (K : Pt R → Prop) (w z : R)
    (hK : LeastWidth K w) (hJ : LeastWidth K z) : w=z := by
  have h1 := width_mono K K w z hK hJ (by grind)
  have h2 := width_mono K K z w hJ hK (by grind)
  grind

theorem projection_identity (u p q : Pt R) (hu : unit u) :
    (dot u p-dot u q)*(dot u p-dot u q)+
    (dot (perp u) p-dot (perp u) q)*(dot (perp u) p-dot (perp u) q)=dist2 p q := by
  simp [dot,perp,unit,dist2] at *; grind

theorem square_abs_bound (x L : R) (hL : 0 ≤ L) (hx : x*x ≤ L*L) : -L ≤ x ∧ x ≤ L := by
  constructor
  · by_cases hh : -L ≤ x
    · exact hh
    · have hp := OrderedRing.mul_pos (show 0 < -x-L by grind) (show 0 < -x+L by grind)
      grind
  · by_cases hh : x ≤ L
    · exact hh
    · have hp := OrderedRing.mul_pos (show 0 < x-L by grind) (show 0 < x+L by grind)
      grind

theorem perp_bound (u p q : Pt R) (L : R) (hu : unit u) (hL : 0 ≤ L)
    (hd : dist2 p q ≤ L*L) : -L ≤ dot (perp u) p-dot (perp u) q ∧ dot (perp u) p-dot (perp u) q ≤ L := by
  have hi := projection_identity u p q hu
  have hn := sq_nonneg (dot u p-dot u q)
  apply square_abs_bound _ L hL
  grind

theorem det_projection (u a b c : Pt R) (hu : unit u) :
    orient a b c = (dot u b-dot u a)*(dot (perp u) c-dot (perp u) b)+
      (dot u c-dot u b)*(dot (perp u) a-dot (perp u) b) := by
  simp [orient,dot,perp,unit] at *; grind

theorem sorted_det_bound (u a b c : Pt R) (L : R) (hu : unit u) (hL : 0 ≤ L)
    (hab : dot u a ≤ dot u b) (hbc : dot u b ≤ dot u c)
    (hdab : dist2 a b ≤ L*L) (hdbc : dist2 b c ≤ L*L) :
    -(dot u c-dot u a)*L ≤ orient a b c ∧ orient a b c ≤ (dot u c-dot u a)*L := by
  have he := det_projection u a b c hu
  have hab' := perp_bound u a b L hu hL hdab
  have hdbc' : dist2 c b ≤ L*L := by rw [dist_symm]; exact hdbc
  have hbc' := perp_bound u c b L hu hL hdbc'
  have h1 := OrderedRing.mul_nonneg (show 0 ≤ dot u b-dot u a by grind) (show 0 ≤ L-(dot (perp u) c-dot (perp u) b) by grind)
  have h2 := OrderedRing.mul_nonneg (show 0 ≤ dot u c-dot u b by grind) (show 0 ≤ L-(dot (perp u) a-dot (perp u) b) by grind)
  have h3 := OrderedRing.mul_nonneg (show 0 ≤ dot u b-dot u a by grind) (show 0 ≤ L+(dot (perp u) c-dot (perp u) b) by grind)
  have h4 := OrderedRing.mul_nonneg (show 0 ≤ dot u c-dot u b by grind) (show 0 ≤ L+(dot (perp u) a-dot (perp u) b) by grind)
  grind

theorem triangle_vertices (a b c : Pt R) : thull a b c a ∧ thull a b c b ∧ thull a b c c := by
  exact ⟨⟨1,0,0,by grind,by grind,by grind,by grind,by grind,by grind⟩,
    ⟨0,1,0,by grind,by grind,by grind,by grind,by grind,by grind⟩,
    ⟨0,0,1,by grind,by grind,by grind,by grind,by grind,by grind⟩⟩

-- Every unit direction has support spread at least the shortest altitude.
theorem triangle_projection_lower (u a b c : Pt R) (L H : R) (hu : unit u) (hL : 0 < L)
    (hH : H*L=orient a b c) (hab : dist2 a b ≤ L*L) (hbc : dist2 b c ≤ L*L) (hca : dist2 c a ≤ L*L) :
    ∃ p q, thull a b c p ∧ thull a b c q ∧ H ≤ dot u p-dot u q := by
  have hba : dist2 b a ≤ L*L := by rw [dist_symm]; exact hab
  have hcb : dist2 c b ≤ L*L := by rw [dist_symm]; exact hbc
  have hac : dist2 a c ≤ L*L := by rw [dist_symm]; exact hca
  have h0 : 0 ≤ L := by grind
  obtain ⟨ha,hb,hc⟩ := triangle_vertices a b c
  have hcycle1 := cyc a b c
  have hcycle2 := cyc b c a
  have hrev1 := rev a b c
  have hrev2 := rev b c a
  have hrev3 := rev c a b
  have hm := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := H) (b := dot u c-dot u a) hL
  by_cases hab' : dot u a ≤ dot u b
  · by_cases hbc' : dot u b ≤ dot u c
    · have h := sorted_det_bound u a b c L hu h0 hab' hbc' hab hbc
      refine ⟨c,a,hc,ha,hm.mp ?_⟩; grind
    · by_cases hac' : dot u a ≤ dot u c
      · have h := sorted_det_bound u a c b L hu h0 hac' (by grind) hac hcb
        have he := cyc a c b
        have hm' := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := H) (b := dot u b-dot u a) hL
        refine ⟨b,a,hb,ha,hm'.mp ?_⟩; grind
      · have h := sorted_det_bound u c a b L hu h0 (by grind) hab' hca hab
        have hm' := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := H) (b := dot u b-dot u c) hL
        refine ⟨b,c,hb,hc,hm'.mp ?_⟩; grind
  · by_cases hac' : dot u a ≤ dot u c
    · have h := sorted_det_bound u b a c L hu h0 (by grind) hac' hba hac
      have hm' := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := H) (b := dot u c-dot u b) hL
      refine ⟨c,b,hc,hb,hm'.mp ?_⟩; grind
    · by_cases hbc' : dot u b ≤ dot u c
      · have h := sorted_det_bound u b c a L hu h0 hbc' (by grind) hbc hca
        have hm' := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := H) (b := dot u a-dot u b) hL
        refine ⟨a,b,ha,hb,hm'.mp ?_⟩; grind
      · have h := sorted_det_bound u c b a L hu h0 (by grind) (by grind) hcb hba
        have hm' := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := H) (b := dot u a-dot u c) hL
        refine ⟨a,c,ha,hc,hm'.mp ?_⟩; grind

theorem dot_hull_range (u a b c p : Pt R) (lo hi : R) (hp : thull a b c p)
    (ha : lo ≤ dot u a ∧ dot u a ≤ hi) (hb : lo ≤ dot u b ∧ dot u b ≤ hi)
    (hc : lo ≤ dot u c ∧ dot u c ≤ hi) : lo ≤ dot u p ∧ dot u p ≤ hi := by
  obtain ⟨x,y,z,hx,hy,hz,hs,h1,h2⟩ := hp
  have he : dot u p=x*dot u a+y*dot u b+z*dot u c := by simp [dot] at *; grind
  have h1 := OrderedRing.mul_nonneg hx (show 0 ≤ dot u a-lo by grind)
  have h2 := OrderedRing.mul_nonneg hy (show 0 ≤ dot u b-lo by grind)
  have h3 := OrderedRing.mul_nonneg hz (show 0 ≤ dot u c-lo by grind)
  have h4 := OrderedRing.mul_nonneg hx (show 0 ≤ hi-dot u a by grind)
  have h5 := OrderedRing.mul_nonneg hy (show 0 ≤ hi-dot u b by grind)
  have h6 := OrderedRing.mul_nonneg hz (show 0 ≤ hi-dot u c by grind)
  have h7 : x*(dot u a-lo)+y*(dot u b-lo)+z*(dot u c-lo)=dot u p-lo := by grind
  have h8 : x*(hi-dot u a)+y*(hi-dot u b)+z*(hi-dot u c)=hi-dot u p := by grind
  grind

-- Literal least width of a nondegenerate triangle equals determinant/longest side.
theorem triangle_width (a b c : Pt R) (L H : R) (hL : 0 < L) (hH : 0 < H)
    (he : H*L=orient a b c) (hab : dist2 a b=L*L)
    (hbc : dist2 b c ≤ L*L) (hca : dist2 c a ≤ L*L) : LeastWidth (thull a b c) H := by
  let u : Pt R := (-(b.2-a.2)*L⁻¹,(b.1-a.1)*L⁻¹)
  have hI := Field.mul_inv_cancel (show L ≠ 0 by grind)
  have hu : unit u := by simp [u,unit,dist2] at *; grind
  have hb : dot u b=dot u a := by simp [u,dot]; grind
  have hc : dot u c-dot u a=H := by simp [u,dot,orient] at *; grind
  refine ⟨by grind,⟨u,hu,?_⟩,?_⟩
  · intro p q hp hq
    have hp' := dot_hull_range u a b c p (dot u a) (dot u a+H) hp (by grind) (by grind) (by grind)
    have hq' := dot_hull_range u a b c q (dot u a) (dot u a+H) hq (by grind) (by grind) (by grind)
    grind
  · intro v hv
    exact triangle_projection_lower v a b c L H hv hL he (by grind) hbc hca


def scale (t : R) (p : Pt R) : Pt R := (t*p.1,t*p.2)
def add (p q : Pt R) : Pt R := (p.1+q.1,p.2+q.2)
def band (a b : Pt R) (s t : R) : Pt R → Prop := qhull (scale s a) (scale t a) (scale t b) (scale s b)

theorem dot_quad_range (u a b c d p : Pt R) (lo hi : R) (hp : qhull a b c d p)
    (ha : lo ≤ dot u a ∧ dot u a ≤ hi) (hb : lo ≤ dot u b ∧ dot u b ≤ hi)
    (hc : lo ≤ dot u c ∧ dot u c ≤ hi) (hd : lo ≤ dot u d ∧ dot u d ≤ hi) : lo ≤ dot u p ∧ dot u p ≤ hi := by
  obtain ⟨w,x,y,z,hw,hx,hy,hz,hs,h1,h2⟩ := hp
  have he : dot u p=w*dot u a+x*dot u b+y*dot u c+z*dot u d := by simp [dot] at *; grind
  have h1 := OrderedRing.mul_nonneg hw (show 0 ≤ dot u a-lo by grind)
  have h2 := OrderedRing.mul_nonneg hx (show 0 ≤ dot u b-lo by grind)
  have h3 := OrderedRing.mul_nonneg hy (show 0 ≤ dot u c-lo by grind)
  have h4 := OrderedRing.mul_nonneg hz (show 0 ≤ dot u d-lo by grind)
  have h5 := OrderedRing.mul_nonneg hw (show 0 ≤ hi-dot u a by grind)
  have h6 := OrderedRing.mul_nonneg hx (show 0 ≤ hi-dot u b by grind)
  have h7 := OrderedRing.mul_nonneg hy (show 0 ≤ hi-dot u c by grind)
  have h8 := OrderedRing.mul_nonneg hz (show 0 ≤ hi-dot u d by grind)
  have h9 : w*(dot u a-lo)+x*(dot u b-lo)+y*(dot u c-lo)+z*(dot u d-lo)=dot u p-lo := by grind
  have h10 : w*(hi-dot u a)+x*(hi-dot u b)+y*(hi-dot u c)+z*(hi-dot u d)=hi-dot u p := by grind
  grind

-- The band contains a translate of the original triangle scaled by t-s.
-- This is a geometric lower bound on *all* directional widths, avoiding
-- any need to assume that least width occurs at a side normal.
theorem band_embed (a b p : Pt R) (s t : R) (hs : 0 ≤ s) (hst : s < t)
    (hp : thull Z a b p) : band a b s t (add (scale s a) (scale (t-s) p)) := by
  obtain ⟨x,y,z,hx,hy,hz,hxyz,h1,h2⟩ := hp
  have ht : 0 < t := by grind
  have hI := Field.IsOrdered.inv_pos_iff.mpr ht
  have htI := Field.mul_inv_cancel (show t ≠ 0 by grind)
  have hzs := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hz hs) (show 0 ≤ t⁻¹ by grind)
  have hzt := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hz (show 0 ≤ t-s by grind)) (show 0 ≤ t⁻¹ by grind)
  refine ⟨x,y+z*s*t⁻¹,z*(t-s)*t⁻¹,0,hx,by grind,hzt,by grind,?_,?_,?_⟩
  · grind
  · simp [scale,add,Z] at *; grind
  · simp [scale,add,Z] at *; grind

theorem dot_scale (u p : Pt R) (s : R) : dot u (scale s p)=s*dot u p := by simp [dot,scale]; grind

theorem translated_projection (u a p q : Pt R) (s t : R) :
    dot u (add (scale s a) (scale (t-s) p))-dot u (add (scale s a) (scale (t-s) q)) = (t-s)*(dot u p-dot u q) := by
  simp [dot,scale,add]; grind

theorem band_width (u a b : Pt R) (s t H : R) (hs : 0 ≤ s) (hst : s < t) (hH : 0 < H)
    (hu : unit u) (ha : dot u a=H) (hb : dot u b=H) (hT : LeastWidth (thull Z a b) H) :
    LeastWidth (band a b s t) ((t-s)*H) := by
  have h0 := OrderedRing.mul_pos (show 0 < t-s by grind) hH
  refine ⟨by grind,⟨u,hu,?_⟩,?_⟩
  · intro p q hp hq
    have he := OrderedRing.mul_le_mul_of_nonneg_right (show s ≤ t by grind) (show 0 ≤ H by grind)
    have hsa := dot_scale u a s
    have hta := dot_scale u a t
    have hsb := dot_scale u b s
    have htb := dot_scale u b t
    have hp' := dot_quad_range u (scale s a) (scale t a) (scale t b) (scale s b) p (s*H) (t*H) hp (by grind) (by grind) (by grind) (by grind)
    have hq' := dot_quad_range u (scale s a) (scale t a) (scale t b) (scale s b) q (s*H) (t*H) hq (by grind) (by grind) (by grind) (by grind)
    grind
  · intro v hv
    obtain ⟨p,q,hp,hq,hW⟩ := hT.2.2 v hv
    refine ⟨add (scale s a) (scale (t-s) p),add (scale s a) (scale (t-s) q),band_embed a b p s t hs hst hp,band_embed a b q s t hs hst hq,?_⟩
    rw [translated_projection]
    exact OrderedRing.mul_le_mul_of_nonneg_left hW (by grind)

-- Residual height blocks have strict margin, so each diagonal triangle's
-- determinant/longest-side width exceeds the requested width w.
theorem shallow_diagonal_bound (w L ell leg h : R) (hw : 0 < w) (hL : 0 < L)
    (hell : 3*L ≤ 4*ell) (hleg : 8*leg ≤ L) (hh : 3*w ≤ 2*h) : w*(ell+leg) < ell*h := by
  have hp := OrderedRing.mul_pos hw hL
  have he : 0 ≤ ell := by grind
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right hh he
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left hell (show 0 ≤ w by grind)
  have h3 := OrderedRing.mul_le_mul_of_nonneg_left hleg (show 0 ≤ w by grind)
  grind

theorem residual_height (w r h : R) (hw : 0 < w) (hr : 0 ≤ r) (hr' : r < 1)
    (hh : 2*h=(3+r)*w) : 3*w ≤ 2*h ∧ h < 2*w ∧ w < h := by
  have h1 := OrderedRing.mul_nonneg hr (show 0 ≤ w by grind)
  have h2 := OrderedRing.mul_pos (show 0 < 1-r by grind) hw
  grind

-- Common strip value uniqueness requires only containment-monotonicity,
-- not strict growth of the size functional with a moving cut.
theorem strip_step (G : R → R → R) (a b c d p q : R)
    (hmono : ∀ a b c d, a ≤ c → d ≤ b → c ≤ d → G c d ≤ G a b)
    (hac : a ≤ c) (hcd : c ≤ d) (hp : G a b=p) (hq : G c d=q) (hpq : p < q) : b < d := by
  by_cases h : d ≤ b
  · have hh := hmono a b c d hac h hcd
    grind
  · grind

theorem strip_value_unique (G : R → R → R) (x y : Nat → R) (n : Nat) (p q : R)
    (hn : 0 < n) (hs : x 0=y 0) (he : x n=y n)
    (hx : ∀ i, i<n → x i ≤ x (i+1)) (hy : ∀ i, i<n → y i ≤ y (i+1))
    (hp : ∀ i, i<n → G (x i) (x (i+1))=p) (hq : ∀ i, i<n → G (y i) (y (i+1))=q)
    (hmono : ∀ a b c d, a ≤ c → d ≤ b → c ≤ d → G c d ≤ G a b) : p=q := by
  have impossible : ∀ (u v : Nat → R) (P Q : R), u 0=v 0 → u n=v n →
      (∀ i, i<n → v i ≤ v (i+1)) →
      (∀ i, i<n → G (u i) (u (i+1))=P) →
      (∀ i, i<n → G (v i) (v (i+1))=Q) → P < Q → False := by
    intro u v P Q h0 hN hv hP hQ hPQ
    have hle : ∀ i, i ≤ n → u i ≤ v i := by
      intro i
      induction i with
      | zero => intro _; grind
      | succ i ih =>
        intro hi
        have hi' : i<n := by omega
        have h := strip_step G (u i) (u (i+1)) (v i) (v (i+1)) P Q hmono (ih (by omega)) (hv i hi') (hP i hi') (hQ i hi') hPQ
        grind
    have hn' : n-1<n := by omega
    have ht := strip_step G (u (n-1)) (u (n-1+1)) (v (n-1)) (v (n-1+1)) P Q hmono (hle (n-1) (by omega)) (hv (n-1) hn') (hP (n-1) hn') (hQ (n-1) hn') hPQ
    have heq : n-1+1=n := by omega
    rw [heq,hN] at ht
    grind
  by_cases h : p<q
  · exact False.elim (impossible x y p q hs he hy hp hq h)
  · by_cases h' : q<p
    · exact False.elim (impossible y x q p hs.symm he.symm hx hq hp h')
    · grind

-- A zero common value is impossible if any strip has positive value.
theorem strip_noncollapse (G : R → R → R) (x : Nat → R) (n : Nat) (p : R)
    (hdiag : ∀ s, G s s=0) (hpos : ∀ s t, s<t → 0<G s t)
    (he : ∃ i, i<n ∧ x i<x (i+1))
    (hp : ∀ i, i<n → G (x i) (x (i+1))=p)
    (hx : ∀ i, i<n → x i≤x (i+1)) : 0<p ∧ ∀ i, i<n → x i<x (i+1) := by
  obtain ⟨i,hi,his⟩ := he
  have h := hpos (x i) (x (i+1)) his
  have h' := hp i hi
  refine ⟨by grind,?_⟩
  intro j hj
  have hle := hx j hj
  have hv := hp j hj
  by_cases heq : x j=x (j+1)
  · rw [←heq,hdiag] at hv
    grind
  · grind


-- Tilted cuts permit independently positioned endpoints on opposite legs.
theorem tilted_strict (a b c d : Pt R) (s t : R) (hs : 0 < s) (hs1 : s < 1) (ht : 0 < t) (ht1 : t < 1) (hq : strictQuad a b c d) :
  strictQuad a b (lerp b c s) (lerp a d t) ∧ strictQuad (lerp a d t) (lerp b c s) c d := by
  obtain ⟨habc,hbcd,hcda,hdab⟩ := hq
  let e := lerp b c s
  let f := lerp a d t
  have habd : 0 < orient a b d := by rw [cyc,cyc]; exact hdab
  have hbca : 0 < orient b c a := by rw [←cyc]; exact habc
  have hdac : 0 < orient d a c := by rw [←cyc]; exact hcda
  have hcdb : 0 < orient c d b := by rw [←cyc]; exact hbcd
  have h0 : 0 < 1-s := by grind
  have h1 : orient b c f=(1-t)*orient b c a+t*orient b c d := orient_last_lerp b c a d t
  have h2 : orient d a e=(1-s)*orient d a b+s*orient d a c := orient_last_lerp d a b c s
  have h3 : orient a b e=s*orient a b c := by simp [e,orient,lerp]; grind
  have h4 : orient b e f=s*orient b c f := (olerp b c a f s).1
  have h5 : orient e f a=t*orient d a e := by simp [f,orient,lerp]; grind
  have h6 : orient f a b=t*orient d a b := by simp [f,orient,lerp]; grind
  have h7 : orient f e c=(1-s)*orient b c f := by simp [e,orient,lerp]; grind
  have h8 : orient e c d=(1-s)*orient b c d := (olerp b c a d s).2.1
  have h9 : orient c d f=(1-t)*orient c d a := by simp [f,orient,lerp]; grind
  have h10 : orient d f e=(1-t)*orient d a e := by simp [f,orient,lerp]; grind
  have ht0 : 0 < 1-t := by grind
  have h11 := OrderedRing.mul_pos ht0 hbca
  have h12 := OrderedRing.mul_pos ht hbcd
  have h13 := OrderedRing.mul_pos h0 hdab
  have h14 := OrderedRing.mul_pos hs hdac
  have h15 := OrderedRing.mul_pos hs habc
  have h16 := OrderedRing.mul_pos hs (show 0 < orient b c f by grind)
  have h17 := OrderedRing.mul_pos ht (show 0 < orient d a e by grind)
  have h18 := OrderedRing.mul_pos ht hdab
  have h19 := OrderedRing.mul_pos h0 (show 0 < orient b c f by grind)
  have h20 := OrderedRing.mul_pos h0 hbcd
  have h21 := OrderedRing.mul_pos ht0 hcda
  have h22 := OrderedRing.mul_pos ht0 (show 0 < orient d a e by grind)
  change strictQuad a b e f ∧ strictQuad f e c d
  simp only [strictQuad]; grind


theorem tilted_partition (a b c d : Pt R) (s t : R) (hs : 0 < s) (hs1 : s < 1) (ht : 0 < t) (ht1 : t < 1)
    (hq : strictQuad a b c d) :
  let e := lerp b c s; let f := lerp a d t
  strictQuad a b e f ∧ strictQuad f e c d ∧
  (∀ w : Pt R, qhull a b c d w ↔ qhull a b e f w ∨ qhull f e c d w) ∧
  (∀ w : Pt R, ¬(qint a b e f w ∧ qint f e c d w)) := by
  let e := lerp b c s
  let f := lerp a d t
  have ⟨h1,h2⟩ := tilted_strict a b c d s t hs hs1 ht ht1 hq
  change strictQuad a b e f at h1
  change strictQuad f e c d at h2
  change strictQuad a b e f ∧ strictQuad f e c d ∧ _
  refine ⟨h1,h2,?_,?_⟩
  · intro w
    rw [←qin_hull a b c d w hq, ←qin_hull a b e f w h1, ←qin_hull f e c d w h2]
    constructor
    · intro hw
      obtain ⟨hab,hbc,hcd,hda⟩ := hw
      have hbe : orient b e w=s*orient b c w := (olerp b c a w s).1
      have hec : orient e c w=(1-s)*orient b c w := (olerp b c a w s).2.1
      have hfa : orient f a w=t*orient d a w := by simp [f,orient,lerp]; grind
      have hdf : orient d f w=(1-t)*orient d a w := by simp [f,orient,lerp]; grind
      have hr := rev e f w
      have hs0 : 0 ≤ s := by grind
      have h0 : 0 ≤ 1-s := by grind
      have hbe0 := OrderedRing.mul_nonneg hs0 hbc
      have hec0 := OrderedRing.mul_nonneg h0 hbc
      have hfa0 := OrderedRing.mul_nonneg (show 0 ≤ t by grind) hda
      have hdf0 := OrderedRing.mul_nonneg (show 0 ≤ 1-t by grind) hda
      by_cases hh : 0 ≤ orient e f w
      · left; exact ⟨hab,by grind,hh,by grind⟩
      · right; exact ⟨by grind,by grind,hcd,by grind⟩
    · intro hw
      obtain ⟨ha,hb,hc,hd⟩ := qin_vertices a b c d hq
      have he : qin a b c d e := qin_lerp a b c d b c s (by grind) (by grind) hb hc
      have hf : qin a b c d f := qin_lerp a b c d a d t (by grind) (by grind) ha hd
      rcases hw with hw|hw
      · exact qin_sub a b c d a b e f w ha hb he hf ((qin_hull a b e f w h1).mp hw)
      · exact qin_sub a b c d f e c d w hf he hc hd ((qin_hull f e c d w h2).mp hw)
  · intro w h
    have hr := rev e f w
    obtain ⟨ha,hb⟩ := h
    have hh := ha.2.2.1
    have hh' := hb.1
    grind



-- Star center with an independent parameter z in (t,1); the analytic
-- construction chooses z=(1+t)/2. This gives strictness for all interior r,t.
def starCenter (a b c : Pt R) (r z : R) : Pt R := lerp c (lerp a b r) z

theorem star_center_inside (a b c : Pt R) (r t z : R)
    (hr : 0 < r) (hr1 : r < 1) (ht : 0 < t) (htz : t < z) (hz1 : z < 1)
    (hv : 0 < orient a b c) : tint a b c (starCenter a b c r z) ∧
      tint (lerp a b r) (lerp b c (1-t)) (lerp c a t) (starCenter a b c r z) := by
  let p := lerp a b r
  let q := lerp b c (1-t)
  let y := lerp c a t
  let o := starCenter a b c r z
  have h1 : orient a b o=(1-z)*orient a b c := by simp [o,starCenter,orient,lerp]; grind
  have h2 : orient b c o=z*(1-r)*orient a b c := by simp [o,starCenter,orient,lerp]; grind
  have h3 : orient c a o=z*r*orient a b c := by simp [o,starCenter,orient,lerp]; grind
  have h4 : orient p q o=(1-z)*t*(1-r)*orient a b c := by simp [p,q,o,starCenter,orient,lerp]; grind
  have h5 : orient q y o=t*(z-t)*orient a b c := by simp [q,y,o,starCenter,orient,lerp]; grind
  have h6 : orient y p o=r*t*(1-z)*orient a b c := by simp [y,p,o,starCenter,orient,lerp]; grind
  have hz : 0 < z := by grind
  have h1p := OrderedRing.mul_pos (show 0 < 1-z by grind) hv
  have h2p := OrderedRing.mul_pos (OrderedRing.mul_pos hz (show 0 < 1-r by grind)) hv
  have h3p := OrderedRing.mul_pos (OrderedRing.mul_pos hz hr) hv
  have h4p := OrderedRing.mul_pos (OrderedRing.mul_pos (OrderedRing.mul_pos (show 0 < 1-z by grind) ht) (show 0 < 1-r by grind)) hv
  have h5p := OrderedRing.mul_pos (OrderedRing.mul_pos ht (show 0 < z-t by grind)) hv
  have h6p := OrderedRing.mul_pos (OrderedRing.mul_pos (OrderedRing.mul_pos hr ht) (show 0 < 1-z by grind)) hv
  change tint a b c o ∧ tint p q y o
  simp only [tint]; grind

theorem star_partition (a b c : Pt R) (r t z : R)
    (hr : 0 < r) (hr1 : r < 1) (ht : 0 < t) (htz : t < z) (hz1 : z < 1)
    (hv : 0 < orient a b c) : partition3 a b c (lerp a b r) (lerp b c (1-t)) (lerp c a t) (starCenter a b c r z) := by
  obtain ⟨hi,hic⟩ := star_center_inside a b c r t z hr hr1 ht htz hz1 hv
  exact strict_fan_partition a b c (starCenter a b c r z) r (1-t) t hr hr1 (by grind) (by grind) ht (by grind) hv hi hic

-- The right-hand parameter of a lerp can be nested exactly.
theorem lerp_comp_left (a b : Pt R) (r s : R) : lerp a (lerp a b r) s=lerp a b (r*s) := by
  simp [lerp]; constructor <;> grind

theorem lerp_comp_right (a b : Pt R) (r s : R) : lerp (lerp a b r) b s=lerp a b (r+(1-r)*s) := by
  simp [lerp]; constructor <;> grind

theorem star_affine (a b c : Pt R) (r s t z : R) :
    lerp (starCenter a b c r z) (starCenter a b c s z) t=starCenter a b c ((1-t)*r+t*s) z := by
  simp [lerp,starCenter]; constructor <;> grind

-- Monotonicity of the first corner hull in the balance variable r.
theorem star_A_nested (a b c w : Pt R) (r1 r2 t z : R)
    (hr1 : 0 < r1) (hr12 : r1 ≤ r2) (hr2 : r2 < 1)
    (ht : 0 < t) (htz : t < z) (hz : z < 1) (hv : 0 < orient a b c)
    (hw : qhull a (lerp a b r1) (starCenter a b c r1 z) (lerp c a t) w) :
    qhull a (lerp a b r2) (starCenter a b c r2 z) (lerp c a t) w := by
  let p := lerp a b r2
  let o := starCenter a b c r2 z
  let y := lerp c a t
  let p1 := lerp a b r1
  let o1 := starCenter a b c r1 z
  have hq : strictQuad a p o y := (star_partition a b c r2 t z (by grind) hr2 ht htz hz hv).1
  obtain ⟨ha,hp,ho,hy⟩ := qin_vertices a p o y hq
  let s := r1*r2⁻¹
  have hI := Field.IsOrdered.inv_pos_iff.mpr (show 0 < r2 by grind)
  have hII := Field.mul_inv_cancel (show r2 ≠ 0 by grind)
  have hs0 : 0 ≤ s := OrderedRing.mul_nonneg (by grind) (by grind)
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right hr12 (show 0 ≤ r2⁻¹ by grind)
  have hs1 : s ≤ 1 := by dsimp [s]; grind
  have hps : p1=lerp a p s := by simp [p1,p,lerp_comp_left]; congr 1; dsimp [s]; grind
  let v := (z-t)*(1-t)⁻¹
  have hvt : 0 < 1-t := by grind
  have hvI := Field.IsOrdered.inv_pos_iff.mpr hvt
  have hvII := Field.mul_inv_cancel (show 1-t ≠ 0 by grind)
  have hv0 : 0 ≤ v := OrderedRing.mul_nonneg (by grind) (by grind)
  have hvh := OrderedRing.mul_le_mul_of_nonneg_right (show z-t ≤ 1-t by grind) (show 0 ≤ (1-t)⁻¹ by grind)
  have hv1 : v ≤ 1 := by dsimp [v]; grind
  let o0 := starCenter a b c 0 z
  have ho0 : o0=lerp y a v := by
    simp [o0,y,starCenter,lerp,v] at *; constructor <;> grind
  have hos : o1=lerp o0 o s := by rw [star_affine]; dsimp [o1,o0,o,s]; congr 1; grind
  have hp1 : qin a p o y p1 := by rw [hps]; exact qin_lerp a p o y a p s hs0 hs1 ha hp
  have ho0' : qin a p o y o0 := by rw [ho0]; exact qin_lerp a p o y y a v hv0 hv1 hy ha
  have ho1 : qin a p o y o1 := by rw [hos]; exact qin_lerp a p o y o0 o s hs0 hs1 ho0' ho
  exact (qin_hull a p o y w hq).mp (qin_sub a p o y a p1 o1 y w ha hp1 ho1 hy hw)

-- The second corner shrinks in the same variable r.
theorem star_B_nested (a b c w : Pt R) (r1 r2 t z : R)
    (hr1 : 0 < r1) (hr12 : r1 ≤ r2) (hr2 : r2 < 1)
    (ht : 0 < t) (htz : t < z) (hz : z < 1) (hv : 0 < orient a b c)
    (hw : qhull b (lerp b c (1-t)) (starCenter a b c r2 z) (lerp a b r2) w) :
    qhull b (lerp b c (1-t)) (starCenter a b c r1 z) (lerp a b r1) w := by
  let q := lerp b c (1-t)
  let o := starCenter a b c r1 z
  let p := lerp a b r1
  let o2 := starCenter a b c r2 z
  let p2 := lerp a b r2
  have hq : strictQuad b q o p := (star_partition a b c r1 t z hr1 (by grind) ht htz hz hv).2.1
  obtain ⟨hb,hq',ho,hp⟩ := qin_vertices b q o p hq
  let s := (r2-r1)*(1-r1)⁻¹
  have hI := Field.IsOrdered.inv_pos_iff.mpr (show 0 < 1-r1 by grind)
  have hII := Field.mul_inv_cancel (show 1-r1 ≠ 0 by grind)
  have hs0 : 0 ≤ s := OrderedRing.mul_nonneg (by grind) (by grind)
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right (show r2-r1 ≤ 1-r1 by grind) (show 0 ≤ (1-r1)⁻¹ by grind)
  have hs1 : s ≤ 1 := by dsimp [s]; grind
  have hps : p2=lerp p b s := by simp [p2,p,lerp_comp_right]; congr 1; dsimp [s]; grind
  let v := (z-t)*(1-t)⁻¹
  have hvt : 0 < 1-t := by grind
  have hvI := Field.IsOrdered.inv_pos_iff.mpr hvt
  have hvII := Field.mul_inv_cancel (show 1-t ≠ 0 by grind)
  have hv0 : 0 ≤ v := OrderedRing.mul_nonneg (by grind) (by grind)
  have hvh := OrderedRing.mul_le_mul_of_nonneg_right (show z-t ≤ 1-t by grind) (show 0 ≤ (1-t)⁻¹ by grind)
  have hv1 : v ≤ 1 := by dsimp [v]; grind
  let o1 := starCenter a b c 1 z
  have ho1 : o1=lerp q b v := by
    simp [o1,q,starCenter,lerp,v] at *; constructor <;> grind
  have hos : o2=lerp o o1 s := by rw [star_affine]; dsimp [o2,o1,o,s]; congr 1; grind
  have hp2 : qin b q o p p2 := by rw [hps]; exact qin_lerp b q o p p b s hs0 hs1 hp hb
  have ho1' : qin b q o p o1 := by rw [ho1]; exact qin_lerp b q o p q b v hv0 hv1 hq' hb
  have ho2 : qin b q o p o2 := by rw [hos]; exact qin_lerp b q o p o o1 s hs0 hs1 ho ho1'
  exact (qin_hull b q o p w hq).mp (qin_sub b q o p b q o2 p2 w hb hq' ho2 hp2 hw)

-- A literal original-statement definition: no theorem claiming the
-- analytic existence step is introduced.
def WidthDissection (region : Pt R → Prop) (n : Nat) (w : R) : Prop :=
  0 < w ∧ ∃ pieces : List (Quad R), pieces.length=n ∧
  (∀ K ∈ pieces, K.strict ∧ LeastWidth K.hull w) ∧
  (∀ p : Pt R, region p ↔ ∃ K ∈ pieces, K.hull p) ∧
  pieces.Pairwise (fun K J => ∀ p : Pt R, ¬(K.interior p ∧ J.interior p))

def OriginalWidthStatement : Prop := ∀ a b c : Pt R, 0 < orient a b c →
  ∀ n : Nat, 3 ≤ n → ∃ w : R, WidthDissection (thull a b c) n w

-- A concrete width fan has exactly three genuine, equal-width pieces.
theorem width_fan_dissection (a b c : Pt R) (r t z w : R)
    (hr : 0 < r) (hr1 : r < 1) (ht : 0 < t) (htz : t < z) (hz1 : z < 1)
    (hv : 0 < orient a b c) (hw : 0 < w)
    (hA : LeastWidth (qhull a (lerp a b r) (starCenter a b c r z) (lerp c a t)) w)
    (hB : LeastWidth (qhull b (lerp b c (1-t)) (starCenter a b c r z) (lerp a b r)) w)
    (hC : LeastWidth (qhull c (lerp c a t) (starCenter a b c r z) (lerp b c (1-t))) w) :
    WidthDissection (thull a b c) 3 w := by
  let p := lerp a b r
  let q := lerp b c (1-t)
  let y := lerp c a t
  let o := starCenter a b c r z
  let K : Quad R := ⟨a,p,o,y⟩
  let J : Quad R := ⟨b,q,o,p⟩
  let I : Quad R := ⟨c,y,o,q⟩
  have hpart : partition3 a b c p q y o := star_partition a b c r t z hr hr1 ht htz hz1 hv
  refine ⟨hw,[K,J,I],rfl,?_,?_,?_⟩
  · intro W hm
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hm
    rcases hm with he|he|he
    · subst W; exact ⟨hpart.1,hA⟩
    · subst W; exact ⟨hpart.2.1,hB⟩
    · subst W; exact ⟨hpart.2.2.1,hC⟩
  · intro u
    have h := hpart.2.2.2.1 u
    rw [tin_hull a b c u hv, qin_hull a p o y u hpart.1,
      qin_hull b q o p u hpart.2.1, qin_hull c y o q u hpart.2.2.1] at h
    rw [h]; simp [K,J,I,Quad.hull]
  · simp only [List.pairwise_cons, List.mem_cons, List.not_mem_nil, or_false, List.Pairwise.nil, and_true]
    refine ⟨?_,?_⟩
    · intro W h u
      rcases h with he|he
      · subst W; exact (hpart.2.2.2.2 u).1
      · subst W; intro hh; exact (hpart.2.2.2.2 u).2.2 ⟨hh.2,hh.1⟩
    · refine ⟨?_,?_⟩
      · intro W h u
        subst W; exact (hpart.2.2.2.2 u).2.1
      · intro W h; exact False.elim h

end LeastWidthQuads142

#print axioms LeastWidthQuads142.width_mono
#print axioms LeastWidthQuads142.width_unique
#print axioms LeastWidthQuads142.projection_identity
#print axioms LeastWidthQuads142.square_abs_bound
#print axioms LeastWidthQuads142.perp_bound
#print axioms LeastWidthQuads142.det_projection
#print axioms LeastWidthQuads142.sorted_det_bound
#print axioms LeastWidthQuads142.triangle_vertices
#print axioms LeastWidthQuads142.triangle_projection_lower
#print axioms LeastWidthQuads142.dot_hull_range
#print axioms LeastWidthQuads142.triangle_width
#print axioms LeastWidthQuads142.dot_quad_range
#print axioms LeastWidthQuads142.band_embed
#print axioms LeastWidthQuads142.dot_scale
#print axioms LeastWidthQuads142.translated_projection
#print axioms LeastWidthQuads142.band_width
#print axioms LeastWidthQuads142.shallow_diagonal_bound
#print axioms LeastWidthQuads142.residual_height
#print axioms LeastWidthQuads142.strip_step
#print axioms LeastWidthQuads142.strip_value_unique
#print axioms LeastWidthQuads142.strip_noncollapse
#print axioms LeastWidthQuads142.tilted_strict
#print axioms LeastWidthQuads142.tilted_partition
#print axioms LeastWidthQuads142.star_center_inside
#print axioms LeastWidthQuads142.star_partition
#print axioms LeastWidthQuads142.lerp_comp_left
#print axioms LeastWidthQuads142.lerp_comp_right
#print axioms LeastWidthQuads142.star_affine
#print axioms LeastWidthQuads142.star_A_nested
#print axioms LeastWidthQuads142.star_B_nested
#print axioms LeastWidthQuads142.width_fan_dissection
