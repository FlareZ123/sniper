import Std

namespace RationalConePartition88

private theorem div_le {a b c : Rat} (hb : 0 < b) : a/b <= c <-> a <= c*b := by
  constructor
  · intro h
    have hm := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hb)
    rwa [Rat.div_mul_cancel (Rat.ne_of_gt hb)] at hm
  · intro h
    apply Rat.le_of_mul_le_mul_right _ hb
    rwa [Rat.div_mul_cancel (Rat.ne_of_gt hb)]

private theorem le_div {a b c : Rat} (hc : 0 < c) : a <= b/c <-> a*c <= b := by
  constructor
  · intro h
    have hm := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hc)
    rwa [Rat.div_mul_cancel (Rat.ne_of_gt hc)] at hm
  · intro h
    apply Rat.le_of_mul_le_mul_right _ hc
    rwa [Rat.div_mul_cancel (Rat.ne_of_gt hc)]

private theorem div_nonneg {a b : Rat} (ha : 0 <= a) (hb : 0 < b) : 0 <= a/b := by
  apply (le_div hb).2
  simpa using ha

-- Oblique coordinates in the two independent outward directions:
-- A=(0,0), B=(-a,b), u=(1,0), v=(0,1), a,b>0.
def Cone (a b x y : Rat) : Prop := -a <= x /\ 0 <= y /\ 0 <= b*x+a*y

def Minkowski (a b x y : Rat) : Prop :=
  exists l s t : Rat, 0 <= l /\ l <= 1 /\ 0 <= s /\ 0 <= t /\
    x = -a*l+s /\ y=b*l+t

theorem cone_eq_minkowski (a b x y : Rat) (ha : 0 < a) (hb : 0 < b) :
    Cone a b x y <-> Minkowski a b x y := by
  constructor
  · intro ⟨hx,hy,hxy⟩
    by_cases h : 0 <= x
    · exact ⟨0,x,y,by decide,by decide,h,hy,by grind,by grind⟩
    · have hna : 0 <= -x := by grind
      have hl : 0 <= -x/a := div_nonneg hna ha
      have hlu : -x/a <= 1 := (div_le ha).2 (by grind)
      have hmul : a*(-x/a) = -x := by grind
      have hrem : 0 <= y-b*(-x/a) := by
        apply Rat.le_of_mul_le_mul_left _ ha
        have he : a*(y-b*(-x/a)) = b*x+a*y := by grind
        rw [Rat.mul_zero,he]
        exact hxy
      exact ⟨-x/a,0,y-b*(-x/a),hl,hlu,by decide,hrem,by grind,by grind⟩
  · intro ⟨l,s,t,hl,hlu,hs,ht,hx,hy⟩
    have h1 := Rat.mul_le_mul_of_nonneg_left hlu (Rat.le_of_lt ha)
    have h2 := Rat.mul_nonneg (Rat.le_of_lt hb) hl
    have h3 := Rat.mul_nonneg (Rat.le_of_lt hb) hs
    have h4 := Rat.mul_nonneg (Rat.le_of_lt ha) ht
    have he : b*x+a*y = b*s+a*t := by grind
    exact ⟨by grind,by grind,by grind⟩

-- A split through X=(-a*q,b*q) with positive oblique direction (u,v).
def LeftCone (a b q u v x y : Rat) : Prop :=
  exists l s t : Rat, 0 <= l /\ l <= q /\ 0 <= s /\ 0 <= t /\
    x = -a*l+s+u*t /\ y=b*l+v*t

def RightCone (a b q u v x y : Rat) : Prop :=
  exists l s t : Rat, q <= l /\ l <= 1 /\ 0 <= s /\ 0 <= t /\
    x = -a*l+u*s /\ y=b*l+v*s+t

def SplitForm (a b q u v x y : Rat) : Rat := u*y-v*x-q*(u*b+v*a)

