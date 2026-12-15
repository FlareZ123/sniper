import Std
open Lean.Grind Std
namespace EqualDiameterQuads142
set_option linter.unusedSectionVars false

/-! Exact ordered-field certificates for the strict quadrangulation proof.
The real continuity/IVT steps that find the fan center and sweep roots remain
analytic; these declarations explicitly check polygon semantics and metric
inequalities conditional on those constructed parameters. -/

variable {R : Type} [Field R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]
abbrev Pt (R : Type) := R × R

def orient (a b p : Pt R) : R := (b.1-a.1)*(p.2-a.2)-(b.2-a.2)*(p.1-a.1)
def lerp (a b : Pt R) (t : R) : Pt R := ((1-t)*a.1+t*b.1,(1-t)*a.2+t*b.2)
def tin (a b c p : Pt R) : Prop := 0 ≤ orient a b p ∧ 0 ≤ orient b c p ∧ 0 ≤ orient c a p
def tint (a b c p : Pt R) : Prop := 0 < orient a b p ∧ 0 < orient b c p ∧ 0 < orient c a p

def qin (a b c d p : Pt R) : Prop := 0 ≤ orient a b p ∧ 0 ≤ orient b c p ∧ 0 ≤ orient c d p ∧ 0 ≤ orient d a p
def qint (a b c d p : Pt R) : Prop := 0 < orient a b p ∧ 0 < orient b c p ∧ 0 < orient c d p ∧ 0 < orient d a p
def strictQuad (a b c d : Pt R) : Prop := 0 < orient a b c ∧ 0 < orient b c d ∧ 0 < orient c d a ∧ 0 < orient d a b

theorem rev (a b p : Pt R) : orient b a p = -orient a b p := by simp [orient]; grind
theorem cyc (a b p : Pt R) : orient a b p = orient b p a := by simp [orient]; grind
theorem oself (a b : Pt R) : orient a b a = 0 ∧ orient a b b = 0 := by simp [orient]; grind
theorem olerp (a b c p : Pt R) (s : R) :
  orient a (lerp a b s) p = s*orient a b p ∧
  orient (lerp a b s) b p = (1-s)*orient a b p ∧
  orient (lerp a b s) c p = s*orient b c p-(1-s)*orient c a p := by
  simp [orient,lerp]; grind

def thull (a b c p : Pt R) : Prop := ∃ x y z : R, 0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z ∧ x+y+z=1 ∧
  p.1=x*a.1+y*b.1+z*c.1 ∧ p.2=x*a.2+y*b.2+z*c.2

theorem tin_hull (a b c p : Pt R) (hv : 0 < orient a b c) : tin a b c p ↔ thull a b c p := by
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
    have hx : orient b c p*a.1+orient c a p*b.1+orient a b p*c.1 = A*p.1 := by simp [A,orient]; grind
    have hy : orient b c p*a.2+orient c a p*b.2+orient a b p*c.2 = A*p.2 := by simp [A,orient]; grind
    refine ⟨x,y,z,OrderedRing.mul_nonneg hbc (by grind),OrderedRing.mul_nonneg hca (by grind),OrderedRing.mul_nonneg hab (by grind),?_,?_,?_⟩
    · dsimp [x,y,z]; grind
    · dsimp [x,y,z]; grind
    · dsimp [x,y,z]; grind
  · rintro ⟨x,y,z,hx,hy,hz,hs,h1,h2⟩
    have ha : orient a b p = z * orient a b c := by simp [orient] at *; grind
    have hb : orient b c p = x * orient a b c := by simp [orient] at *; grind
    have hc : orient c a p = y * orient a b c := by simp [orient] at *; grind
    exact ⟨by rw [ha]; exact OrderedRing.mul_nonneg hz (by grind),
      by rw [hb]; exact OrderedRing.mul_nonneg hx (by grind),
      by rw [hc]; exact OrderedRing.mul_nonneg hy (by grind)⟩

theorem hull_line (a b c p u v : Pt R) (hp : thull a b c p)
    (ha : 0 ≤ orient u v a) (hb : 0 ≤ orient u v b) (hc : 0 ≤ orient u v c) :
    0 ≤ orient u v p := by
  obtain ⟨x,y,z,hx,hy,hz,hs,h1,h2⟩ := hp
  have he : orient u v p=x*orient u v a+y*orient u v b+z*orient u v c := by simp [orient] at *; grind
  have hxa := OrderedRing.mul_nonneg hx ha
  have hyb := OrderedRing.mul_nonneg hy hb
  have hzc := OrderedRing.mul_nonneg hz hc
  grind

theorem quad_diag (a b c d p : Pt R) (hq : strictQuad a b c d) :
    qin a b c d p ↔ tin a b c p ∨ tin a c d p := by
  obtain ⟨habc,hbcd,hcda,hdab⟩ := hq
  have hacd : 0 < orient a c d := by rw [cyc]; exact hcda
  have h1 := rev c a p
  constructor
  · intro h
    obtain ⟨hab,hbc,hcd,hda⟩ := h
    by_cases hca : 0 ≤ orient c a p
    · exact Or.inl ⟨hab,hbc,hca⟩
    · exact Or.inr ⟨by grind,hcd,hda⟩
  · intro h
    rcases h with habcP|hacdP
    · obtain ⟨hab,hbc,hca⟩ := habcP
      have hp := (tin_hull a b c p habc).mp ⟨hab,hbc,hca⟩
      have hcd := hull_line a b c p c d hp (by grind) (by rw [←cyc b c d]; grind) (by have h := (oself c d).1; grind)
      have hda := hull_line a b c p d a hp (by have h := (oself d a).2; grind) (by grind) (by rw [←cyc c d a]; grind)
      exact ⟨hab,hbc,hcd,hda⟩
    · obtain ⟨hac,hcd,hda⟩ := hacdP
      have hp := (tin_hull a c d p hacd).mp ⟨hac,hcd,hda⟩
      have hab := hull_line a c d p a b hp (by have h := (oself a b).1; grind) (by grind) (by rw [←cyc d a b]; grind)
      have hbc := hull_line a c d p b c hp (by rw [←cyc a b c]; grind) (by have h := (oself b c).2; grind) (by grind)
      exact ⟨hab,hbc,hcd,hda⟩

def qhull (a b c d p : Pt R) : Prop := ∃ w x y z : R, 0 ≤ w ∧ 0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z ∧ w+x+y+z=1 ∧
  p.1=w*a.1+x*b.1+y*c.1+z*d.1 ∧ p.2=w*a.2+x*b.2+y*c.2+z*d.2

