import Std
import Std.Tactic
set_option maxHeartbeats 3000000
set_option maxRecDepth 20000
namespace HeisenbergExtension8

structure Pt (K : Type) where
  x : K
  y : K
  z : K

section UT
variable {K : Type} [Lean.Grind.Field K]
local notation "P" => Pt K

def zero : P := ⟨0,0,0⟩
def eX : P := ⟨1,0,0⟩
def eY : P := ⟨0,1,0⟩
def eZ : P := ⟨0,0,1⟩
def b : P := ⟨1,1,0⟩
def mul (u v : P) : P := ⟨u.x+v.x,u.y+v.y,u.z+v.z+u.x*v.y⟩
def neg (v : P) : P := ⟨-v.x,-v.y,-v.z+v.x*v.y⟩
def sq (v : P) : P := mul v v

theorem ext {u v : P} (hx : u.x=v.x) (hy : u.y=v.y) (hz : u.z=v.z) : u=v := by
  cases u; cases v; simp_all

theorem assoc (u v w : P) : mul (mul u v) w=mul u (mul v w) := by
  apply ext <;> simp only [mul] <;> grind

theorem zero_mul (v : P) : mul zero v=v := by
  apply ext <;> simp only [zero,mul] <;> grind

theorem mul_zero (v : P) : mul v zero=v := by
  apply ext <;> simp only [zero,mul] <;> grind

theorem neg_mul (v : P) : mul (neg v) v=zero := by
  apply ext <;> simp only [zero,mul,neg] <;> grind

theorem mul_neg (v : P) : mul v (neg v)=zero := by
  apply ext <;> simp only [zero,mul,neg] <;> grind

def central (v : P) : Prop := v.x=0 ∧ v.y=0

theorem central_iff (v : P) : central v ↔ ∀ w : P, mul v w=mul w v := by
  constructor
  · intro ⟨hx,hy⟩ w
    apply ext <;> simp only [mul,hx,hy] <;> grind
  · intro H
    have E := congrArg Pt.z (H eY)
    have D := congrArg Pt.z (H eX)
    simp only [mul,eY,eX] at E D
    constructor <;> grind

structure Sub (K : Type) [Lean.Grind.Field K] where
  mem : Pt K → Prop
  zero_mem : mem zero
  mul_mem : ∀ {u v}, mem u → mem v → mem (mul u v)
  neg_mem : ∀ {v}, mem v → mem (neg v)

structure Aut (K : Type) [Lean.Grind.Field K] where
  f : Pt K → Pt K
  injective : Function.Injective f
  surjective : Function.Surjective f
  mul_map : ∀ u v, f (mul u v)=mul (f u) (f v)

def Aut.id : Aut K := ⟨fun v=>v,fun _ _ H=>H,fun v=>⟨v,rfl⟩,fun _ _=>rfl⟩
def Aut.comp (A B : Aut K) : Aut K where
  f := A.f ∘ B.f
  injective := fun _ _ H=>B.injective (A.injective H)
  surjective := by
    intro v
    obtain ⟨w,rfl⟩ := A.surjective v
    obtain ⟨u,rfl⟩ := B.surjective w
    exact ⟨u,rfl⟩
  mul_map := by intro u v; simp only [Function.comp_apply,A.mul_map,B.mul_map]

noncomputable def Aut.inv (A : Aut K) : Aut K := by
  let g : P → P := fun v=>Classical.choose (A.surjective v)
  have hg : ∀ v, A.f (g v)=v := fun v=>Classical.choose_spec (A.surjective v)
  have hg' : ∀ v, g (A.f v)=v := fun v=>A.injective (hg (A.f v))
  refine ⟨g,by intro u v E; rw [←hg u,←hg v,E],fun v=>⟨A.f v,hg' v⟩,?_⟩
  intro u v
  apply A.injective
  rw [hg,A.mul_map,hg,hg]

theorem Aut.inv_apply (A : Aut K) (v : P) : A.inv.f (A.f v)=v :=
  A.injective (Classical.choose_spec (A.surjective (A.f v)))

