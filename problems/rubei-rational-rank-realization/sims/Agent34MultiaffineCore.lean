import Std

/-!
Finite algebraic core of rational approximation on a multiaffine zero set.
No Real type or topology is claimed here.  The interpolation theorems are
generic over an ordered field; edge roots use Lean's actual rational numbers.
-/

namespace Agent34Multiaffine

open Lean.Grind

def Vertex : Nat → Type
  | 0 => Unit
  | n+1 => Bool × Vertex n

inductive Adjacent : {n : Nat} → Vertex n → Vertex n → Prop
  | head {n : Nat} (a b : Bool) (x : Vertex n) (hab : a ≠ b) :
      Adjacent (n := n+1) (a,x) (b,x)
  | tail {n : Nat} (a : Bool) {x y : Vertex n} (h : Adjacent x y) :
      Adjacent (n := n+1) (a,x) (a,y)

theorem Adjacent.symm {n : Nat} {x y : Vertex n} (h : Adjacent x y) :
    Adjacent y x := by
  induction h with
  | head a b x h => exact .head b a x h.symm
  | tail a h ih => exact .tail a ih

/-- A nonconstant labeling of a finite cube changes across some cube edge. -/
theorem cube_edge_cut {β : Type} (n : Nat) (f : Vertex n → β)
    (x y : Vertex n) (hxy : f x ≠ f y) :
    ∃ u v, Adjacent u v ∧ f u ≠ f v := by
  classical
  induction n with
  | zero =>
      cases x
      cases y
      exact False.elim (hxy rfl)
  | succ n ih =>
      obtain ⟨a,x⟩ := x
      obtain ⟨b,y⟩ := y
      by_cases heq : f (a,x) = f (a,y)
      · have hab : a ≠ b := by
          intro h
          subst b
          exact hxy heq
        exact ⟨(a,y), (b,y), .head a b y hab, fun h => hxy (heq.trans h)⟩
      · obtain ⟨u,v,huv,hf⟩ := ih (fun z => f (a,z)) x y heq
        exact ⟨(a,u), (a,v), .tail a huv, hf⟩

