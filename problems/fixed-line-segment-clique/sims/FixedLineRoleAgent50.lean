import Lean

/- Independent rational geometric model.  A nonhorizontal closed segment is
   the graph of its affine support over a closed y interval.  The intersection
   relation quantifies an actual point (represented by its y coordinate), not
   a pre-assumed sign predicate. -/
namespace FixedLineRoleAgent50

structure Support where
  m : Rat
  a : Rat
  deriving DecidableEq

def Support.x (s : Support) (y : Rat) : Rat := s.a + s.m*y

structure Seg where
  line : Support
  lo : Rat
  hi : Rat
  proper : lo < hi

def Meets (s t : Seg) : Prop :=
  ∃ y : Rat, s.lo ≤ y ∧ y ≤ s.hi ∧ t.lo ≤ y ∧ y ≤ t.hi ∧ s.line.x y = t.line.x y

def FourSigns (s t : Seg) : Prop :=
  t.line.x s.lo ≤ s.line.x s.lo ∧ s.line.x s.hi ≤ t.line.x s.hi ∧
  t.line.x t.lo ≤ s.line.x t.lo ∧ s.line.x t.hi ≤ t.line.x t.hi

theorem diff_eq (s t : Support) (y : Rat) :
    s.x y - t.x y = (s.a - t.a) + (s.m - t.m)*y := by
  simp only [Support.x, Rat.sub_eq_add_neg, Rat.add_mul, Rat.neg_mul, Rat.neg_add]
  rw [Rat.add_assoc, Rat.add_left_comm (s.m*y) (-t.a), ← Rat.add_assoc]

theorem diff_from_root (s t : Support) (r y : Rat)
    (hr : s.x r = t.x r) :
    s.x y - t.x y = (t.m-s.m)*(r-y) := by
  have hr' : (s.a-t.a) + (s.m-t.m)*r = 0 := by
    rw [← diff_eq, hr, Rat.sub_self]
  have he : s.a-t.a = -(s.m-t.m)*r := by
    have h := congrArg (fun z : Rat => z + -((s.m-t.m)*r)) hr'
    rw [Rat.add_assoc, Rat.add_neg_cancel, Rat.add_zero, Rat.zero_add] at h
    simpa [Rat.neg_mul] using h
  rw [diff_eq, he]
  simp only [Rat.sub_eq_add_neg, Rat.add_mul, Rat.mul_add, Rat.neg_mul, Rat.mul_neg, Rat.neg_add, Rat.neg_neg]
  -- equality of rearranged additive terms
  ac_rfl

