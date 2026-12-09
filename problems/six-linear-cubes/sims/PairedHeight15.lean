import Lean
namespace PairedHeight15
set_option maxHeartbeats 3000000

-- Literal six nonconstant paired linear forms (a,b,c nonzero).
def Rep (a b c N P Q R S T U : Int) : Prop := ∀ x : Int,
  (a*x+P)^3+(-a*x+Q)^3+(b*x+R)^3+(-b*x+S)^3+(c*x+T)^3+(-c*x+U)^3=N

theorem moments (a b c N P Q R S T U : Int) : Rep a b c N P Q R S T U ↔
    a^2*(P+Q)+b^2*(R+S)+c^2*(T+U)=0 ∧
    a*(P+Q)*(P-Q)+b*(R+S)*(R-S)+c*(T+U)*(T-U)=0 ∧
    4*N=(P+Q)^3+(R+S)^3+(T+U)^3+
      3*((P+Q)*(P-Q)^2+(R+S)*(R-S)^2+(T+U)*(T-U)^2) := by
  constructor
  · intro H
    have H0 := H 0
    have H1 := H 1
    have Hm1 := H (-1)
    refine ⟨?_,?_,?_⟩ <;> grind
  · rintro ⟨hL,hQ,hN⟩ x
    have H : 4*((a*x+P)^3+(-a*x+Q)^3+(b*x+R)^3+(-b*x+S)^3+(c*x+T)^3+(-c*x+U)^3) =
      12*x^2*(a^2*(P+Q)+b^2*(R+S)+c^2*(T+U))+
      12*x*(a*(P+Q)*(P-Q)+b*(R+S)*(R-S)+c*(T+U)*(T-U))+
      ((P+Q)^3+(R+S)^3+(T+U)^3+3*((P+Q)*(P-Q)^2+(R+S)*(R-S)^2+(T+U)*(T-U)^2)) := by
        clear hL hQ hN
        grind
    rw [hL,hQ,←hN] at H
    omega

-- The two-variable gauge equation over coprime coefficients.
theorem gauge (d e X Y:Int) (hc:d.gcd e=1) (hm:d*X+e*Y=0) :
    ∃ k:Int, X=e*k ∧ Y= -d*k := by
  by_cases he : e=0
  · subst e
    rw [Int.gcd_zero_right] at hc
    rcases Int.natAbs_eq_iff.mp hc with hd|hd
    · refine ⟨-Y,?_,?_⟩ <;> grind
    · refine ⟨Y,?_,?_⟩ <;> grind
  · have hdvd : e ∣ d*X := ⟨-Y,by grind⟩
    have hg : e.gcd d=1 := by rw [Int.gcd_comm]; exact hc
    have hX : e ∣ X := by
      have H := (Int.dvd_gcd_mul_iff_dvd_mul (k:=e) (n:=d) (m:=X)).mpr hdvd
      simpa [hg] using H
    obtain ⟨k,hk⟩ := hX
    refine ⟨k,hk,?_⟩
    apply Int.eq_of_mul_eq_mul_left he
    grind