theorem left_split_halfplane (a b q u v x y : Rat)
    (ha : 0 < a) (hb : 0 < b) (hq : 0 <= q) (hq1 : q <= 1)
    (hu : 0 < u) (hv : 0 < v) :
    LeftCone a b q u v x y <-> Cone a b x y /\ SplitForm a b q u v x y <= 0 := by
  let K := u*b+v*a
  have hK : 0 < K := by
    have h1 := Rat.mul_pos hu hb
    have h2 := Rat.mul_pos hv ha
    grind
  constructor
  · intro ⟨l,s,t,hl,hlq,hs,ht,hx,hy⟩
    have h1 := Rat.mul_nonneg (Rat.le_of_lt hu) ht
    have h2 := Rat.mul_nonneg (Rat.le_of_lt hv) ht
    have h3 := Rat.mul_nonneg (Rat.le_of_lt hv) hs
    have h4 := Rat.mul_le_mul_of_nonneg_right hlq (Rat.le_of_lt hK)
    refine ⟨(cone_eq_minkowski a b x y ha hb).2 ⟨l,s+u*t,v*t,hl,by grind,by grind,h2,by grind,hy⟩,?_⟩
    have he : SplitForm a b q u v x y = l*K-q*K-v*s := by unfold SplitForm K; grind
    rw [he]
    grind
  · intro ⟨⟨hx,hy,hxy⟩,hf⟩
    let F := u*y-v*x
    have hF : F <= q*K := by unfold SplitForm at hf; grind
    by_cases h : F <= 0
    · let t := y/v
      have ht : 0 <= t := div_nonneg hy hv
      have ht' : v*t = y := by unfold t; grind
      have hs : 0 <= x-u*t := by
        apply Rat.le_of_mul_le_mul_left _ hv
        have he : v*(x-u*t) = -F := by unfold F; grind
        rw [Rat.mul_zero,he]
        grind
      exact ⟨0,x-u*t,t,by decide,hq,hs,ht,by grind,by grind⟩
    · let l := F/K
      have hl : 0 <= l := div_nonneg (by grind) hK
      have hlq : l <= q := (div_le hK).2 hF
      have hl' : l*K = F := by unfold l; exact Rat.div_mul_cancel (Rat.ne_of_gt hK)
      have ht0 : 0 <= y-b*l := by
        apply Rat.le_of_mul_le_mul_left _ hK
        have he : K*(y-b*l) = v*(b*x+a*y) := by unfold F K at *; grind
        rw [Rat.mul_zero,he]
        exact Rat.mul_nonneg (Rat.le_of_lt hv) hxy
      let t := (y-b*l)/v
      have ht : 0 <= t := div_nonneg ht0 hv
      have ht' : v*t = y-b*l := by unfold t; grind
      have he : v*(x+a*l) = v*(u*t) := by unfold F K at *; grind
      have hx' : x+a*l = u*t := by
        apply Rat.le_antisymm
        · apply Rat.le_of_mul_le_mul_left _ hv; grind
        · apply Rat.le_of_mul_le_mul_left _ hv; grind
      exact ⟨l,0,t,hl,hlq,by decide,ht,by grind,by grind⟩

theorem right_split_halfplane (a b q u v x y : Rat)
    (ha : 0 < a) (hb : 0 < b) (hq : 0 <= q) (hq1 : q <= 1)
    (hu : 0 < u) (hv : 0 < v) :
    RightCone a b q u v x y <-> Cone a b x y /\ 0 <= SplitForm a b q u v x y := by
  let K := u*b+v*a
  have hK : 0 < K := by
    have h1 := Rat.mul_pos hu hb
    have h2 := Rat.mul_pos hv ha
    grind
  constructor
  · intro ⟨l,s,t,hql,hl,hs,ht,hx,hy⟩
    have h1 := Rat.mul_nonneg (Rat.le_of_lt hu) hs
    have h2 := Rat.mul_nonneg (Rat.le_of_lt hv) hs
    have h3 := Rat.mul_nonneg (Rat.le_of_lt hu) ht
    have h4 := Rat.mul_le_mul_of_nonneg_right hql (Rat.le_of_lt hK)
    refine ⟨(cone_eq_minkowski a b x y ha hb).2 ⟨l,u*s,v*s+t,by grind,hl,h1,by grind,hx,by grind⟩,?_⟩
    have he : SplitForm a b q u v x y = l*K-q*K+u*t := by unfold SplitForm K; grind
    rw [he]
    grind
  · intro ⟨⟨hx,hy,hxy⟩,hf⟩
    let F := u*y-v*x
    have hF : q*K <= F := by unfold SplitForm at hf; grind
    by_cases h : K <= F
    · let s := (x+a)/u
      have hs : 0 <= s := div_nonneg (by grind) hu
      have hs' : u*s = x+a := by unfold s; grind
      have ht : 0 <= y-b-v*s := by
        apply Rat.le_of_mul_le_mul_left _ hu
        have he : u*(y-b-v*s) = F-K := by unfold F K; grind
        rw [Rat.mul_zero,he]
        grind
      exact ⟨1,s,y-b-v*s,hq1,by decide,hs,ht,by grind,by grind⟩
    · let l := F/K
      have hql : q <= l := (le_div hK).2 hF
      have hl : l <= 1 := (div_le hK).2 (by grind)
      have hl' : l*K = F := by unfold l; exact Rat.div_mul_cancel (Rat.ne_of_gt hK)
      have hs0 : 0 <= x+a*l := by
        apply Rat.le_of_mul_le_mul_left _ hK
        have he : K*(x+a*l) = u*(b*x+a*y) := by unfold F K at *; grind
        rw [Rat.mul_zero,he]
        exact Rat.mul_nonneg (Rat.le_of_lt hu) hxy
      let s := (x+a*l)/u
      have hs : 0 <= s := div_nonneg hs0 hu
      have hs' : u*s = x+a*l := by unfold s; grind
      have he : u*(y-b*l) = u*(v*s) := by unfold F K at *; grind
      have hy' : y-b*l = v*s := by
        apply Rat.le_antisymm
        · apply Rat.le_of_mul_le_mul_left _ hu; grind
        · apply Rat.le_of_mul_le_mul_left _ hu; grind
      exact ⟨l,s,0,hql,hl,hs,by decide,by grind,by grind⟩

