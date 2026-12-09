import Std
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

/-! Grade-local Hutton operations, with both one-sided scalar cut conditions.
The carrier is an arbitrary complete dense bounded linear chain; the two
ramp properties are proved explicitly for the real interval in the manuscript.
The construction uses actual profiles and actual order suprema, not a finite
surrogate. No external axioms or Mathlib. -/
namespace HuttonLocal82
open Std Classical
noncomputable section
universe u
variable {V : Type u} [LE V] [LT V] [IsLinearOrder V] [LawfulOrderLT V]

structure Chain (V : Type u) [LE V] [LT V] where
  bot : V
  top : V
  bot_le : forall x : V, bot <= x
  le_top : forall x : V, x <= top
  nontrivial : bot < top
  dense : forall {x y : V}, x < y -> Exists fun t => x < t /\ t < y
  complete : forall P : V -> Prop, Exists fun s : V =>
    (forall x, P x -> x <= s) /\ (forall t, (forall x, P x -> x <= t) -> s <= t)

variable (C : Chain V)

def Chain.sup (P : V -> Prop) : V := Classical.choose (C.complete P)

theorem Chain.le_sup {P : V -> Prop} {x : V} (hx : P x) : x <= C.sup P :=
  (Classical.choose_spec (C.complete P)).1 x hx

theorem Chain.sup_le {P : V -> Prop} {x : V} (hx : forall y, P y -> y <= x) :
    C.sup P <= x := (Classical.choose_spec (C.complete P)).2 x hx

theorem Chain.lt_sup_witness {P : V -> Prop} {x : V} (h : x < C.sup P) :
    Exists fun y => P y /\ x < y := by
  by_cases hn : Exists fun y => P y /\ x<y
  . exact hn
  . exfalso
    have hb : forall y, P y -> y <= x := by
      intro y hy
      apply Std.not_lt.mp
      intro hlt
      exact hn ⟨y,hy,hlt⟩
    exact (Std.not_lt.mpr (C.sup_le hb)) h

theorem Chain.sup_congr {P Q : V -> Prop} (h : forall x, P x <-> Q x) :
    C.sup P = C.sup Q := by
  apply le_antisymm
  . exact C.sup_le fun x hx => C.le_sup ((h x).mp hx)
  . exact C.sup_le fun x hx => C.le_sup ((h x).mpr hx)

structure Profile (C : Chain V) where
  E : V -> V
  zero : E C.bot = C.top
  anti : forall a b, a <= b -> E b <= E a
  left : forall a, C.bot < a -> forall t, E a < t ->
    Exists fun b => C.bot < b /\ b < a /\ E b < t

namespace Profile

instance : LE (Profile C) := ⟨fun x y => forall a, x.E a <= y.E a⟩

theorem ext {x y : Profile C} (h : forall a, x.E a = y.E a) : x=y := by
  cases x
  cases y
  congr
  exact funext h

theorem refl (x : Profile C) : x <= x := fun a => le_refl _
theorem trans {x y z : Profile C} (h : x <= y) (k : y <= z) : x <= z :=
  fun a => le_trans (h a) (k a)
theorem antisymm {x y : Profile C} (h : x <= y) (k : y <= x) : x=y :=
  ext C fun a => le_antisymm (h a) (k a)

def sharp (r : V) : Profile C := by
  classical
  refine ⟨fun a => if a=C.bot then C.top else r, by simp, ?_, ?_⟩
  . intro a b hab
    by_cases h : a=C.bot
    . simp only [h,ite_true]
      exact C.le_top _
    . have hb : b ≠ C.bot := by
        intro hb
        rw [hb] at hab
        exact h (le_antisymm hab (C.bot_le a))
      simp [h,hb,le_refl]
  . intro a ha t ht
    have hn : a ≠ C.bot := by grind
    rw [ite_eq_right hn] at ht
    obtain ⟨b,hb,hba⟩ := C.dense ha
    refine ⟨b,hb,hba,?_⟩
    have hbne : b ≠ C.bot := by grind
    rwa [ite_eq_right hbne]

theorem sharp_E (r : V) {a : V} (ha : C.bot < a) : (sharp C r).E a=r := by
  have hn : a ≠ C.bot := by grind
  simp [sharp,hn]

theorem sharp_mono {r s : V} (h : r <= s) : sharp C r <= sharp C s := by
  intro a
  by_cases ha : a=C.bot
  . rw [ha,(sharp C r).zero,(sharp C s).zero]
    exact le_refl _
  . have hap : C.bot < a := by have h := C.bot_le a; grind
    rwa [sharp_E C r hap,sharp_E C s hap]

def H (x : Profile C) (b : V) : V := C.sup (fun t => Exists fun a => b<a /\ t=x.E a)

theorem E_le_H (x : Profile C) {a b : V} (h : b<a) : x.E a <= H C x b :=
  C.le_sup ⟨a,h,rfl⟩

theorem H_le (x : Profile C) {b t : V} (h : forall a, b<a -> x.E a <= t) :
    H C x b <= t := by
  apply C.sup_le
  rintro s ⟨a,ha,rfl⟩
  exact h a ha

theorem H_mono {x y : Profile C} (h : x <= y) (b : V) : H C x b <= H C y b :=
  H_le C x fun a ha => le_trans (h a) (E_le_H C y ha)

theorem H_lt_witness {x : Profile C} {b t : V} (h : t < H C x b) :
    Exists fun a => b<a /\ t<x.E a := by
  obtain ⟨s,⟨a,ha,rfl⟩,hs⟩ := C.lt_sup_witness h
  exact ⟨a,ha,hs⟩

theorem H_sharp (r : V) {b : V} (hb : b<C.top) : H C (sharp C r) b = r := by
  apply le_antisymm
  . apply H_le
    intro a ha
    rw [sharp_E C r (lt_of_le_of_lt (C.bot_le b) ha)]
    exact le_refl _
  . have h := E_le_H C (sharp C r) hb
    rwa [sharp_E C r C.nontrivial] at h

