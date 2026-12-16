import Std
open Lean.Grind Std
namespace SectionComparability105
set_option maxHeartbeats 1500000
set_option linter.unusedSectionVars false

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
variable {d : Nat}
abbrev Vec (R : Type) (d : Nat) := Fin d -> R

def vadd (x v : Vec R d) : Vec R d := fun j => x j + v j
def vsub (x v : Vec R d) : Vec R d := fun j => x j - v j
def scale (t : R) (v : Vec R d) : Vec R d := fun j => t * v j
def mix (t : R) (x y : Vec R d) : Vec R d := fun j => (1-t)*x j+t*y j

def ConvexSet (Q : Vec R d -> Prop) : Prop :=
  forall p q t, Q p -> Q q -> 0 <= t -> t <= 1 -> Q (mix t p q)
def ConvexFn (f : Vec R d -> R) : Prop :=
  forall p q t, 0 <= t -> t <= 1 -> f (mix t p q) <= (1-t)*f p+t*f q
def AffineFn (h : Vec R d -> R) : Prop :=
  forall p q t, h (mix t p q) = (1-t)*h p+t*h q
def Supports (h f : Vec R d -> R) (x : Vec R d) : Prop :=
  AffineFn h /\ h x = f x /\ forall z, h z <= f z

def gap (f : Vec R d -> R) (x v : Vec R d) : R :=
  f (vadd x v) + f (vsub x v) - 2*f x

def Section {I : Type} (Q : Vec R d -> Prop) (f : I -> Vec R d -> R)
    (a : R) (x v : Vec R d) : Prop :=
  Q (vadd x v) /\ Q (vsub x v) /\ forall i, gap (f i) x v <= 2*a

-- All vector identities are genuine pointwise identities on Fin d -> R.
theorem midpoint (x v : Vec R d) : mix (1/2) (vadd x v) (vsub x v) = x := by
  funext j
  simp [mix, vadd, vsub]
  grind

theorem add_mix (x v : Vec R d) (t : R) :
    mix t x (vadd x v) = vadd x (scale t v) := by
  funext j
  simp [mix, vadd, scale]
  grind

theorem sub_mix (x v : Vec R d) (t : R) :
    mix t x (vsub x v) = vsub x (scale t v) := by
  funext j
  simp [mix, vsub, scale]
  grind

theorem low_plus (x v w : Vec R d) (c : R) :
    mix c (vadd x w) (vadd x (scale (1/4) v)) =
      vadd (vadd x (scale (c/4) v)) (scale (1-c) w) := by
  funext j
  simp [mix, vadd, scale]
  grind

theorem low_minus (x v w : Vec R d) (c : R) :
    mix c (vsub x w) (vadd x (scale (1/4) v)) =
      vsub (vadd x (scale (c/4) v)) (scale (1-c) w) := by
  funext j
  simp [mix, vadd, vsub, scale]
  grind

theorem high_plus (x v w : Vec R d) (c : R) (hc : 0 < c) :
    mix (c/(1+c)) (vadd (vadd x (scale (c/4) v)) w) (vsub x (scale (1/4) v)) =
      vadd x (scale (1/(1+c)) w) := by
  have hn : Not ((1+c : R) = 0) := by grind
  funext j
  simp [mix, vadd, vsub, scale]
  grind

theorem high_minus (x v w : Vec R d) (c : R) (hc : 0 < c) :
    mix (c/(1+c)) (vsub (vadd x (scale (c/4) v)) w) (vsub x (scale (1/4) v)) =
      vsub x (scale (1/(1+c)) w) := by
  have hn : Not ((1+c : R) = 0) := by grind
  funext j
  simp [mix, vadd, vsub, scale]
  grind

theorem affine_gap_zero (h : Vec R d -> R) (hh : AffineFn h) (x v : Vec R d) :
    gap h x v = 0 := by
  have he := hh (vadd x v) (vsub x v) (1/2)
  rw [midpoint] at he
  unfold gap
  grind

theorem normalize_convex (f h : Vec R d -> R) (hf : ConvexFn f) (hh : AffineFn h) :
    ConvexFn (fun z => f z - h z) := by
  intro p q t ht ht1
  have hf' := hf p q t ht ht1
  have hh' := hh p q t
  grind

theorem normalize_gap (f h : Vec R d -> R) (hh : AffineFn h) (x v : Vec R d) :
    gap (fun z => f z - h z) x v = gap f x v := by
  have he := affine_gap_zero h hh x v
  unfold gap at *
  grind