theorem qhull_line (a b c d p u v : Pt R) (hp : qhull a b c d p)
    (ha : 0 ≤ orient u v a) (hb : 0 ≤ orient u v b) (hc : 0 ≤ orient u v c) (hd : 0 ≤ orient u v d) :
    0 ≤ orient u v p := by
  obtain ⟨w,x,y,z,hw,hx,hy,hz,hs,h1,h2⟩ := hp
  have he : orient u v p=w*orient u v a+x*orient u v b+y*orient u v c+z*orient u v d := by simp [orient] at *; grind
  have hwa := OrderedRing.mul_nonneg hw ha
  have hxb := OrderedRing.mul_nonneg hx hb
  have hyc := OrderedRing.mul_nonneg hy hc
  have hzd := OrderedRing.mul_nonneg hz hd
  grind

theorem qin_hull (a b c d p : Pt R) (hq : strictQuad a b c d) :
    qin a b c d p ↔ qhull a b c d p := by
  obtain ⟨habc,hbcd,hcda,hdab⟩ := hq
  have hacd : 0 < orient a c d := by rw [cyc]; exact hcda
  have hadb : 0 < orient a b d := by rw [cyc,cyc]; exact hdab
  have hbca : 0 < orient b c a := by rw [←cyc]; exact habc
  have hcdb : 0 < orient c d b := by rw [←cyc]; exact hbcd
  have hdac : 0 < orient d a c := by rw [←cyc]; exact hcda
  constructor
  · intro h
    rcases (quad_diag a b c d p ⟨habc,hbcd,hcda,hdab⟩).mp h with h|h
    · obtain ⟨x,y,z,hx,hy,hz,hs,h1,h2⟩ := (tin_hull a b c p habc).mp h
      exact ⟨x,y,z,0,hx,hy,hz,by grind,by grind,by grind,by grind⟩
    · obtain ⟨x,y,z,hx,hy,hz,hs,h1,h2⟩ := (tin_hull a c d p hacd).mp h
      exact ⟨x,0,y,z,hx,by grind,hy,hz,by grind,by grind,by grind⟩
  · intro h
    exact ⟨qhull_line a b c d p a b h (by have h := (oself a b).1; grind) (by have h := (oself a b).2; grind) (by grind) (by grind),
      qhull_line a b c d p b c h (by grind) (by have h := (oself b c).1; grind) (by have h := (oself b c).2; grind) (by grind),
      qhull_line a b c d p c d h (by grind) (by grind) (by have h := (oself c d).1; grind) (by have h := (oself c d).2; grind),
      qhull_line a b c d p d a h (by have h := (oself d a).2; grind) (by grind) (by grind) (by have h := (oself d a).1; grind)⟩


-- A triangle split from a strict side point, as exact closed half-plane sets.
theorem tri_cut (a b c p : Pt R) (t : R) (ht : 0 < t) (ht' : t < 1) :
  tin a b c p ↔ tin a (lerp a b t) c p ∨ tin (lerp a b t) b c p := by
  obtain ⟨h1,h2,h3⟩ := olerp a b c p t
  have h4 := rev (lerp a b t) c p
  have hs : 0 < 1-t := by grind
  have hab1 := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := 0) (b := orient a b p) ht
  have hab2 := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := 0) (b := orient a b p) hs
  simp [tin] at *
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
      have hbc' : 0 ≤ t*orient b c p := by grind
      have he := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := 0) (b := orient b c p) ht
      grind
    · have hp := OrderedRing.mul_nonneg (show 0 ≤ t by grind) hbc
      have hca' : 0 ≤ (1-t)*orient c a p := by grind
      have he := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := 0) (b := orient c a p) hs
      grind

theorem tin_cyc (a b c p : Pt R) : tin a b c p ↔ tin b c a p := by simp [tin]; grind

-- The three rays from an interior point must have a cyclic sign change.
theorem star_sign (a b c o p : Pt R) (hi : tint a b c o) :
  (0 ≤ orient o a p ∧ orient o b p ≤ 0) ∨
  (0 ≤ orient o b p ∧ orient o c p ≤ 0) ∨
  (0 ≤ orient o c p ∧ orient o a p ≤ 0) := by
  obtain ⟨ha,hb,hc⟩ := hi
  have he : orient b c o * orient o a p + orient c a o * orient o b p + orient a b o * orient o c p = 0 := by
    simp [orient]; grind
  apply Classical.byContradiction; intro hn
  have hall : (0 < orient o a p ∧ 0 < orient o b p ∧ 0 < orient o c p) ∨
      (orient o a p < 0 ∧ orient o b p < 0 ∧ orient o c p < 0) := by grind
  rcases hall with ⟨h1,h2,h3⟩|⟨h1,h2,h3⟩
  · have h4 := OrderedRing.mul_pos hb h1
    have h5 := OrderedRing.mul_pos hc h2
    have h6 := OrderedRing.mul_pos ha h3
    grind
  · have h4 := OrderedRing.mul_pos hb (show 0 < -orient o a p by grind)
    have h5 := OrderedRing.mul_pos hc (show 0 < -orient o b p by grind)
    have h6 := OrderedRing.mul_pos ha (show 0 < -orient o c p by grind)
    grind

theorem star_sub (a b c o p : Pt R) (hv : 0 < orient a b c) (hi : tint a b c o)
  (hp : tin a b o p) : tin a b c p := by
  obtain ⟨ha,hb,hc⟩ := hi
  have hh := (tin_hull a b o p ha).mp hp
  have hbcA : 0 < orient b c a := by rw [←cyc]; exact hv
  have hcaB : 0 < orient c a b := by rw [cyc]; exact hv
  have hab := hull_line a b o p a b hh (by have h := (oself a b).1; grind) (by have h := (oself a b).2; grind) (by grind)
  have hbc := hull_line a b o p b c hh (by grind) (by have h := (oself b c).1; grind) (by grind)
  have hca := hull_line a b o p c a hh (by have h := (oself c a).2; grind) (by grind) (by grind)
  exact ⟨hab,hbc,hca⟩

