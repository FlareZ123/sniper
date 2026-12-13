import Std
open Lean.Grind Std
namespace EqualDiameter40
set_option linter.unusedSectionVars false

variable {R : Type} [Field R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

abbrev Pt (R : Type) := R × R
structure Tri (R : Type) where
  a : Pt R
  b : Pt R
  c : Pt R

def orient (a b p : Pt R) : R := (b.1-a.1)*(p.2-a.2)-(b.2-a.2)*(p.1-a.1)
def valid (T : Tri R) : Prop := 0 < orient T.a T.b T.c
def inside (T : Tri R) (p : Pt R) : Prop :=
  0 ≤ orient T.a T.b p ∧ 0 ≤ orient T.b T.c p ∧ 0 ≤ orient T.c T.a p
def inner (T : Tri R) (p : Pt R) : Prop :=
  0 < orient T.a T.b p ∧ 0 < orient T.b T.c p ∧ 0 < orient T.c T.a p

def lerp (a b : Pt R) (t : R) : Pt R := ((1-t)*a.1+t*b.1,(1-t)*a.2+t*b.2)

theorem orient_reverse (a b p : Pt R) : orient b a p = - orient a b p := by
  simp [orient]; grind

theorem orient_cycle (a b p : Pt R) : orient a b p = orient b p a := by
  simp [orient]; grind

theorem orient_lerp (a b c p : Pt R) (t : R) :
    orient a (lerp a b t) p = t * orient a b p ∧
    orient (lerp a b t) b p = (1-t) * orient a b p ∧
    orient (lerp a b t) c p = t * orient b c p - (1-t) * orient c a p := by
  simp [orient,lerp]; grind

theorem valid_cut (a b c : Pt R) (t : R) (ht : 0 < t) (ht' : t < 1)
    (hv : valid (⟨a,b,c⟩ : Tri R)) :
    valid (⟨a,lerp a b t,c⟩ : Tri R) ∧ valid (⟨lerp a b t,b,c⟩ : Tri R) := by
  have h := orient_lerp a b c c t
  simp [valid] at hv ⊢
  have h1 := OrderedRing.mul_pos ht hv
  have h2 := OrderedRing.mul_pos (show 0 < 1-t by grind) hv
  grind

theorem inside_cut (a b c p : Pt R) (t : R) (ht : 0 < t) (ht' : t < 1) :
    inside (⟨a,b,c⟩ : Tri R) p ↔
    inside (⟨a,lerp a b t,c⟩ : Tri R) p ∨ inside (⟨lerp a b t,b,c⟩ : Tri R) p := by
  obtain ⟨h1,h2,h3⟩ := orient_lerp a b c p t
  have h4 := orient_reverse (lerp a b t) c p
  have hs : 0 < 1-t := by grind
  have hab1 := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := 0) (b := orient a b p) ht
  have hab2 := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := 0) (b := orient a b p) hs
  simp [inside] at *
  constructor
  · intro ⟨hab,hbc,hca⟩
    have hp := OrderedRing.mul_nonneg (show 0 ≤ t by grind) hab
    have hq := OrderedRing.mul_nonneg (show 0 ≤ 1-t by grind) hab
    by_cases h : 0 ≤ orient (lerp a b t) c p
    · left; grind
    · right; grind
  · intro h
    rcases h with ⟨had,hdc,hca⟩ | ⟨hdb,hbc,hcd⟩
    · have hp := OrderedRing.mul_nonneg (show 0 ≤ 1-t by grind) hca
      have hbc' : 0 ≤ t * orient b c p := by grind
      have he := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := 0) (b := orient b c p) ht
      grind
    · have hp := OrderedRing.mul_nonneg (show 0 ≤ t by grind) hbc
      have hca' : 0 ≤ (1-t) * orient c a p := by grind
      have he := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := 0) (b := orient c a p) hs
      grind