/-- The strict-height endpoints are order-reflecting on all actual profiles. -/
theorem H_order_reflect {x y : Profile C} (h : forall b, b<C.top -> H C x b <= H C y b) :
    x <= y := by
  intro a
  by_cases ha : a=C.bot
  . rw [ha,x.zero,y.zero]
    exact le_refl _
  . have hap : C.bot<a := by have h := C.bot_le a; grind
    apply Std.not_lt.mp
    intro hlt
    obtain ⟨b,hb,hba,hby⟩ := y.left a hap _ hlt
    have hbtop := lt_of_lt_of_le hba (C.le_top a)
    have hy : H C y b <= y.E b := H_le C y fun t ht => y.anti b t (le_of_lt ht)
    have hx : x.E a <= H C y b := le_trans (E_le_H C x hba) (h b hbtop)
    exact (Std.not_lt.mpr (le_trans hx hy)) hby

/-- Upper step: height top through b, then height r. -/
def upper (b r : V) : Profile C := by
  classical
  refine ⟨fun a => if a<=b then C.top else r, ?_, ?_, ?_⟩
  . simp [C.bot_le b]
  . intro a d had
    by_cases h : a<=b
    . rw [ite_eq_left h]
      exact C.le_top _
    . have hd : ¬ d<=b := fun k => h (le_trans had k)
      simp [h,hd,le_refl]
  . intro a ha t ht
    by_cases h : a<=b
    . rw [ite_eq_left h] at ht
      exact False.elim ((Std.not_lt.mpr (C.le_top t)) ht)
    . have hba : b<a := Std.not_le.mp h
      rw [ite_eq_right h] at ht
      obtain ⟨d,hbd,hda⟩ := C.dense hba
      refine ⟨d,lt_of_le_of_lt (C.bot_le b) hbd,hda,?_⟩
      rwa [ite_eq_right (Std.not_le.mpr hbd)]

theorem H_upper (b r : V) (hb : b<C.top) : H C (upper C b r) b = r := by
  apply le_antisymm
  . apply H_le
    intro a ha
    show (if a<=b then C.top else r) <= r
    simp [Std.not_le.mpr ha,le_refl]
  . have h := E_le_H C (upper C b r) hb
    change (if C.top<=b then C.top else r) <= _ at h
    rwa [ite_eq_right (Std.not_le.mpr hb)] at h

def IsSup (P : Profile C -> Prop) (j : Profile C) : Prop :=
  (forall x, P x -> x <= j) /\ (forall y, (forall x, P x -> x <= y) -> j <= y)

/-- Actual arbitrary lattice joins are transported to scalar suprema by H. -/
theorem H_preserves_sup {P : Profile C -> Prop} {j : Profile C}
    (hj : IsSup C P j) {b : V} (hb : b<C.top) :
    H C j b = C.sup (fun t => Exists fun x => P x /\ t=H C x b) := by
  let r := C.sup (fun t => Exists fun x => P x /\ t=H C x b)
  apply le_antisymm
  . have hu : j <= upper C b r := by
      apply hj.2
      intro x hx a
      change x.E a <= if a<=b then C.top else r
      split
      . exact C.le_top _
      . have ha : b<a := Std.not_le.mp (by assumption)
        exact le_trans (E_le_H C x ha) (C.le_sup ⟨x,hx,rfl⟩)
    have h := H_mono C hu b
    rwa [H_upper C b r hb] at h
  . apply C.sup_le
    rintro t ⟨x,hx,rfl⟩
    exact H_mono C (hj.1 x hx) b

end Profile

/-- Strict scalar approximation, with exact treatment of the boundary. -/
def Up (r s : V) : Prop := r<s \/ (r=C.top /\ s=r)
def Down (r s : V) : Prop := s<r \/ (r=C.bot /\ s=r)

theorem up_le {r s : V} (h : Up C r s) : r<=s := by
  rcases h with h | ⟨_,rfl⟩
  . exact le_of_lt h
  . exact le_refl _

theorem down_le {r s : V} (h : Down C r s) : s<=r := by
  rcases h with h | ⟨_,rfl⟩
  . exact le_of_lt h
  . exact le_refl _

def RightCut (f : V -> V -> V) : Prop := forall r s t, f r s<t ->
  Exists fun r' => Exists fun s' => Up C r r' /\ Up C s s' /\ f r' s'<t

def LeftCut (f : V -> V -> V) : Prop := forall r s t, t<f r s ->
  Exists fun r' => Exists fun s' => Down C r r' /\ Down C s s' /\ t<f r' s'

/-- Ramps exist on [0,1] via elementary affine interpolation. -/
structure Ramps : Prop where
  above : forall a, C.bot<a -> forall r, Exists fun x : Profile C =>
    x.E a=r /\ (forall b, C.bot<b -> b<a -> Up C r (x.E b))
  below : forall b, b<C.top -> forall r, Exists fun x : Profile C =>
    Profile.H C x b=r /\ (forall a, b<a -> Down C r (x.E a))

structure ScalarNorm (f : V -> V -> V) : Prop where
  comm : forall r s, f r s=f s r
  assoc : forall r s t, f (f r s) t=f r (f s t)
  mono : forall r r' s s', r<=r' -> s<=s' -> f r s<=f r' s'
  unit : forall r, f r C.top=r

theorem ScalarNorm.zero {f : V -> V -> V} (h : ScalarNorm C f) (s : V) : f C.bot s=C.bot := by
  apply le_antisymm
  . have hh := h.mono C.bot C.bot s C.top (le_refl _) (C.le_top s)
    rwa [h.unit] at hh
  . exact C.bot_le _

structure HuttonNorm (mul : Profile C -> Profile C -> Profile C) : Prop where
  comm : forall x y, mul x y=mul y x
  assoc : forall x y z, mul (mul x y) z=mul x (mul y z)
  mono : forall x x' y y', x<=x' -> y<=y' -> mul x y<=mul x' y'
  unit : forall x, mul x (Profile.sharp C C.top)=x