theorem star_cover (a b c o p : Pt R) (hv : 0 < orient a b c) (hi : tint a b c o) :
  tin a b c p ↔ tin a b o p ∨ tin b c o p ∨ tin c a o p := by
  have hcyc1 : 0 < orient b c a := by rw [←cyc]; exact hv
  have hcyc2 : 0 < orient c a b := by rw [cyc]; exact hv
  have hra := rev o a p
  have hrb := rev o b p
  have hrc := rev o c p
  constructor
  · intro hp
    have h := star_sign a b c o p hi
    simp only [tin] at *
    grind
  · rintro (h|h|h)
    · exact star_sub a b c o p hv hi h
    · have hi' : tint b c a o := by simp [tint] at *; grind
      exact (tin_cyc a b c p).mpr (star_sub b c a o p hcyc1 hi' h)
    · have hi' : tint c a b o := by simp [tint] at *; grind
      exact (tin_cyc c a b p).mp (star_sub c a b o p hcyc2 hi' h)

-- The cutpoint triangle is genuinely oriented for every open-side triple.
theorem cutpoint_det (a b c : Pt R) (s t u : R) :
  orient (lerp a b s) (lerp b c t) (lerp c a u) =
    ((1-s)*(1-t)*(1-u)+s*t*u)*orient a b c := by simp [orient,lerp]; grind

theorem cutpoint_valid (a b c : Pt R) (s t u : R)
  (hs : 0 < s) (hs1 : s < 1) (ht : 0 < t) (ht1 : t < 1) (hu : 0 < u) (hu1 : u < 1)
  (hv : 0 < orient a b c) : 0 < orient (lerp a b s) (lerp b c t) (lerp c a u) := by
  rw [cutpoint_det]
  have h1 := OrderedRing.mul_pos (OrderedRing.mul_pos (show 0 < 1-s by grind) (show 0 < 1-t by grind)) (show 0 < 1-u by grind)
  have h2 := OrderedRing.mul_pos (OrderedRing.mul_pos hs ht) hu
  exact OrderedRing.mul_pos (by grind) hv

theorem corner_det (a b c : Pt R) (s u : R) : orient (lerp c a u) a (lerp a b s) = (1-u)*s*orient a b c := by
  simp [orient,lerp]; grind

theorem corner_strict (a b c o : Pt R) (s u : R)
  (hs : 0 < s) (_hs1 : s < 1) (_hu : 0 < u) (hu1 : u < 1)
  (hv : 0 < orient a b c) (hi : tint a b c o)
  (hoc : 0 < orient (lerp c a u) (lerp a b s) o) : strictQuad a (lerp a b s) o (lerp c a u) := by
  have h1 := (olerp a b c o s).1
  have h2 := (olerp c a b o u).2.1
  have h3 := corner_det a b c s u
  have h4 := cyc (lerp c a u) (lerp a b s) o
  have h5 := cyc o (lerp c a u) a
  obtain ⟨hab,hbc,hca⟩ := hi
  have hp := OrderedRing.mul_pos hs hab
  have hq := OrderedRing.mul_pos (show 0 < 1-u by grind) hca
  have hr := OrderedRing.mul_pos (OrderedRing.mul_pos (show 0 < 1-u by grind) hs) hv
  simp only [strictQuad]
  grind

-- Explicit partition by strict quads, using genuine half-plane interiors.
def partition3 (a b c p q r o : Pt R) : Prop :=
  strictQuad a p o r ∧ strictQuad b q o p ∧ strictQuad c r o q ∧
  (∀ w : Pt R, tin a b c w ↔ qin a p o r w ∨ qin b q o p w ∨ qin c r o q w) ∧
  (∀ w : Pt R, ¬(qint a p o r w ∧ qint b q o p w) ∧
    ¬(qint b q o p w ∧ qint c r o q w) ∧ ¬(qint c r o q w ∧ qint a p o r w))

theorem strict_fan_partition (a b c o : Pt R) (s t u : R)
  (hs : 0 < s) (hs1 : s < 1) (ht : 0 < t) (ht1 : t < 1) (hu : 0 < u) (hu1 : u < 1)
  (hv : 0 < orient a b c) (hi : tint a b c o)
  (hic : tint (lerp a b s) (lerp b c t) (lerp c a u) o) :
    partition3 a b c (lerp a b s) (lerp b c t) (lerp c a u) o := by
  let p := lerp a b s
  let q := lerp b c t
  let r := lerp c a u
  change tint p q r o at hic
  change partition3 a b c p q r o
  have hvb : 0 < orient b c a := by rw [←cyc]; exact hv
  have hvc : 0 < orient c a b := by rw [cyc]; exact hv
  have hib : tint b c a o := by simp [tint] at *; grind
  have hic' : tint c a b o := by simp [tint] at *; grind
  have ha := corner_strict a b c o s u hs hs1 hu hu1 hv hi hic.2.2
  have hb := corner_strict b c a o t s ht ht1 hs hs1 hvb hib hic.1
  have hc := corner_strict c a b o u t hu hu1 ht ht1 hvc hic' hic.2.1
  change strictQuad a p o r at ha
  change strictQuad b q o p at hb
  change strictQuad c r o q at hc
  refine ⟨ha,hb,hc,?_,?_⟩
  · intro w
    have h0 := star_cover a b c o w hv hi
    have h1 := tri_cut a b o w s hs hs1
    have h2 := tri_cut b c o w t ht ht1
    have h3 := tri_cut c a o w u hu hu1
    change tin a b o w ↔ tin a p o w ∨ tin p b o w at h1
    change tin b c o w ↔ tin b q o w ∨ tin q c o w at h2
    change tin c a o w ↔ tin c r o w ∨ tin r a o w at h3
    have h4 := quad_diag a p o r w ha
    have h5 := quad_diag b q o p w hb
    have h6 := quad_diag c r o q w hc
    have h7 := tin_cyc r a o w
    have h8 := tin_cyc p b o w
    have h9 := tin_cyc q c o w
    grind
  · intro w
    have h1 := rev p o w
    have h2 := rev q o w
    have h3 := rev r o w
    simp only [qint]
    grind


-- Squared Cartesian metric; no axioms about a black-box diameter predicate.
def dist2 (p q : Pt R) : R := (p.1-q.1)*(p.1-q.1)+(p.2-q.2)*(p.2-q.2)
theorem sq_nonneg (x : R) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact OrderedRing.mul_nonneg h h
  · exact OrderedRing.mul_nonneg_of_nonpos_of_nonpos (by grind) (by grind)
theorem dist_nonneg (p q : Pt R) : 0 ≤ dist2 p q := by
  have h1 := sq_nonneg (p.1-q.1)
  have h2 := sq_nonneg (p.2-q.2)
  simp [dist2]; grind
theorem dist_symm (p q : Pt R) : dist2 p q = dist2 q p := by simp [dist2]; grind
theorem dist_self (p : Pt R) : dist2 p p = 0 := by simp [dist2]; grind

-- Jensen identity for the literal squared Euclidean distance of a convex combination.
theorem tri_dist_bound (a b c p w : Pt R) (d : R) (hp : thull a b c p)
    (ha : dist2 a w ≤ d) (hb : dist2 b w ≤ d) (hc : dist2 c w ≤ d) : dist2 p w ≤ d := by
  obtain ⟨x,y,z,hx,hy,hz,hs,h1,h2⟩ := hp
  have hab := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hx hy) (dist_nonneg a b)
  have hbc := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hy hz) (dist_nonneg b c)
  have hca := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hz hx) (dist_nonneg c a)
  have he : x*dist2 a w+y*dist2 b w+z*dist2 c w-dist2 p w =
      x*y*dist2 a b+y*z*dist2 b c+z*x*dist2 c a := by simp [dist2] at *; grind
  have hxa := OrderedRing.mul_le_mul_of_nonneg_left ha hx
  have hyb := OrderedRing.mul_le_mul_of_nonneg_left hb hy
  have hzc := OrderedRing.mul_le_mul_of_nonneg_left hc hz
  have hd : x*d+y*d+z*d=d := by grind
  grind