theorem inner_cut (a b c p : Pt R) (t : R) (ht : 0 < t) (ht' : t < 1) :
    (inner (⟨a,lerp a b t,c⟩ : Tri R) p → inner (⟨a,b,c⟩ : Tri R) p) ∧
    (inner (⟨lerp a b t,b,c⟩ : Tri R) p → inner (⟨a,b,c⟩ : Tri R) p) ∧
    ¬ (inner (⟨a,lerp a b t,c⟩ : Tri R) p ∧ inner (⟨lerp a b t,b,c⟩ : Tri R) p) := by
  obtain ⟨h1,h2,h3⟩ := orient_lerp a b c p t
  have h4 := orient_reverse (lerp a b t) c p
  have hs : 0 < 1-t := by grind
  have hab1 := Field.IsOrdered.mul_lt_mul_iff_of_pos_left (a := 0) (b := orient a b p) ht
  have hab2 := Field.IsOrdered.mul_lt_mul_iff_of_pos_left (a := 0) (b := orient a b p) hs
  simp only [inner] at *
  refine ⟨?_,?_,?_⟩
  · intro ⟨had,hdc,hca⟩
    have hp := OrderedRing.mul_pos hs hca
    have hbc' : 0 < t * orient b c p := by grind
    have he := Field.IsOrdered.mul_lt_mul_iff_of_pos_left (a := 0) (b := orient b c p) ht
    grind
  · intro ⟨hdb,hbc,hcd⟩
    have hp := OrderedRing.mul_pos ht hbc
    have hca' : 0 < (1-t) * orient c a p := by grind
    have he := Field.IsOrdered.mul_lt_mul_iff_of_pos_left (a := 0) (b := orient c a p) hs
    grind
  · grind

-- The metric induced by two unit vectors with dot product c.
def q (c : R) (p : Pt R) : R := p.1*p.1+p.2*p.2+2*c*p.1*p.2
def dist2 (c : R) (p r : Pt R) : R := q c (p.1-r.1,p.2-r.2)
def F (c x y : R) : R := x*x+y*y-2*c*x*y

theorem dist_symm (c : R) (p r : Pt R) : dist2 c p r = dist2 c r p := by
  simp [dist2,q]; grind

def diam2 (c d : R) (T : Tri R) : Prop :=
  dist2 c T.a T.b ≤ d ∧ dist2 c T.b T.c ≤ d ∧ dist2 c T.c T.a ≤ d ∧
  (dist2 c T.a T.b = d ∨ dist2 c T.b T.c = d ∨ dist2 c T.c T.a = d)

theorem diam2_cycle (c d : R) (a b p : Pt R) :
    diam2 c d (⟨a,b,p⟩ : Tri R) ↔ diam2 c d (⟨b,p,a⟩ : Tri R) := by
  simp [diam2]; grind

-- Exact chord algebra and metric monotonicity on the relevant domain.
theorem chord_mono (c x₁ x₂ y : R) (hc : c ≤ 1) (hy : 0 ≤ y)
    (hxy : y ≤ x₁) (hx : x₁ ≤ x₂) : F c x₁ y ≤ F c x₂ y := by
  have hcy := OrderedRing.mul_le_mul_of_nonneg_right hc hy
  have hprod := OrderedRing.mul_nonneg (show 0 ≤ x₂-x₁ by grind)
    (show 0 ≤ x₂+x₁-2*c*y by grind)
  unfold F
  grind

theorem sq_nonneg' (x : R) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact OrderedRing.mul_nonneg h h
  · exact OrderedRing.mul_nonneg_of_nonpos_of_nonpos (by grind) (by grind)

theorem sq_mono (x y : R) (hx : 0 ≤ x) (hxy : x ≤ y) : x*x ≤ y*y := by
  have h := OrderedRing.mul_nonneg (show 0 ≤ y-x by grind) (show 0 ≤ y+x by grind)
  grind

theorem sq_strict_mono (x y : R) (hx : 0 ≤ x) (hxy : x < y) : x*x < y*y := by
  have h := OrderedRing.mul_pos (show 0 < y-x by grind) (show 0 < y+x by grind)
  grind

theorem sq_le_iff (x y : R) (hx : 0 ≤ x) (hy : 0 ≤ y) : x*x ≤ y*y ↔ x ≤ y := by
  constructor
  · intro h; by_cases hn : x ≤ y
    · exact hn
    have h' := sq_strict_mono y x hy (by grind)
    grind
  · exact sq_mono x y hx

theorem sq_eq_iff (x y : R) (hx : 0 ≤ x) (hy : 0 ≤ y) : x*x = y*y ↔ x = y := by
  constructor
  · intro h
    have h1 := (sq_le_iff x y hx hy).mp (by grind)
    have h2 := (sq_le_iff y x hy hx).mp (by grind)
    grind
  · intro h; grind

-- A semantic partition: positive oriented area; exact closed-set coverage;
-- every tile's strict interior is in the parent strict interior;
-- pairwise disjoint strict interiors. It permits T-junctions.
def separated (U V : Tri R) : Prop := ∀ p : Pt R, ¬ (inner U p ∧ inner V p)
def Partition (T : Tri R) (ts : List (Tri R)) : Prop :=
  (∀ U ∈ ts, valid U) ∧
  (∀ p : Pt R, inside T p ↔ ∃ U ∈ ts, inside U p) ∧
  (∀ U ∈ ts, ∀ p : Pt R, inner U p → inner T p) ∧
  ts.Pairwise separated

def Good (c d : R) (ts : List (Tri R)) : Prop := ∀ U ∈ ts, diam2 c d U

theorem singleton_part (T : Tri R) (hv : valid T) : Partition T [T] := by
  simp [Partition,hv]

theorem singleton_good (c d : R) (T : Tri R) (h : diam2 c d T) : Good c d [T] := by
  simp [Good,h]

theorem good_append (c d : R) (us vs : List (Tri R)) (hu : Good c d us) (hv : Good c d vs) :
    Good c d (us ++ vs) := by
  intro U hU
  rcases List.mem_append.mp hU with h|h
  · exact hu U h
  · exact hv U h

theorem part_combine (T U V : Tri R) (us vs : List (Tri R))
    (hu : Partition U us) (hv : Partition V vs)
    (hcover : ∀ p, inside T p ↔ inside U p ∨ inside V p)
    (hsubU : ∀ p, inner U p → inner T p) (hsubV : ∀ p, inner V p → inner T p)
    (hsep : separated U V) : Partition T (us ++ vs) := by
  obtain ⟨hu1,hu2,hu3,hu4⟩ := hu
  obtain ⟨hv1,hv2,hv3,hv4⟩ := hv
  refine ⟨?_,?_,?_,?_⟩
  · intro W hw
    rcases List.mem_append.mp hw with h|h
    · exact hu1 W h
    · exact hv1 W h
  · intro p
    rw [hcover p,hu2 p,hv2 p]
    simp only [List.mem_append]
    constructor
    · rintro (⟨W,hw,hwp⟩|⟨W,hw,hwp⟩)
      · exact ⟨W,Or.inl hw,hwp⟩
      · exact ⟨W,Or.inr hw,hwp⟩
    · rintro ⟨W,hw|hw,hwp⟩
      · exact Or.inl ⟨W,hw,hwp⟩
      · exact Or.inr ⟨W,hw,hwp⟩
  · intro W hw p hwp
    rcases List.mem_append.mp hw with h|h
    · exact hsubU p (hu3 W h p hwp)
    · exact hsubV p (hv3 W h p hwp)
  · apply List.pairwise_append.mpr
    refine ⟨hu4,hv4,?_⟩
    intro A ha B hb p hp
    exact hsep p ⟨hu3 A ha p hp.1,hv3 B hb p hp.2⟩

theorem part_cut (a b c : Pt R) (t : R) (ht : 0 < t) (ht' : t < 1)
    (us vs : List (Tri R))
    (hu : Partition (⟨a,lerp a b t,c⟩ : Tri R) us)
    (hv : Partition (⟨lerp a b t,b,c⟩ : Tri R) vs) :
    Partition (⟨a,b,c⟩ : Tri R) (us ++ vs) := by
  apply part_combine _ _ _ _ _ hu hv
  · intro p; exact inside_cut a b c p t ht ht'
  · intro p; exact (inner_cut a b c p t ht ht').1
  · intro p; exact (inner_cut a b c p t ht ht').2.1
  · intro p; exact (inner_cut a b c p t ht ht').2.2

theorem inside_cycle (a b c p : Pt R) :
    inside (⟨a,b,c⟩ : Tri R) p ↔ inside (⟨b,c,a⟩ : Tri R) p := by
  simp [inside]; grind

theorem inner_cycle (a b c p : Pt R) :
    inner (⟨a,b,c⟩ : Tri R) p ↔ inner (⟨b,c,a⟩ : Tri R) p := by
  simp only [inner]; grind

theorem valid_cycle (a b c : Pt R) : valid (⟨a,b,c⟩ : Tri R) ↔ valid (⟨b,c,a⟩ : Tri R) := by
  unfold valid
  change (0 < orient a b c) ↔ (0 < orient b c a)
  rw [orient_cycle]

theorem part_cycle (a b c : Pt R) (us : List (Tri R)) :
    Partition (⟨a,b,c⟩ : Tri R) us ↔ Partition (⟨b,c,a⟩ : Tri R) us := by
  constructor <;> intro ⟨h1,h2,h3,h4⟩ <;> refine ⟨h1,?_,?_,h4⟩
  · intro p; rw [← inside_cycle a b c p]; exact h2 p
  · intro U hu p hp; exact (inner_cycle a b c p).mp (h3 U hu p hp)
  · intro p; rw [inside_cycle a b c p]; exact h2 p
  · intro U hu p hp; exact (inner_cycle a b c p).mpr (h3 U hu p hp)

-- Convenient ray-triangle and exact ratio facts.
def O : Pt R := (0,0)
def X (x : R) : Pt R := (x,0)
def Y (y : R) : Pt R := (0,y)
def RT (x y : R) : Tri R := ⟨O,X x,Y y⟩

theorem ratio_spec (x y : R) (hx : 0 < x) (hxy : x < y) :
    0 < x/y ∧ x/y < 1 ∧ (x/y)*y = x := by
  have hy : 0 < y := by grind
  have hn : y ≠ 0 := by grind
  have hi := Field.IsOrdered.inv_pos_iff.mpr hy
  have hp := OrderedRing.mul_pos hx hi
  have hlt := OrderedRing.mul_lt_mul_of_pos_right hxy hi
  have hc := Field.mul_inv_cancel hn
  rw [Field.div_eq_mul_inv]
  grind

theorem ray_valid (x y : R) (hx : 0 < x) (hy : 0 < y) : valid (RT x y) := by
  have h := OrderedRing.mul_pos hx hy
  simp [RT,valid,orient,O,X,Y]; grind

theorem ray_cut_x (x x' y : R) (hx : 0 < x) (hxx' : x < x')
    (us vs : List (Tri R)) (hu : Partition (RT x y) us)
    (hv : Partition (⟨X x,X x',Y y⟩ : Tri R) vs) : Partition (RT x' y) (us++vs) := by
  obtain ⟨hp,hl,he⟩ := ratio_spec x x' hx hxx'
  have he' : lerp O (X x') (x/x') = X x := by
    simp [lerp,O,X]; grind
  have h := part_cut O (X x') (Y y) (x/x') hp hl us vs
  rw [he'] at h
  exact h hu hv


theorem ray_cut_y (x y y' : R) (hy : 0 < y) (hyy' : y < y')
    (us vs : List (Tri R)) (hu : Partition (RT x y) us)
    (hv : Partition (⟨Y y',Y y,X x⟩ : Tri R) vs) : Partition (RT x y') (vs++us) := by
  obtain ⟨hp,hl,he⟩ := ratio_spec y y' hy hyy'
  have ht : 0 < 1-y/y' := by grind
  have ht' : 1-y/y' < 1 := by grind
  have hd : lerp (Y y') O (1-y/y') = Y y := by
    simp [lerp,Y,O]; grind
  have h := part_cut (Y y') O (X x) (1-y/y') ht ht' vs us
  rw [hd] at h
  have hu' := (part_cycle (Y y) O (X x) us).mpr hu
  have h' := h hv hu'
  exact (part_cycle (Y y') O (X x) (vs++us)).mp h'

theorem valid_xcap (x x' y : R) (hxx' : x < x') (hy : 0 < y) :
    valid (⟨X x,X x',Y y⟩ : Tri R) := by
  have h := OrderedRing.mul_pos (show 0 < x'-x by grind) hy
  simp [valid,orient,X,Y]; grind

theorem valid_ycap (x y y' : R) (hx : 0 < x) (hyy' : y < y') :
    valid (⟨Y y',Y y,X x⟩ : Tri R) := by
  have h := OrderedRing.mul_pos hx (show 0 < y'-y by grind)
  simp [valid,orient,X,Y]; grind

theorem ray_dists (c x y : R) :
    dist2 c O (X x) = x*x ∧ dist2 c (X x) (Y y) = F c x y ∧
    dist2 c (Y y) O = y*y := by
  simp [dist2,q,F,O,X,Y]; grind

theorem cap_x_dists (c x x' y : R) :
    dist2 c (X x) (X x') = (x'-x)*(x'-x) ∧
    dist2 c (X x') (Y y) = F c x' y ∧
    dist2 c (Y y) (X x) = F c x y := by
  simp [dist2,q,F,X,Y]; grind

theorem cap_y_dists (c x y y' : R) :
    dist2 c (Y y') (Y y) = (y'-y)*(y'-y) ∧
    dist2 c (Y y) (X x) = F c x y ∧
    dist2 c (X x) (Y y') = F c x y' := by
  simp [dist2,q,F,X,Y]; grind

-- The actual two band tiles are certified in the same metric and orientation
-- as the closed-set partition. The two end chords carry the common diameter.
theorem band_good (c D x x' y y' : R) (hc : c ≤ 1) (_hD : 0 < D)
    (hx : D ≤ x) (hxx' : x < x') (hy : 0 ≤ y) (hyy' : y < y')
    (hyD : y' ≤ D) (hstep : x'-x ≤ D)
    (hchord : F c x y = D*D) (hchord' : F c x' y' = D*D) :
    diam2 c (D*D) (⟨Y y',Y y,X x⟩ : Tri R) ∧
    diam2 c (D*D) (⟨X x,X x',Y y'⟩ : Tri R) := by
  have hdiag := chord_mono c x x' y' hc (by grind) (by grind) (by grind)
  have hxside := sq_mono (x'-x) D (by grind) hstep
  have hyside := sq_mono (y'-y) D (by grind) (by grind)
  obtain ⟨h1,h2,h3⟩ := cap_y_dists c x y y'
  obtain ⟨h4,h5,h6⟩ := cap_x_dists c x x' y'
  simp [diam2]; grind

-- Base band (y=0, x=D) is a ray triangle and one x-cap.
theorem first_band (c D x y : R) (hc : c ≤ 1) (hD : 0 < D)
    (hx : D < x) (hy : 0 < y) (hyD : y ≤ D) (hstep : x-D ≤ D)
    (hchord : F c x y = D*D) :
    ∃ ts : List (Tri R), ts.length = 2 ∧ Partition (RT x y) ts ∧ Good c (D*D) ts := by
  let U := RT D y
  let V : Tri R := ⟨X D,X x,Y y⟩
  have hu := singleton_part U (ray_valid D y hD hy)
  have hv := singleton_part V (valid_xcap D x y hx hy)
  have hpart := ray_cut_x D x y hD hx [U] [V] hu hv
  have hdiag := chord_mono c D x y hc (by grind) hyD (by grind)
  have hyside := sq_mono y D (by grind) hyD
  have hxside := sq_mono (x-D) D (by grind) hstep
  obtain ⟨h1,h2,h3⟩ := ray_dists c D y
  obtain ⟨h4,h5,h6⟩ := cap_x_dists c D x y
  have hgu : diam2 c (D*D) U := by simp [U,RT,diam2]; grind
  have hgv : diam2 c (D*D) V := by simp [V,diam2]; grind
  exact ⟨[U]++[V],rfl,hpart,good_append c (D*D) [U] [V]
    (singleton_good _ _ _ hgu) (singleton_good _ _ _ hgv)⟩

-- Extend any previously verified dissection by one equal-chord band.
theorem append_band (c D x x' y y' : R) (hc : c ≤ 1) (hD : 0 < D)
    (hx : D ≤ x) (hxx' : x < x') (hy : 0 < y) (hyy' : y < y')
    (hyD : y' ≤ D) (hstep : x'-x ≤ D)
    (hchord : F c x y = D*D) (hchord' : F c x' y' = D*D)
    (ts : List (Tri R)) (hp : Partition (RT x y) ts) (hg : Good c (D*D) ts) :
    ∃ us : List (Tri R), us.length = ts.length+2 ∧ Partition (RT x' y') us ∧ Good c (D*D) us := by
  let U : Tri R := ⟨Y y',Y y,X x⟩
  let V : Tri R := ⟨X x,X x',Y y'⟩
  have hxpos : 0 < x := by grind
  have hypos : 0 < y' := by grind
  have hu := singleton_part U (valid_ycap x y y' hxpos hyy')
  have hv := singleton_part V (valid_xcap x x' y' hxx' hypos)
  have h1 := ray_cut_y x y y' hy hyy' ts [U] hp hu
  have h2 := ray_cut_x x x' y' hxpos hxx' ([U]++ts) [V] h1 hv
  obtain ⟨hgu,hgv⟩ := band_good c D x x' y y' hc hD hx hxx' (by grind) hyy' hyD hstep hchord hchord'
  refine ⟨([U]++ts)++[V],?_,h2,?_⟩
  · simp
  · exact good_append _ _ _ _ (good_append _ _ _ _ (singleton_good _ _ _ hgu) hg) (singleton_good _ _ _ hgv)

-- Last cap attaches the strip sequence to the full input triangle.
theorem finish_odd (c D L h b : R) (hL : 0 < L) (hh : 0 < h) (hhb : h < b)
    (hchord : F c L h = D*D) (hshort : F c L b ≤ D*D) (hrad : (b-h)*(b-h) ≤ D*D)
    (ts : List (Tri R)) (hp : Partition (RT L h) ts) (hg : Good c (D*D) ts) :
    ∃ us : List (Tri R), us.length = ts.length+1 ∧ Partition (RT L b) us ∧ Good c (D*D) us := by
  let U : Tri R := ⟨Y b,Y h,X L⟩
  have hu := singleton_part U (valid_ycap L h b hL hhb)
  have hp' := ray_cut_y L h b hh hhb ts [U] hp hu
  obtain ⟨h1,h2,h3⟩ := cap_y_dists c L h b
  have hgu : diam2 c (D*D) U := by simp [U,diam2]; grind
  exact ⟨[U]++ts,by simp,hp',good_append _ _ _ _ (singleton_good _ _ _ hgu) hg⟩

-- A sqrt interface, satisfied by the ordinary nonnegative square root in R.
-- No unproved global axioms: it is an explicit hypothesis on the field.
def SqrtSpec (s : R → R) : Prop := ∀ z, 0 ≤ z → 0 ≤ s z ∧ s z*s z = z

theorem sqrt_mono (s : R → R) (hs : SqrtSpec s) (a b : R) (ha : 0 ≤ a) (hab : a ≤ b) : s a ≤ s b := by
  obtain ⟨h1,h2⟩ := hs a ha
  obtain ⟨h3,h4⟩ := hs b (by grind)
  exact (sq_le_iff (s a) (s b) h1 h3).mp (by grind)

def rad (c D x : R) : R := D*D-(1-c*c)*x*x
def chordY (s : R → R) (c D x : R) : R := c*x-s (rad c D x)

theorem chord_radicand (c D L h x : R) (hc0 : 0 ≤ c) (hc1 : c < 1)
    (hD : D*D = F c L h) (hh : h < L*c) (hx0 : 0 ≤ x) (hx : x ≤ L) : 0 < rad c D x := by
  have hcc := sq_strict_mono c 1 hc0 hc1
  have hxx := sq_mono x L hx0 hx
  have hmul := OrderedRing.mul_le_mul_of_nonneg_left hxx (show 0 ≤ 1-c*c by grind)
  have hsq := OrderedRing.mul_pos (show 0 < L*c-h by grind) (show 0 < L*c-h by grind)
  unfold rad F at *
  grind

theorem chord_formula (s : R → R) (hs : SqrtSpec s) (c D x : R) (hr : 0 ≤ rad c D x) :
    F c x (chordY s c D x) = D*D := by
  have h := (hs (rad c D x) hr).2
  unfold F chordY
  unfold rad at h ⊢
  grind

theorem chord_start (s : R → R) (hs : SqrtSpec s) (c D : R) (hc : 0 ≤ c) (hD : 0 ≤ D) :
    chordY s c D D = 0 := by
  have he : rad c D D = (c*D)*(c*D) := by unfold rad; grind
  have hcd := OrderedRing.mul_nonneg hc hD
  obtain ⟨h1,h2⟩ := hs (rad c D D) (by rw [he]; exact sq_nonneg' _)
  have hroot := (sq_eq_iff (s (rad c D D)) (c*D) h1 hcd).mp (by grind)
  unfold chordY
  grind

theorem chord_end (s : R → R) (hs : SqrtSpec s) (c D L h : R)
    (hD : D*D = F c L h) (hh : h < L*c) : chordY s c D L = h := by
  have he : rad c D L = (L*c-h)*(L*c-h) := by unfold rad F at *; grind
  obtain ⟨h1,h2⟩ := hs (rad c D L) (by rw [he]; exact sq_nonneg' _)
  have hroot := (sq_eq_iff (s (rad c D L)) (L*c-h) h1 (by grind)).mp (by grind)
  unfold chordY
  grind

theorem chord_y_strict (s : R → R) (hs : SqrtSpec s) (c D x x' : R)
    (hc0 : 0 < c) (hc1 : c < 1) (hx0 : 0 ≤ x) (hxx' : x < x') (hr : 0 ≤ rad c D x') :
    chordY s c D x < chordY s c D x' := by
  have hcc := sq_strict_mono c 1 (by grind) hc1
  have hxx := sq_mono x x' hx0 (by grind)
  have hm := OrderedRing.mul_le_mul_of_nonneg_left hxx (show 0 ≤ 1-c*c by grind)
  have hrad : rad c D x' ≤ rad c D x := by unfold rad; grind
  have hsqrt := sqrt_mono s hs (rad c D x') (rad c D x) hr hrad
  have hprod := OrderedRing.mul_lt_mul_of_pos_left hxx' hc0
  unfold chordY
  grind

-- All required chord conditions follow from a single analytic input.
theorem chord_system (s : R → R) (hs : SqrtSpec s) (c D L h : R)
    (hc0 : 0 < c) (hc1 : c < 1) (hD : 0 < D) (_hDL : D < L)
    (_hh : 0 < h) (hhc : h < L*c) (hhD : h ≤ D) (hDsq : D*D = F c L h) :
    let y := chordY s c D
    y D = 0 ∧ y L = h ∧
    (∀ x, D ≤ x → x ≤ L → F c x (y x) = D*D) ∧
    (∀ x, D < x → x ≤ L → 0 < y x ∧ y x ≤ D) ∧
    (∀ x x', D ≤ x → x < x' → x' ≤ L → y x < y x') := by
  let y := chordY s c D
  have hstart : y D = 0 := chord_start s hs c D (by grind) (by grind)
  have hend : y L = h := chord_end s hs c D L h hDsq hhc
  have hr : ∀ x, D ≤ x → x ≤ L → 0 ≤ rad c D x := by
    intro x hx hxL
    have := chord_radicand c D L h x (by grind) hc1 hDsq hhc (by grind) hxL
    grind
  have hmono : ∀ x x', D ≤ x → x < x' → x' ≤ L → y x < y x' := by
    intro x x' hx hxx' hx'L
    exact chord_y_strict s hs c D x x' hc0 hc1 (by grind) hxx' (hr x' (by grind) hx'L)
  refine ⟨hstart,hend,?_,?_,hmono⟩
  · intro x hx hxL; exact chord_formula s hs c D x (hr x hx hxL)
  · intro x hx hxL
    have hpos := hmono D x (by grind) hx hxL
    have hb : y x ≤ h := by
      by_cases he : x = L
      · rw [he,hend]; grind
      · have := hmono x L (by grind) (by grind) (by grind); grind
    grind

-- Inductively choose a midpoint at each step. This is equivalent to using
-- any strictly increasing chord sequence; no Archimedean hypothesis is used.
theorem arbitrary_bands (c D L : R) (y : R → R) (hc : c ≤ 1) (hD : 0 < D)
    (_hL : D < L) (hL2 : L-D ≤ D)
    (hchord : ∀ x, D ≤ x → x ≤ L → F c x (y x) = D*D)
    (hy : ∀ x, D < x → x ≤ L → 0 < y x ∧ y x ≤ D)
    (hmono : ∀ x x', D ≤ x → x < x' → x' ≤ L → y x < y x') :
    ∀ k : Nat, ∀ x, D < x → x ≤ L →
      ∃ ts : List (Tri R), ts.length = 2*(k+1) ∧ Partition (RT x (y x)) ts ∧ Good c (D*D) ts := by
  intro k
  induction k with
  | zero =>
    intro x hx hxL
    obtain ⟨hp,hq⟩ := hy x hx hxL
    exact first_band c D x (y x) hc hD hx hp hq (by grind) (hchord x (by grind) hxL)
  | succ k ih =>
    intro x hx hxL
    let z := (D+x)/2
    have hDz : D < z := by dsimp [z]; grind
    have hzx : z < x := by dsimp [z]; grind
    obtain ⟨ts,hn,hp,hg⟩ := ih z hDz (by grind)
    have hyz := hy z hDz (by grind)
    have hyx := hy x hx hxL
    obtain ⟨us,hn',hp',hg'⟩ := append_band c D z x (y z) (y x) hc hD (by grind) hzx hyz.1
      (hmono z x (by grind) hzx hxL) hyx.2 (by grind) (hchord z (by grind) (by grind))
      (hchord x (by grind) hxL) ts hp hg
    exact ⟨us,by omega,hp',hg'⟩

theorem odd_from_chord (s : R → R) (hs : SqrtSpec s) (c D L h b : R)
    (hc0 : 0 < c) (hc1 : c < 1) (hD : 0 < D) (hDL : D < L) (hL2 : L-D ≤ D)
    (hh : 0 < h) (hhc : h < L*c) (hhD : h ≤ D) (hhb : h < b)
    (hDsq : D*D = F c L h) (hshort : F c L b ≤ D*D) (hrad : (b-h)*(b-h) ≤ D*D)
    (k : Nat) :
    ∃ ts : List (Tri R), ts.length = 2*(k+1)+1 ∧ Partition (RT L b) ts ∧ Good c (D*D) ts := by
  obtain ⟨_,hend,hchord,hy,hmono⟩ := chord_system s hs c D L h hc0 hc1 hD hDL hh hhc hhD hDsq
  obtain ⟨ts,hn,hp,hg⟩ := arbitrary_bands c D L (chordY s c D) (by grind) hD hDL hL2 hchord hy hmono k L hDL (by grind)
  change chordY s c D L = h at hend
  rw [hend] at hp
  obtain ⟨us,hn',hp',hg'⟩ := finish_odd c D L h b (by grind) hh hhb (by grind) hshort hrad ts hp hg
  exact ⟨us,by omega,hp',hg'⟩


theorem F_lower (c x y : R) (hc : c ≤ 1) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    (x-y)*(x-y) ≤ F c x y := by
  have h := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg (show 0 ≤ 1-c by grind) hx) hy
  unfold F
  grind

theorem F_pos (c x y : R) (hc : c < 1) (hx : 0 < x) (hy : 0 < y) : 0 < F c x y := by
  have h := OrderedRing.mul_pos (OrderedRing.mul_pos (show 0 < 1-c by grind) hx) hy
  have hs := sq_nonneg' (x-y)
  unfold F
  grind

theorem chord_size (s : R → R) (hs : SqrtSpec s) (c L h : R)
    (hc : c < 1) (hL : 0 < L) (hh : 0 < h) (hhL : h < L/2) (hhc : h < L*c) :
    let D := s (F c L h)
    0 < D ∧ D < L ∧ L-h ≤ D ∧ h < D ∧ D*D=F c L h := by
  let D := s (F c L h)
  have hF := F_pos c L h hc hL hh
  obtain ⟨h0,hDsq⟩ := hs (F c L h) (by grind)
  change 0 ≤ D at h0
  change D*D = F c L h at hDsq
  have hp := OrderedRing.mul_pos hh (show 0 < 2*L*c-h by grind)
  have hupper : F c L h < L*L := by unfold F; grind
  have hlower := F_lower c L h (by grind) (by grind) (by grind)
  have h1 := (sq_le_iff (L-h) D (by grind) h0).mp (by grind)
  have h2 : D < L := by
    by_cases hn : D < L
    · exact hn
    · have hsq := sq_mono L D (by grind) (by grind); grind
  exact ⟨by grind,h2,h1,by grind,hDsq⟩

theorem small_two (x y : R) (hx : 0 < x) (hy : 0 < y) : ∃ t : R, 0 < t ∧ t < x ∧ t < y := by
  by_cases h : x ≤ y
  · exact ⟨x/2,by grind,by grind,by grind⟩
  · exact ⟨y/2,by grind,by grind,by grind⟩

theorem small_four (a b c d : R) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) :
    ∃ t : R, 0 < t ∧ t < a ∧ t < b ∧ t < c ∧ t < d := by
  obtain ⟨u,hu,hu1,hu2⟩ := small_two a b ha hb
  obtain ⟨v,hv,hv1,hv2⟩ := small_two c d hc hd
  obtain ⟨t,ht,ht1,ht2⟩ := small_two u v hu hv
  exact ⟨t,ht,by grind,by grind,by grind,by grind⟩

-- Full non-equilateral odd case, without assuming the chord data.
theorem odd_non_equilateral (s : R → R) (hs : SqrtSpec s) (c L b : R)
    (hc0 : 0 < c) (hc1 : c < 1) (hL : 0 < L) (hb : 0 < b) (hbL : b ≤ L)
    (hne : F c L b < L*L) (k : Nat) :
    ∃ D : R, 0 < D ∧ ∃ ts : List (Tri R), ts.length = 2*(k+1)+1 ∧ Partition (RT L b) ts ∧ Good c (D*D) ts := by
  let a := s (F c L b)
  have hF := F_pos c L b hc1 hL hb
  obtain ⟨ha0,hasq⟩ := hs (F c L b) (by grind)
  change 0 ≤ a at ha0
  change a*a = F c L b at hasq
  have haL : a < L := by
    by_cases h : a < L
    · exact h
    · have he := sq_mono L a (by grind) (by grind); grind
  have hLc := OrderedRing.mul_pos hL hc0
  obtain ⟨h,hh,hhb,hha,hhc,hhL⟩ := small_four b (L-a) (L*c) (L/2) hb (by grind) hLc (by grind)
  let D := s (F c L h)
  obtain ⟨hD,hDL,hdlow,hhD,hDsq⟩ := chord_size s hs c L h hc1 hL hh hhL hhc
  change 0 < D at hD
  change D < L at hDL
  change L-h ≤ D at hdlow
  change h < D at hhD
  change D*D = F c L h at hDsq
  have hshort : F c L b ≤ D*D := by
    have he := sq_mono a D ha0 (by grind)
    grind
  have hrad : (b-h)*(b-h) ≤ D*D := sq_mono (b-h) D (by grind) (by grind)
  obtain ⟨ts,hn,hp,hg⟩ := odd_from_chord s hs c D L h b hc0 hc1 hD hDL (by grind) hh hhc (by grind) hhb hDsq hshort hrad k
  exact ⟨D,hD,ts,hn,hp,hg⟩

-- Cosine and short-side estimates for a prescribed common diameter.
theorem short_cosine (c L b : R) (hc0 : 0 ≤ c) (hL : 0 < L)
    (hshort : F c L b ≤ L*L/4) : 3/4 ≤ c*c ∧ 6/7 ≤ c := by
  have hsq := sq_nonneg' (b-c*L)
  have hLsq := OrderedRing.mul_pos hL hL
  have hineq : (3/4)*(L*L) ≤ (c*c)*(L*L) := by unfold F at hshort; grind
  have hcc := (Field.IsOrdered.mul_le_mul_iff_of_pos_right hLsq).mp hineq
  have h67 : 6/7 ≤ c := by
    by_cases h : 6/7 ≤ c
    · exact h
    · have he := sq_strict_mono c (6/7) hc0 (by grind)
      grind
  exact ⟨hcc,h67⟩

theorem short_b_large (c L b : R) (hc : c ≤ 1) (hL : 0 < L) (hb : 0 < b) (hbL : b ≤ L)
    (hshort : F c L b ≤ L*L/4) : L/2 ≤ b := by
  have hlow := F_lower c L b hc (by grind) (by grind)
  have hsq : (L-b)*(L-b) ≤ (L/2)*(L/2) := by grind
  have he := (sq_le_iff (L-b) (L/2) (by grind) (by grind)).mp hsq
  grind

theorem prescribed_short (s : R → R) (hs : SqrtSpec s) (c L b D : R)
    (hc0 : 0 ≤ c) (hc1 : c < 1) (hL : 0 < L) (hb : 0 < b) (hbL : b ≤ L)
    (hshort : F c L b ≤ L*L/4) (hDlo : 2*L/3 ≤ D) (hDhi : D < L) :
    ∃ ts : List (Tri R), ts.length = 3 ∧ Partition (RT L b) ts ∧ Good c (D*D) ts := by
  obtain ⟨hcc,hc67⟩ := short_cosine c L b hc0 hL hshort
  have hb2 := short_b_large c L b (by grind) hL hb hbL hshort
  have hDpos : 0 < D := by grind
  have hLsq := OrderedRing.mul_pos hL hL
  have hD2 := sq_mono (2*L/3) D (by grind) hDlo
  have hD2hi := sq_strict_mono D L (by grind) hDhi
  have hccL := OrderedRing.mul_le_mul_of_nonneg_right hcc (show 0 ≤ L*L by grind)
  have hrad : 0 ≤ rad c D L := by unfold rad; grind
  let h := chordY s c D L
  obtain ⟨hr0,hrsq⟩ := hs (rad c D L) hrad
  have hLc := OrderedRing.mul_pos hL (show 0 < c by grind)
  have hrlt : rad c D L < (L*c)*(L*c) := by unfold rad; grind
  have hrsqlo : s (rad c D L)*s (rad c D L) < (L*c)*(L*c) := by grind
  have hrootlt : s (rad c D L) < L*c := by
    by_cases h : s (rad c D L) < L*c
    · exact h
    · have he := sq_mono (L*c) (s (rad c D L)) (by grind) (by grind); grind
  have hh : 0 < h := by dsimp [h,chordY]; grind
  have hhc : h < L*c := by
    have hradpos : 0 < rad c D L := by unfold rad; grind
    have hspos : 0 < s (rad c D L) := by grind
    dsimp [h,chordY]; grind
  have hcL := OrderedRing.mul_le_mul_of_nonneg_right hc67 (show 0 ≤ L*L by grind)
  have h0sq : F c L (7*L/16) ≤ (113/256)*(L*L) := by unfold F; grind
  have hrad0 : (L*c-7*L/16)*(L*c-7*L/16) < rad c D L := by
    unfold F at h0sq
    unfold rad
    grind
  have hrootgt : L*c-7*L/16 < s (rad c D L) := by
    by_cases h : L*c-7*L/16 < s (rad c D L)
    · exact h
    · have he := sq_mono (s (rad c D L)) (L*c-7*L/16) hr0 (by grind)
      grind
  have hh0 : h < 7*L/16 := by dsimp [h,chordY]; grind
  have hDsq : D*D = F c L h := by
    exact (chord_formula s hs c D L hrad).symm
  have hlower := F_lower c L h (by grind) (by grind) (by grind)
  have hlowD := (sq_le_iff (L-h) D (by grind) (by grind)).mp (by grind)
  have hshort' : F c L b ≤ D*D := by grind
  have hrad' : (b-h)*(b-h) ≤ D*D := sq_mono (b-h) D (by grind) (by grind)
  obtain ⟨ts,hn,hp,hg⟩ := odd_from_chord s hs c D L h b (by grind) hc1 hDpos hDhi (by grind) hh hhc (by grind) (by grind) hDsq hshort' hrad' 0
  exact ⟨ts,by omega,hp,hg⟩


-- A region partition has the same semantic obligations, with arbitrary
-- closed and strict-interior predicates (for rectangles and their unions).
def RegionPart (S I : Pt R → Prop) (ts : List (Tri R)) : Prop :=
  (∀ U ∈ ts, valid U) ∧
  (∀ p : Pt R, S p ↔ ∃ U ∈ ts, inside U p) ∧
  (∀ U ∈ ts, ∀ p : Pt R, inner U p → I p) ∧ ts.Pairwise separated

theorem region_combine (S I S₁ I₁ S₂ I₂ : Pt R → Prop) (us vs : List (Tri R))
    (hu : RegionPart S₁ I₁ us) (hv : RegionPart S₂ I₂ vs)
    (hcover : ∀ p, S p ↔ S₁ p ∨ S₂ p) (hsubU : ∀ p, I₁ p → I p) (hsubV : ∀ p, I₂ p → I p)
    (hsep : ∀ p, ¬ (I₁ p ∧ I₂ p)) : RegionPart S I (us++vs) := by
  obtain ⟨hu1,hu2,hu3,hu4⟩ := hu
  obtain ⟨hv1,hv2,hv3,hv4⟩ := hv
  refine ⟨?_,?_,?_,?_⟩
  · intro W hw
    rcases List.mem_append.mp hw with h|h
    · exact hu1 W h
    · exact hv1 W h
  · intro p
    rw [hcover p,hu2 p,hv2 p]
    simp only [List.mem_append]
    constructor
    · rintro (⟨W,hw,hwp⟩|⟨W,hw,hwp⟩)
      · exact ⟨W,Or.inl hw,hwp⟩
      · exact ⟨W,Or.inr hw,hwp⟩
    · rintro ⟨W,hw|hw,hwp⟩
      · exact Or.inl ⟨W,hw,hwp⟩
      · exact Or.inr ⟨W,hw,hwp⟩
  · intro W hw p hwp
    rcases List.mem_append.mp hw with h|h
    · exact hsubU p (hu3 W h p hwp)
    · exact hsubV p (hv3 W h p hwp)
  · apply List.pairwise_append.mpr
    refine ⟨hu4,hv4,?_⟩
    intro A ha B hb p hp
    exact hsep p ⟨hu3 A ha p hp.1,hv3 B hb p hp.2⟩

def rect (D y z : R) (p : Pt R) : Prop := 0 ≤ p.1 ∧ p.1 ≤ D ∧ y ≤ p.2 ∧ p.2 ≤ z
def rectI (D y z : R) (p : Pt R) : Prop := 0 < p.1 ∧ p.1 < D ∧ y < p.2 ∧ p.2 < z
def rectA (D y z : R) : Tri R := ⟨Y y,(D,y),Y z⟩
def rectB (D y z : R) : Tri R := ⟨(D,z),Y z,(D,y)⟩

theorem rectA_valid (D y z : R) (hD : 0 < D) (hyz : y < z) : valid (rectA D y z) := by
  have h := OrderedRing.mul_pos hD (show 0 < z-y by grind)
  simp [rectA,valid,orient,Y]; grind

theorem rectB_valid (D y z : R) (hD : 0 < D) (hyz : y < z) : valid (rectB D y z) := by
  have h := OrderedRing.mul_pos hD (show 0 < z-y by grind)
  simp [rectB,valid,orient,Y]; grind

-- Exact half-plane description for the two oriented rectangle triangles.
theorem rectA_inside (D y z : R) (p : Pt R) (hD : 0 < D) (hyz : y < z) :
    inside (rectA D y z) p ↔ y ≤ p.2 ∧ 0 ≤ p.1 ∧ (z-y)*p.1 ≤ D*(z-p.2) := by
  have hp := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := 0) (b := p.2-y) hD
  have hq := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := 0) (b := p.1) (show 0 < z-y by grind)
  simp [inside,rectA,orient,Y] at *
  grind

theorem rectB_inside (D y z : R) (p : Pt R) (hD : 0 < D) (hyz : y < z) :
    inside (rectB D y z) p ↔ p.2 ≤ z ∧ p.1 ≤ D ∧ D*(z-p.2) ≤ (z-y)*p.1 := by
  have hp := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := 0) (b := z-p.2) hD
  have hq := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := 0) (b := D-p.1) (show 0 < z-y by grind)
  simp [inside,rectB,orient,Y] at *
  grind

theorem rectA_inner (D y z : R) (p : Pt R) (hD : 0 < D) (hyz : y < z) :
    inner (rectA D y z) p ↔ y < p.2 ∧ 0 < p.1 ∧ (z-y)*p.1 < D*(z-p.2) := by
  have hp := Field.IsOrdered.mul_lt_mul_iff_of_pos_left (a := 0) (b := p.2-y) hD
  have hq := Field.IsOrdered.mul_lt_mul_iff_of_pos_left (a := 0) (b := p.1) (show 0 < z-y by grind)
  simp [inner,rectA,orient,Y] at *
  grind

theorem rectB_inner (D y z : R) (p : Pt R) (hD : 0 < D) (hyz : y < z) :
    inner (rectB D y z) p ↔ p.2 < z ∧ p.1 < D ∧ D*(z-p.2) < (z-y)*p.1 := by
  have hp := Field.IsOrdered.mul_lt_mul_iff_of_pos_left (a := 0) (b := z-p.2) hD
  have hq := Field.IsOrdered.mul_lt_mul_iff_of_pos_left (a := 0) (b := D-p.1) (show 0 < z-y by grind)
  simp [inner,rectB,orient,Y] at *
  grind

theorem rect_cover (D y z : R) (p : Pt R) (hD : 0 < D) (hyz : y < z) :
    rect D y z p ↔ inside (rectA D y z) p ∨ inside (rectB D y z) p := by
  rw [rectA_inside D y z p hD hyz,rectB_inside D y z p hD hyz]
  unfold rect
  constructor
  · intro h; grind
  · intro h
    rcases h with ⟨hy,hx,hd⟩|⟨hz,hx,hd⟩
    · have h1 := OrderedRing.mul_nonneg (show 0 ≤ z-y by grind) hx
      have h2 := OrderedRing.mul_le_mul_of_nonneg_left (show z-p.2 ≤ z-y by grind) (show 0 ≤ D by grind)
      have h3 := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := p.1) (b := D) (show 0 < z-y by grind)
      have h4 := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := 0) (b := z-p.2) hD
      grind
    · have h1 := OrderedRing.mul_nonneg (show 0 ≤ D by grind) (show 0 ≤ z-p.2 by grind)
      have h2 := OrderedRing.mul_le_mul_of_nonneg_left hx (show 0 ≤ z-y by grind)
      have h3 := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := 0) (b := p.1) (show 0 < z-y by grind)
      have h4 := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := z-p.2) (b := z-y) hD
      grind

theorem rect_inners (D y z : R) (p : Pt R) (hD : 0 < D) (hyz : y < z) :
    (inner (rectA D y z) p → rectI D y z p) ∧ (inner (rectB D y z) p → rectI D y z p) ∧
    ¬ (inner (rectA D y z) p ∧ inner (rectB D y z) p) := by
  rw [rectA_inner D y z p hD hyz,rectB_inner D y z p hD hyz]
  unfold rectI
  refine ⟨?_,?_,?_⟩
  · intro ⟨hy,hx,hd⟩
    have h1 := OrderedRing.mul_pos (show 0 < z-y by grind) hx
    have h2 := OrderedRing.mul_lt_mul_of_pos_left (show z-p.2 < z-y by grind) hD
    have h3 := Field.IsOrdered.mul_lt_mul_iff_of_pos_left (a := p.1) (b := D) (show 0 < z-y by grind)
    have h4 := Field.IsOrdered.mul_lt_mul_iff_of_pos_left (a := 0) (b := z-p.2) hD
    grind
  · intro ⟨hz,hx,hd⟩
    have h1 := OrderedRing.mul_pos hD (show 0 < z-p.2 by grind)
    have h2 := OrderedRing.mul_lt_mul_of_pos_left hx (show 0 < z-y by grind)
    have h3 := Field.IsOrdered.mul_lt_mul_iff_of_pos_left (a := 0) (b := p.1) (show 0 < z-y by grind)
    have h4 := Field.IsOrdered.mul_lt_mul_iff_of_pos_left (a := z-p.2) (b := z-y) hD
    grind
  · grind

theorem rect_good (c D y z : R) (_hD : 0 < D) (hyz : y < z) (hheight : z-y ≤ D) (hdiag : z-y ≤ 2*c*D) :
    diam2 c (D*D) (rectA D y z) ∧ diam2 c (D*D) (rectB D y z) := by
  have hsq := sq_mono (z-y) D (by grind) hheight
  have hd := OrderedRing.mul_nonneg (show 0 ≤ z-y by grind) (show 0 ≤ 2*c*D-(z-y) by grind)
  simp [diam2,rectA,rectB,dist2,q,Y]
  grind

theorem rect_one (c D y z : R) (hD : 0 < D) (hyz : y < z) (hheight : z-y ≤ D) (hdiag : z-y ≤ 2*c*D) :
    ∃ ts : List (Tri R), ts.length = 2 ∧ RegionPart (rect D y z) (rectI D y z) ts ∧ Good c (D*D) ts := by
  let U := rectA D y z
  let V := rectB D y z
  have hu : RegionPart (inside U) (inner U) [U] := singleton_part U (rectA_valid D y z hD hyz)
  have hv : RegionPart (inside V) (inner V) [V] := singleton_part V (rectB_valid D y z hD hyz)
  have hp := region_combine (rect D y z) (rectI D y z) (inside U) (inner U) (inside V) (inner V) [U] [V] hu hv
    (fun p => rect_cover D y z p hD hyz) (fun p => (rect_inners D y z p hD hyz).1)
    (fun p => (rect_inners D y z p hD hyz).2.1) (fun p => (rect_inners D y z p hD hyz).2.2)
  obtain ⟨hgu,hgv⟩ := rect_good c D y z hD hyz hheight hdiag
  exact ⟨[U]++[V],rfl,hp,good_append _ _ _ _ (singleton_good _ _ _ hgu) (singleton_good _ _ _ hgv)⟩

-- An arbitrary positive number of parallel strips, with exact finite
-- coverage and count. We use successive midpoint splits for the heights.
theorem rect_many (c D : R) (hD : 0 < D) : ∀ k : Nat, ∀ y z : R, y < z → z-y ≤ D → z-y ≤ 2*c*D →
    ∃ ts : List (Tri R), ts.length = 2*(k+1) ∧ RegionPart (rect D y z) (rectI D y z) ts ∧ Good c (D*D) ts := by
  intro k
  induction k with
  | zero => intro y z hyz hheight hdiag; exact rect_one c D y z hD hyz hheight hdiag
  | succ k ih =>
    intro y z hyz hheight hdiag
    let m := (y+z)/2
    have hym : y < m := by dsimp [m]; grind
    have hmz : m < z := by dsimp [m]; grind
    obtain ⟨us,hn,hu,hgu⟩ := ih y m hym (by grind) (by grind)
    obtain ⟨vs,hn',hv,hgv⟩ := rect_one c D m z hD hmz (by grind) (by grind)
    have hp := region_combine (rect D y z) (rectI D y z) (rect D y m) (rectI D y m) (rect D m z) (rectI D m z)
      us vs hu hv (by intro p; unfold rect; grind) (by intro p; unfold rectI; grind)
      (by intro p; unfold rectI; grind) (by intro p; unfold rectI; grind)
    exact ⟨us++vs,by rw [List.length_append]; omega,hp,good_append _ _ _ _ hgu hgv⟩


-- Work with half-side lengths D,H so midpoint coordinates are exact.
def midX (D H : R) : Tri R := ⟨X D,X (2*D),(D,H)⟩
def midY (D H : R) : Tri R := ⟨Y H,(D,H),Y (2*H)⟩

theorem ray_inside (x y : R) (p : Pt R) (hx : 0 < x) (hy : 0 < y) :
    inside (RT x y) p ↔ 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ y*p.1+x*p.2 ≤ x*y := by
  have h1 := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := 0) (b := p.2) hx
  have h2 := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := 0) (b := p.1) hy
  simp [inside,RT,O,X,Y,orient] at *
  grind

theorem ray_inner (x y : R) (p : Pt R) (hx : 0 < x) (hy : 0 < y) :
    inner (RT x y) p ↔ 0 < p.1 ∧ 0 < p.2 ∧ y*p.1+x*p.2 < x*y := by
  have h1 := Field.IsOrdered.mul_lt_mul_iff_of_pos_left (a := 0) (b := p.2) hx
  have h2 := Field.IsOrdered.mul_lt_mul_iff_of_pos_left (a := 0) (b := p.1) hy
  simp [inner,RT,O,X,Y,orient] at *
  grind

theorem midX_inside (D H : R) (p : Pt R) (hD : 0 < D) (hH : 0 < H) :
    inside (midX D H) p ↔ D ≤ p.1 ∧ 0 ≤ p.2 ∧ H*p.1+D*p.2 ≤ 2*D*H := by
  have h1 := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := 0) (b := p.2) hD
  have h2 := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := D) (b := p.1) hH
  simp [inside,midX,X,orient] at *
  grind

theorem midY_inside (D H : R) (p : Pt R) (hD : 0 < D) (hH : 0 < H) :
    inside (midY D H) p ↔ 0 ≤ p.1 ∧ H ≤ p.2 ∧ H*p.1+D*p.2 ≤ 2*D*H := by
  have h1 := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := H) (b := p.2) hD
  have h2 := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := 0) (b := p.1) hH
  simp [inside,midY,Y,orient] at *
  grind

theorem midX_inner (D H : R) (p : Pt R) (hD : 0 < D) (hH : 0 < H) :
    inner (midX D H) p ↔ D < p.1 ∧ 0 < p.2 ∧ H*p.1+D*p.2 < 2*D*H := by
  have h1 := Field.IsOrdered.mul_lt_mul_iff_of_pos_left (a := 0) (b := p.2) hD
  have h2 := Field.IsOrdered.mul_lt_mul_iff_of_pos_left (a := D) (b := p.1) hH
  simp [inner,midX,X,orient] at *
  grind

theorem midY_inner (D H : R) (p : Pt R) (hD : 0 < D) (hH : 0 < H) :
    inner (midY D H) p ↔ 0 < p.1 ∧ H < p.2 ∧ H*p.1+D*p.2 < 2*D*H := by
  have h1 := Field.IsOrdered.mul_lt_mul_iff_of_pos_left (a := H) (b := p.2) hD
  have h2 := Field.IsOrdered.mul_lt_mul_iff_of_pos_left (a := 0) (b := p.1) hH
  simp [inner,midY,Y,orient] at *
  grind

theorem midpoint_cover (D H : R) (p : Pt R) (hD : 0 < D) (hH : 0 < H) :
    inside (RT (2*D) (2*H)) p ↔ rect D 0 H p ∨ inside (midX D H) p ∨ inside (midY D H) p := by
  rw [ray_inside _ _ p (by grind) (by grind),midX_inside D H p hD hH,midY_inside D H p hD hH]
  unfold rect
  constructor
  · intro h; grind
  · intro h
    rcases h with ⟨hx0,hx,hy0,hy⟩|h|h
    · have h1 := OrderedRing.mul_le_mul_of_nonneg_left hx (show 0 ≤ H by grind)
      have h2 := OrderedRing.mul_le_mul_of_nonneg_left hy (show 0 ≤ D by grind)
      grind
    · grind
    · grind

theorem midpoint_inners (D H : R) (p : Pt R) (hD : 0 < D) (hH : 0 < H) :
    (rectI D 0 H p → inner (RT (2*D) (2*H)) p) ∧
    (inner (midX D H) p → inner (RT (2*D) (2*H)) p) ∧
    (inner (midY D H) p → inner (RT (2*D) (2*H)) p) ∧
    ¬ (rectI D 0 H p ∧ inner (midX D H) p) ∧
    ¬ (rectI D 0 H p ∧ inner (midY D H) p) ∧
    ¬ (inner (midX D H) p ∧ inner (midY D H) p) := by
  rw [ray_inner _ _ p (by grind) (by grind),midX_inner D H p hD hH,midY_inner D H p hD hH]
  unfold rectI
  refine ⟨?_,?_,?_,?_,?_,?_⟩
  · intro ⟨hx0,hx,hy0,hy⟩
    have h1 := OrderedRing.mul_lt_mul_of_pos_left hx hH
    have h2 := OrderedRing.mul_lt_mul_of_pos_left hy hD
    grind
  · grind
  · grind
  · grind
  · grind
  · intro ⟨⟨hx,_,hs⟩,⟨_,hy,_⟩⟩
    have h1 := OrderedRing.mul_lt_mul_of_pos_left hx hH
    have h2 := OrderedRing.mul_lt_mul_of_pos_left hy hD
    grind

theorem midpoint_assemble (D H : R) (hD : 0 < D) (hH : 0 < H) (us vs ws : List (Tri R))
    (hu : RegionPart (rect D 0 H) (rectI D 0 H) us)
    (hv : Partition (midX D H) vs) (hw : Partition (midY D H) ws) :
    Partition (RT (2*D) (2*H)) (us++(vs++ws)) := by
  have hv' : RegionPart (inside (midX D H)) (inner (midX D H)) vs := hv
  have hw' : RegionPart (inside (midY D H)) (inner (midY D H)) ws := hw
  have hj := region_combine (fun p => inside (midX D H) p ∨ inside (midY D H) p)
    (fun p => inner (midX D H) p ∨ inner (midY D H) p)
    (inside (midX D H)) (inner (midX D H)) (inside (midY D H)) (inner (midY D H)) vs ws hv' hw'
    (fun _ => Iff.rfl) (fun _ => Or.inl) (fun _ => Or.inr) (fun p => (midpoint_inners D H p hD hH).2.2.2.2.2)
  exact region_combine (inside (RT (2*D) (2*H))) (inner (RT (2*D) (2*H))) (rect D 0 H) (rectI D 0 H)
    (fun p => inside (midX D H) p ∨ inside (midY D H) p) (fun p => inner (midX D H) p ∨ inner (midY D H) p)
    us (vs++ws) hu hj (fun p => midpoint_cover D H p hD hH)
    (fun p => (midpoint_inners D H p hD hH).1)
    (by intro p hp; have h := midpoint_inners D H p hD hH; rcases hp with hp|hp; exact h.2.1 hp; exact h.2.2.1 hp)
    (by intro p ⟨hr,ht⟩; have h := midpoint_inners D H p hD hH; rcases ht with ht|ht; exact h.2.2.2.1 ⟨hr,ht⟩; exact h.2.2.2.2.1 ⟨hr,ht⟩)

theorem midpoint_caps (c D H : R) (hD : 0 < D) (hH : 0 < H) (hHD : H ≤ D) (hshort : F c D H ≤ D*D) :
    (valid (midX D H) ∧ diam2 c (D*D) (midX D H)) ∧ (valid (midY D H) ∧ diam2 c (D*D) (midY D H)) := by
  have hpos := OrderedRing.mul_pos hD hH
  have hsq := sq_mono H D (by grind) hHD
  unfold F at hshort
  simp [valid,diam2,midX,midY,orient,dist2,q,X,Y]
  grind

theorem even_ge_four (c L b : R) (hL : 0 < L) (hb : 0 < b) (hbL : b ≤ L)
    (hshort : F c L b ≤ L*L) (k : Nat) :
    ∃ ts : List (Tri R), ts.length = 2*(k+1)+2 ∧ Partition (RT L b) ts ∧ Good c ((L/2)*(L/2)) ts := by
  let D := L/2
  let H := b/2
  have hD : 0 < D := by dsimp [D]; grind
  have hH : 0 < H := by dsimp [H]; grind
  have hHD : H ≤ D := by dsimp [D,H]; grind
  have hF : F c D H ≤ D*D := by dsimp [D,H]; unfold F at *; grind
  have hdiag : H ≤ 2*c*D := by
    have h1 : H*H ≤ H*(2*c*D) := by unfold F at hF; grind
    exact (Field.IsOrdered.mul_le_mul_iff_of_pos_left hH).mp h1
  obtain ⟨ts,hn,hp,hg⟩ := rect_many c D hD k 0 H (by grind) (by grind) (by grind)
  obtain ⟨⟨hv,hgv⟩,⟨hw,hgw⟩⟩ := midpoint_caps c D H hD hH hHD hF
  let V := midX D H
  let W := midY D H
  have hpart := midpoint_assemble D H hD hH ts [V] [W] hp (singleton_part V hv) (singleton_part W hw)
  have heL : 2*D=L := by dsimp [D]; grind
  have heb : 2*H=b := by dsimp [H]; grind
  rw [heL,heb] at hpart
  exact ⟨ts++([V]++[W]),by simp [hn],hpart,good_append _ _ _ _ hg (good_append _ _ _ _ (singleton_good _ _ _ hgv) (singleton_good _ _ _ hgw))⟩


-- Two pieces: unequal longest lengths use a cut on the longest side.
theorem two_unequal (c L b : R) (hL : 0 < L) (hb : 0 < b) (hbL : b < L)
    (hc : c ≤ 1) (hshort : F c L b ≤ b*b) :
    ∃ ts : List (Tri R), ts.length = 2 ∧ Partition (RT L b) ts ∧ Good c (b*b) ts := by
  let P := L-b
  have hP : 0 < P := by dsimp [P]; grind
  have hPL : P < L := by dsimp [P]; grind
  have hlow := F_lower c L b hc (by grind) (by grind)
  have hP2 : P*P ≤ b*b := by dsimp [P]; grind
  have hprod : L*L ≤ L*(2*c*b) := by unfold F at hshort; grind
  have hbc := (Field.IsOrdered.mul_le_mul_iff_of_pos_left hL).mp hprod
  have hdiag : F c P b ≤ b*b := by
    have h := OrderedRing.mul_nonneg (show 0 ≤ P by grind) (show 0 ≤ 2*c*b-P by grind)
    unfold F; grind
  let U := RT P b
  let V : Tri R := ⟨X P,X L,Y b⟩
  have hu := singleton_part U (ray_valid P b hP hb)
  have hv := singleton_part V (valid_xcap P L b hPL hb)
  have hp := ray_cut_x P L b hP hPL [U] [V] hu hv
  obtain ⟨h1,h2,h3⟩ := ray_dists c P b
  obtain ⟨h4,h5,h6⟩ := cap_x_dists c P L b
  have hgu : diam2 c (b*b) U := by simp [U,RT,diam2]; grind
  have hgv : diam2 c (b*b) V := by simp [V,diam2]; dsimp [P] at *; grind
  exact ⟨[U]++[V],rfl,hp,good_append _ _ _ _ (singleton_good _ _ _ hgu) (singleton_good _ _ _ hgv)⟩

theorem two_equal_long (c L : R) (hL : 0 < L) (hc : c ≤ 1) (hshort : F c L L ≤ L*L) :
    ∃ ts : List (Tri R), ts.length = 2 ∧ Partition (RT L L) ts ∧ Good c (L*L) ts := by
  let A := X L
  let C := Y L
  let M := (L/2,L/2)
  let U : Tri R := ⟨A,M,O⟩
  let V : Tri R := ⟨M,C,O⟩
  have hpar : valid (⟨A,C,O⟩ : Tri R) := (valid_cycle O A C).mp (ray_valid L L hL hL)
  have hm : lerp A C (1/2) = M := by simp [A,C,M,X,Y,lerp]; grind
  obtain ⟨huv,hvv⟩ := valid_cut A C O (1/2) (by grind) (by grind) hpar
  rw [hm] at huv hvv
  have hu := singleton_part U huv
  have hv := singleton_part V hvv
  have hp := part_cut A C O (1/2) (by grind) (by grind) [U] [V]
  rw [hm] at hp
  have hp' := (part_cycle O A C ([U]++[V])).mpr (hp hu hv)
  have hsq := OrderedRing.mul_pos hL hL
  have h1 := OrderedRing.mul_nonneg (show 0 ≤ 1-c by grind) (show 0 ≤ L*L by grind)
  have hgu : diam2 c (L*L) U := by
    simp [U,A,M,O,X,diam2,dist2,q]; unfold F at hshort; grind
  have hgv : diam2 c (L*L) V := by
    simp [V,C,M,O,Y,diam2,dist2,q]; unfold F at hshort; grind
  exact ⟨[U]++[V],rfl,hp',good_append _ _ _ _ (singleton_good _ _ _ hgu) (singleton_good _ _ _ hgv)⟩

-- Split one retained equilateral midpoint cap into two. Both children
-- retain a full side of length D of that cap.
theorem eq_midX_two (D : R) (hD : 0 < D) :
    ∃ ts : List (Tri R), ts.length = 2 ∧ Partition (midX D D) ts ∧ Good (1/2) (D*D) ts := by
  let A := X D
  let B := X (2*D)
  let C := (D,D)
  let M := (3*D/2,D/2)
  let U : Tri R := ⟨B,M,A⟩
  let V : Tri R := ⟨M,C,A⟩
  have hsq := OrderedRing.mul_pos hD hD
  have hpar : valid (⟨B,C,A⟩ : Tri R) := by simp [B,C,A,X,valid,orient]; grind
  have hm : lerp B C (1/2) = M := by simp [B,C,M,X,lerp]; grind
  obtain ⟨huv,hvv⟩ := valid_cut B C A (1/2) (by grind) (by grind) hpar
  rw [hm] at huv hvv
  have hu := singleton_part U huv
  have hv := singleton_part V hvv
  have hp := part_cut B C A (1/2) (by grind) (by grind) [U] [V]
  rw [hm] at hp
  have hp' := (part_cycle A B C ([U]++[V])).mpr (hp hu hv)
  have hgu : diam2 (1/2) (D*D) U := by simp [U,B,M,A,X,diam2,dist2,q]; grind
  have hgv : diam2 (1/2) (D*D) V := by simp [V,C,M,A,X,diam2,dist2,q]; grind
  exact ⟨[U]++[V],rfl,hp',good_append _ _ _ _ (singleton_good _ _ _ hgu) (singleton_good _ _ _ hgv)⟩

theorem eq_odd_ge_five (L : R) (hL : 0 < L) (k : Nat) :
    ∃ ts : List (Tri R), ts.length = 2*(k+1)+3 ∧ Partition (RT L L) ts ∧ Good (1/2) ((L/2)*(L/2)) ts := by
  let D := L/2
  have hD : 0 < D := by dsimp [D]; grind
  have hF : F (1/2) D D ≤ D*D := by unfold F; grind
  obtain ⟨ts,hn,hp,hg⟩ := rect_many (1/2) D hD k 0 D (by grind) (by grind) (by grind)
  obtain ⟨us,hn',hu,hgu⟩ := eq_midX_two D hD
  obtain ⟨_,⟨hw,hgw⟩⟩ := midpoint_caps (1/2) D D hD hD (by grind) hF
  let W := midY D D
  have hpart := midpoint_assemble D D hD hD ts us [W] hp hu (singleton_part W hw)
  have heL : 2*D=L := by dsimp [D]; grind
  rw [heL] at hpart
  exact ⟨ts++(us++[W]),by simp [hn,hn'],hpart,good_append _ _ _ _ hg (good_append _ _ _ _ hgu (singleton_good _ _ _ hgw))⟩

-- The three centroid-fan triangles; their half-plane descriptions are exact.
def G (L : R) : Pt R := (L/3,L/3)
def cent1 (L : R) : Tri R := ⟨O,X L,G L⟩
def cent2 (L : R) : Tri R := ⟨X L,Y L,G L⟩
def cent3 (L : R) : Tri R := ⟨Y L,O,G L⟩

theorem cent1_inside (L : R) (p : Pt R) (hL : 0 < L) :
    inside (cent1 L) p ↔ 0 ≤ p.2 ∧ p.2 ≤ p.1 ∧ p.1+2*p.2 ≤ L := by
  have h1 := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := 0) (b := p.2) hL
  have h2 := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := p.2) (b := p.1) hL
  have h3 := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := p.1+2*p.2) (b := L) hL
  simp [inside,cent1,O,X,G,orient] at *; grind

theorem cent2_inside (L : R) (p : Pt R) (hL : 0 < L) :
    inside (cent2 L) p ↔ p.1+p.2 ≤ L ∧ L ≤ 2*p.1+p.2 ∧ L ≤ p.1+2*p.2 := by
  have h1 := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := p.1+p.2) (b := L) hL
  have h2 := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := L) (b := 2*p.1+p.2) hL
  have h3 := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := L) (b := p.1+2*p.2) hL
  simp [inside,cent2,X,Y,G,orient] at *; grind

theorem cent3_inside (L : R) (p : Pt R) (hL : 0 < L) :
    inside (cent3 L) p ↔ 0 ≤ p.1 ∧ p.1 ≤ p.2 ∧ 2*p.1+p.2 ≤ L := by
  have h1 := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := 0) (b := p.1) hL
  have h2 := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := p.1) (b := p.2) hL
  have h3 := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := 2*p.1+p.2) (b := L) hL
  simp [inside,cent3,O,Y,G,orient] at *; grind

theorem cent1_inner (L : R) (p : Pt R) (hL : 0 < L) :
    inner (cent1 L) p ↔ 0 < p.2 ∧ p.2 < p.1 ∧ p.1+2*p.2 < L := by
  have h1 := Field.IsOrdered.mul_lt_mul_iff_of_pos_left (a := 0) (b := p.2) hL
  have h2 := Field.IsOrdered.mul_lt_mul_iff_of_pos_left (a := p.2) (b := p.1) hL
  have h3 := Field.IsOrdered.mul_lt_mul_iff_of_pos_left (a := p.1+2*p.2) (b := L) hL
  simp [inner,cent1,O,X,G,orient] at *; grind

theorem cent2_inner (L : R) (p : Pt R) (hL : 0 < L) :
    inner (cent2 L) p ↔ p.1+p.2 < L ∧ L < 2*p.1+p.2 ∧ L < p.1+2*p.2 := by
  have h1 := Field.IsOrdered.mul_lt_mul_iff_of_pos_left (a := p.1+p.2) (b := L) hL
  have h2 := Field.IsOrdered.mul_lt_mul_iff_of_pos_left (a := L) (b := 2*p.1+p.2) hL
  have h3 := Field.IsOrdered.mul_lt_mul_iff_of_pos_left (a := L) (b := p.1+2*p.2) hL
  simp [inner,cent2,X,Y,G,orient] at *; grind

theorem cent3_inner (L : R) (p : Pt R) (hL : 0 < L) :
    inner (cent3 L) p ↔ 0 < p.1 ∧ p.1 < p.2 ∧ 2*p.1+p.2 < L := by
  have h1 := Field.IsOrdered.mul_lt_mul_iff_of_pos_left (a := 0) (b := p.1) hL
  have h2 := Field.IsOrdered.mul_lt_mul_iff_of_pos_left (a := p.1) (b := p.2) hL
  have h3 := Field.IsOrdered.mul_lt_mul_iff_of_pos_left (a := 2*p.1+p.2) (b := L) hL
  simp [inner,cent3,O,Y,G,orient] at *; grind

theorem cent_cover (L : R) (p : Pt R) (hL : 0 < L) :
    inside (RT L L) p ↔ inside (cent1 L) p ∨ inside (cent2 L) p ∨ inside (cent3 L) p := by
  rw [ray_inside L L p hL hL,cent1_inside L p hL,cent2_inside L p hL,cent3_inside L p hL]
  have h := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := p.1+p.2) (b := L) hL
  grind

theorem cent_inners (L : R) (p : Pt R) (hL : 0 < L) :
    (inner (cent1 L) p → inner (RT L L) p) ∧ (inner (cent2 L) p → inner (RT L L) p) ∧
    (inner (cent3 L) p → inner (RT L L) p) ∧ ¬(inner (cent1 L) p ∧ inner (cent2 L) p) ∧
    ¬(inner (cent1 L) p ∧ inner (cent3 L) p) ∧ ¬(inner (cent2 L) p ∧ inner (cent3 L) p) := by
  rw [ray_inner L L p hL hL,cent1_inner L p hL,cent2_inner L p hL,cent3_inner L p hL]
  have h := Field.IsOrdered.mul_lt_mul_iff_of_pos_left (a := p.1+p.2) (b := L) hL
  grind

theorem equilateral_three (L : R) (hL : 0 < L) :
    ∃ ts : List (Tri R), ts.length = 3 ∧ Partition (RT L L) ts ∧ Good (1/2) (L*L) ts := by
  let U := cent1 L
  let V := cent2 L
  let W := cent3 L
  have hsq := OrderedRing.mul_pos hL hL
  have hu : valid U := by simp [U,cent1,O,X,G,valid,orient]; grind
  have hv : valid V := by simp [V,cent2,X,Y,G,valid,orient]; grind
  have hw : valid W := by simp [W,cent3,O,Y,G,valid,orient]; grind
  have hgu : diam2 (1/2) (L*L) U := by simp [U,cent1,O,X,G,diam2,dist2,q]; grind
  have hgv : diam2 (1/2) (L*L) V := by simp [V,cent2,X,Y,G,diam2,dist2,q]; grind
  have hgw : diam2 (1/2) (L*L) W := by simp [W,cent3,O,Y,G,diam2,dist2,q]; grind
  have h1 : RegionPart (inside U) (inner U) [U] := singleton_part U hu
  have h2 : RegionPart (inside V) (inner V) [V] := singleton_part V hv
  have h3 : RegionPart (inside W) (inner W) [W] := singleton_part W hw
  have hj := region_combine (fun p => inside V p ∨ inside W p) (fun p => inner V p ∨ inner W p)
    (inside V) (inner V) (inside W) (inner W) [V] [W] h2 h3 (fun _ => Iff.rfl)
    (fun _ => Or.inl) (fun _ => Or.inr) (fun p => (cent_inners L p hL).2.2.2.2.2)
  have hpart : Partition (RT L L) ([U]++([V]++[W])) := region_combine (inside (RT L L)) (inner (RT L L))
    (inside U) (inner U) (fun p => inside V p ∨ inside W p) (fun p => inner V p ∨ inner W p) [U] ([V]++[W]) h1 hj
    (fun p => cent_cover L p hL) (fun p => (cent_inners L p hL).1)
    (by intro p hp; have h := cent_inners L p hL; rcases hp with hp|hp; exact h.2.1 hp; exact h.2.2.1 hp)
    (by intro p ⟨hu,hvw⟩; have h := cent_inners L p hL; rcases hvw with hv|hw; exact h.2.2.2.1 ⟨hu,hv⟩; exact h.2.2.2.2.1 ⟨hu,hw⟩)
  exact ⟨[U]++([V]++[W]),rfl,hpart,good_append _ _ _ _ (singleton_good _ _ _ hgu)
    (good_append _ _ _ _ (singleton_good _ _ _ hgv) (singleton_good _ _ _ hgw))⟩


-- Complete prescribed-count theorem in oblique unit-vector coordinates.
theorem all_counts_ray (s : R → R) (hs : SqrtSpec s) (c L b : R)
    (hc0 : 0 < c) (hc1 : c < 1) (hL : 0 < L) (hb : 0 < b) (hbL : b ≤ L)
    (hshort : F c L b ≤ b*b) (N : Nat) (hN : 0 < N) :
    ∃ D : R, 0 < D ∧ ∃ ts : List (Tri R), ts.length = N ∧ Partition (RT L b) ts ∧ Good c (D*D) ts := by
  have hbsq := sq_mono b L (by grind) hbL
  have hF : F c L b ≤ L*L := by grind
  by_cases hn : N = 1
  · let T := RT L b
    obtain ⟨h1,h2,h3⟩ := ray_dists c L b
    have hgood : diam2 c (L*L) T := by simp [T,RT,diam2]; grind
    exact ⟨L,hL,[T],by simp [hn],singleton_part T (ray_valid L b hL hb),singleton_good _ _ _ hgood⟩
  by_cases hn2 : N = 2
  · by_cases he : b = L
    · subst b
      obtain ⟨ts,hn,hp,hg⟩ := two_equal_long c L hL (by grind) hF
      exact ⟨L,hL,ts,by omega,hp,hg⟩
    · obtain ⟨ts,hn,hp,hg⟩ := two_unequal c L b hL hb (by grind) (by grind) hshort
      exact ⟨b,hb,ts,by omega,hp,hg⟩
  by_cases hEven : N % 2 = 0
  · let k := N/2-2
    obtain ⟨ts,hn,hp,hg⟩ := even_ge_four c L b hL hb hbL hF k
    refine ⟨L/2,by grind,ts,?_,hp,hg⟩
    dsimp [k] at hn
    omega
  by_cases heq : F c L b = L*L
  · have hbEq : b = L := (sq_eq_iff b L (by grind) (by grind)).mp (by grind)
    subst b
    have hcEq : c = 1/2 := by
      have hLs : L*L ≠ 0 := by have hp := OrderedRing.mul_pos hL hL; grind
      have he : (2*c-1)*(L*L) = 0 := by unfold F at heq; grind
      have hi := Field.mul_inv_cancel hLs
      grind
    subst c
    by_cases hn3 : N = 3
    · obtain ⟨ts,hn,hp,hg⟩ := equilateral_three L hL
      exact ⟨L,hL,ts,by omega,hp,hg⟩
    · let k := (N-5)/2
      obtain ⟨ts,hn,hp,hg⟩ := eq_odd_ge_five L hL k
      refine ⟨L/2,by grind,ts,?_,hp,hg⟩
      dsimp [k] at hn
      omega
  · let k := (N-3)/2
    obtain ⟨D,hD,ts,hn,hp,hg⟩ := odd_non_equilateral s hs c L b hc0 hc1 hL hb hbL (by grind) k
    refine ⟨D,hD,ts,?_,hp,hg⟩
    dsimp [k] at hn
    omega

-- Euclidean metric and affine normalization. The oblique metric is not
-- an assumed substitute for Euclidean distance: the bridge is checked.
def dot (u v : Pt R) : R := u.1*v.1+u.2*v.2
def det (u v : Pt R) : R := u.1*v.2-u.2*v.1
def subP (u v : Pt R) : Pt R := (u.1-v.1,u.2-v.2)
def scaleP (u : Pt R) (r : R) : Pt R := (u.1*r,u.2*r)
def aff (o e f p : Pt R) : Pt R := (o.1+e.1*p.1+f.1*p.2,o.2+e.2*p.1+f.2*p.2)
def mapTri (o e f : Pt R) (flip : Bool) (T : Tri R) : Tri R :=
  if flip then ⟨aff o e f T.a,aff o e f T.c,aff o e f T.b⟩
  else ⟨aff o e f T.a,aff o e f T.b,aff o e f T.c⟩

theorem orient_aff (o e f a b p : Pt R) :
    orient (aff o e f a) (aff o e f b) (aff o e f p) = det e f * orient a b p := by
  simp [orient,aff,det]; grind

theorem orient_swap (a b c : Pt R) : orient a c b = -orient a b c := by
  simp [orient]; grind

theorem affine_surj (o e f : Pt R) (hd : det e f ≠ 0) (p : Pt R) : ∃ r : Pt R, aff o e f r = p := by
  let r : Pt R := (((p.1-o.1)*f.2-(p.2-o.2)*f.1)*(det e f)⁻¹,
    (e.1*(p.2-o.2)-e.2*(p.1-o.1))*(det e f)⁻¹)
  have he := Field.mul_inv_cancel hd
  refine ⟨r,?_⟩
  simp [aff,r,det] at *
  grind

theorem affine_dist (o e f p r : Pt R) (c : R) (he : dot e e = 1) (hf : dot f f = 1) (hc : dot e f = c) :
    dist2 0 (aff o e f p) (aff o e f r) = dist2 c p r := by
  simp [dist2,q,aff,dot] at *; grind

theorem affine_valid (o e f : Pt R) (T : Tri R) (flip : Bool)
    (hd : if flip then det e f < 0 else 0 < det e f) (hv : valid T) : valid (mapTri o e f flip T) := by
  cases flip
  · have hd' : 0 < det e f := hd
    have h1 := OrderedRing.mul_pos hd' hv
    simp [mapTri,valid,orient_aff] at *
    exact h1
  · have hd' : det e f < 0 := hd
    have h1 := OrderedRing.mul_pos_of_neg_of_neg hd' (show orient T.a T.c T.b < 0 by rw [orient_swap]; unfold valid at hv; grind)
    simp [mapTri,valid,orient_aff] at *
    exact h1

theorem affine_inside (o e f : Pt R) (T : Tri R) (flip : Bool) (p : Pt R)
    (hd : if flip then det e f < 0 else 0 < det e f) :
    inside (mapTri o e f flip T) (aff o e f p) ↔ inside T p := by
  cases flip
  · have hd' : 0 < det e f := hd
    have h1 := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := 0) (b := orient T.a T.b p) hd'
    have h2 := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := 0) (b := orient T.b T.c p) hd'
    have h3 := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := 0) (b := orient T.c T.a p) hd'
    simp [mapTri,inside,orient_aff] at *; grind
  · have hd' : det e f < 0 := hd
    have h1 := Field.IsOrdered.mul_le_mul_iff_of_neg_left (a := 0) (b := orient T.a T.c p) hd'
    have h2 := Field.IsOrdered.mul_le_mul_iff_of_neg_left (a := 0) (b := orient T.c T.b p) hd'
    have h3 := Field.IsOrdered.mul_le_mul_iff_of_neg_left (a := 0) (b := orient T.b T.a p) hd'
    have h4 := orient_reverse T.a T.c p
    have h5 := orient_reverse T.c T.b p
    have h6 := orient_reverse T.b T.a p
    simp [mapTri,inside,orient_aff] at *; grind

theorem affine_inner (o e f : Pt R) (T : Tri R) (flip : Bool) (p : Pt R)
    (hd : if flip then det e f < 0 else 0 < det e f) :
    inner (mapTri o e f flip T) (aff o e f p) ↔ inner T p := by
  cases flip
  · have hd' : 0 < det e f := hd
    have h1 := Field.IsOrdered.mul_lt_mul_iff_of_pos_left (a := 0) (b := orient T.a T.b p) hd'
    have h2 := Field.IsOrdered.mul_lt_mul_iff_of_pos_left (a := 0) (b := orient T.b T.c p) hd'
    have h3 := Field.IsOrdered.mul_lt_mul_iff_of_pos_left (a := 0) (b := orient T.c T.a p) hd'
    simp [mapTri,inner,orient_aff] at *; grind
  · have hd' : det e f < 0 := hd
    have h1 := Field.IsOrdered.mul_lt_mul_iff_of_neg_left (a := 0) (b := orient T.a T.c p) hd'
    have h2 := Field.IsOrdered.mul_lt_mul_iff_of_neg_left (a := 0) (b := orient T.c T.b p) hd'
    have h3 := Field.IsOrdered.mul_lt_mul_iff_of_neg_left (a := 0) (b := orient T.b T.a p) hd'
    have h4 := orient_reverse T.a T.c p
    have h5 := orient_reverse T.c T.b p
    have h6 := orient_reverse T.b T.a p
    simp [mapTri,inner,orient_aff] at *; grind

theorem affine_good (o e f : Pt R) (T : Tri R) (flip : Bool) (c d : R)
    (he : dot e e = 1) (hf : dot f f = 1) (hc : dot e f = c) (hg : diam2 c d T) :
    diam2 0 d (mapTri o e f flip T) := by
  cases flip
  · simp [mapTri,diam2,affine_dist o e f _ _ c he hf hc] at *; exact hg
  · have h1 := dist_symm c T.a T.c
    have h2 := dist_symm c T.c T.b
    have h3 := dist_symm c T.b T.a
    simp [mapTri,diam2,affine_dist o e f _ _ c he hf hc] at *
    grind

theorem affine_partition (o e f : Pt R) (T : Tri R) (ts : List (Tri R)) (flip : Bool)
    (hd : if flip then det e f < 0 else 0 < det e f) (hp : Partition T ts) :
    Partition (mapTri o e f flip T) (ts.map (mapTri o e f flip)) := by
  have hdet : det e f ≠ 0 := by cases flip <;> simp at hd <;> grind
  obtain ⟨hv,hcover,hsub,hsep⟩ := hp
  refine ⟨?_,?_,?_,?_⟩
  · intro U hu
    obtain ⟨V,hV,rfl⟩ := List.mem_map.mp hu
    exact affine_valid o e f V flip hd (hv V hV)
  · intro p
    obtain ⟨r,hr⟩ := affine_surj o e f hdet p
    rw [← hr,affine_inside o e f T flip r hd,hcover r]
    constructor
    · rintro ⟨V,hV,hrV⟩
      exact ⟨mapTri o e f flip V,List.mem_map.mpr ⟨V,hV,rfl⟩,(affine_inside o e f V flip r hd).mpr hrV⟩
    · rintro ⟨U,hU,hpU⟩
      obtain ⟨V,hV,rfl⟩ := List.mem_map.mp hU
      exact ⟨V,hV,(affine_inside o e f V flip r hd).mp hpU⟩
  · intro U hU p hpU
    obtain ⟨V,hV,rfl⟩ := List.mem_map.mp hU
    obtain ⟨r,hr⟩ := affine_surj o e f hdet p
    rw [← hr] at hpU ⊢
    exact (affine_inner o e f T flip r hd).mpr (hsub V hV r ((affine_inner o e f V flip r hd).mp hpU))
  · rw [List.pairwise_map]
    apply hsep.imp
    intro A B hAB p hp
    obtain ⟨r,hr⟩ := affine_surj o e f hdet p
    rw [← hr] at hp
    exact hAB r ⟨(affine_inner o e f A flip r hd).mp hp.1,(affine_inner o e f B flip r hd).mp hp.2⟩

theorem affine_all_good (o e f : Pt R) (ts : List (Tri R)) (flip : Bool) (c d : R)
    (he : dot e e = 1) (hf : dot f f = 1) (hc : dot e f = c) (hg : Good c d ts) :
    Good 0 d (ts.map (mapTri o e f flip)) := by
  intro U hU
  obtain ⟨V,hV,rfl⟩ := List.mem_map.mp hU
  exact affine_good o e f V flip c d he hf hc (hg V hV)


theorem sq_pos_ne (x : R) (hx : x ≠ 0) : 0 < x*x := by
  by_cases hp : 0 < x
  · exact OrderedRing.mul_pos hp hp
  · exact OrderedRing.mul_pos_of_neg_of_neg (by grind) (by grind)

theorem dot_nonneg (u : Pt R) : 0 ≤ dot u u := by
  have h1 := sq_nonneg' u.1
  have h2 := sq_nonneg' u.2
  unfold dot; grind

theorem det_nonzero_norms (u v : Pt R) (hd : det u v ≠ 0) : 0 < dot u u ∧ 0 < dot v v := by
  have hu := dot_nonneg u
  have hv := dot_nonneg v
  have hu' : 0 < dot u u := by
    by_cases h : u.1 = 0
    · have h' : u.2 ≠ 0 := by intro h'; unfold det at hd; grind
      have hp := sq_pos_ne u.2 h'
      unfold dot; grind
    · have hp := sq_pos_ne u.1 h
      have hq := sq_nonneg' u.2
      unfold dot; grind
  have hv' : 0 < dot v v := by
    by_cases h : v.1 = 0
    · have h' : v.2 ≠ 0 := by intro h'; unfold det at hd; grind
      have hp := sq_pos_ne v.2 h'
      unfold dot; grind
    · have hp := sq_pos_ne v.1 h
      have hq := sq_nonneg' v.2
      unfold dot; grind
  exact ⟨hu',hv'⟩

-- Given any noncollinear triple ordered by the two longest sides, construct
-- unit directions, positive side lengths, and the actual metric/area bridge.
theorem sorted_normalization (s : R → R) (hs : SqrtSpec s) (o A C : Pt R)
    (hori : orient o A C ≠ 0) (hshort : dist2 0 A C ≤ dist2 0 o C) (horder : dist2 0 o C ≤ dist2 0 o A) :
    ∃ (L b c : R) (e f : Pt R), 0 < L ∧ 0 < b ∧ b ≤ L ∧ 0 < c ∧ c < 1 ∧ F c L b ≤ b*b ∧
      dot e e = 1 ∧ dot f f = 1 ∧ dot e f = c ∧ det e f ≠ 0 ∧
      aff o e f O = o ∧ aff o e f (X L) = A ∧ aff o e f (Y b) = C ∧
      orient o A C = det e f * (L*b) := by
  let u := subP A o
  let v := subP C o
  have hduv : det u v ≠ 0 := by
    have he : det u v = orient o A C := by simp [det,u,v,subP,orient]
    rw [he]; exact hori
  obtain ⟨hu,hv⟩ := det_nonzero_norms u v hduv
  let L := s (dot u u)
  let b := s (dot v v)
  obtain ⟨hL0,hLsq⟩ := hs (dot u u) (by grind)
  obtain ⟨hb0,hbsq⟩ := hs (dot v v) (by grind)
  change 0 ≤ L at hL0
  change L*L=dot u u at hLsq
  change 0 ≤ b at hb0
  change b*b=dot v v at hbsq
  have hL : 0 < L := by grind
  have hb : 0 < b := by grind
  have hLi := Field.mul_inv_cancel (show L ≠ 0 by grind)
  have hbi := Field.mul_inv_cancel (show b ≠ 0 by grind)
  let e := scaleP u L⁻¹
  let f := scaleP v b⁻¹
  let c := dot e f
  have he : dot e e = 1 := by simp [e,scaleP,dot] at *; grind
  have hf : dot f f = 1 := by simp [f,scaleP,dot] at *; grind
  have hO : aff o e f O = o := by simp [aff,O]; grind
  have hA : aff o e f (X L) = A := by simp [aff,e,scaleP,u,subP,X]; grind
  have hC : aff o e f (Y b) = C := by simp [aff,f,scaleP,v,subP,Y]; grind
  have hori' : orient o A C = det e f * (L*b) := by
    have h := orient_aff o e f O (X L) (Y b)
    rw [hO,hA,hC] at h
    have hor : orient O (X L) (Y b) = L*b := by simp [orient,O,X,Y]; grind
    rw [hor] at h
    exact h
  have hdet : det e f ≠ 0 := by grind
  have hmetricA := affine_dist o e f O (X L) c he hf rfl
  have hmetricC := affine_dist o e f O (Y b) c he hf rfl
  have hmetricAC := affine_dist o e f (X L) (Y b) c he hf rfl
  rw [hO,hA] at hmetricA
  rw [hO,hC] at hmetricC
  rw [hA,hC] at hmetricAC
  obtain ⟨h1,h2,h3⟩ := ray_dists c L b
  have h3' := dist_symm c O (Y b)
  have hbL : b ≤ L := (sq_le_iff b L hb0 hL0).mp (by grind)
  have hF : F c L b ≤ b*b := by grind
  have hp : L*L ≤ L*(2*c*b) := by unfold F at hF; grind
  have hp' := (Field.IsOrdered.mul_le_mul_iff_of_pos_left hL).mp hp
  have hcb : 0 < c*b := by grind
  have hc : 0 < c := by
    rcases OrderedRing.mul_pos_iff.mp hcb with h|h
    · exact h.1
    · grind
  have hlagrange : c*c + det e f*det e f = 1 := by dsimp [c]; unfold dot det at *; grind
  have hdpos := sq_pos_ne (det e f) hdet
  have hc1 : c < 1 := by
    by_cases h : c < 1
    · exact h
    · have hn := sq_mono 1 c (by grind) (by grind); grind
  exact ⟨L,b,c,e,f,hL,hb,hbL,hc,hc1,hF,he,hf,rfl,hdet,hO,hA,hC,hori'⟩

-- Transfer the complete normalized theorem back to ordinary Cartesian
-- coordinates, correcting orientation when the longest-side ordering flips.
theorem sorted_all_counts (s : R → R) (hs : SqrtSpec s) (o A C : Pt R)
    (hori : orient o A C ≠ 0) (hshort : dist2 0 A C ≤ dist2 0 o C) (horder : dist2 0 o C ≤ dist2 0 o A)
    (N : Nat) (hN : 0 < N) :
    ∃ D : R, 0 < D ∧ ∃ ts : List (Tri R), ts.length = N ∧ Good 0 (D*D) ts ∧
      (0 < orient o A C → Partition (⟨o,A,C⟩ : Tri R) ts) ∧
      (orient o A C < 0 → Partition (⟨o,C,A⟩ : Tri R) ts) := by
  obtain ⟨L,b,c,e,f,hL,hb,hbL,hc0,hc1,hF,he,hf,hc,hdet,hO,hA,hC,hori'⟩ :=
    sorted_normalization s hs o A C hori hshort horder
  obtain ⟨D,hD,ts,hn,hp,hg⟩ := all_counts_ray s hs c L b hc0 hc1 hL hb hbL hF N hN
  have hLb := OrderedRing.mul_pos hL hb
  by_cases hpos : 0 < det e f
  · have hOri := OrderedRing.mul_pos hpos hLb
    have hp' := affine_partition o e f (RT L b) ts false hpos hp
    have hm : mapTri o e f false (RT L b) = (⟨o,A,C⟩ : Tri R) := by simp [mapTri,RT,hO,hA,hC]
    rw [hm] at hp'
    exact ⟨D,hD,ts.map (mapTri o e f false),by simp [hn],affine_all_good o e f ts false c (D*D) he hf hc hg,
      fun _ => hp',by intro h; grind⟩
  · have hneg : det e f < 0 := by grind
    have hOri := OrderedRing.mul_neg_of_neg_of_pos hneg hLb
    have hp' := affine_partition o e f (RT L b) ts true hneg hp
    have hm : mapTri o e f true (RT L b) = (⟨o,C,A⟩ : Tri R) := by simp [mapTri,RT,hO,hA,hC]
    rw [hm] at hp'
    exact ⟨D,hD,ts.map (mapTri o e f true),by simp [hn],affine_all_good o e f ts true c (D*D) he hf hc hg,
      by intro h; grind,fun _ => hp'⟩

-- Exact source theorem: all positive counts for every noncollinear triangle
-- with ordinary Cartesian squared Euclidean distances, not an assumed
-- normalized-coordinate surrogate. The only analytic interface is square root.
theorem all_counts_euclidean (s : R → R) (hs : SqrtSpec s) (T : Tri R) (hv : valid T)
    (N : Nat) (hN : 0 < N) :
    ∃ D : R, 0 < D ∧ ∃ ts : List (Tri R), ts.length = N ∧ Partition T ts ∧ Good 0 (D*D) ts := by
  rcases T with ⟨a,b,c⟩
  change 0 < orient a b c at hv
  have hbc := orient_cycle a b c
  have hca := orient_cycle b c a
  have hba := orient_swap b c a
  have hac := orient_swap a b c
  have hcb := orient_swap c a b
  have hsab := dist_symm 0 a b
  have hsbc := dist_symm 0 b c
  have hsca := dist_symm 0 c a
  by_cases habbc : dist2 0 a b ≤ dist2 0 b c
  · by_cases hbcca : dist2 0 b c ≤ dist2 0 c a
    · -- ca >= bc >= ab, vertex c
      obtain ⟨D,hD,ts,hn,hg,hp,_⟩ := sorted_all_counts s hs c a b (by grind) (by grind) (by grind) N hN
      have hp' := hp (by grind)
      have hp'' := (part_cycle c a b ts).mp hp'
      exact ⟨D,hD,ts,hn,hp'',hg⟩
    · by_cases habca : dist2 0 a b ≤ dist2 0 c a
      · -- bc >= ca >= ab, vertex c, reversed
        obtain ⟨D,hD,ts,hn,hg,_,hp⟩ := sorted_all_counts s hs c b a (by grind) (by grind) (by grind) N hN
        have hp' := hp (by grind)
        have hp'' := (part_cycle c a b ts).mp hp'
        exact ⟨D,hD,ts,hn,hp'',hg⟩
      · -- bc >= ab >= ca, vertex b
        obtain ⟨D,hD,ts,hn,hg,hp,_⟩ := sorted_all_counts s hs b c a (by grind) (by grind) (by grind) N hN
        have hp' := hp (by grind)
        have hp'' := (part_cycle a b c ts).mpr hp'
        exact ⟨D,hD,ts,hn,hp'',hg⟩
  · by_cases habca : dist2 0 a b ≤ dist2 0 c a
    · -- ca >= ab >= bc, vertex a, reversed
      obtain ⟨D,hD,ts,hn,hg,_,hp⟩ := sorted_all_counts s hs a c b (by grind) (by grind) (by grind) N hN
      exact ⟨D,hD,ts,hn,hp (by grind),hg⟩
    · by_cases hbcca : dist2 0 b c ≤ dist2 0 c a
      · -- ab >= ca >= bc, vertex a
        obtain ⟨D,hD,ts,hn,hg,hp,_⟩ := sorted_all_counts s hs a b c (by grind) (by grind) (by grind) N hN
        exact ⟨D,hD,ts,hn,hp (by grind),hg⟩
      · -- ab >= bc >= ca, vertex b, reversed
        obtain ⟨D,hD,ts,hn,hg,_,hp⟩ := sorted_all_counts s hs b a c (by grind) (by grind) (by grind) N hN
        have hp' := hp (by grind)
        have hp'' := (part_cycle a b c ts).mpr hp'
        exact ⟨D,hD,ts,hn,hp'',hg⟩

#print axioms all_counts_ray
#print axioms prescribed_short
#print axioms affine_partition
#print axioms sorted_normalization
#print axioms all_counts_euclidean
-- Connect the half-plane definition to the literal closed convex hull.
def ConvexPoint (T : Tri R) (p : Pt R) : Prop :=
  ∃ x y z : R, 0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z ∧ x+y+z=1 ∧
    p.1=x*T.a.1+y*T.b.1+z*T.c.1 ∧ p.2=x*T.a.2+y*T.b.2+z*T.c.2

theorem inside_iff_convex (T : Tri R) (hv : valid T) (p : Pt R) :
    inside T p ↔ ConvexPoint T p := by
  rcases T with ⟨a,b,c⟩
  change 0 < orient a b c at hv
  constructor
  · intro hi
    obtain ⟨hab,hbc,hca⟩ := hi
    let A := orient a b c
    let x := orient b c p * A⁻¹
    let y := orient c a p * A⁻¹
    let z := orient a b p * A⁻¹
    have hA : 0 < A := hv
    have hI := Field.IsOrdered.inv_pos_iff.mpr hA
    have hAi := Field.mul_inv_cancel (show A ≠ 0 by grind)
    have hs : orient b c p + orient c a p + orient a b p = A := by simp [A,orient]; grind
    have hx : orient b c p*a.1+orient c a p*b.1+orient a b p*c.1 = A*p.1 := by
      simp [A,orient]; grind
    have hy : orient b c p*a.2+orient c a p*b.2+orient a b p*c.2 = A*p.2 := by
      simp [A,orient]; grind
    refine ⟨x,y,z,OrderedRing.mul_nonneg hbc (by grind),OrderedRing.mul_nonneg hca (by grind),OrderedRing.mul_nonneg hab (by grind),?_,?_,?_⟩
    · dsimp [x,y,z]; grind
    · dsimp [x,y,z]; grind
    · dsimp [x,y,z]; grind
  · intro hp
    obtain ⟨x,y,z,hx,hy,hz,hs,h1,h2⟩ := hp
    have ha : orient a b p = z * orient a b c := by simp [orient] at *; grind
    have hb : orient b c p = x * orient a b c := by simp [orient] at *; grind
    have hc : orient c a p = y * orient a b c := by simp [orient] at *; grind
    exact ⟨by rw [ha]; exact OrderedRing.mul_nonneg hz (by grind),
      by rw [hb]; exact OrderedRing.mul_nonneg hx (by grind),
      by rw [hc]; exact OrderedRing.mul_nonneg hy (by grind)⟩

theorem dist_nonneg0 (p q : Pt R) : 0 ≤ dist2 0 p q := by
  have h1 := sq_nonneg' (p.1-q.1)
  have h2 := sq_nonneg' (p.2-q.2)
  simp [dist2,EqualDiameter40.q]; grind

theorem dist_self0 (p : Pt R) : dist2 0 p p = 0 := by simp [dist2,q]; grind

-- Jensen identity for squared distances, with three explicit barycentric weights.
theorem convex_distance_bound (T : Tri R) (p w : Pt R) (x y z : R)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : 0 ≤ z) (hs : x+y+z=1)
    (h1 : p.1=x*T.a.1+y*T.b.1+z*T.c.1) (h2 : p.2=x*T.a.2+y*T.b.2+z*T.c.2) :
    dist2 0 p w ≤ x*dist2 0 T.a w+y*dist2 0 T.b w+z*dist2 0 T.c w := by
  have hab := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hx hy) (dist_nonneg0 T.a T.b)
  have hbc := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hy hz) (dist_nonneg0 T.b T.c)
  have hca := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hz hx) (dist_nonneg0 T.c T.a)
  have he : x*dist2 0 T.a w+y*dist2 0 T.b w+z*dist2 0 T.c w-dist2 0 p w =
      x*y*dist2 0 T.a T.b+y*z*dist2 0 T.b T.c+z*x*dist2 0 T.c T.a := by
    simp [dist2,q] at *; grind
  grind

theorem convex_dist_le (T : Tri R) (p w : Pt R) (d : R) (hp : ConvexPoint T p)
    (ha : dist2 0 T.a w ≤ d) (hb : dist2 0 T.b w ≤ d) (hc : dist2 0 T.c w ≤ d) :
    dist2 0 p w ≤ d := by
  obtain ⟨x,y,z,hx,hy,hz,hs,h1,h2⟩ := hp
  have h := convex_distance_bound T p w x y z hx hy hz hs h1 h2
  have hxa := OrderedRing.mul_le_mul_of_nonneg_left ha hx
  have hyb := OrderedRing.mul_le_mul_of_nonneg_left hb hy
  have hzc := OrderedRing.mul_le_mul_of_nonneg_left hc hz
  have he : x*d+y*d+z*d = d := by grind
  grind

-- The actual closed-region diameter is attained and is the longest side.
def RegionDiameter (T : Tri R) (d : R) : Prop :=
  (∀ p w : Pt R, ConvexPoint T p → ConvexPoint T w → dist2 0 p w ≤ d) ∧
  ∃ p w : Pt R, ConvexPoint T p ∧ ConvexPoint T w ∧ dist2 0 p w = d

theorem vertex_convex (T : Tri R) : ConvexPoint T T.a ∧ ConvexPoint T T.b ∧ ConvexPoint T T.c := by
  refine ⟨⟨1,0,0,?_,?_,?_,?_,?_,?_⟩,⟨0,1,0,?_,?_,?_,?_,?_,?_⟩,⟨0,0,1,?_,?_,?_,?_,?_,?_⟩⟩ <;> grind

theorem diam2_region (T : Tri R) (d : R) (hd : diam2 0 d T) : RegionDiameter T d := by
  obtain ⟨hab,hbc,hca,he⟩ := hd
  have hd0 : 0 ≤ d := by have h := dist_nonneg0 T.a T.b; grind
  have hba := dist_symm 0 T.b T.a
  have hcb := dist_symm 0 T.c T.b
  have hac := dist_symm 0 T.a T.c
  have haa := dist_self0 T.a
  have hbb := dist_self0 T.b
  have hcc := dist_self0 T.c
  constructor
  · intro p w hp hw
    have hwa := convex_dist_le T w T.a d hw (by grind) (by grind) (by grind)
    have hwb := convex_dist_le T w T.b d hw (by grind) (by grind) (by grind)
    have hwc := convex_dist_le T w T.c d hw (by grind) (by grind) (by grind)
    exact convex_dist_le T p w d hp (by rw [dist_symm]; exact hwa)
      (by rw [dist_symm]; exact hwb) (by rw [dist_symm]; exact hwc)
  · obtain ⟨ha,hb,hc⟩ := vertex_convex T
    rcases he with h|h|h
    · exact ⟨T.a,T.b,ha,hb,h⟩
    · exact ⟨T.b,T.c,hb,hc,h⟩
    · exact ⟨T.c,T.a,hc,ha,h⟩

-- Literal convex-hull coverage and true diameter, in arbitrary Cartesian coordinates.
theorem all_counts_true_diameter (s : R → R) (hs : SqrtSpec s) (T : Tri R) (hv : valid T)
    (N : Nat) (hN : 0 < N) :
    ∃ D : R, 0 < D ∧ ∃ ts : List (Tri R), ts.length = N ∧ Partition T ts ∧
      (∀ p : Pt R, ConvexPoint T p ↔ ∃ U ∈ ts, ConvexPoint U p) ∧
      (∀ U ∈ ts, RegionDiameter U (D*D)) := by
  obtain ⟨D,hD,ts,hn,hp,hg⟩ := all_counts_euclidean s hs T hv N hN
  refine ⟨D,hD,ts,hn,hp,?_,?_⟩
  · intro p
    rw [← inside_iff_convex T hv p, hp.2.1 p]
    constructor
    · rintro ⟨U,hu,hi⟩
      exact ⟨U,hu,(inside_iff_convex U (hp.1 U hu) p).mp hi⟩
    · rintro ⟨U,hu,hi⟩
      exact ⟨U,hu,(inside_iff_convex U (hp.1 U hu) p).mpr hi⟩
  · intro U hu; exact diam2_region U (D*D) (hg U hu)

#print axioms inside_iff_convex
#print axioms diam2_region
#print axioms all_counts_true_diameter

end EqualDiameter40