abbrev Family (V : Type u) := V -> V -> V -> V

def FirstLocal (mul : Profile C -> Profile C -> Profile C) (F : Family V) : Prop :=
  forall a, C.bot<a -> forall x y, (mul x y).E a=F a (x.E a) (y.E a)

def RightEnvelope (F : Family V) (b r s : V) : V :=
  C.sup (fun t => Exists fun a => b<a /\ t=F a r s)

def SecondLocal (mul : Profile C -> Profile C -> Profile C) (G : Family V) : Prop :=
  forall b, b<C.top -> forall x y,
    Profile.H C (mul x y) b=G b (Profile.H C x b) (Profile.H C y b)

structure FirstData (F : Family V) : Prop where
  norm : forall a, C.bot<a -> ScalarNorm C (F a)
  anti : forall a b, C.bot<a -> a<=b -> forall r s, F b r s<=F a r s
  gradeLeft : forall a, C.bot<a -> forall r s t, F a r s<t ->
    Exists fun b => C.bot<b /\ b<a /\ F b r s<t
  scalarRight : forall a, C.bot<a -> RightCut C (F a)

/-- Necessity of all first-endpoint data, including scalar right continuity. -/
theorem first_necessary {mul : Profile C -> Profile C -> Profile C} {F : Family V}
    (N : HuttonNorm C mul) (L : FirstLocal C mul F) (R : Ramps C) : FirstData C F := by
  constructor
  . intro a ha
    have sharpProduct : forall r s, (mul (Profile.sharp C r) (Profile.sharp C s)).E a=F a r s := by
      intro r s
      rw [L a ha,Profile.sharp_E C r ha,Profile.sharp_E C s ha]
    constructor
    . intro r s
      rw [← sharpProduct r s, ← sharpProduct s r,N.comm]
    . intro r s t
      have H := congrArg (fun x : Profile C => x.E a)
        (N.assoc (Profile.sharp C r) (Profile.sharp C s) (Profile.sharp C t))
      simp only [L a ha,Profile.sharp_E C _ ha] at H
      exact H
    . intro r r' s s' hr hs
      have H := N.mono _ _ _ _ (Profile.sharp_mono C hr) (Profile.sharp_mono C hs) a
      rwa [sharpProduct,sharpProduct] at H
    . intro r
      rw [← sharpProduct r C.top,N.unit,Profile.sharp_E C r ha]
  . intro a b ha hab r s
    have hb : C.bot<b := lt_of_lt_of_le ha hab
    have h := (mul (Profile.sharp C r) (Profile.sharp C s)).anti a b hab
    rwa [L b hb,L a ha,Profile.sharp_E C r ha,Profile.sharp_E C s ha,
      Profile.sharp_E C r hb,Profile.sharp_E C s hb] at h
  . intro a ha r s t h
    let x := mul (Profile.sharp C r) (Profile.sharp C s)
    have hx : x.E a<t := by
      change (mul _ _).E a<t
      rwa [L a ha,Profile.sharp_E C r ha,Profile.sharp_E C s ha]
    obtain ⟨b,hb,hba,hbt⟩ := x.left a ha t hx
    refine ⟨b,hb,hba,?_⟩
    change (mul _ _).E b<t at hbt
    rwa [L b hb,Profile.sharp_E C r hb,Profile.sharp_E C s hb] at hbt
  . intro a ha r s t h
    obtain ⟨x,hxa,hx⟩ := R.above a ha r
    obtain ⟨y,hya,hy⟩ := R.above a ha s
    have hxy : (mul x y).E a<t := by rwa [L a ha,hxa,hya]
    obtain ⟨b,hb,hba,hbt⟩ := (mul x y).left a ha t hxy
    rw [L b hb] at hbt
    have hanti := (mul (Profile.sharp C (x.E b)) (Profile.sharp C (y.E b))).anti b a (le_of_lt hba)
    rw [L a ha,L b hb,Profile.sharp_E C _ ha,Profile.sharp_E C _ ha,
      Profile.sharp_E C _ hb,Profile.sharp_E C _ hb] at hanti
    exact ⟨x.E b,y.E b,hx b hb hba,hy b hb hba,lt_of_le_of_lt hanti hbt⟩

/-- Find a grade to the left on which a profile is below a scalar upper approximation. -/
theorem profile_upper_approx {x : Profile C} {a r : V} (ha : C.bot<a)
    (h : Up C (x.E a) r) : Exists fun b => C.bot<b /\ b<a /\ x.E b<=r := by
  rcases h with h | ⟨h,hr⟩
  . obtain ⟨b,hb,hba,hbr⟩ := x.left a ha r h
    exact ⟨b,hb,hba,le_of_lt hbr⟩
  . obtain ⟨b,hb,hba⟩ := C.dense ha
    exact ⟨b,hb,hba,by rw [hr,h]; exact C.le_top _⟩

/-- A nonempty finite set of grades below a has a common upper grade below a. -/
theorem common_upper {a b d : V} (hb : C.bot<b) (hba : b<a)
    (hd : C.bot<d) (hda : d<a) :
    Exists fun e => C.bot<e /\ e<a /\ b<=e /\ d<=e := by
  by_cases h : b<=d
  . exact ⟨d,hd,hda,h,le_refl _⟩
  . have h' : d<=b := le_of_lt (Std.not_le.mp h)
    exact ⟨b,hb,hba,le_refl _,h'⟩