theorem split_union (a b q u v x y : Rat)
    (ha : 0 < a) (hb : 0 < b) (hq : 0 <= q) (hq1 : q <= 1)
    (hu : 0 < u) (hv : 0 < v) :
    Cone a b x y <-> LeftCone a b q u v x y ∨ RightCone a b q u v x y := by
  rw [left_split_halfplane a b q u v x y ha hb hq hq1 hu hv,
      right_split_halfplane a b q u v x y ha hb hq hq1 hu hv]
  constructor
  · intro h
    by_cases hf : SplitForm a b q u v x y <= 0
    · exact Or.inl ⟨h,hf⟩
    · exact Or.inr ⟨h,by grind⟩
  · intro h
    exact h.elim And.left And.left

-- The intersection lies on the splitting line, which is not the full plane
-- because its coefficients are nonzero. This is the disjoint-interior check.
theorem split_intersection_line (a b q u v x y : Rat)
    (ha : 0 < a) (hb : 0 < b) (hq : 0 <= q) (hq1 : q <= 1)
    (hu : 0 < u) (hv : 0 < v)
    (hl : LeftCone a b q u v x y) (hr : RightCone a b q u v x y) :
    SplitForm a b q u v x y = 0 := by
  have h1 := ((left_split_halfplane a b q u v x y ha hb hq hq1 hu hv).1 hl).2
  have h2 := ((right_split_halfplane a b q u v x y ha hb hq hq1 hu hv).1 hr).2
  exact Rat.le_antisymm h1 h2

-- Their common boundary is exactly the ray from the split point.
theorem split_intersection_ray (a b q u v x y : Rat)
    (ha : 0 < a) (hb : 0 < b) (hq : 0 <= q) (hq1 : q <= 1)
    (hu : 0 < u) (hv : 0 < v) :
    LeftCone a b q u v x y /\ RightCone a b q u v x y <->
    exists t : Rat, 0 <= t /\ x = -a*q+u*t /\ y=b*q+v*t := by
  constructor
  · intro ⟨hl,hr⟩
    have hf := split_intersection_line a b q u v x y ha hb hq hq1 hu hv hl hr
    obtain ⟨_,_,hxy⟩ := ((left_split_halfplane a b q u v x y ha hb hq hq1 hu hv).1 hl).1
    let K := u*b+v*a
    have hK : 0 < K := by
      have h1 := Rat.mul_pos hu hb
      have h2 := Rat.mul_pos hv ha
      grind
    have hrem : 0 <= y-b*q := by
      apply Rat.le_of_mul_le_mul_left _ hK
      have he : K*(y-b*q) = v*(b*x+a*y) := by unfold K SplitForm at *; grind
      rw [Rat.mul_zero,he]
      exact Rat.mul_nonneg (Rat.le_of_lt hv) hxy
    let t := (y-b*q)/v
    have ht : 0 <= t := div_nonneg hrem hv
    have ht' : v*t = y-b*q := by unfold t; grind
    have he : v*(x+a*q) = v*(u*t) := by unfold SplitForm at hf; grind
    have hx : x+a*q = u*t := by
      apply Rat.le_antisymm
      · apply Rat.le_of_mul_le_mul_left _ hv; grind
      · apply Rat.le_of_mul_le_mul_left _ hv; grind
    exact ⟨t,ht,by grind,by grind⟩
  · intro ⟨t,ht,hx,hy⟩
    exact ⟨⟨q,0,t,hq,by grind,by decide,ht,by grind,hy⟩,
      ⟨q,t,0,by grind,hq1,ht,by decide,hx,by grind⟩⟩