theorem quarter_bound (g : Vec R d -> R) (hg : ConvexFn g) (x v : Vec R d) (a : R)
    (hz : g x = 0) (hn : forall z, 0 <= g z) (hv : gap g x v <= 2*a) :
    g (vadd x (scale (1/4) v)) <= a/2 /\
      g (vsub x (scale (1/4) v)) <= a/2 := by
  have hp := hg x (vadd x v) (1/4) (by grind) (by grind)
  have hm := hg x (vsub x v) (1/4) (by grind) (by grind)
  rw [add_mix] at hp
  rw [sub_mix] at hm
  have hnp := hn (vadd x v)
  have hnm := hn (vsub x v)
  unfold gap at hv
  grind

theorem small_center_bound (g : Vec R d -> R) (hg : ConvexFn g) (x v : Vec R d) (a c : R)
    (hc : 0 < c) (hc1 : c < 1) (hz : g x = 0) (hn : forall z, 0 <= g z)
    (hv : gap g x v <= 2*a) :
    g (vadd x (scale (c/4) v)) <= c*a/2 := by
  have ht : 0 <= c/4 := by grind
  have ht1 : c/4 <= 1 := by grind
  have hp := hg x (vadd x v) (c/4) ht ht1
  rw [add_mix] at hp
  have hnm := hn (vsub x v)
  unfold gap at hv
  have hb : g (vadd x v) <= 2*a := by grind
  have hmul := OrderedRing.mul_le_mul_of_nonneg_left hb ht
  have he : c/4 * (2*a) = c*a/2 := by grind
  rw [he] at hmul
  rw [hz] at hp
  have hp0 : g (vadd x (scale (c/4) v)) <= c/4*g (vadd x v) := by grind
  exact IsPreorder.le_trans _ _ _ hp0 hmul