/-- The grade-local scalar formula produces a genuine left-regular profile. -/
def multiply {F : Family V} (D : FirstData C F) (x y : Profile C) : Profile C := by
  classical
  refine ⟨fun a => if a=C.bot then C.top else F a (x.E a) (y.E a), by simp, ?_, ?_⟩
  . intro a b hab
    by_cases ha : a=C.bot
    . rw [ite_eq_left ha]
      exact C.le_top _
    . have hap : C.bot<a := by have h := C.bot_le a; grind
      have hbp := lt_of_lt_of_le hap hab
      have hb : b≠C.bot := by grind
      rw [ite_eq_right ha,ite_eq_right hb]
      exact le_trans (D.anti a b hap hab _ _)
        ((D.norm a hap).mono _ _ _ _ (x.anti a b hab) (y.anti a b hab))
  . intro a ha t h
    have hna : a≠C.bot := by grind
    rw [ite_eq_right hna] at h
    obtain ⟨r,s,hr,hs,hft⟩ := D.scalarRight a ha _ _ _ h
    obtain ⟨b,hb,hba,hbft⟩ := D.gradeLeft a ha r s t hft
    obtain ⟨d,hd,hda,hdr⟩ := profile_upper_approx C ha hr
    obtain ⟨e,he,hea,hes⟩ := profile_upper_approx C ha hs
    obtain ⟨v,hv,hva,hbv,hdv⟩ := common_upper C hb hba hd hda
    obtain ⟨w,hw,hwa,hvw,hew⟩ := common_upper C hv hva he hea
    refine ⟨w,hw,hwa,?_⟩
    have hwn : w≠C.bot := by grind
    rw [ite_eq_right hwn]
    have hwr := le_trans (x.anti d w (le_trans hdv hvw)) hdr
    have hws := le_trans (y.anti e w hew) hes
    exact lt_of_le_of_lt (le_trans ((D.norm w hw).mono _ _ _ _ hwr hws)
      (D.anti b w hb (le_trans hbv hvw) r s)) hbft

theorem multiply_E {F : Family V} (D : FirstData C F) : FirstLocal C (multiply C D) F := by
  intro a ha x y
  have hna : a≠C.bot := by grind
  simp [multiply,hna]

/-- Sufficiency: construction gives all four t-norm axioms. -/
theorem first_sufficient {F : Family V} (D : FirstData C F) : HuttonNorm C (multiply C D) := by
  have L := multiply_E C D
  constructor
  . intro x y
    apply Profile.ext C
    intro a
    by_cases ha : a=C.bot
    . rw [ha,(multiply C D x y).zero,(multiply C D y x).zero]
    . have hp : C.bot<a := by have h := C.bot_le a; grind
      rw [L a hp,L a hp,(D.norm a hp).comm]
  . intro x y z
    apply Profile.ext C
    intro a
    by_cases ha : a=C.bot
    . rw [ha,(multiply C D (multiply C D x y) z).zero,
        (multiply C D x (multiply C D y z)).zero]
    . have hp : C.bot<a := by have h := C.bot_le a; grind
      rw [L a hp,L a hp,L a hp,L a hp,(D.norm a hp).assoc]
  . intro x x' y y' hx hy a
    by_cases ha : a=C.bot
    . rw [ha,(multiply C D x y).zero,(multiply C D x' y').zero]
      exact le_refl _
    . have hp : C.bot<a := by have h := C.bot_le a; grind
      rw [L a hp,L a hp]
      exact (D.norm a hp).mono _ _ _ _ (hx a) (hy a)
  . intro x
    apply Profile.ext C
    intro a
    by_cases ha : a=C.bot
    . rw [ha,(multiply C D x (Profile.sharp C C.top)).zero,x.zero]
    . have hp : C.bot<a := by have h := C.bot_le a; grind
      rw [L a hp,Profile.sharp_E C C.top hp,(D.norm a hp).unit]

/-- The first-local operation is uniquely fixed by its grade scalar family. -/
theorem first_unique {F : Family V} {mul : Profile C -> Profile C -> Profile C}
    (D : FirstData C F) (L : FirstLocal C mul F) : forall x y, mul x y=multiply C D x y := by
  intro x y
  apply Profile.ext C
  intro a
  by_cases ha : a=C.bot
  . rw [ha,(mul x y).zero,(multiply C D x y).zero]
  . have hp : C.bot<a := by have h := C.bot_le a; grind
    rw [L a hp,multiply_E C D a hp]

/-- The envelope is the actual second endpoint on sharp inputs. -/
theorem envelope_sharp {F : Family V} {mul : Profile C -> Profile C -> Profile C}
    (L : FirstLocal C mul F) (b r s : V) :
    Profile.H C (mul (Profile.sharp C r) (Profile.sharp C s)) b=RightEnvelope C F b r s := by
  apply C.sup_congr
  intro t
  constructor
  . rintro ⟨a,ha,h⟩
    have hp := lt_of_le_of_lt (C.bot_le b) ha
    rw [L a hp,Profile.sharp_E C r hp,Profile.sharp_E C s hp] at h
    exact ⟨a,ha,h⟩
  . rintro ⟨a,ha,h⟩
    have hp := lt_of_le_of_lt (C.bot_le b) ha
    refine ⟨a,ha,?_⟩
    rwa [L a hp,Profile.sharp_E C r hp,Profile.sharp_E C s hp]

theorem envelope_mono {F : Family V} (D : FirstData C F) (b : V)
    {r r' s s' : V} (hr : r<=r') (hs : s<=s') :
    RightEnvelope C F b r s<=RightEnvelope C F b r' s' := by
  apply C.sup_le
  rintro t ⟨a,ha,rfl⟩
  have hp := lt_of_le_of_lt (C.bot_le b) ha
  exact le_trans ((D.norm a hp).mono _ _ _ _ hr hs) (C.le_sup ⟨a,ha,rfl⟩)

theorem envelope_zero {F : Family V} (D : FirstData C F) (b s : V) :
    RightEnvelope C F b C.bot s=C.bot := by
  apply le_antisymm
  . apply C.sup_le
    rintro t ⟨a,ha,rfl⟩
    rw [(D.norm a (lt_of_le_of_lt (C.bot_le b) ha)).zero C s]
    exact le_refl _
  . exact C.bot_le _

