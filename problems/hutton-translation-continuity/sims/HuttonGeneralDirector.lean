import Std

/-! Core of the two-envelope formula. Rat is used for exact order algebra;
    real suprema, connectedness and compact continuity are analytic bridges. -/
namespace HuttonGeneralDirector

abbrev Profile := Rat → Rat

def Below (x y : Profile) : Prop := ∀ a, x a ≤ y a

def Admissible (x : Profile) : Prop :=
  (∀ a, 0 ≤ x a ∧ x a ≤ 1) ∧ (∀ a b, a ≤ b → x b ≤ x a)

def sharp (c : Rat) : Profile := fun _ => c

def rect (c h : Rat) : Profile := fun a => if a ≤ h then c else 0

def upper (c k : Rat) : Profile := fun a => if a ≤ k then 1 else c

/-- The strict-height supremum, stated via its exact order characterization. -/
def IsS (x : Profile) (b s : Rat) : Prop :=
  (∀ h, 1-b < h → h ≤ 1 → x h ≤ s) ∧
  (∀ t, t < s → ∃ h, 1-b < h ∧ h ≤ 1 ∧ t < x h)

theorem lower_rect (x : Profile) (hx : Admissible x) (h : Rat) :
    Below (rect (x h) h) x := by
  intro a
  unfold rect
  split
  · rename_i ha
    exact hx.2 a h ha
  · exact (hx.1 a).1

theorem upper_step (x : Profile) (hx : Admissible x) (b : Rat) :
    Below x (upper (x b) b) := by
  intro a
  unfold upper
  split
  · exact (hx.1 a).2
  · rename_i ha
    exact hx.2 b a (by grind)

theorem rect_collapsed (c h b : Rat) (hh : h ≤ 1) (hbh : b ≤ h)
    (hstrict : 1-b < h) (hc : 0 ≤ c) :
    rect c h b = c ∧ IsS (rect c h) b c := by
  constructor
  · simp [rect, hbh]
  · constructor
    · intro u _ _
      unfold rect
      split <;> grind
    · intro t ht
      exact ⟨h, hstrict, hh, by simpa [rect] using ht⟩

theorem upper_collapsed (c k b : Rat) (hk : k < b) (hb : b ≤ 1/2)
    (hbpos : 0 < b) :
    upper c k b = c ∧ IsS (upper c k) b c := by
  constructor
  · simp [upper, show ¬ b ≤ k by grind]
  · constructor
    · intro h hh _
      have hn : ¬ h ≤ k := by grind
      simp [upper, hn]
    · intro t ht
      refine ⟨1, by grind, by grind, ?_⟩
      have hn : ¬ (1 : Rat) ≤ k := by grind
      simpa [upper, hn] using ht

theorem sharp_collapsed (c b : Rat) (hb : 0 < b) :
    sharp c b = c ∧ IsS (sharp c) b c := by
  constructor
  · rfl
  · exact ⟨fun _ _ _ => Rat.le_refl, fun t ht => ⟨1, by grind, Rat.le_refl, ht⟩⟩

theorem sup_unique (x : Profile) (b s t : Rat) (hs : IsS x b s) (ht : IsS x b t) :
    s = t := by
  apply Rat.le_antisymm
  · apply Classical.byContradiction
    intro hn
    obtain ⟨h, h1, h2, h3⟩ := hs.2 t (by grind)
    have := ht.1 h h1 h2
    grind
  · apply Classical.byContradiction
    intro hn
    obtain ⟨h, h1, h2, h3⟩ := ht.2 s (by grind)
    have := hs.1 h h1 h2
    grind

theorem sup_mono {x y : Profile} {b sx sy : Rat} (hxy : Below x y)
    (hsx : IsS x b sx) (hsy : IsS y b sy) : sx ≤ sy := by
  apply Classical.byContradiction
  intro hn
  obtain ⟨h, h1, h2, h3⟩ := hsx.2 sy (by grind)
  have := hsy.1 h h1 h2
  have := hxy h
  grind

structure Endpoints (X : Type) where
  low : X → Rat
  high : X → Rat
  ordered : ∀ x, low x ≤ high x

def Sep {X : Type} (e : Endpoints X) (x y : X) (s : Rat) : Prop :=
  s ≤ e.high x - e.low y ∨ s ≤ e.high y - e.low x