theorem root_exists (s t : Support) (h : s.m < t.m) :
    ∃ r : Rat, s.x r = t.x r := by
  let d := t.m-s.m
  have hd : 0 < d := (Rat.lt_iff_sub_pos s.m t.m).mp h
  let r := (s.a-t.a)/d
  have hm : r*d = s.a-t.a := Rat.div_mul_cancel (Rat.ne_of_gt hd)
  have hm' : (s.m-t.m)*r = -(s.a-t.a) := by
    rw [← hm, Rat.mul_comm r d, ← Rat.neg_mul]
    congr 1
    simp [d, Rat.sub_eq_add_neg, Rat.neg_add, Rat.neg_neg, Rat.add_comm]
  refine ⟨r, ?_⟩
  have hh : s.x r - t.x r = 0 := by rw [diff_eq, hm', Rat.add_neg_cancel]
  have hh' := congrArg (fun z : Rat => z + t.x r) hh
  simpa [Rat.sub_add_cancel, Rat.zero_add] using hh'

theorem sign_at_root (s t : Support) (r y : Rat) (h : s.m < t.m)
    (hr : s.x r = t.x r) :
    (t.x y ≤ s.x y ↔ y ≤ r) ∧ (s.x y ≤ t.x y ↔ r ≤ y) := by
  have hd : 0 < t.m-s.m := (Rat.lt_iff_sub_pos s.m t.m).mp h
  constructor
  · rw [Rat.le_iff_sub_nonneg, diff_from_root s t r y hr]
    constructor
    · intro hy
      apply (Rat.le_iff_sub_nonneg y r).mpr
      exact Rat.le_of_mul_le_mul_left (c := t.m-s.m) (by simpa using hy) hd
    · intro hy
      exact Rat.mul_nonneg (Rat.le_of_lt hd) ((Rat.le_iff_sub_nonneg y r).mp hy)
  · have hh : s.x y ≤ t.x y ↔ s.x y - t.x y ≤ 0 := by
      rw [Rat.sub_right_le_iff_le_add, Rat.zero_add]
    rw [hh, diff_from_root s t r y hr]
    constructor
    · intro hy
      have hy' : r-y ≤ 0 := Rat.le_of_mul_le_mul_left (c := t.m-s.m) (by simpa using hy) hd
      simpa [Rat.sub_right_le_iff_le_add, Rat.zero_add] using hy'
    · intro hy
      have hy' : r-y ≤ 0 := Rat.sub_right_le_iff_le_add.mpr (by simpa only [Rat.zero_add] using hy)
      simpa using Rat.mul_le_mul_of_nonneg_left hy' (Rat.le_of_lt hd)

theorem strictly_ordered_meets_iff (s t : Seg) (h : s.line.m < t.line.m) :
    Meets s t ↔ FourSigns s t := by
  obtain ⟨r,hr⟩ := root_exists s.line t.line h
  constructor
  · rintro ⟨y,hsl,hsu,htl,htu,he⟩
    have hl := sign_at_root s.line t.line r y h hr
    have hyr : y = r := Rat.le_antisymm (hl.1.mp (by rw [he]; exact Rat.le_refl))
      (hl.2.mp (by rw [he]; exact Rat.le_refl))
    subst y
    exact ⟨(sign_at_root _ _ r s.lo h hr).1.mpr hsl,
      (sign_at_root _ _ r s.hi h hr).2.mpr hsu,
      (sign_at_root _ _ r t.lo h hr).1.mpr htl,
      (sign_at_root _ _ r t.hi h hr).2.mpr htu⟩
  · rintro ⟨hsl,hsu,htl,htu⟩
    exact ⟨r,(sign_at_root _ _ r s.lo h hr).1.mp hsl,
      (sign_at_root _ _ r s.hi h hr).2.mp hsu,
      (sign_at_root _ _ r t.lo h hr).1.mp htl,
      (sign_at_root _ _ r t.hi h hr).2.mp htu,hr⟩

-- A cover support lying strictly above both selected slopes cannot contain a
-- lower endpoint of one and a DIFFERENT upper endpoint of the other.
theorem prephase_opposite_roles (j : Support) (s t : Seg)
    (hs : s.line.m < j.m) (ht : t.line.m < j.m)
    (hsl : s.line.x s.lo = j.x s.lo)
    (htu : t.line.x t.hi = j.x t.hi)
    (hmeet : Meets s t) : s.lo = t.hi := by
  obtain ⟨y,hy1,hy2,hy3,hy4,hy5⟩ := hmeet
  have hst : s.lo ≤ t.hi := Rat.le_trans hy1 hy4
  rcases Rat.le_iff_lt_or_eq.mp hst with hlt | he
  · have hjs := sign_at_root s.line j s.lo y hs hsl
    have hjt := sign_at_root t.line j t.hi y ht htu
    have h1 : j.x y ≤ t.line.x y := hjt.1.mpr hy4
    have h2 : s.line.x y ≤ j.x y := hjs.2.mpr hy1
    have heq : s.line.x y = j.x y := Rat.le_antisymm h2 (by rw [hy5]; exact h1)
    have hylo : y = s.lo := Rat.le_antisymm (hjs.1.mp (by rw [heq]; exact Rat.le_refl)) hy1
    have hyhi : y = t.hi := Rat.le_antisymm hy4 (hjt.2.mp (by rw [← hy5,heq]; exact Rat.le_refl))
    exact False.elim (Rat.ne_of_gt hlt (hyhi.symm.trans hylo))
  · exact he

-- Equal slope: the difference of the support x-values is a constant.
theorem equal_slope_diff (s t : Support) (h : s.m = t.m) (y : Rat) :
    s.x y - t.x y = s.a - t.a := by
  rw [diff_eq, h, Rat.sub_self, Rat.zero_mul, Rat.add_zero]

theorem sub_eq_zero_implies_eq (a b : Rat) (h : a-b=0) : a=b := by
  have hh := congrArg (fun z : Rat => z+b) h
  simpa [Rat.sub_add_cancel, Rat.zero_add] using hh

theorem support_eq (s t : Support) (hm : s.m=t.m) (ha : s.a=t.a) : s=t := by
  cases s; cases t; simp_all

theorem same_slope_meets_iff (s t : Seg) (h : s.line.m = t.line.m) :
    Meets s t ↔ s.line = t.line ∧ s.lo ≤ t.hi ∧ t.lo ≤ s.hi := by
  constructor
  · rintro ⟨y,hsl,hsu,htl,htu,he⟩
    have hz : s.line.a-t.line.a=0 := by
      rw [← equal_slope_diff s.line t.line h y, he, Rat.sub_self]
    have ha := sub_eq_zero_implies_eq _ _ hz
    have hl : s.line=t.line := support_eq _ _ h ha
    exact ⟨hl, Rat.le_trans hsl htu, Rat.le_trans htl hsu⟩
  · rintro ⟨hl,hst,hts⟩
    rcases Rat.le_total (a:=s.lo) (b:=t.lo) with ht | hs
    · exact ⟨t.lo,ht,hts,Rat.le_refl,Rat.le_of_lt t.proper,by rw [hl]⟩
    · exact ⟨s.lo,Rat.le_refl,Rat.le_of_lt s.proper,hs,hst,by rw [hl]⟩

theorem same_slope_four_signs_iff (s t : Seg) (h : s.line.m = t.line.m) :
    FourSigns s t ↔ s.line = t.line := by
  constructor
  · rintro ⟨hsl,hsu,_,_⟩
    have hl := (Rat.le_iff_sub_nonneg _ _).mp hsl
    have hu : s.line.x s.hi - t.line.x s.hi ≤ 0 := by
      apply Rat.sub_right_le_iff_le_add.mpr
      simpa only [Rat.zero_add] using hsu
    rw [equal_slope_diff _ _ h] at hl hu
    have ha := sub_eq_zero_implies_eq _ _ (Rat.le_antisymm hu hl)
    exact support_eq _ _ h ha
  · intro hl
    unfold FourSigns
    rw [hl]
    exact ⟨Rat.le_refl,Rat.le_refl,Rat.le_refl,Rat.le_refl⟩

-- Full pair theorem: the true intersection relation is exactly the sweep
-- predicate (including the correction for coincident supports).
theorem ordered_meets_iff (s t : Seg) (h : s.line.m ≤ t.line.m) :
    Meets s t ↔ FourSigns s t ∧ (s.line = t.line → s.lo ≤ t.hi ∧ t.lo ≤ s.hi) := by
  rcases Rat.le_iff_lt_or_eq.mp h with hh | hh
  · rw [strictly_ordered_meets_iff s t hh]
    constructor
    · intro hs
      refine ⟨hs, ?_⟩
      intro he
      have hm := congrArg Support.m he
      exact False.elim (Rat.ne_of_gt hh hm.symm)
    · exact And.left
  · rw [same_slope_meets_iff s t hh, same_slope_four_signs_iff s t hh]
    constructor
    · exact fun ⟨he,hp⟩ => ⟨he,fun _ => hp⟩
    · exact fun ⟨he,hp⟩ => ⟨he,hp he⟩

-- For any finite family of pairwise-intersecting segments before the cover
-- slope, simultaneous lower and upper endpoint sets are both the same singleton.
theorem prephase_family_singleton (j : Support) (xs : List Seg)
    (hs : ∀ s ∈ xs, s.line.m < j.m)
    (hc : ∀ s ∈ xs, ∀ t ∈ xs, Meets s t)
    (s t : Seg) (hsm : s ∈ xs) (htm : t ∈ xs)
    (hsl : s.line.x s.lo = j.x s.lo)
    (htu : t.line.x t.hi = j.x t.hi) :
    (∀ a ∈ xs, a.line.x a.lo = j.x a.lo → a.lo = s.lo) ∧
    (∀ b ∈ xs, b.line.x b.hi = j.x b.hi → b.hi = s.lo) := by
  have he := prephase_opposite_roles j s t (hs s hsm) (hs t htm) hsl htu (hc s hsm t htm)
  constructor
  · intro a ha hal
    exact (prephase_opposite_roles j a t (hs a ha) (hs t htm) hal htu (hc a ha t htm)).trans he.symm
  · intro b hb hbu
    exact (prephase_opposite_roles j s b (hs s hsm) (hs b hb) hsl hbu (hc s hsm b hb)).symm

#print axioms strictly_ordered_meets_iff
#print axioms prephase_opposite_roles
#print axioms ordered_meets_iff
#print axioms prephase_family_singleton
end FixedLineRoleAgent50