-- Analytic supporting-hyperplane existence is deliberately an explicit premise.
-- This is the actual set-inclusion theorem for any indexed family of convex functions.
theorem section_compare {I : Type} (Q : Vec R d -> Prop) (f : I -> Vec R d -> R)
    (a c : R) (x v : Vec R d) (hQ : ConvexSet Q) (hf : forall i, ConvexFn (f i))
    (hs : forall i, Exists fun h => Supports h (f i) x)
    (ha : 0 <= a) (hc : 0 < c) (hc1 : c < 1) (hv : Section Q f a x v) :
    (forall w, Section Q f a x w ->
       Section Q f a (vadd x (scale (c/4) v)) (scale (1-c) w)) /\
    (forall w, Section Q f a (vadd x (scale (c/4) v)) w ->
       Section Q f a x (scale (1/(1+c)) w)) := by
  have hx := hQ (vadd x v) (vsub x v) (1/2) hv.1 hv.2.1 (by grind) (by grind)
  rw [midpoint] at hx
  have hp := hQ x (vadd x v) (1/4) hx hv.1 (by grind) (by grind)
  rw [add_mix] at hp
  have hm := hQ x (vsub x v) (1/4) hx hv.2.1 (by grind) (by grind)
  rw [sub_mix] at hm
  constructor
  · intro w hw
    refine ⟨?_, ?_, ?_⟩
    · rw [← low_plus x v w c]
      exact hQ _ _ c hw.1 hp (by grind) (by grind)
    · rw [← low_minus x v w c]
      exact hQ _ _ c hw.2.1 hp (by grind) (by grind)
    · intro i
      obtain ⟨h,hh,hhx,hhl⟩ := hs i
      let g := fun z => f i z - h z
      have hg : ConvexFn g := normalize_convex (f i) h (hf i) hh
      have hz : g x = 0 := by dsimp [g]; grind
      have hn : forall z, 0 <= g z := by intro z; dsimp [g]; have := hhl z; grind
      have hv' : gap g x v <= 2*a := by rw [normalize_gap (f i) h hh]; exact hv.2.2 i
      have hw' : gap g x w <= 2*a := by rw [normalize_gap (f i) h hh]; exact hw.2.2 i
      have hquarter := (quarter_bound g hg x v a hz hn hv').1
      have hcp : 0 <= c := by grind
      have hcm : 0 <= 1-c := by grind
      have h1 := hg (vadd x w) (vadd x (scale (1/4) v)) c hcp (by grind)
      have h2 := hg (vsub x w) (vadd x (scale (1/4) v)) c hcp (by grind)
      rw [low_plus] at h1
      rw [low_minus] at h2
      have h3 := hn (vadd x (scale (c/4) v))
      have hwSum : g (vadd x w)+g (vsub x w) <= 2*a := by unfold gap at hw'; grind
      have h4 := OrderedRing.mul_le_mul_of_nonneg_left hwSum hcm
      have h5 := OrderedRing.mul_le_mul_of_nonneg_left hquarter hcp
      have h6 := OrderedRing.mul_le_mul_of_nonneg_right ha hcp
      rw [← normalize_gap (f i) h hh]
      change gap g _ _ <= _
      unfold gap
      grind
  · intro w hw
    have hden : 0 < (1+c : R) := by grind
    have hn0 : Not ((1+c : R) = 0) := by grind
    have hi : 0 <= (1+c : R)⁻¹ := Field.IsOrdered.inv_nonneg_iff.mpr (by grind)
    have ht : 0 <= c/(1+c) := by
      have := OrderedRing.mul_nonneg (Preorder.le_of_lt hc) hi
      grind
    have ht1 : c/(1+c) <= 1 := by
      have he := OrderedRing.mul_le_mul_of_nonneg_right (show c <= 1+c by grind) hi
      grind
    refine ⟨?_, ?_, ?_⟩
    · rw [← high_plus x v w c hc]
      exact hQ _ _ _ hw.1 hm ht ht1
    · rw [← high_minus x v w c hc]
      exact hQ _ _ _ hw.2.1 hm ht ht1
    · intro i
      obtain ⟨h,hh,hhx,hhl⟩ := hs i
      let g := fun z => f i z - h z
      have hg : ConvexFn g := normalize_convex (f i) h (hf i) hh
      have hz : g x = 0 := by dsimp [g]; grind
      have hn : forall z, 0 <= g z := by intro z; dsimp [g]; have := hhl z; grind
      have hv' : gap g x v <= 2*a := by rw [normalize_gap (f i) h hh]; exact hv.2.2 i
      have hw' : gap g (vadd x (scale (c/4) v)) w <= 2*a := by rw [normalize_gap (f i) h hh]; exact hw.2.2 i
      have hquarter := (quarter_bound g hg x v a hz hn hv').2
      have hcenter := small_center_bound g hg x v a c hc hc1 hz hn hv'
      have h1 := hg (vadd (vadd x (scale (c/4) v)) w) (vsub x (scale (1/4) v)) (c/(1+c)) ht ht1
      have h2 := hg (vsub (vadd x (scale (c/4) v)) w) (vsub x (scale (1/4) v)) (c/(1+c)) ht ht1
      rw [high_plus x v w c hc] at h1
      rw [high_minus x v w c hc] at h2
      have hcp : 0 <= c := by grind
      have hsmall := OrderedRing.mul_le_mul_of_nonneg_left hquarter hcp
      have hsum : g (vadd (vadd x (scale (c/4) v)) w) + g (vsub (vadd x (scale (c/4) v)) w) + 2*c*g (vsub x (scale (1/4) v)) <= 2*a*(1+c) := by
        unfold gap at hw'
        grind
      have hcoef : 1-c/(1+c) = 1/(1+c) := by grind
      rw [hcoef] at h1 h2
      have hpos : 0 <= 1/(1+c) := by grind
      have hmul := OrderedRing.mul_le_mul_of_nonneg_left hsum hpos
      have he : (1/(1+c))*(2*a*(1+c))=2*a := by grind
      rw [he] at hmul
      have htotal := OrderedAdd.add_le_add h1 h2
      have he' : (1/(1+c)*g (vadd (vadd x (scale (c/4) v)) w) + c/(1+c)*g (vsub x (scale (1/4) v))) +
          (1/(1+c)*g (vsub (vadd x (scale (c/4) v)) w) + c/(1+c)*g (vsub x (scale (1/4) v))) =
          (1/(1+c))*(g (vadd (vadd x (scale (c/4) v)) w) + g (vsub (vadd x (scale (c/4) v)) w) + 2*c*g (vsub x (scale (1/4) v))) := by grind
      rw [he'] at htotal
      have htfinal := IsPreorder.le_trans _ _ _ htotal hmul
      rw [← normalize_gap (f i) h hh]
      change gap g _ _ <= _
      unfold gap
      rw [hz]
      grind

#print axioms section_compare
end SectionComparability105