/-- Opposite nonzero rational signs can be found on a single cube edge. -/
theorem rational_sign_edge (n : Nat) (f : Vertex n → Rat)
    (hnz : ∀ v, f v ≠ 0) (x y : Vertex n)
    (hx : f x < 0) (hy : 0 < f y) :
    ∃ u v, Adjacent u v ∧ f u < 0 ∧ 0 < f v := by
  let sign : Vertex n → Bool := fun v => decide (f v < 0)
  have hy' : ¬ f y < 0 := Rat.not_lt.mpr (Rat.le_of_lt hy)
  have hdiff : sign x ≠ sign y := by simp [sign, hx, hy']
  obtain ⟨u,v,ha,hs⟩ := cube_edge_cut n sign x y hdiff
  by_cases hu : f u < 0
  · have hv' : ¬ f v < 0 := by
      intro hv
      apply hs
      simp [sign, hu, hv]
    have hv : 0 < f v := Rat.lt_of_le_of_ne (Rat.not_lt.mp hv') (hnz v).symm
    exact ⟨u,v,ha,hu,hv⟩
  · have hv : f v < 0 := by
      by_cases hv : f v < 0
      · exact hv
      · exact False.elim (hs (by simp [sign, hu, hv]))
    have hu' : 0 < f u := Rat.lt_of_le_of_ne (Rat.not_lt.mp hu) (hnz u).symm
    exact ⟨v,u,ha.symm,hv,hu'⟩

def mix {K : Type} [Field K] (a b t : K) : K := (1-t)*a+t*b

theorem rational_affine_root (a b : Rat) (ha : a < 0) (hb : 0 < b) :
    ∃ t : Rat, 0 < t ∧ t < 1 ∧ mix a b t = 0 := by
  have hden : 0 < b-a := by grind
  have hden0 : b-a ≠ 0 := (Rat.ne_of_lt hden).symm
  refine ⟨-a/(b-a), ?_, ?_, ?_⟩
  · apply (Rat.lt_div_iff hden).mpr
    simp only [Rat.zero_mul]
    grind
  · apply (Rat.div_lt_iff hden).mpr
    simp only [Rat.one_mul]
    grind
  · have hc : (-a/(b-a))*(b-a) = -a := Rat.div_mul_cancel hden0
    unfold mix
    grind

def Point (K : Type) : Nat → Type
  | 0 => Unit
  | n+1 => K × Point K n

def interpolate {K : Type} [Field K] : (n : Nat) → Point K n → (Vertex n → K) → K
  | 0, _, f => f ()
  | n+1, (t,ts), f => mix (interpolate n ts (fun v => f (false,v)))
      (interpolate n ts (fun v => f (true,v))) t

def InteriorParameters {K : Type} [Field K] [LT K] :
    (n : Nat) → Point K n → Prop
  | 0, _ => True
  | n+1, (t,ts) => 0 < t ∧ t < 1 ∧ InteriorParameters n ts

def corner {K : Type} : (n : Nat) → Point K n → Point K n → Vertex n → Point K n
  | 0, _, _, _ => ()
  | n+1, (a,as), (b,bs), (v,vs) => (if v then b else a, corner n as bs vs)

def boxPoint {K : Type} [Field K] :
    (n : Nat) → Point K n → Point K n → Point K n → Point K n
  | 0, _, _, _ => ()
  | n+1, (a,as), (b,bs), (t,ts) => (mix a b t, boxPoint n as bs ts)

/-- Separate affinity in every coordinate, with no derivative assumptions. -/
def MultiAffine {K : Type} [Field K] : (n : Nat) → (Point K n → K) → Prop
  | 0, _ => True
  | n+1, f =>
      (∀ a b t xs, f (mix a b t,xs) = mix (f (a,xs)) (f (b,xs)) t) ∧
      (∀ a, MultiAffine n (fun xs => f (a,xs)))

theorem multiaffine_interpolation {K : Type} [Field K]
    (n : Nat) (f : Point K n → K) (hf : MultiAffine n f)
    (lo hi t : Point K n) :
    f (boxPoint n lo hi t) = interpolate n t (fun v => f (corner n lo hi v)) := by
  induction n with
  | zero =>
      cases lo
      cases hi
      cases t
      rfl
  | succ n ih =>
      obtain ⟨a,as⟩ := lo
      obtain ⟨b,bs⟩ := hi
      obtain ⟨s,ss⟩ := t
      change f (mix a b s, boxPoint n as bs ss) = _
      rw [hf.1]
      rw [ih (fun xs => f (a,xs)) (hf.2 a), ih (fun xs => f (b,xs)) (hf.2 b)]
      rfl

structure RationalEmbedding (K : Type) [Field K] [LT K] where
  map : Rat → K
  map_zero : map 0 = 0
  map_one : map 1 = 1
  map_add : ∀ a b, map (a+b) = map a + map b
  map_sub : ∀ a b, map (a-b) = map a - map b
  map_mul : ∀ a b, map (a*b) = map a * map b
  lt_iff : ∀ a b, a < b ↔ map a < map b

def rationalSelfEmbedding : RationalEmbedding Rat where
  map := id
  map_zero := rfl
  map_one := rfl
  map_add := fun _ _ => rfl
  map_sub := fun _ _ => rfl
  map_mul := fun _ _ => rfl
  lt_iff := fun _ _ => Iff.rfl

theorem RationalEmbedding.map_mix {K : Type} [Field K] [LT K]
    (e : RationalEmbedding K) (a b t : Rat) :
    e.map (mix a b t) = mix (e.map a) (e.map b) (e.map t) := by
  unfold mix
  rw [e.map_add, e.map_mul, e.map_mul, e.map_sub, e.map_one]

def pointMix {K : Type} [Field K] :
    (n : Nat) → Point K n → Point K n → K → Point K n
  | 0, _, _, _ => ()
  | n+1, (a,as), (b,bs), t => (mix a b t, pointMix n as bs t)

def mapPoint {K L : Type} (e : K → L) : (n : Nat) → Point K n → Point L n
  | 0, _ => ()
  | n+1, (a,as) => (e a, mapPoint e n as)

theorem mix_self {K : Type} [Field K] (a t : K) : mix a a t = a := by
  unfold mix
  grind

theorem pointMix_self {K : Type} [Field K] (n : Nat) (a : Point K n) (t : K) :
    pointMix n a a t = a := by
  induction n with
  | zero => cases a; rfl
  | succ n ih =>
      obtain ⟨a,as⟩ := a
      simp only [pointMix, mix_self, ih]
      rfl

theorem mapPoint_corner {K L : Type} (e : K → L) (n : Nat)
    (lo hi : Point K n) (v : Vertex n) :
    mapPoint e n (corner n lo hi v) =
      corner n (mapPoint e n lo) (mapPoint e n hi) v := by
  induction n with
  | zero => rfl
  | succ n ih =>
      obtain ⟨a,as⟩ := lo
      obtain ⟨b,bs⟩ := hi
      obtain ⟨v,vs⟩ := v
      cases v <;> simp only [corner, mapPoint, Bool.false_eq_true, ite_false, ite_true, ih] <;> rfl

theorem mapPoint_mix {K : Type} [Field K] [LT K] (e : RationalEmbedding K)
    (n : Nat) (a b : Point Rat n) (t : Rat) :
    mapPoint e.map n (pointMix n a b t) =
      pointMix n (mapPoint e.map n a) (mapPoint e.map n b) (e.map t) := by
  induction n with
  | zero => rfl
  | succ n ih =>
      obtain ⟨a,as⟩ := a
      obtain ⟨b,bs⟩ := b
      simp only [pointMix, mapPoint, e.map_mix, ih]
      rfl

/-- Separate affinity is affine on every actual cube edge. -/
theorem multiaffine_edge {K : Type} [Field K]
    (n : Nat) (f : Point K n → K) (hf : MultiAffine n f)
    (lo hi : Point K n) (u v : Vertex n) (huv : Adjacent u v) (t : K) :
    f (pointMix n (corner n lo hi u) (corner n lo hi v) t) =
      mix (f (corner n lo hi u)) (f (corner n lo hi v)) t := by
  induction huv with
  | head a b x hab =>
      obtain ⟨l,ls⟩ := lo
      obtain ⟨h,hs⟩ := hi
      simp only [corner, pointMix, pointMix_self]
      exact hf.1 _ _ _ _
  | tail a huv ih =>
      obtain ⟨l,ls⟩ := lo
      obtain ⟨h,hs⟩ := hi
      simp only [corner, pointMix, mix_self]
      exact ih (fun xs => f (if a then h else l,xs))
        (hf.2 (if a then h else l)) ls hs

def InBox {K : Type} [LE K] : (n : Nat) → Point K n → Point K n → Point K n → Prop
  | 0, _, _, _ => True
  | n+1, (l,ls), (h,hs), (x,xs) => l ≤ x ∧ x ≤ h ∧ InBox n ls hs xs

def OrderedBox {K : Type} [LE K] : (n : Nat) → Point K n → Point K n → Prop
  | 0, _, _ => True
  | n+1, (l,ls), (h,hs) => l ≤ h ∧ OrderedBox n ls hs

def StrictBox {K : Type} [LT K] : (n : Nat) → Point K n → Point K n → Point K n → Prop
  | 0, _, _, _ => True
  | n+1, (l,ls), (h,hs), (x,xs) => l < x ∧ x < h ∧ StrictBox n ls hs xs

def normalizedPoint {K : Type} [Field K] :
    (n : Nat) → Point K n → Point K n → Point K n → Point K n
  | 0, _, _, _ => ()
  | n+1, (l,ls), (h,hs), (x,xs) => ((x-l)/(h-l), normalizedPoint n ls hs xs)

def DenseRationals {K : Type} [Field K] [LT K] (e : RationalEmbedding K) : Prop :=
  ∀ a b : K, a < b → ∃ q : Rat, a < e.map q ∧ e.map q < b

section Ordered

variable {K : Type} [Field K] [LE K] [LT K]
  [Std.IsLinearOrder K] [Std.LawfulOrderLT K] [OrderedRing K]

omit [OrderedRing K] in
theorem RationalEmbedding.le_iff (e : RationalEmbedding K) (a b : Rat) :
    a ≤ b ↔ e.map a ≤ e.map b := by
  calc
    a ≤ b ↔ ¬ b < a := Rat.not_lt.symm
    _ ↔ ¬ e.map b < e.map a := not_congr (e.lt_iff b a)
    _ ↔ e.map a ≤ e.map b := Std.not_lt

theorem normalized_scalar {lo hi x : K} (hl : lo < x) (hh : x < hi) :
    0 < (x-lo)/(hi-lo) ∧ (x-lo)/(hi-lo) < 1 ∧
    mix lo hi ((x-lo)/(hi-lo)) = x := by
  have hd : 0 < hi-lo := by grind
  have hd0 : hi-lo ≠ 0 := by grind
  have hx : 0 < x-lo := by grind
  refine ⟨?_,?_,?_⟩
  · rw [Field.div_eq_mul_inv]
    exact OrderedRing.mul_pos hx (Field.IsOrdered.inv_pos_iff.mpr hd)
  · rw [Field.div_eq_mul_inv]
    apply (Field.IsOrdered.mul_inv_lt_iff_lt_mul (x-lo) 1 hd).mpr
    grind
  · have hc : ((x-lo)/(hi-lo))*(hi-lo) = x-lo := Field.div_mul_cancel hd0
    unfold mix
    grind

theorem normalizedPoint_spec (n : Nat) (lo hi x : Point K n)
    (hx : StrictBox n lo hi x) :
    InteriorParameters n (normalizedPoint n lo hi x) ∧
    boxPoint n lo hi (normalizedPoint n lo hi x) = x := by
  induction n with
  | zero => cases x; exact ⟨trivial,rfl⟩
  | succ n ih =>
      obtain ⟨l,ls⟩ := lo
      obtain ⟨h,hs⟩ := hi
      obtain ⟨x,xs⟩ := x
      obtain ⟨ht0,ht1,hteq⟩ := normalized_scalar hx.1 hx.2.1
      obtain ⟨htail,heq⟩ := ih ls hs xs hx.2.2
      refine ⟨⟨ht0,ht1,htail⟩,?_⟩
      change (mix l h ((x-l)/(h-l)), boxPoint n ls hs (normalizedPoint n ls hs xs)) = (x,xs)
      rw [hteq,heq]

theorem mix_pos {a b t : K} (ha : 0 < a) (hb : 0 < b)
    (ht0 : 0 < t) (ht1 : t < 1) : 0 < mix a b t := by
  have ht : 0 < 1-t := by grind
  have hl := OrderedRing.mul_pos ht ha
  have hr := OrderedRing.mul_pos ht0 hb
  unfold mix
  grind

theorem mix_neg {a b t : K} (ha : a < 0) (hb : b < 0)
    (ht0 : 0 < t) (ht1 : t < 1) : mix a b t < 0 := by
  have ht : 0 < 1-t := by grind
  have hl := OrderedRing.mul_neg_of_pos_of_neg ht ha
  have hr := OrderedRing.mul_neg_of_pos_of_neg ht0 hb
  unfold mix
  grind

theorem mix_in_interval {lo hi a b t : K}
    (hla : lo ≤ a) (hah : a ≤ hi) (hlb : lo ≤ b) (hbh : b ≤ hi)
    (ht0 : 0 ≤ t) (ht1 : t ≤ 1) : lo ≤ mix a b t ∧ mix a b t ≤ hi := by
  have hnt : 0 ≤ 1-t := by grind
  have hla' := OrderedRing.mul_le_mul_of_nonneg_left hla hnt
  have hah' := OrderedRing.mul_le_mul_of_nonneg_left hah hnt
  have hlb' := OrderedRing.mul_le_mul_of_nonneg_left hlb ht0
  have hbh' := OrderedRing.mul_le_mul_of_nonneg_left hbh ht0
  unfold mix
  constructor <;> grind

omit [Field K] [LT K] [Std.LawfulOrderLT K] [OrderedRing K] in
theorem corner_in_box (n : Nat) (lo hi : Point K n) (hbox : OrderedBox n lo hi)
    (v : Vertex n) : InBox n lo hi (corner n lo hi v) := by
  induction n with
  | zero => trivial
  | succ n ih =>
      obtain ⟨l,ls⟩ := lo
      obtain ⟨h,hs⟩ := hi
      obtain ⟨v,vs⟩ := v
      have htail := ih ls hs hbox.2 vs
      cases v
      · exact ⟨Std.le_refl _,hbox.1,htail⟩
      · exact ⟨hbox.1,Std.le_refl _,htail⟩

theorem pointMix_in_box (n : Nat) (lo hi a b : Point K n) (t : K)
    (ha : InBox n lo hi a) (hb : InBox n lo hi b)
    (ht0 : 0 ≤ t) (ht1 : t ≤ 1) : InBox n lo hi (pointMix n a b t) := by
  induction n with
  | zero => trivial
  | succ n ih =>
      obtain ⟨l,ls⟩ := lo
      obtain ⟨h,hs⟩ := hi
      obtain ⟨a,as⟩ := a
      obtain ⟨b,bs⟩ := b
      obtain ⟨hlo,hhi⟩ := mix_in_interval ha.1 ha.2.1 hb.1 hb.2.1 ht0 ht1
      exact ⟨hlo,hhi,ih ls hs as bs ha.2.2 hb.2.2⟩

theorem interpolate_pos (n : Nat) (t : Point K n) (f : Vertex n → K)
    (ht : InteriorParameters n t) (hf : ∀ v, 0 < f v) :
    0 < interpolate n t f := by
  induction n with
  | zero => exact hf ()
  | succ n ih =>
      obtain ⟨a,ts⟩ := t
      exact mix_pos (ih ts _ ht.2.2 (fun v => hf (false,v)))
        (ih ts _ ht.2.2 (fun v => hf (true,v))) ht.1 ht.2.1

theorem interpolate_neg (n : Nat) (t : Point K n) (f : Vertex n → K)
    (ht : InteriorParameters n t) (hf : ∀ v, f v < 0) :
    interpolate n t f < 0 := by
  induction n with
  | zero => exact hf ()
  | succ n ih =>
      obtain ⟨a,ts⟩ := t
      exact mix_neg (ih ts _ ht.2.2 (fun v => hf (false,v)))
        (ih ts _ ht.2.2 (fun v => hf (true,v))) ht.1 ht.2.1

/-- A zero interior interpolation of rational corner values yields a rational
zero corner or an adjacent pair with a rational root strictly inside its edge. -/
theorem zero_interpolation_rational_edge (e : RationalEmbedding K)
    (n : Nat) (t : Point K n) (f : Vertex n → Rat)
    (ht : InteriorParameters n t)
    (hz : interpolate n t (fun v => e.map (f v)) = 0) :
    (∃ v, f v = 0) ∨
    (∃ u v q, Adjacent u v ∧ f u < 0 ∧ 0 < f v ∧
      0 < q ∧ q < 1 ∧ mix (f u) (f v) q = 0) := by
  classical
  by_cases hzero : ∃ v, f v = 0
  · exact Or.inl hzero
  have hnz (v) : f v ≠ 0 := fun h => hzero ⟨v,h⟩
  have hnegative : ∃ v, f v < 0 := by
    by_cases h : ∃ v, f v < 0
    · exact h
    · have hp (v) : 0 < f v :=
        Rat.lt_of_le_of_ne (Rat.not_lt.mp (fun hv => h ⟨v,hv⟩)) (hnz v).symm
      have hkp (v) : 0 < e.map (f v) := by
        rw [← e.map_zero]
        exact (e.lt_iff 0 (f v)).mp (hp v)
      have hc := interpolate_pos n t _ ht hkp
      rw [hz] at hc
      exact False.elim (Std.lt_irrefl hc)
  have hpositive : ∃ v, 0 < f v := by
    by_cases h : ∃ v, 0 < f v
    · exact h
    · have hn (v) : f v < 0 :=
        Rat.lt_of_le_of_ne (Rat.not_lt.mp (fun hv => h ⟨v,hv⟩)) (hnz v)
      have hkn (v) : e.map (f v) < 0 := by
        rw [← e.map_zero]
        exact (e.lt_iff (f v) 0).mp (hn v)
      have hc := interpolate_neg n t _ ht hkn
      rw [hz] at hc
      exact False.elim (Std.lt_irrefl hc)
  obtain ⟨x,hx⟩ := hnegative
  obtain ⟨y,hy⟩ := hpositive
  obtain ⟨u,v,ha,hu,hv⟩ := rational_sign_edge n f hnz x y hx hy
  obtain ⟨q,hq0,hq1,hqz⟩ := rational_affine_root (f u) (f v) hu hv
  exact Or.inr ⟨u,v,q,ha,hu,hv,hq0,hq1,hqz⟩

/-- Arbitrary-dimensional algebraic box theorem.  If a separately affine
function has rational values at all rational box corners and vanishes at an
interior interpolation point, it has a rational zero in that same closed box.
Density of rational endpoints and real topology are not hypotheses or claims
of this finite algebraic theorem. -/
theorem rational_zero_in_box (e : RationalEmbedding K)
    (n : Nat) (f : Point K n → K) (hf : MultiAffine n f)
    (lo hi : Point Rat n) (hbox : OrderedBox n lo hi)
    (t : Point K n) (ht : InteriorParameters n t)
    (values : Vertex n → Rat)
    (hvalues : ∀ v, f (corner n (mapPoint e.map n lo) (mapPoint e.map n hi) v) =
      e.map (values v))
    (hz : f (boxPoint n (mapPoint e.map n lo) (mapPoint e.map n hi) t) = 0) :
    ∃ q : Point Rat n, InBox n lo hi q ∧ f (mapPoint e.map n q) = 0 := by
  have hinterp := multiaffine_interpolation n f hf
    (mapPoint e.map n lo) (mapPoint e.map n hi) t
  have hfun : (fun v => f (corner n (mapPoint e.map n lo) (mapPoint e.map n hi) v)) =
      (fun v => e.map (values v)) := funext hvalues
  rw [hfun, hz] at hinterp
  obtain hcorner | hedge := zero_interpolation_rational_edge e n t values ht hinterp.symm
  · obtain ⟨v,hv⟩ := hcorner
    refine ⟨corner n lo hi v,corner_in_box n lo hi hbox v,?_⟩
    rw [mapPoint_corner, hvalues, hv, e.map_zero]
  · obtain ⟨u,v,a,ha,hu,hv,ha0,ha1,haz⟩ := hedge
    refine ⟨pointMix n (corner n lo hi u) (corner n lo hi v) a,?_,?_⟩
    · exact pointMix_in_box n lo hi _ _ a
        (corner_in_box n lo hi hbox u) (corner_in_box n lo hi hbox v)
        (Rat.le_of_lt ha0) (Rat.le_of_lt ha1)
    · rw [mapPoint_mix, mapPoint_corner, mapPoint_corner]
      rw [multiaffine_edge n f hf _ _ u v ha (e.map a)]
      rw [hvalues, hvalues, ← e.map_mix, haz, e.map_zero]

theorem rational_zero_in_box_at_point (e : RationalEmbedding K)
    (n : Nat) (f : Point K n → K) (hf : MultiAffine n f)
    (lo hi : Point Rat n) (hbox : OrderedBox n lo hi)
    (x : Point K n)
    (hx : StrictBox n (mapPoint e.map n lo) (mapPoint e.map n hi) x)
    (values : Vertex n → Rat)
    (hvalues : ∀ v, f (corner n (mapPoint e.map n lo) (mapPoint e.map n hi) v) =
      e.map (values v)) (hz : f x = 0) :
    ∃ q : Point Rat n, InBox n lo hi q ∧ f (mapPoint e.map n q) = 0 := by
  obtain ⟨ht,heq⟩ := normalizedPoint_spec n _ _ x hx
  apply rational_zero_in_box e n f hf lo hi hbox _ ht values hvalues
  rw [heq,hz]

/-- Rational density supplies a closed rational box between an interior point
and the boundary of any prescribed open coordinate box. -/
theorem rational_box_sandwich (e : RationalEmbedding K) (hdense : DenseRationals e)
    (n : Nat) (lo hi x : Point K n) (hx : StrictBox n lo hi x) :
    ∃ a b : Point Rat n, OrderedBox n a b ∧
      StrictBox n (mapPoint e.map n a) (mapPoint e.map n b) x ∧
      (∀ q : Point Rat n, InBox n a b q → StrictBox n lo hi (mapPoint e.map n q)) := by
  induction n with
  | zero => exact ⟨(),(),trivial,trivial,fun _ _ => trivial⟩
  | succ n ih =>
      obtain ⟨l,ls⟩ := lo
      obtain ⟨h,hs⟩ := hi
      obtain ⟨x,xs⟩ := x
      obtain ⟨a,hla,hax⟩ := hdense l x hx.1
      obtain ⟨b,hxb,hbh⟩ := hdense x h hx.2.1
      obtain ⟨as,bs,horder,hinner,houter⟩ := ih ls hs xs hx.2.2
      have hab : a ≤ b := Rat.le_of_lt ((e.lt_iff a b).mpr (by grind))
      refine ⟨(a,as),(b,bs),⟨hab,horder⟩,⟨hax,hxb,hinner⟩,?_⟩
      intro q hq
      obtain ⟨q,qs⟩ := q
      have haq : e.map a ≤ e.map q := (e.le_iff a q).mp hq.1
      have hqb : e.map q ≤ e.map b := (e.le_iff q b).mp hq.2.1
      exact ⟨by grind,by grind,houter qs hq.2.2⟩

/-- Order-box form of density in arbitrary finite dimension.  In an ordered
field with dense embedded rationals, every separately affine function which
maps rational points to rational values has a rational zero in every open
coordinate box around each of its zeros.  Instantiation with Real and the
identification of open boxes with Euclidean neighborhoods remain external. -/
theorem rational_zeros_dense_in_boxes (e : RationalEmbedding K)
    (hdense : DenseRationals e) (n : Nat)
    (f : Point K n → K) (hf : MultiAffine n f)
    (hrational : ∀ q : Point Rat n, ∃ r : Rat, f (mapPoint e.map n q) = e.map r)
    (x : Point K n) (hz : f x = 0) (lo hi : Point K n) (hx : StrictBox n lo hi x) :
    ∃ q : Point Rat n, StrictBox n lo hi (mapPoint e.map n q) ∧
      f (mapPoint e.map n q) = 0 := by
  classical
  obtain ⟨a,b,horder,hinner,houter⟩ := rational_box_sandwich e hdense n lo hi x hx
  have hcorners (v : Vertex n) :
      ∃ r : Rat, f (corner n (mapPoint e.map n a) (mapPoint e.map n b) v) = e.map r := by
    rw [← mapPoint_corner]
    exact hrational (corner n a b v)
  let values : Vertex n → Rat := fun v => Classical.choose (hcorners v)
  have hvalues (v : Vertex n) :
      f (corner n (mapPoint e.map n a) (mapPoint e.map n b) v) = e.map (values v) :=
    Classical.choose_spec (hcorners v)
  obtain ⟨q,hq,hqz⟩ := rational_zero_in_box_at_point e n f hf a b horder x hinner
    values hvalues hz
  exact ⟨q,houter q hq,hqz⟩

end Ordered

theorem rationalSelf_dense : DenseRationals rationalSelfEmbedding := by
  intro a b hab
  refine ⟨(a+b)/2,?_,?_⟩
  · change a < (a+b)/2
    apply (Rat.lt_div_iff (by decide : (0 : Rat) < 2)).mpr
    grind
  · change (a+b)/2 < b
    apply (Rat.div_lt_iff (by decide : (0 : Rat) < 2)).mpr
    grind

end Agent34Multiaffine

#print axioms Agent34Multiaffine.cube_edge_cut
#print axioms Agent34Multiaffine.rational_affine_root
#print axioms Agent34Multiaffine.interpolate_pos
#print axioms Agent34Multiaffine.multiaffine_interpolation
#print axioms Agent34Multiaffine.zero_interpolation_rational_edge
#print axioms Agent34Multiaffine.multiaffine_edge
#print axioms Agent34Multiaffine.rational_zero_in_box
#print axioms Agent34Multiaffine.rational_zeros_dense_in_boxes
#print axioms Agent34Multiaffine.rationalSelf_dense
#check Agent34Multiaffine.rational_zeros_dense_in_boxes