theorem Aut.apply_inv (A : Aut K) (v : P) : A.f (A.inv.f v)=v := Classical.choose_spec (A.surjective v)

theorem Aut.zero_map (A : Aut K) : A.f zero=zero := by
  obtain ⟨v,H⟩ := A.surjective zero
  have E := A.mul_map zero v
  rw [zero_mul,H,mul_zero] at E
  exact E.symm

theorem Aut.central_map (A : Aut K) (v : P) : central (A.f v) ↔ central v := by
  rw [central_iff,central_iff]
  constructor
  · intro H w
    apply A.injective
    rw [A.mul_map,A.mul_map]
    exact H (A.f w)
  · intro H w
    obtain ⟨u,rfl⟩ := A.surjective w
    rw [←A.mul_map,←A.mul_map,H u]

theorem Aut.sq_map (A : Aut K) (v : P) : sq (A.f v)=A.f (sq v) := (A.mul_map v v).symm

theorem Aut.sq_zero_iff (A : Aut K) (v : P) : sq (A.f v)=zero ↔ sq v=zero := by
  constructor
  · intro H
    apply A.injective
    rw [←A.sq_map,A.zero_map]
    exact H
  · intro H
    rw [A.sq_map,H,A.zero_map]

def Same (H J : Sub K) : Prop := ∃ A : Aut K, ∀ v, H.mem v ↔ J.mem (A.f v)
def Le (H J : Sub K) : Prop := ∃ A : Aut K, ∀ v, H.mem v → J.mem (A.f v)

theorem le_refl (H : Sub K) : Le H H := ⟨Aut.id,fun _ H=>H⟩
theorem le_trans {H J L : Sub K} (E : Le H J) (D : Le J L) : Le H L := by
  obtain ⟨A,HA⟩ := E
  obtain ⟨B,HB⟩ := D
  exact ⟨B.comp A,fun v Hv=>HB (A.f v) (HA v Hv)⟩

theorem same_refl (H : Sub K) : Same H H := ⟨Aut.id,fun _=>Iff.rfl⟩
theorem same_symm {H J : Sub K} (E : Same H J) : Same J H := by
  obtain ⟨A,HA⟩ := E
  refine ⟨A.inv,?_⟩
  intro v
  have E := HA (A.inv.f v)
  rw [A.apply_inv] at E
  exact E.symm

theorem same_trans {H J L : Sub K} (E : Same H J) (D : Same J L) : Same H L := by
  obtain ⟨A,HA⟩ := E
  obtain ⟨B,HB⟩ := D
  exact ⟨B.comp A,fun v=>(HA v).trans (HB (A.f v))⟩

theorem same_le {H J : Sub K} (E : Same H J) : Le H J := by
  obtain ⟨A,HA⟩ := E
  exact ⟨A,fun v=>(HA v).mp⟩

def orbitSetoid (K : Type) [Lean.Grind.Field K] : Setoid (Sub K) := ⟨Same,⟨same_refl,same_symm,same_trans⟩⟩
abbrev Orbit (K : Type) [Lean.Grind.Field K] := Quotient (orbitSetoid K)
def cls (H : Sub K) : Orbit K := Quotient.mk _ H

def OrbitLe : Orbit K → Orbit K → Prop := Quotient.lift₂ Le (by
  intro A B A' B' HA HB
  apply propext
  constructor
  · intro E
    exact le_trans (same_le (same_symm HA)) (le_trans E (same_le HB))
  · intro E
    exact le_trans (same_le HA) (le_trans E (same_le (same_symm HB))))

def IsJoin (H J L : Orbit K) : Prop := OrbitLe H L ∧ OrbitLe J L ∧ ∀ M, OrbitLe H M → OrbitLe J M → OrbitLe L M

-- A uniform direct witness in every field of characteristic two with >2 elements.
def bit (x : K) : Prop := x=0 ∨ x=1

theorem char2_double (h2 : (1:K)+1=0) (x : K) : x+x=0 := by grind