-- Both child base differences still have strictly negative first and
-- positive second oblique coefficients in their respective ray bases.
theorem left_child_base (a b q u v : Rat)
    (ha : 0 < a) (hb : 0 < b) (hq : 0 < q)
    (hu : 0 < u) (hv : 0 < v) :
    exists c e : Rat, 0 < c /\ 0 < e /\ -a*q = -c+u*e /\ b*q = v*e := by
  let e := b*q/v
  have he : 0 < e := (Rat.lt_div_iff hv).2 (by simpa using Rat.mul_pos hb hq)
  have he' : v*e = b*q := by unfold e; grind
  let c := a*q+u*e
  have hc : 0 < c := by
    have h1 := Rat.mul_pos ha hq
    have h2 := Rat.mul_pos hu he
    grind
  exact ⟨c,e,hc,he,by grind,by grind⟩

theorem right_child_base (a b q u v : Rat)
    (ha : 0 < a) (hb : 0 < b) (hq1 : q < 1)
    (hu : 0 < u) (hv : 0 < v) :
    exists c e : Rat, 0 < c /\ 0 < e /\ -a*(1-q) = -u*c /\ b*(1-q) = -v*c+e := by
  let c := a*(1-q)/u
  have hq : 0 < 1-q := by grind
  have hc : 0 < c := (Rat.lt_div_iff hu).2 (by simpa using Rat.mul_pos ha hq)
  have hc' : u*c = a*(1-q) := by unfold c; grind
  let e := b*(1-q)+v*c
  have he : 0 < e := by
    have h1 := Rat.mul_pos hb hq
    have h2 := Rat.mul_pos hv hc
    grind
  exact ⟨c,e,hc,he,by grind,by grind⟩

-- A cut advances A to R=(d,0). Tail is exactly the same kind of cone
-- with changed base (-a-d,b), translated by R. Triangle is barycentric.
def CutTail (a b d x y : Rat) : Prop := Minkowski (a+d) b (x-d) y

def CutTriangle (a b d x y : Rat) : Prop :=
  exists l k : Rat, 0 <= l /\ 0 <= k /\ l+k <= 1 /\
    x = -a*l+d*k /\ y=b*l

def CutForm (a b d x y : Rat) : Rat := b*(x-d)+(a+d)*y

theorem tail_cut_halfplane (a b d x y : Rat)
    (ha : 0 < a) (hb : 0 < b) (hd : 0 < d) :
    CutTail a b d x y <-> Cone a b x y /\ 0 <= CutForm a b d x y := by
  have had : 0 < a+d := by grind
  constructor
  · intro h
    have htail := (cone_eq_minkowski (a+d) b (x-d) y had hb).2 h
    have hform : 0 <= CutForm a b d x y := htail.2.2
    obtain ⟨l,s,t,hl,hl1,hs,ht,hx,hy⟩ := h
    have h1 : 0 <= d*(1-l) := Rat.mul_nonneg (Rat.le_of_lt hd) (by grind)
    refine ⟨(cone_eq_minkowski a b x y ha hb).2 ⟨l,s+d*(1-l),t,hl,hl1,by grind,ht,by grind,hy⟩,hform⟩
  · intro ⟨⟨hx,hy,hxy⟩,hf⟩
    exact (cone_eq_minkowski (a+d) b (x-d) y had hb).1 ⟨by grind,hy,hf⟩