/-- If both local endpoint laws hold, the second is necessarily the envelope. -/
theorem second_unique {F G : Family V} {mul : Profile C -> Profile C -> Profile C}
    (L : FirstLocal C mul F) (S : SecondLocal C mul G) {b : V} (hb : b<C.top) (r s : V) :
    G b r s=RightEnvelope C F b r s := by
  have h := S b hb (Profile.sharp C r) (Profile.sharp C s)
  rw [Profile.H_sharp C r hb,Profile.H_sharp C s hb,envelope_sharp C L] at h
  exact h.symm

/-- Necessity of the second scalar left-cut condition, including both endpoints. -/
theorem second_necessary {F G : Family V} {mul : Profile C -> Profile C -> Profile C}
    (L : FirstLocal C mul F) (S : SecondLocal C mul G) (R : Ramps C)
    {b : V} (hb : b<C.top) : LeftCut C (RightEnvelope C F b) := by
  intro r s t h
  obtain ⟨x,hx,hxr⟩ := R.below b hb r
  obtain ⟨y,hy,hys⟩ := R.below b hb s
  have hxy : t<Profile.H C (mul x y) b := by
    rwa [S b hb,hx,hy,second_unique C L S hb]
  obtain ⟨a,ha,hat⟩ := Profile.H_lt_witness C hxy
  rw [L a (lt_of_le_of_lt (C.bot_le b) ha)] at hat
  exact ⟨x.E a,y.E a,hxr a ha,hys a ha,lt_of_lt_of_le hat (C.le_sup ⟨a,ha,rfl⟩)⟩

/-- Approximation at a strict-height endpoint, allowing height bottom exactly. -/
theorem profile_lower_approx {x : Profile C} {b r : V} (hb : b<C.top)
    (h : Down C (Profile.H C x b) r) : Exists fun a => b<a /\ r<=x.E a := by
  rcases h with h | ⟨h,hr⟩
  . obtain ⟨a,ha,har⟩ := Profile.H_lt_witness C h
    exact ⟨a,ha,le_of_lt har⟩
  . exact ⟨C.top,hb,by rw [hr,h]; exact C.bot_le _⟩

theorem common_lower {b a d : V} (ha : b<a) (hd : b<d) :
    Exists fun e => b<e /\ e<=a /\ e<=d := by
  by_cases h : a<=d
  . exact ⟨a,ha,le_refl _,h⟩
  . exact ⟨d,hd,le_of_lt (Std.not_le.mp h),le_refl _⟩

/-- Sufficiency of the second scalar cut condition on the unique envelope. -/
theorem second_sufficient {F : Family V} {mul : Profile C -> Profile C -> Profile C}
    (D : FirstData C F) (L : FirstLocal C mul F)
    (A : forall b, b<C.top -> LeftCut C (RightEnvelope C F b)) :
    SecondLocal C mul (RightEnvelope C F) := by
  intro b hb x y
  apply le_antisymm
  . apply Profile.H_le
    intro a ha
    have hp := lt_of_le_of_lt (C.bot_le b) ha
    rw [L a hp]
    exact le_trans ((D.norm a hp).mono _ _ _ _ (Profile.E_le_H C x ha) (Profile.E_le_H C y ha))
      (C.le_sup ⟨a,ha,rfl⟩)
  . apply Std.not_lt.mp
    intro hlt
    obtain ⟨r,s,hr,hs,hrs⟩ := A b hb _ _ _ hlt
    obtain ⟨v,⟨a,ha,rfl⟩,hat⟩ := C.lt_sup_witness hrs
    obtain ⟨d,hd,hdr⟩ := profile_lower_approx C hb hr
    obtain ⟨e,he,hes⟩ := profile_lower_approx C hb hs
    obtain ⟨v,hv,hva,hvd⟩ := common_lower ha hd
    obtain ⟨w,hw,hwv,hwe⟩ := common_lower hv he
    have hwp := lt_of_le_of_lt (C.bot_le b) hw
    have hwa := le_trans hwv hva
    have hwr := le_trans hdr (x.anti w d (le_trans hwv hvd))
    have hws := le_trans hes (y.anti w e hwe)
    have hbound := le_trans (D.anti w a hwp hwa r s)
      ((D.norm w hwp).mono _ _ _ _ hwr hws)
    have hout := Profile.E_le_H C (mul x y) hw
    rw [L w hwp] at hout
    exact (Std.not_lt.mpr (le_trans hbound hout)) hat

/-- Monotone left-cut scalar sections preserving bottom preserve every supremum. -/
theorem scalar_sup {f : V -> V -> V}
    (M : forall r r' s s', r<=r' -> s<=s' -> f r s<=f r' s')
    (Z : forall s, f C.bot s=C.bot) (A : LeftCut C f)
    (P : V -> Prop) (s : V) :
    f (C.sup P) s = C.sup (fun t => Exists fun r => P r /\ t=f r s) := by
  apply le_antisymm
  . apply Std.not_lt.mp
    intro hlt
    obtain ⟨r',s',hr,hs,hf⟩ := A _ _ _ hlt
    rcases hr with hr | ⟨hr,he⟩
    . obtain ⟨r,hP,hrr⟩ := C.lt_sup_witness hr
      have hfr := M r' r s' s (le_of_lt hrr) (down_le C hs)
      have hsup := C.le_sup (P := fun t => Exists fun r => P r /\ t=f r s) ⟨r,hP,rfl⟩
      exact (Std.not_lt.mpr (le_trans hfr hsup)) hf
    . rw [he,hr,Z] at hf
      exact (Std.not_lt.mpr (C.bot_le _)) hf
  . apply C.sup_le
    rintro t ⟨r,hP,rfl⟩
    exact M r _ s s (C.le_sup hP) (le_refl _)


namespace Chain

def inf (P : V -> Prop) : V := C.sup (fun l => forall t, P t -> l<=t)

theorem inf_le {P : V -> Prop} {x : V} (hx : P x) : C.inf P<=x :=
  C.sup_le fun l hl => hl x hx

theorem le_inf {P : V -> Prop} {x : V} (hx : forall t, P t -> x<=t) : x<=C.inf P :=
  C.le_sup hx