theorem char2_neg (h2 : (1:K)+1=0) (x : K) : -x=x := by
  have := char2_double h2 x
  grind

theorem square_formula (h2 : (1:K)+1=0) (v : P) : sq v=⟨0,0,v.x*v.y⟩ := by
  apply ext <;> simp only [sq,mul] <;> grind [char2_double h2]

theorem bit_add (h2 : (1:K)+1=0) {x y : K} (hx : bit x) (hy : bit y) : bit (x+y) := by
  unfold bit at *
  rcases hx with hx|hx <;> rcases hy with hy|hy <;> grind

theorem bit_mul {x y : K} (hx : bit x) (hy : bit y) : bit (x*y) := by
  unfold bit at *
  rcases hx with hx|hx <;> rcases hy with hy|hy <;> grind

def A (h2 : (1:K)+1=0) : Sub K where
  mem := fun v=>v=zero ∨ v=eX
  zero_mem := Or.inl rfl
  mul_mem := by
    intro u v Hu Hv
    rcases Hu with rfl|rfl <;> rcases Hv with rfl|rfl
    · exact Or.inl (zero_mul _)
    · exact Or.inr (zero_mul _)
    · exact Or.inr (mul_zero _)
    · exact Or.inl (by apply ext <;> simp only [mul,eX,zero] <;> grind)
  neg_mem := by
    intro v Hv
    rcases Hv with rfl|rfl
    · exact Or.inl (by apply ext <;> simp only [neg,zero] <;> grind)
    · exact Or.inr (by apply ext <;> simp only [neg,eX] <;> grind)

def B (h2 : (1:K)+1=0) : Sub K where
  mem := fun v=>v.x=v.y ∧ bit v.x ∧ bit v.z
  zero_mem := ⟨rfl,Or.inl rfl,Or.inl rfl⟩
  mul_mem := by
    intro u v Hu Hv
    obtain ⟨Huy,Hux,Huz⟩ := Hu
    obtain ⟨Hvy,Hvx,Hvz⟩ := Hv
    refine ⟨by simp only [mul,Huy,Hvy],bit_add h2 Hux Hvx,?_⟩
    exact bit_add h2 (bit_add h2 Huz Hvz) (bit_mul Hux (Hvy ▸ Hvx))
  neg_mem := by
    intro v Hv
    obtain ⟨Hxy,Hx,Hz⟩ := Hv
    refine ⟨by simp only [neg,Hxy],?_,?_⟩
    · change bit (-v.x); rw [char2_neg h2]; exact Hx
    · change bit (-v.z+v.x*v.y)
      rw [char2_neg h2]
      exact bit_add h2 Hz (bit_mul Hx (Hxy ▸ Hx))

def C (h2 : (1:K)+1=0) : Sub K where
  mem := fun v=>bit v.x ∧ bit v.y ∧ bit v.z
  zero_mem := ⟨Or.inl rfl,Or.inl rfl,Or.inl rfl⟩
  mul_mem := by
    intro u v Hu Hv
    exact ⟨bit_add h2 Hu.1 Hv.1,bit_add h2 Hu.2.1 Hv.2.1,
      bit_add h2 (bit_add h2 Hu.2.2 Hv.2.2) (bit_mul Hu.1 Hv.2.1)⟩
  neg_mem := by
    intro v Hv
    change bit (-v.x) ∧ bit (-v.y) ∧ bit (-v.z+v.x*v.y)
    rw [char2_neg h2,char2_neg h2,char2_neg h2]
    exact ⟨Hv.1,Hv.2.1,bit_add h2 Hv.2.2 (bit_mul Hv.1 Hv.2.1)⟩