theorem quad_dist_bound (a b c d p w : Pt R) (D : R) (hq : strictQuad a b c d) (hp : qhull a b c d p)
    (ha : dist2 a w ≤ D) (hb : dist2 b w ≤ D) (hc : dist2 c w ≤ D) (hd : dist2 d w ≤ D) : dist2 p w ≤ D := by
  have hi := (qin_hull a b c d p hq).mpr hp
  have hacd : 0 < orient a c d := by rw [cyc]; exact hq.2.2.1
  rcases (quad_diag a b c d p hq).mp hi with ht|ht
  · exact tri_dist_bound a b c p w D ((tin_hull a b c p hq.1).mp ht) ha hb hc
  · exact tri_dist_bound a c d p w D ((tin_hull a c d p hacd).mp ht) ha hc hd

def vertexDiam (a b c d : Pt R) (D : R) : Prop :=
  dist2 a b ≤ D ∧ dist2 a c ≤ D ∧ dist2 a d ≤ D ∧ dist2 b c ≤ D ∧ dist2 b d ≤ D ∧ dist2 c d ≤ D ∧
  (dist2 a b = D ∨ dist2 a c = D ∨ dist2 a d = D ∨ dist2 b c = D ∨ dist2 b d = D ∨ dist2 c d = D)
def trueDiam (a b c d : Pt R) (D : R) : Prop :=
  (∀ p w : Pt R, qhull a b c d p → qhull a b c d w → dist2 p w ≤ D) ∧
  ∃ p w : Pt R, qhull a b c d p ∧ qhull a b c d w ∧ dist2 p w = D

theorem quad_vertices (a b c d : Pt R) : qhull a b c d a ∧ qhull a b c d b ∧ qhull a b c d c ∧ qhull a b c d d := by
  refine ⟨⟨1,0,0,0,?_,?_,?_,?_,?_,?_,?_⟩,⟨0,1,0,0,?_,?_,?_,?_,?_,?_,?_⟩,
    ⟨0,0,1,0,?_,?_,?_,?_,?_,?_,?_⟩,⟨0,0,0,1,?_,?_,?_,?_,?_,?_,?_⟩⟩ <;> grind

theorem vertex_true_diam (a b c d : Pt R) (D : R) (hq : strictQuad a b c d) (hv : vertexDiam a b c d D) : trueDiam a b c d D := by
  obtain ⟨hab,hac,had,hbc,hbd,hcd,he⟩ := hv
  have hD : 0 ≤ D := by have h := dist_nonneg a b; grind
  have hba := dist_symm b a
  have hca := dist_symm c a
  have hda := dist_symm d a
  have hcb := dist_symm c b
  have hdb := dist_symm d b
  have hdc := dist_symm d c
  have haa := dist_self a
  have hbb := dist_self b
  have hcc := dist_self c
  have hdd := dist_self d
  constructor
  · intro p w hp hw
    have hwa := quad_dist_bound a b c d w a D hq hw (by grind) (by grind) (by grind) (by grind)
    have hwb := quad_dist_bound a b c d w b D hq hw (by grind) (by grind) (by grind) (by grind)
    have hwc := quad_dist_bound a b c d w c D hq hw (by grind) (by grind) (by grind) (by grind)
    have hwd := quad_dist_bound a b c d w d D hq hw (by grind) (by grind) (by grind) (by grind)
    exact quad_dist_bound a b c d p w D hq hp (by rw [dist_symm]; exact hwa)
      (by rw [dist_symm]; exact hwb) (by rw [dist_symm]; exact hwc) (by rw [dist_symm]; exact hwd)
  · obtain ⟨ha,hb,hc,hd⟩ := quad_vertices a b c d
    rcases he with h|h|h|h|h|h
    · exact ⟨a,b,ha,hb,h⟩
    · exact ⟨a,c,ha,hc,h⟩
    · exact ⟨a,d,ha,hd,h⟩
    · exact ⟨b,c,hb,hc,h⟩
    · exact ⟨b,d,hb,hd,h⟩
    · exact ⟨c,d,hc,hd,h⟩

-- Coordinates named cyclically: a=B, b=A, c=C, p=P, q=R, r=Q in the manuscript.
-- This is exactly the sufficient-condition fan certificate, with squared distances.
theorem fan_vertex_diam (a b c p q r o : Pt R) (D : R)
  (hO : thull p q r o) (hap : dist2 a p = D) (har : dist2 a r ≤ D)
  (hbp : dist2 b p ≤ D) (hbq : dist2 b q ≤ D) (hao : dist2 a o ≤ D) (hbo : dist2 b o = D)
  (hcp : dist2 c p ≤ D) (hcq : dist2 c q ≤ D) (hcr : dist2 c r ≤ D)
  (hpq : dist2 p q ≤ D) (hpr : dist2 p r ≤ D) (hqr : dist2 q r ≤ D)
  (he : dist2 c r = D ∨ dist2 q r = D) :
  vertexDiam a p o r D ∧ vertexDiam b q o p D ∧ vertexDiam c r o q D := by
  have hD : 0 ≤ D := by have h := dist_nonneg a p; grind
  have hpp := dist_self p
  have hqq := dist_self q
  have hrr := dist_self r
  have hqp := dist_symm q p
  have hrp := dist_symm r p
  have hrq := dist_symm r q
  have hpc := dist_symm p c
  have hqc := dist_symm q c
  have hrc := dist_symm r c
  have hop := tri_dist_bound p q r o p D hO (by grind) (by grind) (by grind)
  have hoq := tri_dist_bound p q r o q D hO (by grind) (by grind) (by grind)
  have hor := tri_dist_bound p q r o r D hO (by grind) (by grind) (by grind)
  have hoc := tri_dist_bound p q r o c D hO (by grind) (by grind) (by grind)
  have hpo := dist_symm p o
  have hqo := dist_symm q o
  have hro := dist_symm r o
  have hco := dist_symm c o
  simp only [vertexDiam]
  grind