def OpenAt {X : Type} (e : Endpoints X) (A : X → Prop) : Prop :=
  ∀ x, A x → ∃ s : Rat, 0 < s ∧ ∀ y, ¬ A y → Sep e x y s

def Modulus (f : Rat → Rat) : Prop :=
  ∀ s, 0 < s → ∃ t, 0 < t ∧ ∀ p q, s ≤ f p - f q → t ≤ p - q

theorem lower_threshold {X : Type} (e : Endpoints X) (t : Rat) :
    OpenAt e (fun x => t < e.low x) := by
  intro x hx
  change t < e.low x at hx
  refine ⟨e.low x-t, by grind, ?_⟩
  intro y hy
  change ¬ t < e.low y at hy
  have h := e.ordered x
  unfold Sep
  grind

theorem upper_threshold {X : Type} (e : Endpoints X) (t : Rat) :
    OpenAt e (fun x => e.high x < t) := by
  intro x hx
  change e.high x < t at hx
  refine ⟨t-e.high x, by grind, ?_⟩
  intro y hy
  change ¬ e.high y < t at hy
  have h := e.ordered x
  unfold Sep
  grind

theorem bad_lower_witness {X Y : Type} (e : Endpoints X) (d : Endpoints Y)
    (F : X → Y) (x y : X) (c : Rat)
    (hx : e.low x = c ∧ e.high x = c) (hy : e.low y = c ∧ e.high y = c)
    (hbad : d.low (F y) < d.low (F x)) :
    ∃ A : Y → Prop, OpenAt d A ∧ ¬ OpenAt e (fun t => A (F t)) := by
  refine ⟨fun v => d.low (F y) < d.low v, lower_threshold d _, ?_⟩
  intro ho
  obtain ⟨s, hs, hsep⟩ := ho x hbad
  have h := hsep y (by grind)
  unfold Sep at h
  grind

theorem bad_upper_witness {X Y : Type} (e : Endpoints X) (d : Endpoints Y)
    (F : X → Y) (x y : X) (c : Rat)
    (hx : e.low x = c ∧ e.high x = c) (hy : e.low y = c ∧ e.high y = c)
    (hbad : d.high (F x) < d.high (F y)) :
    ∃ A : Y → Prop, OpenAt d A ∧ ¬ OpenAt e (fun t => A (F t)) := by
  refine ⟨fun v => d.high v < d.high (F y), upper_threshold d _, ?_⟩
  intro ho
  obtain ⟨s, hs, hsep⟩ := ho x hbad
  have h := hsep y (by grind)
  unfold Sep at h
  grind

/-- Two explicit envelope tests imply the cross-grade sandwich for every
    admissible input, not just for sharp points or rectangular elements.
    `imageApprox` is the analytic consequence of continuous monotone f. -/