-- All central fibres over the F2-plane span((a,0),(1,1)).
def D (h2 : (1:K)+1=0) (a : K) : Sub K where
  mem := fun v=>∃ s t : K, bit s ∧ bit t ∧ v.x=s*a+t ∧ v.y=t
  zero_mem := ⟨0,0,Or.inl rfl,Or.inl rfl,by simp only [zero]; grind,rfl⟩
  mul_mem := by
    intro u v Hu Hv
    obtain ⟨s,t,Hs,Ht,Hx,Hy⟩ := Hu
    obtain ⟨r,w,Hr,Hw,Gx,Gy⟩ := Hv
    exact ⟨s+r,t+w,bit_add h2 Hs Hr,bit_add h2 Ht Hw,by simp only [mul,Hx,Gx]; grind,by simp only [mul,Hy,Gy]⟩
  neg_mem := by
    intro v Hv
    obtain ⟨s,t,Hs,Ht,Hx,Hy⟩ := Hv
    exact ⟨s,t,Hs,Ht,by simp only [neg,char2_neg h2,Hx],by simp only [neg,char2_neg h2,Hy]⟩

def scaleX (a : K) (ha : a≠0) : Aut K where
  f := fun v=>⟨a*v.x,v.y,a*v.z⟩
  injective := by
    intro u v E
    have Ex := congrArg Pt.x E
    have Ey := congrArg Pt.y E
    have Ez := congrArg Pt.z E
    have h := Lean.Grind.Field.mul_inv_cancel ha
    apply ext <;> grind
  surjective := by
    intro v
    refine ⟨⟨a⁻¹*v.x,v.y,a⁻¹*v.z⟩,?_⟩
    have h := Lean.Grind.Field.mul_inv_cancel ha
    apply ext <;> grind
  mul_map := by
    intro u v
    apply ext <;> simp only [mul] <;> grind

theorem A_le_C (h2 : (1:K)+1=0) : Le (A h2) (C h2) := by
  refine ⟨Aut.id,?_⟩
  intro v Hv
  rcases Hv with rfl|rfl
  · exact (C h2).zero_mem
  · exact ⟨Or.inr rfl,Or.inl rfl,Or.inl rfl⟩

theorem B_le_C (h2 : (1:K)+1=0) : Le (B h2) (C h2) := by
  refine ⟨Aut.id,?_⟩
  intro v Hv
  obtain ⟨Hxy,Hx,Hz⟩ := Hv
  exact ⟨Hx,Hxy ▸ Hx,Hz⟩

theorem A_le_D (h2 : (1:K)+1=0) (a : K) (ha : a≠0) : Le (A h2) (D h2 a) := by
  refine ⟨scaleX a ha,?_⟩
  intro v Hv
  rcases Hv with rfl|rfl
  · refine ⟨0,0,Or.inl rfl,Or.inl rfl,?_,rfl⟩
    simp only [scaleX,zero]; grind
  · refine ⟨1,0,Or.inr rfl,Or.inl rfl,?_,rfl⟩
    simp only [scaleX,eX]; grind

theorem B_le_D (h2 : (1:K)+1=0) (a : K) : Le (B h2) (D h2 a) := by
  refine ⟨Aut.id,?_⟩
  intro v Hv
  obtain ⟨Hxy,Hx,Hz⟩ := Hv
  refine ⟨0,v.x,Or.inl rfl,Hx,?_,Hxy.symm⟩
  change v.x=0*a+v.x
  grind


theorem D_invol_proj (h2 : (1:K)+1=0) (a : K) (ha : a≠0) (ha1 : a≠1)
    {v : P} (Hv : (D h2 a).mem v) (Hn : ¬central v) (Hs : sq v=zero) : v.x=a ∧ v.y=0 := by
  obtain ⟨s,t,Hs0,Ht0,Hx,Hy⟩ := Hv
  have Hp : v.x*v.y=0 := congrArg Pt.z ((square_formula h2 v).symm.trans Hs)
  unfold bit at Hs0 Ht0
  simp only [central] at Hn
  rcases Hs0 with hs|hs <;> rcases Ht0 with ht|ht <;> grind