theorem inf_lt_witness {P : V -> Prop} {x : V} (h : C.inf P<x) :
    Exists fun t => P t /\ t<x := by
  by_cases hn : Exists fun t => P t /\ t<x
  . exact hn
  . exfalso
    have hb : forall t, P t -> x<=t := by
      intro t ht
      apply Std.not_lt.mp
      intro hlt
      exact hn ⟨t,ht,hlt⟩
    exact (Std.not_lt.mpr (C.le_inf hb)) h

end Chain

namespace Profile

/-- The actual arbitrary join, constructed by the left regularization of the
    pointwise supremum. The grade-zero coordinate is purely conventional. -/
def joinVal (P : Profile C -> Prop) (a : V) : V :=
  C.inf (fun s => Exists fun b => C.bot<b /\ b<a /\
    s=C.sup (fun t => Exists fun x => P x /\ t=x.E b))

theorem joinVal_le (P : Profile C -> Prop) {a b : V} (hb : C.bot<b) (hba : b<a) :
    joinVal C P a <= C.sup (fun t => Exists fun x => P x /\ t=x.E b) :=
  C.inf_le ⟨b,hb,hba,rfl⟩

def join (P : Profile C -> Prop) : Profile C := by
  classical
  refine ⟨fun a => if a=C.bot then C.top else joinVal C P a, by simp, ?_, ?_⟩
  . intro a b hab
    by_cases ha : a=C.bot
    . rw [ite_eq_left ha]
      exact C.le_top _
    . have hb : b≠C.bot := by
        intro h
        rw [h] at hab
        exact ha (le_antisymm hab (C.bot_le a))
      rw [ite_eq_right ha,ite_eq_right hb]
      apply C.le_inf
      rintro s ⟨g,hg,hga,rfl⟩
      exact joinVal_le C P hg (lt_of_lt_of_le hga hab)
  . intro a ha t ht
    have hn : a≠C.bot := by grind
    rw [ite_eq_right hn] at ht
    obtain ⟨s,⟨b,hb,hba,rfl⟩,hst⟩ := C.inf_lt_witness ht
    obtain ⟨g,hbg,hga⟩ := C.dense hba
    have hg := lt_trans hb hbg
    have hgn : g≠C.bot := by grind
    refine ⟨g,hg,hga,?_⟩
    rw [ite_eq_right hgn]
    exact lt_of_le_of_lt (joinVal_le C P hb hbg) hst

theorem join_E (P : Profile C -> Prop) {a : V} (ha : C.bot<a) :
    (join C P).E a=joinVal C P a := by
  have hn : a≠C.bot := by grind
  simp [join,hn]

theorem join_isSup (P : Profile C -> Prop) : IsSup C P (join C P) := by
  constructor
  . intro x hx a
    by_cases ha : a=C.bot
    . rw [ha,x.zero,(join C P).zero]
      exact le_refl _
    . have hp : C.bot<a := by have h := C.bot_le a; grind
      rw [join_E C P hp]
      apply C.le_inf
      rintro s ⟨b,hb,hba,rfl⟩
      exact le_trans (x.anti b a (le_of_lt hba)) (C.le_sup ⟨x,hx,rfl⟩)
  . intro y h a
    by_cases ha : a=C.bot
    . rw [ha,(join C P).zero,y.zero]
      exact le_refl _
    . have hp : C.bot<a := by have h := C.bot_le a; grind
      rw [join_E C P hp]
      apply Std.not_lt.mp
      intro hlt
      obtain ⟨b,hb,hba,hby⟩ := y.left a hp _ hlt
      have hs : C.sup (fun t => Exists fun x => P x /\ t=x.E b)<=y.E b := by
        apply C.sup_le
        rintro t ⟨x,hx,rfl⟩
        exact h x hx b
      exact (Std.not_lt.mpr (le_trans (joinVal_le C P hb hba) hs)) hby

theorem sharp_sup (P : V -> Prop) :
    IsSup C (fun x => Exists fun r => P r /\ x=sharp C r) (sharp C (C.sup P)) := by
  constructor
  . rintro x ⟨r,hr,rfl⟩
    exact sharp_mono C (C.le_sup hr)
  . intro y h a
    by_cases ha : a=C.bot
    . rw [ha,(sharp C (C.sup P)).zero,y.zero]
      exact le_refl _
    . have hp : C.bot<a := by have h := C.bot_le a; grind
      rw [sharp_E C _ hp]
      apply C.sup_le
      intro r hr
      have hh := h (sharp C r) ⟨r,hr,rfl⟩ a
      rwa [sharp_E C r hp] at hh

end Profile

def JoinPreserving (mul : Profile C -> Profile C -> Profile C) : Prop :=
  forall P j, Profile.IsSup C P j -> forall y,
    Profile.IsSup C (fun z => Exists fun x => P x /\ z=mul x y) (mul j y)

def Residuated (mul : Profile C -> Profile C -> Profile C) : Prop :=
  Exists fun res : Profile C -> Profile C -> Profile C =>
    forall x y z, mul x y<=z <-> x<=res y z

/-- The actual lattice residual exists iff arbitrary joins are preserved. -/
theorem residual_iff_join {mul : Profile C -> Profile C -> Profile C}
    (N : HuttonNorm C mul) : Residuated C mul <-> JoinPreserving C mul := by
  constructor
  . rintro ⟨res,adj⟩ P j hj y
    constructor
    . rintro z ⟨x,hx,rfl⟩
      exact N.mono x j y y (hj.1 x hx) (Profile.refl C y)
    . intro z h
      apply (adj j y z).mpr
      apply hj.2
      intro x hx
      exact (adj x y z).mp (h (mul x y) ⟨x,hx,rfl⟩)
  . intro JP
    let res := fun y z => Profile.join C (fun x => mul x y<=z)
    refine ⟨res,?_⟩
    intro x y z
    let P := fun t => mul t y<=z
    have hj : Profile.IsSup C P (res y z) := Profile.join_isSup C P
    constructor
    . exact fun hx => hj.1 x hx
    . intro hx
      have hm := JP P (res y z) hj y
      have hres : mul (res y z) y<=z := by
        apply hm.2
        rintro w ⟨t,ht,rfl⟩
        exact ht
      exact Profile.trans C (N.mono x (res y z) y y hx (Profile.refl C y)) hres