-- Exact integral normal form for any common pair-sum divisor h.
theorem reduction (a b c h u v w U V W N : Int)
    (ha:a≠0) (hb:b≠0) (hc:c≠0) (hh:h≠0) (hv:v≠0) (hw:w≠0)
    (hL:a^2*u+b^2*v+c^2*w=0)
    (hQ:a*u*U+b*v*V+c*w*W=0)
    (hN:4*N=h^3*(u^3+v^3+w^3)+3*h*(u*U^2+v*V^2+w*W^2)) :
    ∃ g r s k : Int, 0<g ∧ g*r=b*v ∧ g*s=c*w ∧ r.gcd s=1 ∧
       a*V-b*U=s*k ∧ a*W-c*U= -r*k ∧
       4*a^2*N=h*(a^2*(u^3+v^3+w^3)*h^2+3*(v*s^2+w*r^2)*k^2) ∧
       g^2*(v*s^2+w*r^2)= -a^2*u*v*w := by
  let g : Int := Int.gcd (b*v) (c*w)
  let r := b*v/g
  let s := c*w/g
  have hgpos : 0 < (b*v).gcd (c*w) := Int.gcd_pos_of_ne_zero_left _ (Int.mul_ne_zero hb hv)
  have hg : 0<g := by dsimp [g]; omega
  have hgr : g∣b*v := Int.gcd_dvd_left _ _
  have hgs : g∣c*w := Int.gcd_dvd_right _ _
  have hr : g*r=b*v := Int.mul_ediv_cancel' hgr
  have hs : g*s=c*w := Int.mul_ediv_cancel' hgs
  have hcop : r.gcd s=1 := by
    dsimp [r,s]
    rw [Int.gcd_ediv hgr hgs]
    have hAbs : g.natAbs=(b*v).gcd (c*w) := by simp [g]
    rw [hAbs,Nat.div_self hgpos]
  have hm : r*(a*V-b*U)+s*(a*W-c*U)=0 := by
    apply Int.eq_of_mul_eq_mul_left (show g≠0 by omega)
    calc
      g*(r*(a*V-b*U)+s*(a*W-c*U)) = (g*r)*(a*V-b*U)+(g*s)*(a*W-c*U) := by grind
      _ = a*(a*u*U+b*v*V+c*w*W)-U*(a^2*u+b^2*v+c^2*w) := by
        rw [hr,hs]
        clear hL hQ hN
        grind (splits := 0)
      _ = g*0 := by rw [hQ,hL]; simp
  obtain ⟨k,hV,hW⟩ := gauge r s (a*V-b*U) (a*W-c*U) hcop hm
  have hA : a^2*(u*U^2+v*V^2+w*W^2)=v*(a*V-b*U)^2+w*(a*W-c*U)^2 := by
    calc
      _ = a^2*(u*U^2+v*V^2+w*W^2)-2*a*U*(a*u*U+b*v*V+c*w*W)+U^2*(a^2*u+b^2*v+c^2*w) := by rw [hQ,hL]; simp
      _ = _ := by clear hL hQ hN; grind (splits := 0)
  have hB : g^2*(v*s^2+w*r^2)= -a^2*u*v*w := by
    calc
      g^2*(v*s^2+w*r^2)=v*(g*s)^2+w*(g*r)^2 := by grind
      _ = v*w*(b^2*v+c^2*w) := by rw [hr,hs]; clear hL hQ hN; grind (splits := 0)
      _ = -a^2*u*v*w := by
        have H : b^2*v+c^2*w= -(a^2*u) := by omega
        rw [H]
        grind (splits := 0)
  refine ⟨g,r,s,k,hg,hr,hs,hcop,hV,hW,?_,hB⟩
  have hA' : a^2*(u*U^2+v*V^2+w*W^2)=(v*s^2+w*r^2)*k^2 := by
    rw [hA,hV,hW]
    grind (splits := 0)
  calc
    4*a^2*N = a^2*(4*N) := by grind (splits := 0)
    _ = a^2*(h^3*(u^3+v^3+w^3)+3*h*(u*U^2+v*V^2+w*W^2)) := by rw [hN]
    _ = h*(a^2*(u^3+v^3+w^3)*h^2+3*(a^2*(u*U^2+v*V^2+w*W^2))) := by grind (splits := 0)
    _ = _ := by rw [hA']; grind (splits := 0)

-- Every exceptional representation has nonzero cubic coefficient and h | 4N.
theorem gcd_divisor_and_cubic (h u v w U V W N : Int)
    (hN:4*N=h^3*(u^3+v^3+w^3)+3*h*(u*U^2+v*V^2+w*W^2))
    (hex:N%9=4 ∨ N%9=5) : h∣4*N ∧ u^3+v^3+w^3≠0 := by
  constructor
  · refine ⟨h^2*(u^3+v^3+w^3)+3*(u*U^2+v*V^2+w*W^2),?_⟩
    grind
  · intro H
    rw [H] at hN
    have h3 : 3∣4*N := ⟨h*(u*U^2+v*V^2+w*W^2),by grind⟩
    omega

-- Exact equivalence in the (1,6,9) direction, given normalized sums and gauge.
theorem direction169 (N h d e g r s k U V W : Int)
    ( _hh:h≠0) (hD:g*r=6*d) (hE:g*s=9*e) (hg:0<g)
    (hv:V-6*U=s*k) (hw:W-9*U= -r*k)
    (hN:4*N=h^3*(d^3+e^3-(36*d+81*e)^3)+3*h*(-(36*d+81*e)*U^2+d*V^2+e*W^2)) :
    4*g^2*N=h*(g^2*h^2*(d^3+e^3-(36*d+81*e)^3)+3*d*e*(36*d+81*e)*k^2) := by
  have hv' : V=6*U+s*k := by omega
  have hw' : W=9*U-r*k := by grind
  have hm : g*(6*d*s-9*e*r)=0 := by grind
  have hm' : 6*d*s-9*e*r=0 := by
    apply Int.eq_of_mul_eq_mul_left (show g≠0 by omega)
    grind
  have hB : g^2*(d*s^2+e*r^2)=d*e*(36*d+81*e) := by
    calc
      g^2*(d*s^2+e*r^2)=d*(g*s)^2+e*(g*r)^2 := by grind
      _ = _ := by rw [hD,hE]; grind
  have hQ : -(36*d+81*e)*U^2+d*V^2+e*W^2=(d*s^2+e*r^2)*k^2 := by
    rw [hv',hw']; grind
  rw [hQ] at hN
  grind

-- Binary cubic discriminant and exact homogeneous mod-17 certificate.
def disc (a b c d : Int) : Int := b^2*c^2-4*a*c^3-4*b^3*d-27*a^2*d^2+18*a*b*c*d

def discQuartic (x y : Int) : Int :=
  6377292*(x*x*x*x)-24795489393*(x*x*x*y)+2528600652*(x*x*y*y)-25509168*(x*y*y*y)-58753835008*(y*y*y*y)

theorem discriminant_identity (x y : Int) :
  disc (-46655*y) (-3*36^2*81*y+108*x) (-3*36*81^2*y+243*x) (-531440*y)=108*discQuartic x y := by
  unfold disc discQuartic
  grind

-- The residual check is homogeneous; exclude simultaneous divisibility before reducing.
theorem quartic_mod17 (x y : Int) (h : x%17≠0 ∨ y%17≠0) : discQuartic x y ≠ 0 := by
  have H : ∀ a b : Fin 17, (a.val≠0 ∨ b.val≠0) → discQuartic (Int.ofNat a.val) (Int.ofNat b.val) % 17 ≠ 0 := by decide
  let a : Fin 17 := ⟨(x%17).toNat, by omega⟩
  let b : Fin 17 := ⟨(y%17).toNat, by omega⟩
  have ha : Int.ofNat a.val=x%17 := by dsimp [a]; omega
  have hb : Int.ofNat b.val=y%17 := by dsimp [b]; omega
  have h' : a.val≠0 ∨ b.val≠0 := by
    rcases h with hx|hy
    · left; intro H0; apply hx; rw [←ha,H0]; rfl
    · right; intro H0; apply hy; rw [←hb,H0]; rfl
  have H' := H a b h'
  rw [ha,hb] at H'
  intro hx
  apply H'
  have hx' : discQuartic x y % 17 = 0 := by simp [hx]
  -- Reduction of a polynomial in two residues.
  unfold discQuartic at *
  simp only [Int.add_emod,Int.sub_emod,Int.mul_emod,Int.emod_emod] at hx' ⊢
  exact hx'

theorem quartic_primitive (x y : Int) (h : x.gcd y=1) : discQuartic x y≠0 := by
  apply quartic_mod17
  by_cases hx : x%17=0
  · right; intro hy
    have H := (Int.gcd_eq_one_iff.mp h) 17 (Int.dvd_iff_emod_eq_zero.mpr hx) (Int.dvd_iff_emod_eq_zero.mpr hy)
    exact (by decide : ¬ (17:Int)∣1) H
  · exact Or.inl hx

-- The one-zero-pair degeneracy is incompatible with exceptional targets.
theorem cube_residue (x : Int) : x^3%9=0 ∨ x^3%9=1 ∨ x^3%9=8 := by
  have hx : x^3 = (x*x)*x := by grind
  rw [hx,Int.mul_emod,Int.mul_emod x x 9]
  have h : x%9=0 ∨ x%9=1 ∨ x%9=2 ∨ x%9=3 ∨ x%9=4 ∨ x%9=5 ∨ x%9=6 ∨ x%9=7 ∨ x%9=8 := by omega
  rcases h with h|h|h|h|h|h|h|h|h <;> rw [h] <;> decide

theorem sixth_residue (x : Int) : x^6%9=0 ∨ x^6%9=1 := by
  have hx : x^6=x^3*x^3 := by grind
  rw [hx,Int.mul_emod]
  rcases cube_residue x with h|h|h <;> rw [h] <;> decide

theorem degenerate_excluded (b c t N : Int) (hN:4*N=t^3*(c^6-b^6)) :
  ¬ (N%9=4 ∨ N%9=5) := by
  have h := congrArg (fun x : Int => x%9) hN
  change (4*N)%9=(t^3*(c^6-b^6))%9 at h
  rw [Int.mul_emod 4 N 9,Int.mul_emod (t^3) (c^6-b^6) 9,Int.sub_emod (c^6) (b^6) 9] at h
  intro hn
  rcases hn with hn|hn <;> rcases cube_residue t with ht|ht|ht <;> rcases sixth_residue c with hc|hc <;> rcases sixth_residue b with hb|hb <;> rw [hn,ht,hc,hb] at h <;> omega

theorem zero_pair_excluded (b c D E V W N : Int) (hb:b≠0) (hc:c≠0)
    (hL:b^2*D+c^2*E=0) (hQ:b*D*V+c*E*W=0)
    (hN:4*N=D^3+E^3+3*(D*V^2+E*W^2)) : ¬(N%9=4 ∨ N%9=5) := by
  have hW : D*V^2+E*W^2=0 := by
    by_cases hD : D=0
    · have hzero : c^2*E=0 := by rw [hD] at hL; simp at hL; exact hL
      have hE : E=0 := (Int.mul_eq_zero.mp hzero).resolve_left (Int.pow_ne_zero hc)
      rw [hD,hE]; simp
    · apply Int.eq_of_mul_eq_mul_left (show b^2*D≠0 by exact Int.mul_ne_zero (Int.pow_ne_zero hb) hD)
      have H : b*D*V= -(c*E*W) := by omega
      calc
        b^2*D*(D*V^2+E*W^2) = (b*D*V)^2+b^2*D*E*W^2 := by grind
        _ = (c*E*W)^2+b^2*D*E*W^2 := by rw [H]; grind
        _ = E*W^2*(b^2*D+c^2*E) := by grind
        _ = b^2*D*0 := by rw [hL]; simp
  let g : Int := b.gcd c
  let b' := b/g
  let c' := c/g
  have hgpos : 0 < b.gcd c := Int.gcd_pos_of_ne_zero_left c hb
  have hg : 0<g := by dsimp [g]; omega
  have hgb : g∣b := Int.gcd_dvd_left _ _
  have hgc : g∣c := Int.gcd_dvd_right _ _
  have hb' : g*b'=b := Int.mul_ediv_cancel' hgb
  have hc' : g*c'=c := Int.mul_ediv_cancel' hgc
  have hcop : b'.gcd c'=1 := by
    dsimp [b',c']
    rw [Int.gcd_ediv hgb hgc]
    have hAbs : g.natAbs=b.gcd c := by simp [g]
    rw [hAbs,Nat.div_self hgpos]
  have hL' : b'^2*D+c'^2*E=0 := by
    apply Int.eq_of_mul_eq_mul_left (show g^2≠0 by exact Int.pow_ne_zero (by omega))
    calc
      g^2*(b'^2*D+c'^2*E)=(g*b')^2*D+(g*c')^2*E := by grind
      _ = g^2*0 := by rw [hb',hc',hL]; simp
  have hcop' : (b'^2).gcd (c'^2)=1 := Int.gcd_pow_left_of_gcd_eq_one (Int.gcd_pow_right_of_gcd_eq_one hcop)
  obtain ⟨t,hD,hE⟩ := gauge (b'^2) (c'^2) D E hcop' hL'
  apply degenerate_excluded b' c' t N
  rw [hW,hD,hE] at hN
  grind

-- Literal polynomial input implies every pair sum is nonzero at exceptional targets.
theorem exceptional_nonzero (a b c N P Q R S T U:Int) (ha:a≠0) (hb:b≠0) (hc:c≠0)
    (hex:N%9=4 ∨ N%9=5) (H:Rep a b c N P Q R S T U) :
    P+Q≠0 ∧ R+S≠0 ∧ T+U≠0 := by
  obtain ⟨hL,hQ,hN⟩ := (moments a b c N P Q R S T U).mp H
  refine ⟨?_,?_,?_⟩
  · intro h; exact zero_pair_excluded b c (R+S) (T+U) (R-S) (T-U) N hb hc (by grind) (by grind) (by grind) hex
  · intro h; exact zero_pair_excluded a c (P+Q) (T+U) (P-Q) (T-U) N ha hc (by grind) (by grind) (by grind) hex
  · intro h; exact zero_pair_excluded a b (P+Q) (R+S) (P-Q) (R-S) N ha hb (by grind) (by grind) (by grind) hex

-- Full existential bridge including the primitive pair-sum gcd, not an assumption.
theorem exceptional_normal_form (a b c N P Q R S T U:Int) (ha:a≠0) (hb:b≠0) (hc:c≠0)
    (hex:N%9=4 ∨ N%9=5) (H:Rep a b c N P Q R S T U) :
    ∃ h u v w g r s k : Int, 0<h ∧ h∣4*N ∧
      P+Q=h*u ∧ R+S=h*v ∧ T+U=h*w ∧ u≠0 ∧ v≠0 ∧ w≠0 ∧
      (u.gcd v : Int).gcd w=1 ∧ a^2*u+b^2*v+c^2*w=0 ∧ u^3+v^3+w^3≠0 ∧
      0<g ∧ g*r=b*v ∧ g*s=c*w ∧ r.gcd s=1 ∧
      a*(R-S)-b*(P-Q)=s*k ∧ a*(T-U)-c*(P-Q)= -r*k ∧
      4*a^2*N=h*(a^2*(u^3+v^3+w^3)*h^2+3*(v*s^2+w*r^2)*k^2) ∧
      g^2*(v*s^2+w*r^2)= -a^2*u*v*w := by
  obtain ⟨hP,hR,hT⟩ := exceptional_nonzero a b c N P Q R S T U ha hb hc hex H
  obtain ⟨hL,hQ,hN⟩ := (moments a b c N P Q R S T U).mp H
  let h : Int := ((↑((P+Q).gcd (R+S)):Int)).gcd (T+U)
  let u := (P+Q)/h
  let v := (R+S)/h
  let w := (T+U)/h
  have hgpos : 0 < ((↑((P+Q).gcd (R+S)):Int)).gcd (T+U) := Int.gcd_pos_of_ne_zero_right _ hT
  have hh : 0<h := by dsimp [h]; omega
  have hd : h∣(↑((P+Q).gcd (R+S)):Int) := Int.gcd_dvd_left _ _
  have hu : h∣P+Q := Int.dvd_trans hd (Int.gcd_dvd_left _ _)
  have hv : h∣R+S := Int.dvd_trans hd (Int.gcd_dvd_right _ _)
  have hw : h∣T+U := Int.gcd_dvd_right _ _
  have hu' : h*u=P+Q := Int.mul_ediv_cancel' hu
  have hv' : h*v=R+S := Int.mul_ediv_cancel' hv
  have hw' : h*w=T+U := Int.mul_ediv_cancel' hw
  have hu0 : u≠0 := by intro H; apply hP; rw [←hu',H]; simp
  have hv0 : v≠0 := by intro H; apply hR; rw [←hv',H]; simp
  have hw0 : w≠0 := by intro H; apply hT; rw [←hw',H]; simp
  have hprim : (u.gcd v : Int).gcd w=1 := by
    dsimp [u,v,w]
    rw [Int.gcd_ediv hu hv]
    have hAbs : h.natAbs=((↑((P+Q).gcd (R+S)):Int)).gcd (T+U) := by simp [h]
    have hcast : ((P+Q).gcd (R+S) / h.natAbs : Nat) = (((↑((P+Q).gcd (R+S)):Int)) / h).natAbs := by
      rw [Int.natAbs_ediv_of_dvd hd]; simp
    have hpos : 0≤(↑((P+Q).gcd (R+S)):Int) / h := Int.ediv_nonneg (Int.natCast_nonneg _) (by omega)
    have hcast' : (↑(((P+Q).gcd (R+S)) / h.natAbs):Int) = ((↑((P+Q).gcd (R+S)):Int)) / h := by rw [hcast,Int.natAbs_of_nonneg hpos]
    rw [hcast',Int.gcd_ediv hd hw,hAbs,Nat.div_self hgpos]
  have hL' : a^2*u+b^2*v+c^2*w=0 := by
    apply Int.eq_of_mul_eq_mul_left (show h≠0 by omega)
    calc
      h*(a^2*u+b^2*v+c^2*w)=a^2*(h*u)+b^2*(h*v)+c^2*(h*w) := by grind
      _=h*0 := by rw [hu',hv',hw',hL]; simp
  have hQ' : a*u*(P-Q)+b*v*(R-S)+c*w*(T-U)=0 := by
    apply Int.eq_of_mul_eq_mul_left (show h≠0 by omega)
    calc
      h*(a*u*(P-Q)+b*v*(R-S)+c*w*(T-U))=a*(h*u)*(P-Q)+b*(h*v)*(R-S)+c*(h*w)*(T-U) := by grind
      _=h*0 := by rw [hu',hv',hw',hQ]; simp
  have hN' : 4*N=h^3*(u^3+v^3+w^3)+3*h*(u*(P-Q)^2+v*(R-S)^2+w*(T-U)^2) := by
    rw [hN,←hu',←hv',←hw']
    grind
  obtain ⟨hdN,hF⟩ := gcd_divisor_and_cubic h u v w (P-Q) (R-S) (T-U) N hN' hex
  obtain ⟨g,r,s,k,hg,hr,hs,hcop,hV,hW,hred,hB⟩ := reduction a b c h u v w (P-Q) (R-S) (T-U) N ha hb hc (by omega) hv0 hw0 hL' hQ' hN'
  exact ⟨h,u,v,w,g,r,s,k,hh,hdN,hu'.symm,hv'.symm,hw'.symm,hu0,hv0,hw0,hprim,hL',hF,hg,hr,hs,hcop,hV,hW,hred,hB⟩

#print axioms moments
#print axioms gauge
#print axioms reduction
#print axioms gcd_divisor_and_cubic
#print axioms direction169
#print axioms discriminant_identity
#print axioms quartic_mod17
#print axioms quartic_primitive
#print axioms zero_pair_excluded
#print axioms exceptional_nonzero
#print axioms exceptional_normal_form
end PairedHeight15