theorem D_inv_product_central (h2 : (1:K)+1=0) (a : K) (ha : a≠0) (ha1 : a≠1)
    {u v : P} (Hu : (D h2 a).mem u) (Hv : (D h2 a).mem v)
    (Hnu : ¬central u) (Hnv : ¬central v) (Hsu : sq u=zero) (Hsv : sq v=zero) : central (mul u v) := by
  obtain ⟨Hx,Hy⟩ := D_invol_proj h2 a ha ha1 Hu Hnu Hsu
  obtain ⟨Gx,Gy⟩ := D_invol_proj h2 a ha ha1 Hv Hnv Hsv
  simp only [central,mul,Hx,Hy,Gx,Gy]
  grind [char2_double h2]

theorem not_C_le_D (h2 : (1:K)+1=0) (a : K) (ha : a≠0) (ha1 : a≠1) : ¬ Le (C h2) (D h2 a) := by
  rintro ⟨F,HF⟩
  have XC : (C h2).mem eX := ⟨Or.inr rfl,Or.inl rfl,Or.inl rfl⟩
  have YC : (C h2).mem eY := ⟨Or.inl rfl,Or.inr rfl,Or.inl rfl⟩
  have Xn : ¬ central (eX : P) := by simp only [central,eX]; grind
  have Yn : ¬ central (eY : P) := by simp only [central,eY]; grind
  have Xs : sq (eX : P)=zero := by rw [square_formula h2]; apply ext <;> simp only [eX,zero] <;> grind
  have Ys : sq (eY : P)=zero := by rw [square_formula h2]; apply ext <;> simp only [eY,zero] <;> grind
  have E := D_inv_product_central h2 a ha ha1 (HF eX XC) (HF eY YC)
      (fun H=>Xn ((F.central_map eX).mp H)) (fun H=>Yn ((F.central_map eY).mp H))
      ((F.sq_zero_iff eX).mpr Xs) ((F.sq_zero_iff eY).mpr Ys)
  rw [←F.mul_map] at E
  have H := (F.central_map (mul eX eY)).mp E
  simp only [central,mul,eX,eY] at H
  grind

theorem C_generated (h2 : (1:K)+1=0) (M : P→Prop) (Mzero : M zero)
    (Mmul : ∀ {u v}, M u→M v→M (mul u v)) (u v : P)
    (uC : (C h2).mem u) (vC : (C h2).mem v) (Mu : M u) (Mv : M v)
    (uNC : ¬central u) (usq : sq u=zero) (vsq : sq v≠zero) :
    ∀ w, (C h2).mem w→M w := by
  obtain ⟨ux,uy,uz⟩ := uC
  obtain ⟨vx,vy,vz⟩ := vC
  have vp : v.x*v.y≠0 := by
    intro H; apply vsq
    rw [square_formula h2,H]; rfl
  have up : u.x*u.y=0 := congrArg Pt.z ((square_formula h2 u).symm.trans usq)
  have vxy : v.x=1 ∧ v.y=1 := by
    unfold bit at vx vy
    rcases vx with vx|vx <;> rcases vy with vy|vy <;> grind
  have uxy : (u.x=1 ∧ u.y=0) ∨ (u.x=0 ∧ u.y=1) := by
    unfold bit at ux uy
    simp only [central] at uNC
    rcases ux with ux|ux <;> rcases uy with uy|uy <;> grind
  have Mz : M eZ := by
    have H : M (sq v) := Mmul Mv Mv
    rw [square_formula h2,vxy.1,vxy.2] at H
    have E : (⟨0,0,1*1⟩ : P)=eZ := by apply ext <;> simp only [eZ] <;> grind
    rwa [E] at H
  have strip (w : P) (Hw : M w) (Hz : bit w.z) : M (⟨w.x,w.y,0⟩ : P) := by
    rcases Hz with Hz|Hz
    · have E : (⟨w.x,w.y,0⟩ : P)=w := ext rfl rfl Hz.symm
      rwa [E]
    · have E : mul w eZ=(⟨w.x,w.y,0⟩ : P) := by
        apply ext <;> simp only [mul,eZ,Hz] <;> grind
      rw [←E]; exact Mmul Hw Mz
  have Mb : M b := by
    have H := strip v Mv vz
    rwa [vxy.1,vxy.2] at H
  have Mxy : M eX ∧ M eY := by
    have H := strip u Mu uz
    rcases uxy with ⟨hx,hy⟩|⟨hx,hy⟩
    · rw [hx,hy] at H
      have E : mul b eX=(eY : P) := by apply ext <;> simp only [mul,b,eX,eY] <;> grind
      exact ⟨H,E ▸ Mmul Mb H⟩
    · rw [hx,hy] at H
      have E : mul eY b=(eX : P) := by apply ext <;> simp only [mul,b,eX,eY] <;> grind
      exact ⟨E ▸ Mmul H Mb,H⟩
  intro w Hw
  obtain ⟨wx,wy,wz⟩ := Hw
  have mx : M (⟨w.x,0,0⟩ : P) := by
    rcases wx with H|H <;> rw [H]
    · exact Mzero
    · exact Mxy.1
  have my : M (⟨0,w.y,0⟩ : P) := by
    rcases wy with H|H <;> rw [H]
    · exact Mzero
    · exact Mxy.2
  have mz : M (⟨0,0,w.z⟩ : P) := by
    rcases wz with H|H <;> rw [H]
    · exact Mzero
    · exact Mz
  have E : mul (mul (⟨0,w.y,0⟩ : P) ⟨w.x,0,0⟩) ⟨0,0,w.z⟩=w := by
    apply ext <;> simp only [mul] <;> grind
  rw [←E]
  exact Mmul (Mmul my mx) mz