/-- The left-cut condition implies preservation of all lattice joins, by the
    actual H endpoint formula and its order-reflection property. -/
theorem join_of_leftcut {F : Family V} {mul : Profile C -> Profile C -> Profile C}
    (N : HuttonNorm C mul) (D : FirstData C F) (L : FirstLocal C mul F)
    (A : forall b, b<C.top -> LeftCut C (RightEnvelope C F b)) : JoinPreserving C mul := by
  have S := second_sufficient C D L A
  intro P j hj y
  constructor
  . rintro z ⟨x,hx,rfl⟩
    exact N.mono x j y y (hj.1 x hx) (Profile.refl C y)
  . intro w hw
    apply Profile.H_order_reflect C
    intro b hb
    let Q : V -> Prop := fun r => Exists fun x => P x /\ r=Profile.H C x b
    rw [S b hb,Profile.H_preserves_sup C hj hb]
    change RightEnvelope C F b (C.sup Q) (Profile.H C y b)<=Profile.H C w b
    rw [scalar_sup C (fun _ _ _ _ hr hs => envelope_mono C D b hr hs)
      (envelope_zero C D b) (A b hb) Q (Profile.H C y b)]
    apply C.sup_le
    rintro t ⟨r,⟨x,hx,rfl⟩,rfl⟩
    rw [← S b hb]
    exact Profile.H_mono C (hw (mul x y) ⟨x,hx,rfl⟩) b

/-- Preservation of arbitrary joins forces preservation of scalar suprema
    by each right-envelope section, even before assuming second locality. -/
theorem envelope_sup_of_join {F : Family V} {mul : Profile C -> Profile C -> Profile C}
    (L : FirstLocal C mul F) (JP : JoinPreserving C mul)
    {b : V} (hb : b<C.top) (P : V -> Prop) (s : V) :
    RightEnvelope C F b (C.sup P) s =
      C.sup (fun t => Exists fun r => P r /\ t=RightEnvelope C F b r s) := by
  have hj := Profile.sharp_sup C P
  have hm := JP _ _ hj (Profile.sharp C s)
  have he := Profile.H_preserves_sup C hm hb
  rw [envelope_sharp C L] at he
  rw [he]
  apply C.sup_congr
  intro t
  constructor
  . rintro ⟨z,⟨x,⟨r,hr,rfl⟩,rfl⟩,ht⟩
    rw [envelope_sharp C L] at ht
    exact ⟨r,hr,ht⟩
  . rintro ⟨r,hr,ht⟩
    refine ⟨mul (Profile.sharp C r) (Profile.sharp C s),
      ⟨Profile.sharp C r,⟨r,hr,rfl⟩,rfl⟩,?_⟩
    rwa [envelope_sharp C L]

theorem envelope_comm {F : Family V} (D : FirstData C F) (b r s : V) :
    RightEnvelope C F b r s=RightEnvelope C F b s r := by
  apply C.sup_congr
  intro t
  constructor <;> rintro ⟨a,ha,ht⟩
  . exact ⟨a,ha,ht.trans ((D.norm a (lt_of_le_of_lt (C.bot_le b) ha)).comm r s)⟩
  . exact ⟨a,ha,ht.trans ((D.norm a (lt_of_le_of_lt (C.bot_le b) ha)).comm s r)⟩

theorem down_sup (r : V) : C.sup (Down C r)=r := by
  apply le_antisymm
  . exact C.sup_le fun t ht => down_le C ht
  . apply Std.not_lt.mp
    intro hlt
    obtain ⟨s,h1,h2⟩ := C.dense hlt
    have hs : Down C r s := Or.inl h2
    exact (Std.not_lt.mpr (C.le_sup hs)) h1

/-- Necessity of all scalar left-cut conditions from residuation, without
    assuming a second-local representation or relying on ramp existence. -/