-- The output explicitly refers to closed convex hulls and attained diameters.
theorem fan_semantics (a b c o : Pt R) (s t u D : R)
  (hs : 0 < s) (hs1 : s < 1) (ht : 0 < t) (ht1 : t < 1) (hu : 0 < u) (hu1 : u < 1)
  (hv : 0 < orient a b c) (hi : tint a b c o)
  (hic : tint (lerp a b s) (lerp b c t) (lerp c a u) o)
  (hdiam : vertexDiam a (lerp a b s) o (lerp c a u) D ∧
    vertexDiam b (lerp b c t) o (lerp a b s) D ∧ vertexDiam c (lerp c a u) o (lerp b c t) D) :
  let p := lerp a b s; let q := lerp b c t; let r := lerp c a u
  partition3 a b c p q r o ∧
  (∀ w : Pt R, thull a b c w ↔ qhull a p o r w ∨ qhull b q o p w ∨ qhull c r o q w) ∧
  trueDiam a p o r D ∧ trueDiam b q o p D ∧ trueDiam c r o q D := by
  dsimp only
  have hp := strict_fan_partition a b c o s t u hs hs1 ht ht1 hu hu1 hv hi hic
  refine ⟨hp,?_,?_,?_,?_⟩
  · intro w
    rw [←tin_hull a b c w hv, ←qin_hull _ _ _ _ w hp.1, ←qin_hull _ _ _ _ w hp.2.1,
      ←qin_hull _ _ _ _ w hp.2.2.1]
    exact hp.2.2.2.1 w
  · exact vertex_true_diam _ _ _ _ D hp.1 hdiam.1
  · exact vertex_true_diam _ _ _ _ D hp.2.1 hdiam.2.1
  · exact vertex_true_diam _ _ _ _ D hp.2.2.1 hdiam.2.2


-- Affine images of the positive-coordinate triangle model preserve orientations.
def linear (e f p : Pt R) : Pt R := (e.1*p.1+f.1*p.2,e.2*p.1+f.2*p.2)
theorem orient_linear (e f a b c : Pt R) :
  orient (linear e f a) (linear e f b) (linear e f c) = (e.1*f.2-e.2*f.1)*orient a b c := by
  simp [linear,orient]; grind

def X (x : R) : Pt R := (x,0)
def Y (y : R) : Pt R := (0,y)
def Z : Pt R := (0,0)

theorem axis_tri_valid (x y : R) (hx : 0 < x) (hy : 0 < y) : 0 < orient Z (X x) (Y y) := by
  have h := OrderedRing.mul_pos hx hy
  simp [orient,X,Y,Z]; grind

theorem axis_tri_in (x y : R) (p : Pt R) (hx : 0 < x) (hy : 0 < y) :
  tin Z (X x) (Y y) p ↔ 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ y*p.1+x*p.2 ≤ x*y := by
  have h1 := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := 0) (b := p.1) hy
  have h2 := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := 0) (b := p.2) hx
  simp [tin,orient,X,Y,Z] at *
  grind

theorem band_strict (x1 x2 y1 y2 : R) (hx : 0 < x1) (hxx : x1 < x2)
  (hy : 0 < y1) (hyy : y1 < y2) : strictQuad (X x1) (X x2) (Y y2) (Y y1) := by
  have h1 := OrderedRing.mul_pos (show 0 < x2-x1 by grind) (show 0 < y2 by grind)
  have h2 := OrderedRing.mul_pos (show 0 < x2 by grind) (show 0 < y2-y1 by grind)
  have h3 := OrderedRing.mul_pos hx (show 0 < y2-y1 by grind)
  have h4 := OrderedRing.mul_pos hy (show 0 < x2-x1 by grind)
  simp [strictQuad,orient,X,Y]; grind

theorem band_in (x1 x2 y1 y2 : R) (p : Pt R) (hxx : x1 < x2) (hyy : y1 < y2) :
  qin (X x1) (X x2) (Y y2) (Y y1) p ↔ 0 ≤ p.1 ∧ 0 ≤ p.2 ∧
    y2*p.1+x2*p.2 ≤ x2*y2 ∧ x1*y1 ≤ y1*p.1+x1*p.2 := by
  have h1 := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := 0) (b := p.1) (show 0 < y2-y1 by grind)
  have h2 := Field.IsOrdered.mul_le_mul_iff_of_pos_left (a := 0) (b := p.2) (show 0 < x2-x1 by grind)
  simp [qin,orient,X,Y] at *
  grind

theorem axis_nested (x1 x2 y1 y2 : R) (p : Pt R) (hx : 0 < x1) (hxx : x1 < x2)
  (hy : 0 < y1) (hyy : y1 < y2) (hp : tin Z (X x1) (Y y1) p) : tin Z (X x2) (Y y2) p := by
  have h := (tin_hull Z (X x1) (Y y1) p (axis_tri_valid x1 y1 hx hy)).mp hp
  have hx2 : 0 < x2 := by grind
  have hy2 : 0 < y2 := by grind
  have hA := hull_line Z (X x1) (Y y1) p Z (X x2) h (by simp [orient,Z,X]; grind)
    (by simp [orient,Z,X]; grind) (by simp [orient,Z,X,Y]; have hh := OrderedRing.mul_pos hx2 hy; grind)
  have hB := hull_line Z (X x1) (Y y1) p (X x2) (Y y2) h
    (by simp [orient,Z,X,Y]; have h := OrderedRing.mul_pos hx2 hy2; grind)
    (by simp [orient,X,Y]; have h := OrderedRing.mul_pos (show 0 < x2-x1 by grind) hy2; grind)
    (by simp [orient,X,Y]; have h := OrderedRing.mul_pos hx2 (show 0 < y2-y1 by grind); grind)
  have hC := hull_line Z (X x1) (Y y1) p (Y y2) Z h (by simp [orient,Z,Y]; grind)
    (by simp [orient,Z,Y,X]; have h := OrderedRing.mul_pos hx hy2; grind) (by simp [orient,Z,Y]; grind)
  exact ⟨hA,hB,hC⟩