theorem between (h2 : (1:K)+1=0) (J : Sub K)
    (hA : Le (A h2) J) (hB : Le (B h2) J) (hC : Le J (C h2)) : Le (C h2) J := by
  obtain ⟨F,HF⟩ := hA
  obtain ⟨G,HG⟩ := hB
  obtain ⟨U,HU⟩ := hC
  let M : P→Prop := fun w=>∃ v, J.mem v ∧ U.f v=w
  have M0 : M zero := ⟨zero,J.zero_mem,U.zero_map⟩
  have MM : ∀ {u v}, M u→M v→M (mul u v) := by
    intro u v Hu Hv
    obtain ⟨u',Hu',rfl⟩ := Hu
    obtain ⟨v',Hv',rfl⟩ := Hv
    exact ⟨mul u' v',J.mul_mem Hu' Hv',U.mul_map _ _⟩
  have XJ : J.mem (F.f eX) := HF eX (Or.inr rfl)
  have BJ : J.mem (G.f b) := HG b ⟨rfl,Or.inr rfl,Or.inl rfl⟩
  have MX : M (U.f (F.f eX)) := ⟨_,XJ,rfl⟩
  have MB : M (U.f (G.f b)) := ⟨_,BJ,rfl⟩
  have Xn : ¬ central (eX : P) := by simp only [central,eX]; grind
  have Xs : sq (eX : P)=zero := by rw [square_formula h2]; apply ext <;> simp only [eX,zero] <;> grind
  have Bs : sq (b : P)≠zero := by
    rw [square_formula h2]
    intro H
    have E := congrArg Pt.z H
    simp only [b,zero] at E
    grind
  have Xn' : ¬ central (U.f (F.f eX)) := fun H=>Xn ((F.central_map eX).mp ((U.central_map _).mp H))
  have Xs' : sq (U.f (F.f eX))=zero := (U.sq_zero_iff _).mpr ((F.sq_zero_iff _).mpr Xs)
  have Bs' : sq (U.f (G.f b))≠zero := fun H=>Bs ((G.sq_zero_iff _).mp ((U.sq_zero_iff _).mp H))
  have E := C_generated h2 M M0 MM _ _ (HU _ XJ) (HU _ BJ) MX MB Xn' Xs' Bs'
  refine ⟨U.inv,?_⟩
  intro w Hw
  obtain ⟨v,Hv,He⟩ := E w Hw
  rw [←He,U.inv_apply]
  exact Hv