theorem two_envelope_sandwich {X : Type} (F : X → X) (f : Rat → Rat)
    (E : X → Profile) (S : X → Rat → Rat)
    (R U : Rat → Rat → X) (a b : Rat) (hb : 0 < b) (hb1 : b ≤ 1/2)
    (hmono : ∀ x y, (∀ t, 0 < t → t ≤ 1 → E x t ≤ E y t) →
      ∀ t, 0 < t → t ≤ 1 → E (F x) t ≤ E (F y) t)
    (hR : ∀ c h, 0 ≤ c → c ≤ 1 → 0 < h → h ≤ 1 →
      ∀ t, 0 < t → t ≤ 1 → E (R c h) t = rect c h t)
    (hU : ∀ c, 0 ≤ c → c ≤ 1 → ∀ t, 0 < t → t ≤ 1 → E (U c b) t = upper c b t)
    (lowerTest : ∀ c h, 0 ≤ c → c ≤ 1 → 1-b < h → h ≤ 1 →
      f c ≤ S (F (R c h)) a)
    (upperTest : ∀ c, 0 ≤ c → c ≤ 1 → E (F (U c b)) a ≤ f c)
    (x : X) (hx : Admissible (E x)) (ha : 0 < a) (ha1 : a ≤ 1/2)
    (hs : IsS (E (F x)) a (S (F x) a))
    (hsLower : ∀ h, 1-b < h → h ≤ 1 → IsS (E (F (R (E x h) h))) a (S (F (R (E x h) h)) a))
    (imageApprox : ∀ t, t < f (S x b) → ∃ h, 1-b < h ∧ h ≤ 1 ∧ t < f (E x h)) :
    f (S x b) ≤ S (F x) a ∧ E (F x) a ≤ f (E x b) := by
  constructor
  · apply Classical.byContradiction
    intro hn
    obtain ⟨h, h1, h2, h3⟩ := imageApprox (S (F x) a) (by grind)
    have hl := lowerTest (E x h) h (hx.1 h).1 (hx.1 h).2 h1 h2
    have hbelo : ∀ t, 0 < t → t ≤ 1 → E (R (E x h) h) t ≤ E x t := by
      intro t ht ht1
      rw [hR _ _ (hx.1 h).1 (hx.1 h).2 (by grind) h2 t ht ht1]
      exact lower_rect (E x) hx h t
    have hhS := hsLower h h1 h2
    obtain ⟨t, ht1, ht2, ht3⟩ := hhS.2 (S (F x) a) (by grind)
    have hle := hmono _ _ hbelo t (by grind) ht2
    have hsup := hs.1 t ht1 ht2
    grind
  · have habove : ∀ t, 0 < t → t ≤ 1 → E x t ≤ E (U (E x b) b) t := by
      intro t ht ht1
      rw [hU _ (hx.1 b).1 (hx.1 b).2 t ht ht1]
      exact upper_step (E x) hx b t
    exact Rat.le_trans (hmono _ _ habove a ha (by grind)) (upperTest _ (hx.1 b).1 (hx.1 b).2)

theorem transfer {X Y : Type} (e : Endpoints X) (d : Endpoints Y)
    (F : X → Y) (f : Rat → Rat) (hf : Modulus f)
    (hlo : ∀ x, f (e.low x) ≤ d.low (F x))
    (hhi : ∀ x, d.high (F x) ≤ f (e.high x))
    (A : Y → Prop) (hA : OpenAt d A) :
    OpenAt e (fun x => A (F x)) := by
  intro x hx
  obtain ⟨s, hs, hsep⟩ := hA (F x) hx
  obtain ⟨t, ht, hmod⟩ := hf s hs
  refine ⟨t, ht, ?_⟩
  intro y hy
  have h := hsep (F y) hy
  unfold Sep at h ⊢
  rcases h with h | h
  · left
    apply hmod (e.high x) (e.low y)
    have := hhi x
    have := hlo y
    grind
  · right
    apply hmod (e.high y) (e.low x)
    have := hhi y
    have := hlo x
    grind

/-- Full strict-cut aggregation: any candidate loss D with grade transfer
    whenever a>b+D bounds the loss of every nontrivial subset. No supremum
    is assumed attained. The real strict-cut equivalence supplies htest. -/
theorem defect_upper {X : Type} (e : Rat → Endpoints X) (F : X → X)
    (tau : (X → Prop) → Rat) (D : Rat) (hD : 0 ≤ D)
    (hnonneg : ∀ A, 0 ≤ tau A)
    (htest : ∀ A a, 0 < a → a < tau A → OpenAt (e a) A)
    (hbound : ∀ A b, 0 < b → OpenAt (e b) A → b ≤ tau A)
    (htransfer : ∀ A a b, 0 < b → b+D < a → a < tau A →
      OpenAt (e a) A → OpenAt (e b) (fun x => A (F x)))
    (A : X → Prop) : tau A - tau (fun x => A (F x)) ≤ D := by
  apply Classical.byContradiction
  intro hn
  let B : X → Prop := fun x => A (F x)
  have hB := hnonneg B
  let b := (tau B + (tau A-D))/2
  let a := (b+D+tau A)/2
  have hb : 0 < b := by dsimp [b, B] at *; grind
  have hba : b+D < a := by dsimp [a, b, B] at *; grind
  have ha : a < tau A := by dsimp [a, b, B] at *; grind
  have hap : 0 < a := by grind
  have hopen := htransfer A a b hb hba ha (htest A a hap ha)
  have h := hbound B b hb hopen
  dsimp [b, B] at *
  grind