-- Closed hull coverage and disjoint interiors for a whole staggered band.
theorem band_partition (x1 x2 y1 y2 : R) (hx : 0 < x1) (hxx : x1 < x2)
  (hy : 0 < y1) (hyy : y1 < y2) :
  strictQuad (X x1) (X x2) (Y y2) (Y y1) ∧
  (∀ p : Pt R, thull Z (X x2) (Y y2) p ↔ thull Z (X x1) (Y y1) p ∨ qhull (X x1) (X x2) (Y y2) (Y y1) p) ∧
  (∀ p : Pt R, ¬(tint Z (X x1) (Y y1) p ∧ qint (X x1) (X x2) (Y y2) (Y y1) p)) := by
  have hq := band_strict x1 x2 y1 y2 hx hxx hy hyy
  have hx2 : 0 < x2 := by grind
  have hy2 : 0 < y2 := by grind
  refine ⟨hq,?_,?_⟩
  · intro p
    rw [←tin_hull _ _ _ p (axis_tri_valid x2 y2 hx2 hy2), ←tin_hull _ _ _ p (axis_tri_valid x1 y1 hx hy), ←qin_hull _ _ _ _ p hq]
    have hi1 := axis_tri_in x1 y1 p hx hy
    have hi2 := axis_tri_in x2 y2 p hx2 hy2
    have hb := band_in x1 x2 y1 y2 p hxx hyy
    constructor
    · intro hp
      by_cases h : y1*p.1+x1*p.2 ≤ x1*y1
      · left; grind
      · right; grind
    · rintro (h|h)
      · exact axis_nested x1 x2 y1 y2 p hx hxx hy hyy h
      · grind
  · intro p
    have h := rev (X x1) (Y y1) p
    simp only [tint,qint]
    grind

-- All cross chords in a staggered band are controlled by its outer-to-inner diagonal.
def F (c x y : R) : R := x*x+y*y-2*c*x*y

theorem F_mono_x (c x1 x2 y : R) (hc : c ≤ 1) (hy : 0 ≤ y) (hxy : y < x1) (hx : x1 < x2) : F c x1 y < F c x2 y := by
  have hcy := OrderedRing.mul_le_mul_of_nonneg_right hc hy
  have hp := OrderedRing.mul_pos (show 0 < x2-x1 by grind) (show 0 < x2+x1-2*c*y by grind)
  unfold F; grind

theorem F_anti_y (c x y1 y2 : R) (hy : y1 < y2) (hcy : y2 < c*x) : F c x y2 < F c x y1 := by
  have hp := OrderedRing.mul_pos (show 0 < y2-y1 by grind) (show 0 < 2*c*x-y2-y1 by grind)
  unfold F; grind

theorem stagger_cross (c x1 x2 y1 y2 D : R) (hc : c ≤ 1) (hy : 0 ≤ y1) (hyy : y1 < y2)
  (hxy : y2 < x1) (hxx : x1 < x2) (hcy : y2 < c*x1) (hc2 : y2 < c*x2) (hD : F c x2 y1 = D) :
  F c x1 y1 < D ∧ F c x2 y2 < D ∧ F c x1 y2 < D := by
  have h1 := F_mono_x c x1 x2 y1 hc hy (by grind) hxx
  have h2 := F_anti_y c x2 y1 y2 hyy hc2
  have h3 := F_anti_y c x1 y1 y2 hyy hcy
  grind

theorem root_identity (c x s D : R) (h : s*s=D*D-(1-c*c)*x*x) : F c x (c*x-s)=D*D := by
  unfold F; grind

theorem fan_chord_lt (c D y : R) (hc : 1 < 2*c) (hD : 0 < D) (hy : 0 < y) (hyD : y ≤ D) : F c D y < D*D := by
  have h := OrderedRing.mul_pos (show 0 < 2*c-1 by grind) hD
  have hp := OrderedRing.mul_pos hy (show 0 < 2*c*D-y by grind)
  unfold F; grind

theorem sq_mono (x y : R) (hx : 0 ≤ x) (hxy : x ≤ y) : x*x ≤ y*y := by
  have h := OrderedRing.mul_nonneg (show 0 ≤ y-x by grind) (show 0 ≤ y+x by grind)
  grind

theorem lower_root_increasing (c x1 x2 s1 s2 D : R) (hc : 0 < c) (hc1 : c < 1)
  (hx : 0 ≤ x1) (hxx : x1 < x2) (hs1 : 0 ≤ s1) (_hs2 : 0 ≤ s2)
  (h1 : s1*s1=D*D-(1-c*c)*x1*x1) (h2 : s2*s2=D*D-(1-c*c)*x2*x2) : c*x1-s1 < c*x2-s2 := by
  have hcc := OrderedRing.mul_pos (show 0 < 1-c by grind) (show 0 < 1+c by grind)
  have hxx' := OrderedRing.mul_pos (show 0 < x2-x1 by grind) (show 0 < x2+x1 by grind)
  have hh := OrderedRing.mul_pos (show 0 < 1-c*c by grind) (show 0 < x2*x2-x1*x1 by grind)
  have hs : s2 < s1 := by
    by_cases h : s1 ≤ s2
    · have h' := sq_mono s1 s2 hs1 h; grind
    · grind
  have hcx := OrderedRing.mul_pos hc (show 0 < x2-x1 by grind)
  grind

-- Equal-diameter sweep cuts are between open points of opposite sides.
-- This proves both resulting four-vertex pieces are strictly convex and partition K.
theorem orient_last_lerp (a b c d : Pt R) (s : R) :
  orient a b (lerp c d s) = (1-s)*orient a b c+s*orient a b d := by simp [orient,lerp]; grind

