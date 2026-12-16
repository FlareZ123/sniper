import HuttonLiteral78
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

/-! A rectangle-kernel representation theorem for every residuated Hutton
    multiplication, in the same literal complete-chain endpoint model. -/
namespace Hutton78
open Std Classical
noncomputable section
universe v
variable {V : Type v} [LE V] [LT V] [IsLinearOrder V] [LawfulOrderLT V]
variable {G : UnitChain V}

namespace Chain

theorem inf_lt_witness (C : Chain V) {P : V -> Prop} {x : V} (h : C.inf P < x) :
    Exists fun t => P t ∧ t < x := by
  by_cases hn : Exists fun t => P t ∧ t < x
  . exact hn
  exfalso
  have hb : forall t, P t -> x ≤ t := by
    intro t ht
    apply Std.not_lt.mp
    intro hlt
    exact hn ⟨t, ht, hlt⟩
  exact (Std.not_lt.mpr (C.le_inf hb)) h

end Chain

namespace Endpoint

variable (G)

/-- Rectangle with positive-grade height c up through cutoff q. -/
def rect (q c : V) : Endpoint G := by
  classical
  refine ⟨fun a => if a = G.C.bot then G.C.top else if a ≤ q then c else G.C.bot, by simp, ?_, ?_⟩
  . intro a b hab
    by_cases ha : a = G.C.bot
    . rw [ite_eq_left ha]
      exact G.C.le_top _
    . have hb : b ≠ G.C.bot := by
        intro h
        rw [h] at hab
        exact ha (le_antisymm hab (G.C.bot_le a))
      simp only [ite_eq_right ha, ite_eq_right hb]
      by_cases h : b ≤ q
      . simp [h,le_trans hab h,le_refl]
      . rw [ite_eq_right h]
        exact G.C.bot_le _
  . intro a ha t ht
    have hne : a ≠ G.C.bot := by grind
    rw [ite_eq_right hne] at ht
    by_cases h : a ≤ q
    . rw [ite_eq_left h] at ht
      obtain ⟨b,hb,hba⟩ := G.C.dense ha
      have hbne : b ≠ G.C.bot := by grind
      exact ⟨b,hb,hba,by rw [ite_eq_right hbne,ite_eq_left (le_trans (le_of_lt hba) h)]; exact ht⟩
    . rw [ite_eq_right h] at ht
      have hqa : q < a := by grind
      obtain ⟨b,hqb,hba⟩ := G.C.dense hqa
      have hb := lt_of_le_of_lt (G.C.bot_le q) hqb
      have hbne : b ≠ G.C.bot := by grind
      exact ⟨b,hb,hba,by rw [ite_eq_right hbne,ite_eq_right (by grind : Not (b≤q))]; exact ht⟩

theorem rect_E (q c : V) {a : V} (ha : G.C.bot < a) :
    (rect G q c).E a = if a ≤ q then c else G.C.bot := by
  have hn : a ≠ G.C.bot := by grind
  simp [rect, hn]

theorem rect_top (q : V) : rect G G.C.top q = sharp G q := by
  apply ext
  intro a
  by_cases ha : a = G.C.bot
  . rw [ha,(rect G G.C.top q).zero,(sharp G q).zero]
  . have hp : G.C.bot < a := by have h := G.C.bot_le a; grind
    rw [rect_E G _ _ hp, sharp_E G _ hp, ite_eq_left (G.C.le_top a)]

theorem rect_le_iff {q c : V} (hq : G.C.bot < q) {x : Endpoint G} :
    rect G q c ≤ x ↔ c ≤ x.E q := by
  constructor
  . intro h
    have hh := h q
    rwa [rect_E G _ _ hq,ite_eq_left (le_refl q)] at hh
  . intro h a
    by_cases ha : a=G.C.bot
    . rw [ha,(rect G q c).zero,x.zero]
      exact le_refl _
    . have hp : G.C.bot < a := by have h := G.C.bot_le a; grind
      rw [rect_E G _ _ hp]
      split
      . exact le_trans h (x.anti _ _ (by assumption))
      . exact G.C.bot_le _