/-- The coupled rectangle multiplication in scaled log-height coordinates.
    Physical width r>0 and scaled log-height L=-r log h>=0.
    The product is (rs,L+M). These are exact ordered monoid laws. -/
structure LogCorner where
  r : Rat
  l : Rat
  rpos : 0 < r
  rle : r ≤ 1
  lnonneg : 0 ≤ l

def lcMul (x y : LogCorner) : LogCorner :=
  ⟨x.r*y.r, x.l+y.l, Rat.mul_pos x.rpos y.rpos,
    Rat.le_trans (Rat.mul_le_mul_of_nonneg_right x.rle (Rat.le_of_lt y.rpos)) (by simpa using y.rle),
    Rat.add_nonneg x.lnonneg y.lnonneg⟩

def lcUnit : LogCorner := ⟨1,0,by decide,by decide,by decide⟩

def lcLE (x y : LogCorner) : Prop := x.r ≤ y.r ∧ y.l*x.r ≤ x.l*y.r

theorem lc_ext (x y : LogCorner) (hr : x.r = y.r) (hl : x.l = y.l) : x = y := by
  cases x; cases y; simp_all

theorem lc_assoc (x y z : LogCorner) : lcMul (lcMul x y) z = lcMul x (lcMul y z) := by
  apply lc_ext
  · exact Rat.mul_assoc _ _ _
  · exact Rat.add_assoc _ _ _

theorem lc_comm (x y : LogCorner) : lcMul x y = lcMul y x := by
  apply lc_ext
  · exact Rat.mul_comm _ _
  · exact Rat.add_comm _ _

theorem lc_identity (x : LogCorner) : lcMul x lcUnit = x := by
  apply lc_ext
  · exact Rat.mul_one _
  · exact Rat.add_zero _

theorem lc_monotone (x y z : LogCorner) (hxy : lcLE x y) :
    lcLE (lcMul x z) (lcMul y z) := by
  constructor
  · exact Rat.mul_le_mul_of_nonneg_right hxy.1 (Rat.le_of_lt z.rpos)
  · change (y.l+z.l)*(x.r*z.r) ≤ (x.l+z.l)*(y.r*z.r)
    have hz := Rat.mul_le_mul_of_nonneg_left hxy.1 z.lnonneg
    have h : (y.l+z.l)*x.r ≤ (x.l+z.l)*y.r := by
      rw [Rat.add_mul, Rat.add_mul]
      have := hxy.2
      grind
    rw [← Rat.mul_assoc, ← Rat.mul_assoc]
    exact Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt z.rpos)

theorem lc_contractive (x y : LogCorner) : lcLE (lcMul x y) x := by
  have hy : lcLE y lcUnit := by
    constructor
    · exact y.rle
    · change 0*y.r ≤ y.l*1
      simpa using y.lnonneg
  have h := lc_monotone y lcUnit x hy
  rw [lc_comm y x, lc_comm lcUnit x, lc_identity] at h
  exact h

/-- A sharp corner (s,0) strictly lowers every nontrivial physical height.
    Its log-height L/(r*s) is larger than L/r, expressed without division. -/
theorem lc_sharp_shrink (x s : LogCorner) (hs : s.l = 0)
    (hslt : s.r < 1) (hx : 0 < x.l) :
    x.l * (x.r*s.r) < (lcMul x s).l * x.r := by
  change x.l*(x.r*s.r) < (x.l+s.l)*x.r
  rw [hs, Rat.add_zero, ← Rat.mul_assoc]
  have hp := Rat.mul_pos hx x.rpos
  have hm := Rat.mul_lt_mul_of_pos_left hslt hp
  simpa using hm

#print axioms lower_rect
#print axioms upper_step
#print axioms rect_collapsed
#print axioms upper_collapsed
#print axioms sharp_collapsed
#print axioms sup_unique
#print axioms sup_mono
#print axioms bad_lower_witness
#print axioms bad_upper_witness
#print axioms two_envelope_sandwich
#print axioms transfer
#print axioms defect_upper
#print axioms lc_assoc
#print axioms lc_comm
#print axioms lc_identity
#print axioms lc_monotone
#print axioms lc_contractive
#print axioms lc_sharp_shrink
end HuttonGeneralDirector