-- Literal orbit quotient, with no restriction on the automorphisms or subgroups.
theorem char2_no_join (h2 : (1:K)+1=0) (a : K) (ha : a≠0) (ha1 : a≠1) :
    ¬ ∃ J : Orbit K, IsJoin (cls (A h2)) (cls (B h2)) J := by
  rintro ⟨J,H⟩
  induction J using Quotient.inductionOn with
  | _ J =>
    have hJC : Le J (C h2) := H.2.2 (cls (C h2)) (A_le_C h2) (B_le_C h2)
    have hJD : Le J (D h2 a) := H.2.2 (cls (D h2 a)) (A_le_D h2 a ha) (B_le_D h2 a)
    exact not_C_le_D h2 a ha ha1 (le_trans (between h2 J H.1 H.2.1 hJC) hJD)

#print axioms char2_no_join
end UT
end HeisenbergExtension8

namespace HeisenbergExtension8.Quadratic

-- The exact F_p dimensions of the horizontal and central spaces.
def hor (a : Fin 13) : Nat :=
  if a.val < 3 then 0 else if a.val < 6 then 1 else if a.val < 9 then 2 else
  if a.val < 11 then 3 else if a.val = 11 then 4 else 5

def rank (a : Fin 13) : Nat :=
  if hor a < 3 then hor a else hor a - 1

def cent (a : Fin 13) : Nat :=
  if a.val < 9 then a.val % 3 else if a.val = 9 then 1 else 2

def le (a b : Fin 13) : Prop := (hor a = hor b ∨ rank a < rank b) ∧ cent a ≤ cent b
instance (a b : Fin 13) : Decidable (le a b) := inferInstanceAs (Decidable ((hor a = hor b ∨ rank a < rank b) ∧ cent a ≤ cent b))

def glb (a b : Fin 13) : Fin 13 :=
  ((List.finRange 13).find? fun m => decide (le m a ∧ le m b) &&
    (List.finRange 13).all (fun n => decide (le n a ∧ le n b → le n m))).getD 0

def lub (a b : Fin 13) : Fin 13 :=
  ((List.finRange 13).find? fun m => decide (le a m ∧ le b m) &&
    (List.finRange 13).all (fun n => decide (le a n ∧ le b n → le m n))).getD 0

def meetLaw (a b m : Fin 13) : Prop := le m a ∧ le m b ∧ ∀ n, le n a → le n b → le n m
instance (a b m : Fin 13) : Decidable (meetLaw a b m) := inferInstanceAs (Decidable (le m a ∧ le m b ∧ ∀ n, le n a → le n b → le n m))
def joinLaw (a b m : Fin 13) : Prop := le a m ∧ le b m ∧ ∀ n, le a n → le b n → le m n
instance (a b m : Fin 13) : Decidable (joinLaw a b m) := inferInstanceAs (Decidable (le a m ∧ le b m ∧ ∀ n, le a n → le b n → le m n))

-- All ordered pairs, checked by ordinary kernel reduction.
theorem quadratic_lattice : ∀ a b, meetLaw a b (glb a b) ∧ joinLaw a b (lub a b) := by decide +kernel

theorem quadratic_not_modular : ∃ a b c : Fin 13, le a c ∧ lub a (glb b c) ≠ glb (lub a b) c := by
  refine ⟨6,9,8,?_⟩
  decide +kernel

theorem quadratic_order : (∀ a, le a a) ∧ (∀ a b c, le a b → le b c → le a c) ∧ (∀ a b, le a b → le b a → a=b) := by decide +kernel

#print axioms quadratic_lattice
#print axioms quadratic_not_modular
#print axioms quadratic_order

end HeisenbergExtension8.Quadratic

namespace HeisenbergExtension8.Count

def geo (p : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => 1+p*geo p n

theorem geo_large (p : Nat) (hp : 3≤p) (n : Nat) (hn : 2≤n) : n+1 < geo p n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : n=1
    · subst n; simp only [geo]; omega
    · have h2 : 2≤n := by omega
      have H := ih h2
      have E := Nat.mul_le_mul_right (geo p n) hp
      simp only [geo]
      omega

#print axioms geo_large
end HeisenbergExtension8.Count