theorem leftcut_of_join {F : Family V} {mul : Profile C -> Profile C -> Profile C}
    (D : FirstData C F) (L : FirstLocal C mul F) (JP : JoinPreserving C mul)
    {b : V} (hb : b<C.top) : LeftCut C (RightEnvelope C F b) := by
  intro r s t h
  have h1 := envelope_sup_of_join C L JP hb (Down C r) s
  rw [down_sup C r] at h1
  rw [h1] at h
  obtain ⟨v,⟨r',hr,rfl⟩,hv⟩ := C.lt_sup_witness h
  rw [envelope_comm C D b r' s] at hv
  have h2 := envelope_sup_of_join C L JP hb (Down C s) r'
  rw [down_sup C s] at h2
  rw [h2] at hv
  obtain ⟨w,⟨s',hs,rfl⟩,hw⟩ := C.lt_sup_witness hv
  rw [envelope_comm C D b s' r'] at hw
  exact ⟨r',s',hr,hs,hw⟩

/-- The precise equivalence of residuation and the scalar envelope criterion. -/
theorem residual_iff_leftcut {F : Family V} {mul : Profile C -> Profile C -> Profile C}
    (N : HuttonNorm C mul) (D : FirstData C F) (L : FirstLocal C mul F) :
    Residuated C mul <-> forall b, b<C.top -> LeftCut C (RightEnvelope C F b) := by
  constructor
  . intro h b hb
    exact leftcut_of_join C D L ((residual_iff_join C N).mp h) hb
  . intro h
    exact (residual_iff_join C N).mpr (join_of_leftcut C N D L h)

/-- Main equivalence on any real-like complete chain with scalar ramps:
    first-endpoint locality plus residuation is exactly full endpoint locality. -/
theorem residual_iff_full_local {F : Family V} {mul : Profile C -> Profile C -> Profile C}
    (N : HuttonNorm C mul) (L : FirstLocal C mul F) (R : Ramps C) :
    Residuated C mul <-> Exists fun G : Family V => SecondLocal C mul G := by
  have D := first_necessary C N L R
  constructor
  . intro h
    exact ⟨RightEnvelope C F,second_sufficient C D L ((residual_iff_leftcut C N D L).mp h)⟩
  . rintro ⟨G,S⟩
    exact (residual_iff_leftcut C N D L).mpr (fun b hb => second_necessary C L S R hb)

/-- Sharp preservation is exactly grade independence of the first scalar family. -/
theorem sharp_closed_iff_constant {F : Family V} {mul : Profile C -> Profile C -> Profile C}
    (L : FirstLocal C mul F) :
    (forall r s, Exists fun t => mul (Profile.sharp C r) (Profile.sharp C s)=Profile.sharp C t) <->
    (forall a b, C.bot<a -> C.bot<b -> forall r s, F a r s=F b r s) := by
  constructor
  . intro H a b ha hb r s
    obtain ⟨t,ht⟩ := H r s
    have h1 := congrArg (fun x : Profile C => x.E a) ht
    have h2 := congrArg (fun x : Profile C => x.E b) ht
    rw [L a ha,Profile.sharp_E C _ ha,Profile.sharp_E C _ ha,Profile.sharp_E C _ ha] at h1
    rw [L b hb,Profile.sharp_E C _ hb,Profile.sharp_E C _ hb,Profile.sharp_E C _ hb] at h2
    exact h1.trans h2.symm
  . intro H r s
    refine ⟨F C.top r s,?_⟩
    apply Profile.ext C
    intro a
    by_cases ha : a=C.bot
    . rw [ha,(mul (Profile.sharp C r) (Profile.sharp C s)).zero,(Profile.sharp C _).zero]
    . have hp : C.bot<a := by have h := C.bot_le a; grind
      rw [L a hp,Profile.sharp_E C _ hp,Profile.sharp_E C _ hp,Profile.sharp_E C _ hp]
      exact H a C.top hp C.nontrivial r s

/-- A fixed multiplication section inherits its exact first-endpoint formula
    from its values on sharp inputs, and its exact second-endpoint formula
    whenever the sharp scalar second section has the one-sided left cut.
    No residuation or global second locality is needed. -/
theorem section_locality {F : Family V} {mul : Profile C -> Profile C -> Profile C}
    (N : HuttonNorm C mul) (L : FirstLocal C mul F) (z : Profile C)
    {a b : V} (ha : C.bot<a) (hb : b<C.top) (m : V -> V)
    (hE : forall r, (mul (Profile.sharp C r) z).E a=m r)
    (hH : forall r, Profile.H C (mul (Profile.sharp C r) z) b=m r)
    (hLeft : forall r t, t<m r -> Exists fun r' => Down C r r' /\ t<m r') :
    forall x, (mul x z).E a=m (x.E a) /\ Profile.H C (mul x z) b=m (Profile.H C x b) := by
  intro x
  constructor
  . rw [← hE,L a ha,L a ha,Profile.sharp_E C _ ha]
  . apply le_antisymm
    . apply Profile.H_le
      intro c hc
      have hcp := lt_of_le_of_lt (C.bot_le b) hc
      let r := Profile.H C x b
      have h1 := N.mono (Profile.sharp C (x.E c)) (Profile.sharp C r) z z
        (Profile.sharp_mono C (Profile.E_le_H C x hc)) (Profile.refl C z) c
      rw [L c hcp,L c hcp,Profile.sharp_E C _ hcp,Profile.sharp_E C _ hcp] at h1
      rw [L c hcp,← hH]
      have h2 := Profile.E_le_H C (mul (Profile.sharp C r) z) hc
      rw [L c hcp,Profile.sharp_E C _ hcp] at h2
      exact le_trans h1 h2
    . apply Std.not_lt.mp
      intro hlt
      obtain ⟨r,hr,hlt'⟩ := hLeft _ _ hlt
      rw [← hH] at hlt'
      obtain ⟨c,hc,hcval⟩ := Profile.H_lt_witness C hlt'
      obtain ⟨d,hd,hdr⟩ := profile_lower_approx C hb hr
      obtain ⟨e,he,hec,hed⟩ := common_lower hc hd
      have hepos := lt_of_le_of_lt (C.bot_le b) he
      have h1 := (mul (Profile.sharp C r) z).anti e c hec
      have h2 := N.mono (Profile.sharp C r) (Profile.sharp C (x.E e)) z z
        (Profile.sharp_mono C (le_trans hdr (x.anti e d hed))) (Profile.refl C z) e
      rw [L e hepos,L e hepos,Profile.sharp_E C _ hepos,Profile.sharp_E C _ hepos] at h2
      rw [L e hepos,Profile.sharp_E C _ hepos] at h1
      have hout := Profile.E_le_H C (mul x z) he
      rw [L e hepos] at hout
      exact (Std.not_lt.mpr (le_trans h1 (le_trans h2 hout))) hcval

end
end HuttonLocal82

#print axioms HuttonLocal82.Profile.H_order_reflect
#print axioms HuttonLocal82.Profile.H_preserves_sup
#print axioms HuttonLocal82.Profile.join_isSup
#print axioms HuttonLocal82.Profile.sharp_sup
#print axioms HuttonLocal82.first_necessary
#print axioms HuttonLocal82.first_sufficient
#print axioms HuttonLocal82.first_unique
#print axioms HuttonLocal82.second_unique
#print axioms HuttonLocal82.second_necessary
#print axioms HuttonLocal82.second_sufficient
#print axioms HuttonLocal82.scalar_sup
#print axioms HuttonLocal82.residual_iff_join
#print axioms HuttonLocal82.join_of_leftcut
#print axioms HuttonLocal82.leftcut_of_join
#print axioms HuttonLocal82.residual_iff_leftcut
#print axioms HuttonLocal82.residual_iff_full_local
#print axioms HuttonLocal82.sharp_closed_iff_constant
#print axioms HuttonLocal82.section_locality