theorem rect_mono {q c r d : V} (hq : q ≤ r) (hc : c ≤ d) :
    rect G q c ≤ rect G r d := by
  intro a
  by_cases ha : a=G.C.bot
  . rw [ha,(rect G q c).zero,(rect G r d).zero]
    exact le_refl _
  . have hp : G.C.bot < a := by have h := G.C.bot_le a; grind
    rw [rect_E G _ _ hp,rect_E G _ _ hp]
    by_cases h : a ≤ q
    . rw [ite_eq_left h,ite_eq_left (le_trans h hq)]
      exact hc
    . rw [ite_eq_right h]
      exact G.C.bot_le _

theorem le_antisymmE {x y : Endpoint G} (hxy : x ≤ y) (hyx : y ≤ x) : x=y :=
  ext fun a => le_antisymm (hxy a) (hyx a)

theorem le_reflE (x : Endpoint G) : x ≤ x := fun a => le_refl _
theorem le_transE {x y z : Endpoint G} (hxy : x ≤ y) (hyz : y ≤ z) : x ≤ z :=
  fun a => le_trans (hxy a) (hyz a)

/-- Arbitrary joins, including empty joins, in the literal endpoint lattice. -/
def joinVal (P : Endpoint G -> Prop) (a : V) : V :=
  G.C.inf (fun s => Exists fun b => G.C.bot < b ∧ b < a ∧
    s = G.C.sup (fun t => Exists fun x => P x ∧ t=x.E b))

theorem joinVal_le (P : Endpoint G -> Prop) {a b : V} (hb : G.C.bot < b) (hba : b<a) :
    joinVal G P a ≤ G.C.sup (fun t => Exists fun x => P x ∧ t=x.E b) :=
  G.C.inf_le ⟨b,hb,hba,rfl⟩

def join (P : Endpoint G -> Prop) : Endpoint G := by
  classical
  refine ⟨fun a => if a=G.C.bot then G.C.top else joinVal G P a, by simp, ?_, ?_⟩
  . intro a b hab
    by_cases ha : a=G.C.bot
    . rw [ite_eq_left ha]
      exact G.C.le_top _
    . have hb : b ≠ G.C.bot := by
        intro h; rw [h] at hab; exact ha (le_antisymm hab (G.C.bot_le a))
      simp only [ite_eq_right ha,ite_eq_right hb]
      apply G.C.le_inf
      rintro s ⟨g,hg,hga,rfl⟩
      exact joinVal_le G P hg (lt_of_lt_of_le hga hab)
  . intro a ha t ht
    have hne : a ≠ G.C.bot := by grind
    rw [ite_eq_right hne] at ht
    obtain ⟨s,hs,hst⟩ := G.C.inf_lt_witness ht
    obtain ⟨b,hb,hba,rfl⟩ := hs
    obtain ⟨g,hbg,hga⟩ := G.C.dense hba
    have hg := lt_trans hb hbg
    have hgne : g ≠ G.C.bot := by grind
    refine ⟨g,hg,hga,?_⟩
    rw [ite_eq_right hgne]
    exact lt_of_le_of_lt (joinVal_le G P hb hbg) hst

theorem join_E (P : Endpoint G -> Prop) {a : V} (ha : G.C.bot<a) :
    (join G P).E a = joinVal G P a := by
  have hn : a ≠ G.C.bot := by grind
  simp [join,hn]

theorem le_join {P : Endpoint G -> Prop} {x : Endpoint G} (hx : P x) : x ≤ join G P := by
  intro a
  by_cases ha : a=G.C.bot
  . rw [ha,x.zero,(join G P).zero]
    exact le_refl _
  . have hp : G.C.bot<a := by have h := G.C.bot_le a; grind
    rw [join_E G P hp]
    apply G.C.le_inf
    rintro s ⟨b,hb,hba,rfl⟩
    exact le_trans (x.anti b a (le_of_lt hba)) (G.C.le_sup ⟨x,hx,rfl⟩)

theorem join_le {P : Endpoint G -> Prop} {y : Endpoint G} (h : forall x, P x -> x ≤ y) :
    join G P ≤ y := by
  intro a
  by_cases ha : a=G.C.bot
  . rw [ha,(join G P).zero,y.zero]
    exact le_refl _
  . have hp : G.C.bot<a := by have hh := G.C.bot_le a; grind
    rw [join_E G P hp]
    apply Std.not_lt.mp
    intro hlt
    obtain ⟨b,hb,hba,hby⟩ := y.left a hp _ hlt
    have hs : G.C.sup (fun t => Exists fun x => P x ∧ t=x.E b) ≤ y.E b := by
      apply G.C.sup_le
      rintro v ⟨x,hx,rfl⟩
      exact h x hx b
    exact (Std.not_lt.mpr (le_trans (joinVal_le G P hb hba) hs)) hby