theorem sweep_strict (a b c d : Pt R) (s : R) (hs : 0 < s) (hs1 : s < 1) (hq : strictQuad a b c d) :
  strictQuad a b (lerp b c s) (lerp a d s) ∧ strictQuad (lerp a d s) (lerp b c s) c d := by
  obtain ⟨habc,hbcd,hcda,hdab⟩ := hq
  let e := lerp b c s
  let f := lerp a d s
  have habd : 0 < orient a b d := by rw [cyc,cyc]; exact hdab
  have hbca : 0 < orient b c a := by rw [←cyc]; exact habc
  have hdac : 0 < orient d a c := by rw [←cyc]; exact hcda
  have hcdb : 0 < orient c d b := by rw [←cyc]; exact hbcd
  have h0 : 0 < 1-s := by grind
  have h1 : orient b c f=(1-s)*orient b c a+s*orient b c d := orient_last_lerp b c a d s
  have h2 : orient d a e=(1-s)*orient d a b+s*orient d a c := orient_last_lerp d a b c s
  have h3 : orient a b e=s*orient a b c := by simp [e,orient,lerp]; grind
  have h4 : orient b e f=s*orient b c f := (olerp b c a f s).1
  have h5 : orient e f a=s*orient d a e := by simp [f,orient,lerp]; grind
  have h6 : orient f a b=s*orient d a b := by simp [f,orient,lerp]; grind
  have h7 : orient f e c=(1-s)*orient b c f := by simp [e,orient,lerp]; grind
  have h8 : orient e c d=(1-s)*orient b c d := (olerp b c a d s).2.1
  have h9 : orient c d f=(1-s)*orient c d a := by simp [f,orient,lerp]; grind
  have h10 : orient d f e=(1-s)*orient d a e := by simp [f,orient,lerp]; grind
  have h11 := OrderedRing.mul_pos h0 hbca
  have h12 := OrderedRing.mul_pos hs hbcd
  have h13 := OrderedRing.mul_pos h0 hdab
  have h14 := OrderedRing.mul_pos hs hdac
  have h15 := OrderedRing.mul_pos hs habc
  have h16 := OrderedRing.mul_pos hs (show 0 < orient b c f by grind)
  have h17 := OrderedRing.mul_pos hs (show 0 < orient d a e by grind)
  have h18 := OrderedRing.mul_pos hs hdab
  have h19 := OrderedRing.mul_pos h0 (show 0 < orient b c f by grind)
  have h20 := OrderedRing.mul_pos h0 hbcd
  have h21 := OrderedRing.mul_pos h0 hcda
  have h22 := OrderedRing.mul_pos h0 (show 0 < orient d a e by grind)
  change strictQuad a b e f ∧ strictQuad f e c d
  simp only [strictQuad]; grind


theorem qin_vertices (a b c d : Pt R) (hq : strictQuad a b c d) :
  qin a b c d a ∧ qin a b c d b ∧ qin a b c d c ∧ qin a b c d d := by
  obtain ⟨ha,hb,hc,hd⟩ := quad_vertices a b c d
  exact ⟨(qin_hull a b c d a hq).mpr ha,(qin_hull a b c d b hq).mpr hb,
    (qin_hull a b c d c hq).mpr hc,(qin_hull a b c d d hq).mpr hd⟩

theorem qin_lerp (a b c d p q : Pt R) (s : R) (hs : 0 ≤ s) (hs1 : s ≤ 1)
    (hp : qin a b c d p) (hq : qin a b c d q) : qin a b c d (lerp p q s) := by
  obtain ⟨hpa,hpb,hpc,hpd⟩ := hp
  obtain ⟨hqa,hqb,hqc,hqd⟩ := hq
  have h := show 0 ≤ 1-s by grind
  refine ⟨?_,?_,?_,?_⟩ <;> rw [orient_last_lerp]
  · have h1 := OrderedRing.mul_nonneg h hpa
    have h2 := OrderedRing.mul_nonneg hs hqa
    grind
  · have h1 := OrderedRing.mul_nonneg h hpb
    have h2 := OrderedRing.mul_nonneg hs hqb
    grind
  · have h1 := OrderedRing.mul_nonneg h hpc
    have h2 := OrderedRing.mul_nonneg hs hqc
    grind
  · have h1 := OrderedRing.mul_nonneg h hpd
    have h2 := OrderedRing.mul_nonneg hs hqd
    grind

theorem qin_sub (a b c d p q r s w : Pt R)
  (hp : qin a b c d p) (hq : qin a b c d q) (hr : qin a b c d r) (hs : qin a b c d s)
  (h : qhull p q r s w) : qin a b c d w := by
  exact ⟨qhull_line p q r s w a b h hp.1 hq.1 hr.1 hs.1,
    qhull_line p q r s w b c h hp.2.1 hq.2.1 hr.2.1 hs.2.1,
    qhull_line p q r s w c d h hp.2.2.1 hq.2.2.1 hr.2.2.1 hs.2.2.1,
    qhull_line p q r s w d a h hp.2.2.2 hq.2.2.2 hr.2.2.2 hs.2.2.2⟩

theorem sweep_partition (a b c d : Pt R) (s : R) (hs : 0 < s) (hs1 : s < 1)
    (hq : strictQuad a b c d) :
  let e := lerp b c s; let f := lerp a d s
  strictQuad a b e f ∧ strictQuad f e c d ∧
  (∀ w : Pt R, qhull a b c d w ↔ qhull a b e f w ∨ qhull f e c d w) ∧
  (∀ w : Pt R, ¬(qint a b e f w ∧ qint f e c d w)) := by
  let e := lerp b c s
  let f := lerp a d s
  have ⟨h1,h2⟩ := sweep_strict a b c d s hs hs1 hq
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
      have hfa : orient f a w=s*orient d a w := by simp [f,orient,lerp]; grind
      have hdf : orient d f w=(1-s)*orient d a w := by simp [f,orient,lerp]; grind
      have hr := rev e f w
      have hs0 : 0 ≤ s := by grind
      have h0 : 0 ≤ 1-s := by grind
      have hbe0 := OrderedRing.mul_nonneg hs0 hbc
      have hec0 := OrderedRing.mul_nonneg h0 hbc
      have hfa0 := OrderedRing.mul_nonneg hs0 hda
      have hdf0 := OrderedRing.mul_nonneg h0 hda
      by_cases hh : 0 ≤ orient e f w
      · left; exact ⟨hab,by grind,hh,by grind⟩
      · right; exact ⟨by grind,by grind,hcd,by grind⟩
    · intro hw
      obtain ⟨ha,hb,hc,hd⟩ := qin_vertices a b c d hq
      have he : qin a b c d e := qin_lerp a b c d b c s (by grind) (by grind) hb hc
      have hf : qin a b c d f := qin_lerp a b c d a d s (by grind) (by grind) ha hd
      rcases hw with hw|hw
      · exact qin_sub a b c d a b e f w ha hb he hf ((qin_hull a b e f w h1).mp hw)
      · exact qin_sub a b c d f e c d w hf he hc hd ((qin_hull f e c d w h2).mp hw)
  · intro w h
    have hr := rev e f w
    obtain ⟨ha,hb⟩ := h
    have hh := ha.2.2.1
    have hh' := hb.1
    grind

-- Explicit all-count statement, not assumed or asserted as a theorem.
structure Quad (R : Type) where
  a : Pt R
  b : Pt R
  c : Pt R
  d : Pt R