theorem triangle_cut_halfplane (a b d x y : Rat)
    (ha : 0 < a) (hb : 0 < b) (hd : 0 < d) :
    CutTriangle a b d x y <-> Cone a b x y /\ CutForm a b d x y <= 0 := by
  constructor
  · intro ⟨l,k,hl,hk,hlk,hx,hy⟩
    have h1 := Rat.mul_nonneg (Rat.le_of_lt hd) hk
    have h2 := Rat.mul_nonneg (Rat.le_of_lt hb) hl
    have he : CutForm a b d x y = (b*d)*(l+k-1) := by unfold CutForm; grind
    have h3 := Rat.mul_le_mul_of_nonneg_left (show l+k-1 <= 0 by grind) (Rat.le_of_lt (Rat.mul_pos hb hd))
    refine ⟨(cone_eq_minkowski a b x y ha hb).2 ⟨l,d*k,0,hl,by grind,h1,by decide,hx,by grind⟩,?_⟩
    rw [he]
    grind
  · intro ⟨⟨hx,hy,hxy⟩,hf⟩
    let l := y/b
    have hl : 0 <= l := div_nonneg hy hb
    have hly : b*l = y := by unfold l; grind
    let k := (x+a*l)/d
    have hk0 : 0 <= x+a*l := by
      apply Rat.le_of_mul_le_mul_left _ hb
      have he : b*(x+a*l) = b*x+a*y := by grind
      rw [Rat.mul_zero,he]
      exact hxy
    have hk : 0 <= k := div_nonneg hk0 hd
    have hkx : d*k = x+a*l := by unfold k; grind
    have he : CutForm a b d x y = (b*d)*(l+k-1) := by unfold CutForm; grind
    have hlk : l+k <= 1 := by
      have h := Rat.le_of_mul_le_mul_left (show (b*d)*(l+k-1) <= (b*d)*0 by rw [← he,Rat.mul_zero]; exact hf) (Rat.mul_pos hb hd)
      grind
    exact ⟨l,k,hl,hk,hlk,by grind,by grind⟩

theorem cut_union (a b d x y : Rat) (ha : 0 < a) (hb : 0 < b) (hd : 0 < d) :
    Cone a b x y <-> CutTriangle a b d x y ∨ CutTail a b d x y := by
  rw [triangle_cut_halfplane a b d x y ha hb hd,tail_cut_halfplane a b d x y ha hb hd]
  constructor
  · intro h
    by_cases hf : CutForm a b d x y <= 0
    · exact Or.inl ⟨h,hf⟩
    · exact Or.inr ⟨h,by grind⟩
  · intro h
    exact h.elim And.left And.left

theorem cut_intersection_line (a b d x y : Rat) (ha : 0 < a) (hb : 0 < b) (hd : 0 < d)
    (ht : CutTriangle a b d x y) (hc : CutTail a b d x y) :
    CutForm a b d x y = 0 := by
  exact Rat.le_antisymm ((triangle_cut_halfplane a b d x y ha hb hd).1 ht).2
    ((tail_cut_halfplane a b d x y ha hb hd).1 hc).2

-- The line intersection really is the base segment (not an extra ray).
theorem cut_intersection_segment (a b d x y : Rat) (ha : 0 < a) (hb : 0 < b) (hd : 0 < d)
    (ht : CutTriangle a b d x y) (hc : CutTail a b d x y) :
    exists l : Rat, 0 <= l /\ l <= 1 /\ x = d*(1-l)-a*l /\ y = b*l := by
  have hform := cut_intersection_line a b d x y ha hb hd ht hc
  obtain ⟨l,k,hl,hk,hlk,hx,hy⟩ := ht
  have he : CutForm a b d x y = (b*d)*(l+k-1) := by unfold CutForm; grind
  have hk1 : l+k-1 = 0 := by
    have hzero : (b*d)*(l+k-1) = 0 := he.symm.trans hform
    rcases Rat.mul_eq_zero.mp hzero with h | h
    · exact False.elim (Rat.ne_of_gt (Rat.mul_pos hb hd) h)
    · exact h
  exact ⟨l,hl,by grind,by grind,hy⟩

#print axioms split_intersection_ray
#print axioms left_child_base
#print axioms right_child_base
#print axioms cone_eq_minkowski
#print axioms left_split_halfplane
#print axioms right_split_halfplane
#print axioms split_union
#print axioms split_intersection_line
#print axioms tail_cut_halfplane
#print axioms triangle_cut_halfplane
#print axioms cut_union
#print axioms cut_intersection_line
#print axioms cut_intersection_segment

end RationalConePartition88