theorem join_mono {P Q : Endpoint G -> Prop} (h : forall x, P x -> Q x) : join G P ≤ join G Q :=
  join_le G fun _ hx => le_join G (h _ hx)

/-- Every rectangle strictly inside a rectangle under a join belongs to one
    of the original elements. This is the only density condition needed. -/
theorem rect_interpolate {P : Endpoint G -> Prop} {q c q' c' : V}
    (hq' : G.C.bot < q') (hqq : q' < q) (hcc : c' < c)
    (h : rect G q c ≤ join G P) :
    Exists fun x => P x ∧ rect G q' c' ≤ x := by
  have hq := lt_trans hq' hqq
  have hc := (rect_le_iff G hq).mp h
  rw [join_E G P hq] at hc
  have hlt : c' < G.C.sup (fun t => Exists fun x => P x ∧ t=x.E q') :=
    lt_of_lt_of_le hcc (le_trans hc (joinVal_le G P hq' hqq))
  obtain ⟨t,ht,hct⟩ := G.C.lt_sup_witness hlt
  obtain ⟨x,hx,rfl⟩ := ht
  exact ⟨x,hx,(rect_le_iff G hq').mpr (le_of_lt hct)⟩

end Endpoint

/-- Nondegenerate rectangle generators. Both zero axes represent bottom. -/
structure Corner (G : UnitChain V) where
  grade : V
  height : V
  grade_pos : G.C.bot < grade
  height_pos : G.C.bot < height

namespace Corner

def rect (p : Corner G) : Endpoint G := Endpoint.rect G p.grade p.height

def le (p q : Corner G) : Prop := p.grade ≤ q.grade ∧ p.height ≤ q.height

def strict (p q : Corner G) : Prop := p.grade < q.grade ∧ p.height < q.height

def top (G : UnitChain V) : Corner G :=
  ⟨G.C.top,G.C.top,lt_trans G.mid_pos G.mid_lt,lt_trans G.mid_pos G.mid_lt⟩

theorem strict_le {p q : Corner G} (h : strict p q) : le p q :=
  ⟨le_of_lt h.1,le_of_lt h.2⟩

theorem rect_mono {p q : Corner G} (h : le p q) : p.rect ≤ q.rect :=
  Endpoint.rect_mono G h.1 h.2

theorem le_of_rect_le {p q : Corner G} (h : p.rect ≤ q.rect) : le p q := by
  have hh := (Endpoint.rect_le_iff G p.grade_pos).mp h
  change p.height ≤ (Endpoint.rect G q.grade q.height).E p.grade at hh
  rw [Endpoint.rect_E G _ _ p.grade_pos] at hh
  by_cases hle : p.grade ≤ q.grade
  . rw [ite_eq_left hle] at hh
    exact ⟨hle,hh⟩
  . rw [ite_eq_right hle] at hh
    exact False.elim ((Std.not_lt.mpr hh) p.height_pos)

theorem rect_le_iff {p : Corner G} {x : Endpoint G} : p.rect ≤ x ↔ p.height ≤ x.E p.grade :=
  Endpoint.rect_le_iff G p.grade_pos

theorem top_rect (G : UnitChain V) : (top G).rect = Endpoint.sharp G G.C.top :=
  Endpoint.rect_top G G.C.top

theorem join_dense (x : Endpoint G) :
    Endpoint.join G (fun y => Exists fun p : Corner G => p.rect ≤ x ∧ y=p.rect) = x := by
  apply Endpoint.le_antisymmE G
  . apply Endpoint.join_le
    rintro y ⟨p,hp,rfl⟩
    exact hp
  . intro a
    by_cases ha : a=G.C.bot
    . rw [ha,x.zero,(Endpoint.join G _).zero]
      exact le_refl _
    . have hap : G.C.bot<a := by have h := G.C.bot_le a; grind
      by_cases hc : x.E a=G.C.bot
      . rw [hc]
        exact G.C.bot_le _
      . have hcp : G.C.bot<x.E a := by have h := G.C.bot_le (x.E a); grind
        let p : Corner G := ⟨a,x.E a,hap,hcp⟩
        have hp : p.rect ≤ x := rect_le_iff.mpr (le_refl _)
        have hj := Endpoint.le_join G (P := fun y => Exists fun p : Corner G => p.rect ≤ x ∧ y=p.rect) ⟨p,hp,rfl⟩ a
        change (Endpoint.rect G a (x.E a)).E a ≤ _ at hj
        rwa [Endpoint.rect_E G _ _ hap,ite_eq_left (le_refl a)] at hj

/-- A generator is the join of generators strictly below both coordinates. -/
theorem strict_dense (p : Corner G) :
    Endpoint.join G (fun y => Exists fun q : Corner G => strict q p ∧ y=q.rect) = p.rect := by
  apply Endpoint.le_antisymmE G
  . apply Endpoint.join_le
    rintro y ⟨q,hq,rfl⟩
    exact rect_mono (strict_le hq)
  . let J := Endpoint.join G (fun y => Exists fun q : Corner G => strict q p ∧ y=q.rect)
    apply rect_le_iff.mpr
    apply Std.not_lt.mp
    intro hlt
    obtain ⟨r,hr1,hr2⟩ := G.C.dense hlt
    have hrp := lt_of_le_of_lt (G.C.bot_le _) hr1
    obtain ⟨b,hb,hba,hbr⟩ := J.left p.grade p.grade_pos r hr1
    let q : Corner G := ⟨b,r,hb,hrp⟩
    have hq : strict q p := ⟨hba,hr2⟩
    have hj : q.rect ≤ J := Endpoint.le_join G ⟨q,hq,rfl⟩
    exact (Std.not_lt.mpr (rect_le_iff.mp hj)) hbr

end Corner

/-- Four-variable corner kernel, with the exact associativity test on generators.
    No whole-lattice associativity or join preservation is assumed. -/
structure RectKernel (G : UnitChain V) where
  K : Corner G -> Corner G -> Endpoint G
  mono : forall p p' q q', Corner.le p p' -> Corner.le q q' -> K p q ≤ K p' q'
  comm : forall p q, K p q=K q p
  unit : forall p, K p (Corner.top G)=p.rect
  inside : forall p q,
    K p q = Endpoint.join G (fun z => Exists fun p' : Corner G => Exists fun q' : Corner G =>
      Corner.strict p' p ∧ Corner.strict q' q ∧ z=K p' q')
  assoc : forall p q r,
    Endpoint.join G (fun z => Exists fun s : Corner G => s.rect ≤ K p q ∧ z=K s r) =
    Endpoint.join G (fun z => Exists fun s : Corner G => s.rect ≤ K q r ∧ z=K p s)

namespace RectKernel
variable (B : RectKernel G)

def mul (x y : Endpoint G) : Endpoint G := Endpoint.join G (fun z =>
  Exists fun p : Corner G => Exists fun q : Corner G => p.rect ≤ x ∧ q.rect ≤ y ∧ z=B.K p q)

theorem mul_mono {x x' y y' : Endpoint G} (hx : x≤x') (hy : y≤y') : B.mul x y ≤ B.mul x' y' := by
  apply Endpoint.join_le
  rintro z ⟨p,q,hp,hq,rfl⟩
  exact Endpoint.le_join G ⟨p,q,Endpoint.le_transE G hp hx,Endpoint.le_transE G hq hy,rfl⟩

theorem K_le_mul {p q : Corner G} {x y : Endpoint G} (hp : p.rect≤x) (hq : q.rect≤y) :
    B.K p q ≤ B.mul x y := Endpoint.le_join G ⟨p,q,hp,hq,rfl⟩

theorem mul_rect (p q : Corner G) : B.mul p.rect q.rect = B.K p q := by
  apply Endpoint.le_antisymmE G
  . apply Endpoint.join_le
    rintro z ⟨p',q',hp,hq,rfl⟩
    exact B.mono p' p q' q (Corner.le_of_rect_le hp) (Corner.le_of_rect_le hq)
  . exact B.K_le_mul (Endpoint.le_reflE G _) (Endpoint.le_reflE G _)

theorem mul_comm (x y : Endpoint G) : B.mul x y=B.mul y x := by
  apply Endpoint.le_antisymmE G <;> apply Endpoint.join_le <;> rintro z ⟨p,q,hp,hq,rfl⟩ <;>
    rw [B.comm] <;> exact B.K_le_mul hq hp

theorem mul_unit (x : Endpoint G) : B.mul x (Corner.top G).rect = x := by
  apply Endpoint.le_antisymmE G
  . apply Endpoint.join_le
    rintro z ⟨p,q,hp,hq,rfl⟩
    have h := B.mono p p q (Corner.top G) ⟨le_refl _,le_refl _⟩ (Corner.le_of_rect_le hq)
    rw [B.unit] at h
    exact Endpoint.le_transE G h hp
  . rw [← Corner.join_dense x]
    apply Endpoint.join_le
    rintro z ⟨p,hp,rfl⟩
    rw [← B.unit p]
    exact B.K_le_mul (Endpoint.le_transE G hp (by rw [Corner.join_dense x]; exact Endpoint.le_reflE G _)) (Endpoint.le_reflE G _)

theorem mul_join_left (P : Endpoint G -> Prop) (y : Endpoint G) :
    B.mul (Endpoint.join G P) y = Endpoint.join G (fun z => Exists fun x => P x ∧ z=B.mul x y) := by
  apply Endpoint.le_antisymmE G
  . apply Endpoint.join_le
    rintro z ⟨p,q,hp,hq,rfl⟩
    rw [B.inside p q]
    apply Endpoint.join_le
    rintro z ⟨p',q',hpp,hqq,rfl⟩
    obtain ⟨x,hx,hpx⟩ := Endpoint.rect_interpolate G p'.grade_pos hpp.1 hpp.2 hp
    have hqy := Endpoint.le_transE G (Corner.rect_mono (Corner.strict_le hqq)) hq
    exact Endpoint.le_transE G (B.K_le_mul hpx hqy) (Endpoint.le_join G ⟨x,hx,rfl⟩)
  . apply Endpoint.join_le
    rintro z ⟨x,hx,rfl⟩
    exact B.mul_mono (Endpoint.le_join G hx) (Endpoint.le_reflE G _)

theorem mul_join_right (x : Endpoint G) (P : Endpoint G -> Prop) :
    B.mul x (Endpoint.join G P) = Endpoint.join G (fun z => Exists fun y => P y ∧ z=B.mul x y) := by
  rw [B.mul_comm x _, B.mul_join_left]
  apply Endpoint.le_antisymmE G <;> apply Endpoint.join_le
  . rintro z ⟨y,hy,rfl⟩
    rw [B.mul_comm]
    exact Endpoint.le_join G ⟨y,hy,rfl⟩
  . rintro z ⟨y,hy,rfl⟩
    rw [B.mul_comm]
    exact Endpoint.le_join G ⟨y,hy,rfl⟩

theorem mul_rect_right (x : Endpoint G) (q : Corner G) :
    B.mul x q.rect = Endpoint.join G (fun z => Exists fun p : Corner G => p.rect ≤ x ∧ z=B.K p q) := by
  apply Endpoint.le_antisymmE G
  . apply Endpoint.join_le
    rintro z ⟨p,q',hp,hq,rfl⟩
    exact Endpoint.le_transE G (B.mono p p q' q ⟨le_refl _,le_refl _⟩ (Corner.le_of_rect_le hq))
      (Endpoint.le_join G ⟨p,hp,rfl⟩)
  . apply Endpoint.join_le
    rintro z ⟨p,hp,rfl⟩
    exact B.K_le_mul hp (Endpoint.le_reflE G _)

theorem mul_rect_left (p : Corner G) (y : Endpoint G) :
    B.mul p.rect y = Endpoint.join G (fun z => Exists fun q : Corner G => q.rect ≤ y ∧ z=B.K p q) := by
  rw [B.mul_comm, B.mul_rect_right]
  apply Endpoint.le_antisymmE G <;> apply Endpoint.join_le
  . rintro z ⟨q,hq,rfl⟩
    rw [B.comm]
    exact Endpoint.le_join G ⟨q,hq,rfl⟩
  . rintro z ⟨q,hq,rfl⟩
    rw [B.comm]
    exact Endpoint.le_join G ⟨q,hq,rfl⟩

theorem assoc_on_corners (p q r : Corner G) :
    B.mul (B.K p q) r.rect = B.mul p.rect (B.K q r) := by
  rw [B.mul_rect_right, B.mul_rect_left]
  exact B.assoc p q r

private theorem assoc_le (x y z : Endpoint G) : B.mul (B.mul x y) z ≤ B.mul x (B.mul y z) := by
  change B.mul (Endpoint.join G _) z ≤ _
  rw [B.mul_join_left]
  apply Endpoint.join_le
  rintro v ⟨u,⟨p,q,hp,hq,rfl⟩,rfl⟩
  have hz := B.mul_join_right (B.K p q) (fun u => Exists fun r : Corner G => r.rect ≤ z ∧ u=r.rect)
  rw [Corner.join_dense z] at hz
  rw [hz]
  apply Endpoint.join_le
  rintro v ⟨w,⟨r,hr,rfl⟩,rfl⟩
  rw [B.assoc_on_corners]
  exact B.mul_mono hp (B.K_le_mul hq hr)

theorem mul_assoc (x y z : Endpoint G) : B.mul (B.mul x y) z=B.mul x (B.mul y z) := by
  apply Endpoint.le_antisymmE G
  . exact B.assoc_le x y z
  . rw [B.mul_comm x _, B.mul_comm y z, B.mul_comm (B.mul x y) z, B.mul_comm x y]
    exact B.assoc_le z y x

/-- A right adjoint, hence lattice residuation without any extra continuity. -/
def residual (x z : Endpoint G) : Endpoint G := Endpoint.join G (fun y => B.mul x y ≤ z)

theorem adjunction (x y z : Endpoint G) : B.mul x y ≤ z ↔ y ≤ B.residual x z := by
  constructor
  . intro h
    exact Endpoint.le_join G h
  . intro h
    apply Endpoint.le_transE G (B.mul_mono (Endpoint.le_reflE G _) h)
    change B.mul x (Endpoint.join G _) ≤ z
    rw [B.mul_join_right]
    apply Endpoint.join_le
    rintro v ⟨w,hw,rfl⟩
    exact hw

end RectKernel

/-- An operation on the entire endpoint lattice.  The join-preserving law
    is stated independently of the generator representation. -/
structure JoinTNorm (G : UnitChain V) where
  op : Endpoint G -> Endpoint G -> Endpoint G
  comm : forall x y, op x y=op y x
  unit : forall x, op x (Corner.top G).rect=x
  assoc : forall x y z, op (op x y) z=op x (op y z)
  join_left : forall P y, op (Endpoint.join G P) y = Endpoint.join G (fun z => Exists fun x => P x ∧ z=op x y)

namespace JoinTNorm
variable (T : JoinTNorm G)

theorem join_right (x : Endpoint G) (P : Endpoint G -> Prop) :
    T.op x (Endpoint.join G P)=Endpoint.join G (fun z => Exists fun y => P y ∧ z=T.op x y) := by
  rw [T.comm x _, T.join_left]
  apply Endpoint.le_antisymmE G <;> apply Endpoint.join_le
  . rintro z ⟨y,hy,rfl⟩
    rw [T.comm]
    exact Endpoint.le_join G ⟨y,hy,rfl⟩
  . rintro z ⟨y,hy,rfl⟩
    rw [T.comm]
    exact Endpoint.le_join G ⟨y,hy,rfl⟩

theorem mono_left {x x' y : Endpoint G} (h : x≤x') : T.op x y ≤ T.op x' y := by
  have he : Endpoint.join G (fun z => z≤x')=x' := by
    apply Endpoint.le_antisymmE G
    . exact Endpoint.join_le G fun _ hz => hz
    . exact Endpoint.le_join G (Endpoint.le_reflE G x')
  have hj := T.join_left (fun z => z≤x') y
  rw [he] at hj
  rw [hj]
  exact Endpoint.le_join G ⟨x,h,rfl⟩

theorem mono {x x' y y' : Endpoint G} (hx : x≤x') (hy : y≤y') : T.op x y ≤ T.op x' y' := by
  apply Endpoint.le_transE G (T.mono_left hx (y:=y))
  rw [T.comm x' y,T.comm x' y']
  exact T.mono_left hy

/-- Distribute two arbitrary joins at once, without any cardinality bound. -/
theorem join_two (P Q : Endpoint G -> Prop) :
    T.op (Endpoint.join G P) (Endpoint.join G Q) =
      Endpoint.join G (fun z => Exists fun x => Exists fun y => P x ∧ Q y ∧ z=T.op x y) := by
  rw [T.join_left]
  apply Endpoint.le_antisymmE G
  . apply Endpoint.join_le
    rintro z ⟨x,hx,rfl⟩
    rw [T.join_right]
    apply Endpoint.join_le
    rintro z ⟨y,hy,rfl⟩
    exact Endpoint.le_join G ⟨x,y,hx,hy,rfl⟩
  . apply Endpoint.join_le
    rintro z ⟨x,y,hx,hy,rfl⟩
    apply Endpoint.le_transE G (T.mono (Endpoint.le_reflE G x) (Endpoint.le_join G hy))
    exact Endpoint.le_join G ⟨x,hx,rfl⟩

theorem rectangle_representation (x y : Endpoint G) :
    T.op x y = Endpoint.join G (fun z => Exists fun p : Corner G => Exists fun q : Corner G =>
      p.rect≤x ∧ q.rect≤y ∧ z=T.op p.rect q.rect) := by
  have h := T.join_two (fun v => Exists fun p : Corner G => p.rect≤x ∧ v=p.rect)
    (fun v => Exists fun q : Corner G => q.rect≤y ∧ v=q.rect)
  rw [Corner.join_dense x,Corner.join_dense y] at h
  rw [h]
  apply Endpoint.le_antisymmE G <;> apply Endpoint.join_le
  . rintro z ⟨u,v,⟨p,hp,rfl⟩,⟨q,hq,rfl⟩,rfl⟩
    exact Endpoint.le_join G ⟨p,q,hp,hq,rfl⟩
  . rintro z ⟨p,q,hp,hq,rfl⟩
    exact Endpoint.le_join G ⟨p.rect,q.rect,⟨p,hp,rfl⟩,⟨q,hq,rfl⟩,rfl⟩

theorem rectangle_inside (p q : Corner G) :
    T.op p.rect q.rect = Endpoint.join G (fun z => Exists fun p' : Corner G => Exists fun q' : Corner G =>
      Corner.strict p' p ∧ Corner.strict q' q ∧ z=T.op p'.rect q'.rect) := by
  have h := T.join_two (fun v => Exists fun p' : Corner G => Corner.strict p' p ∧ v=p'.rect)
    (fun v => Exists fun q' : Corner G => Corner.strict q' q ∧ v=q'.rect)
  rw [Corner.strict_dense p,Corner.strict_dense q] at h
  rw [h]
  apply Endpoint.le_antisymmE G <;> apply Endpoint.join_le
  . rintro z ⟨u,v,⟨p',hp,rfl⟩,⟨q',hq,rfl⟩,rfl⟩
    exact Endpoint.le_join G ⟨p',q',hp,hq,rfl⟩
  . rintro z ⟨p',q',hp,hq,rfl⟩
    exact Endpoint.le_join G ⟨p'.rect,q'.rect,⟨p',hp,rfl⟩,⟨q',hq,rfl⟩,rfl⟩

theorem rectangle_assoc_test (p q r : Corner G) :
    Endpoint.join G (fun z => Exists fun s : Corner G => s.rect≤T.op p.rect q.rect ∧ z=T.op s.rect r.rect) =
    Endpoint.join G (fun z => Exists fun s : Corner G => s.rect≤T.op q.rect r.rect ∧ z=T.op p.rect s.rect) := by
  have hl := T.join_left (fun v => Exists fun s : Corner G => s.rect≤T.op p.rect q.rect ∧ v=s.rect) r.rect
  rw [Corner.join_dense] at hl
  have hr := T.join_right p.rect (fun v => Exists fun s : Corner G => s.rect≤T.op q.rect r.rect ∧ v=s.rect)
  rw [Corner.join_dense] at hr
  have he := T.assoc p.rect q.rect r.rect
  rw [hl,hr] at he
  apply Endpoint.le_antisymmE G
  . apply Endpoint.join_le
    rintro z ⟨s,hs,rfl⟩
    have hj := Endpoint.le_join G (P:=fun z => Exists fun x => (Exists fun s : Corner G => s.rect≤T.op p.rect q.rect ∧ x=s.rect) ∧ z=T.op x r.rect) ⟨s.rect,⟨s,hs,rfl⟩,rfl⟩
    rw [he] at hj
    exact Endpoint.le_transE G hj (Endpoint.join_le G (by
      rintro v ⟨u,⟨t,ht,rfl⟩,rfl⟩
      exact Endpoint.le_join G ⟨t,ht,rfl⟩))
  . apply Endpoint.join_le
    rintro z ⟨s,hs,rfl⟩
    have hj := Endpoint.le_join G (P:=fun z => Exists fun y => (Exists fun s : Corner G => s.rect≤T.op q.rect r.rect ∧ y=s.rect) ∧ z=T.op p.rect y) ⟨s.rect,⟨s,hs,rfl⟩,rfl⟩
    rw [← he] at hj
    exact Endpoint.le_transE G hj (Endpoint.join_le G (by
      rintro v ⟨u,⟨t,ht,rfl⟩,rfl⟩
      exact Endpoint.le_join G ⟨t,ht,rfl⟩))

/-- Necessity: restricting any join-preserving t-norm to positive rectangle
    generators satisfies precisely the four kernel conditions. -/
def kernel : RectKernel G where
  K p q := T.op p.rect q.rect
  mono _ _ _ _ hp hq := T.mono (Corner.rect_mono hp) (Corner.rect_mono hq)
  comm p q := T.comm p.rect q.rect
  unit p := T.unit p.rect
  inside p q := T.rectangle_inside p q
  assoc p q r := T.rectangle_assoc_test p q r

/-- Restrict then extend returns the entire original operation. -/
theorem extend_restrict (x y : Endpoint G) : T.kernel.mul x y = T.op x y := by
  exact (T.rectangle_representation x y).symm

end JoinTNorm

namespace RectKernel
variable (B : RectKernel G)

def toJoinTNorm : JoinTNorm G where
  op := B.mul
  comm := B.mul_comm
  unit := B.mul_unit
  assoc := B.mul_assoc
  join_left := B.mul_join_left

/-- Extend then restrict returns the original kernel at every generator. -/
theorem restrict_extend (p q : Corner G) : B.toJoinTNorm.kernel.K p q = B.K p q := B.mul_rect p q

end RectKernel

/-- Residuated sections preserve arbitrary joins, derived from the adjunction
    alone. No monotonicity or continuity of op is separately assumed. -/
theorem adjoint_preserves_join (f r : Endpoint G -> Endpoint G)
    (adj : forall x z, f x≤z ↔ x≤r z) (P : Endpoint G -> Prop) :
    f (Endpoint.join G P) = Endpoint.join G (fun z => Exists fun x => P x ∧ z=f x) := by
  apply Endpoint.le_antisymmE G
  . apply (adj _ _).mpr
    apply Endpoint.join_le
    intro x hx
    exact (adj _ _).mp (Endpoint.le_join G ⟨x,hx,rfl⟩)
  . apply Endpoint.join_le
    rintro z ⟨x,hx,rfl⟩
    apply (adj _ _).mpr
    exact Endpoint.le_transE G (Endpoint.le_join G hx) ((adj _ _).mp (Endpoint.le_reflE G _))

/-- Thus every residuated commutative monoid operation is represented, and
    every represented operation is residuated. -/
def JoinTNorm.ofAdjoints
    (op res : Endpoint G -> Endpoint G -> Endpoint G)
    (comm : forall x y, op x y=op y x)
    (unit : forall x, op x (Corner.top G).rect=x)
    (assoc : forall x y z, op (op x y) z=op x (op y z))
    (adj : forall x y z, op x y≤z ↔ x≤res y z) : JoinTNorm G where
  op := op
  comm := comm
  unit := unit
  assoc := assoc
  join_left P y := adjoint_preserves_join (fun x => op x y) (res y) (fun x z => adj x y z) P


end
end Hutton78

#print axioms Hutton78.Endpoint.join
#print axioms Hutton78.Endpoint.le_join
#print axioms Hutton78.Endpoint.join_le
#print axioms Hutton78.Endpoint.rect_interpolate
#print axioms Hutton78.Corner.join_dense
#print axioms Hutton78.Corner.strict_dense
#print axioms Hutton78.RectKernel.mul_rect
#print axioms Hutton78.RectKernel.mul_comm
#print axioms Hutton78.RectKernel.mul_unit
#print axioms Hutton78.RectKernel.mul_join_left
#print axioms Hutton78.RectKernel.mul_join_right
#print axioms Hutton78.RectKernel.mul_assoc
#print axioms Hutton78.RectKernel.adjunction

#print axioms Hutton78.JoinTNorm.rectangle_representation
#print axioms Hutton78.JoinTNorm.rectangle_inside
#print axioms Hutton78.JoinTNorm.rectangle_assoc_test
#print axioms Hutton78.JoinTNorm.kernel
#print axioms Hutton78.JoinTNorm.extend_restrict
#print axioms Hutton78.RectKernel.restrict_extend
#print axioms Hutton78.adjoint_preserves_join
#print axioms Hutton78.JoinTNorm.ofAdjoints