def Quad.strict (K : Quad R) : Prop := strictQuad K.a K.b K.c K.d
def Quad.hull (K : Quad R) (p : Pt R) : Prop := qhull K.a K.b K.c K.d p
def Quad.interior (K : Quad R) (p : Pt R) : Prop := qint K.a K.b K.c K.d p
def Quad.hasDiameterSquared (K : Quad R) (D : R) : Prop := trueDiam K.a K.b K.c K.d D

def DiameterDissection (region : Pt R → Prop) (n : Nat) (D : R) : Prop :=
  0 < D ∧ ∃ pieces : List (Quad R), pieces.length = n ∧
  (∀ K ∈ pieces, K.strict ∧ K.hasDiameterSquared D) ∧
  (∀ p : Pt R, region p ↔ ∃ K ∈ pieces, K.hull p) ∧
  pieces.Pairwise (fun K J => ∀ p : Pt R, ¬(K.interior p ∧ J.interior p))

def OriginalTriangleStatement : Prop := ∀ a b c : Pt R, 0 < orient a b c →
  ∀ n : Nat, 3 ≤ n → ∃ D : R, DiameterDissection (thull a b c) n D

-- Three-quad case of the literal list dissection predicate under fan parameters.
theorem fan_dissection (a b c o : Pt R) (s t u D : R)
  (hs : 0 < s) (hs1 : s < 1) (ht : 0 < t) (ht1 : t < 1) (hu : 0 < u) (hu1 : u < 1)
  (hv : 0 < orient a b c) (hi : tint a b c o)
  (hic : tint (lerp a b s) (lerp b c t) (lerp c a u) o) (hD : 0 < D)
  (hdiam : vertexDiam a (lerp a b s) o (lerp c a u) D ∧
    vertexDiam b (lerp b c t) o (lerp a b s) D ∧ vertexDiam c (lerp c a u) o (lerp b c t) D) :
    DiameterDissection (thull a b c) 3 D := by
  let p := lerp a b s
  let q := lerp b c t
  let r := lerp c a u
  let K : Quad R := ⟨a,p,o,r⟩
  let J : Quad R := ⟨b,q,o,p⟩
  let I : Quad R := ⟨c,r,o,q⟩
  have he := fan_semantics a b c o s t u D hs hs1 ht ht1 hu hu1 hv hi hic hdiam
  change partition3 a b c p q r o ∧ _ at he
  obtain ⟨hp,hcov,hK,hJ,hI⟩ := he
  refine ⟨hD,[K,J,I],rfl,?_,?_,?_⟩
  · intro W hw
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hw
    rcases hw with h|h|h
    · subst W; exact ⟨hp.1,hK⟩
    · subst W; exact ⟨hp.2.1,hJ⟩
    · subst W; exact ⟨hp.2.2.1,hI⟩
  · intro w
    have h := hcov w
    change thull a b c w ↔ qhull a p o r w ∨ qhull b q o p w ∨ qhull c r o q w at h
    rw [h]
    simp [K,J,I,Quad.hull]
  · simp only [List.pairwise_cons, List.mem_cons, List.not_mem_nil, or_false, List.Pairwise.nil, and_true]
    refine ⟨?_,?_⟩
    · intro W h w
      rcases h with h|h
      · subst W; exact (hp.2.2.2.2 w).1
      · subst W; intro hh; exact (hp.2.2.2.2 w).2.2 ⟨hh.2,hh.1⟩
    · refine ⟨?_,?_⟩
      · intro W h w
        subst W; exact (hp.2.2.2.2 w).2.1
      · intro W h; exact False.elim h

end EqualDiameterQuads142

#print axioms EqualDiameterQuads142.rev
#print axioms EqualDiameterQuads142.cyc
#print axioms EqualDiameterQuads142.oself
#print axioms EqualDiameterQuads142.olerp
#print axioms EqualDiameterQuads142.tin_hull
#print axioms EqualDiameterQuads142.hull_line
#print axioms EqualDiameterQuads142.quad_diag
#print axioms EqualDiameterQuads142.qhull_line
#print axioms EqualDiameterQuads142.qin_hull
#print axioms EqualDiameterQuads142.tri_cut
#print axioms EqualDiameterQuads142.tin_cyc
#print axioms EqualDiameterQuads142.star_sign
#print axioms EqualDiameterQuads142.star_sub
#print axioms EqualDiameterQuads142.star_cover
#print axioms EqualDiameterQuads142.cutpoint_det
#print axioms EqualDiameterQuads142.cutpoint_valid
#print axioms EqualDiameterQuads142.corner_det
#print axioms EqualDiameterQuads142.corner_strict
#print axioms EqualDiameterQuads142.strict_fan_partition
#print axioms EqualDiameterQuads142.sq_nonneg
#print axioms EqualDiameterQuads142.dist_nonneg
#print axioms EqualDiameterQuads142.dist_symm
#print axioms EqualDiameterQuads142.dist_self
#print axioms EqualDiameterQuads142.tri_dist_bound
#print axioms EqualDiameterQuads142.quad_dist_bound
#print axioms EqualDiameterQuads142.quad_vertices
#print axioms EqualDiameterQuads142.vertex_true_diam
#print axioms EqualDiameterQuads142.fan_vertex_diam
#print axioms EqualDiameterQuads142.fan_semantics
#print axioms EqualDiameterQuads142.orient_linear
#print axioms EqualDiameterQuads142.axis_tri_valid
#print axioms EqualDiameterQuads142.axis_tri_in
#print axioms EqualDiameterQuads142.band_strict
#print axioms EqualDiameterQuads142.band_in
#print axioms EqualDiameterQuads142.axis_nested
#print axioms EqualDiameterQuads142.band_partition
#print axioms EqualDiameterQuads142.F_mono_x
#print axioms EqualDiameterQuads142.F_anti_y
#print axioms EqualDiameterQuads142.stagger_cross
#print axioms EqualDiameterQuads142.root_identity
#print axioms EqualDiameterQuads142.fan_chord_lt
#print axioms EqualDiameterQuads142.sq_mono
#print axioms EqualDiameterQuads142.lower_root_increasing
#print axioms EqualDiameterQuads142.orient_last_lerp
#print axioms EqualDiameterQuads142.sweep_strict
#print axioms EqualDiameterQuads142.qin_vertices
#print axioms EqualDiameterQuads142.qin_lerp
#print axioms EqualDiameterQuads142.qin_sub
#print axioms EqualDiameterQuads142.sweep_partition
#print axioms EqualDiameterQuads142.fan_dissection
