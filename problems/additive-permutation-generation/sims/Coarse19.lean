import Std

namespace Coarse19

structure Row where
  x : Int
  y : Int
  z : Int
  deriving DecidableEq, Repr

inductive Coord where | x | y | z
  deriving DecidableEq

def get : Coord → Row → Int
  | .x, a => a.x
  | .y, a => a.y
  | .z, a => a.z

def next : Coord → Coord
  | .x => .y | .y => .z | .z => .x

def rot (a : Row) : Row := ⟨a.y, a.z, a.x⟩
def neg (a : Row) : Row := ⟨-a.x, -a.y, -a.z⟩
def scale (b : Int) (a : Row) : Row := ⟨b*a.x,b*a.y,b*a.z⟩
def join (b : Int) (d h : Row) : Row := ⟨b*h.x+d.x,b*h.y+d.y,b*h.z+d.z⟩
def total (a : Row) : Int := a.x+a.y+a.z

def inside (r x : Int) : Prop := -r ≤ x ∧ x ≤ r

structure Matching (r : Int) (P : Row → Prop) : Prop where
  valid : ∀ a, P a → total a = 0 ∧ ∀ i, inside r (get i a)
  cover : ∀ i x, inside r x → ∃ a, P a ∧ get i a = x
  unique : ∀ i a b, P a → P b → get i a = get i b → a = b

def Cyclic (P : Row → Prop) : Prop := ∀ a, P a → P (rot a)

theorem row_ext (a b : Row) (h : ∀ i, get i a = get i b) : a = b := by
  cases a; cases b
  have hx := h .x
  have hy := h .y
  have hz := h .z
  simp [get] at hx hy hz
  simp [hx,hy,hz]

@[simp] theorem get_join (i : Coord) (b : Int) (d h : Row) :
  get i (join b d h) = b * get i h + get i d := by cases i <;> rfl
@[simp] theorem get_rot (i : Coord) (a : Row) : get i (rot a) = get (next i) a := by cases i <;> rfl
@[simp] theorem get_neg (i : Coord) (a : Row) : get i (neg a) = -get i a := by cases i <;> rfl
@[simp] theorem get_scale (i : Coord) (b : Int) (a : Row) : get i (scale b a) = b * get i a := by cases i <;> rfl
@[simp] theorem rot_join (b : Int) (d h : Row) : rot (join b d h) = join b (rot d) (rot h) := rfl
@[simp] theorem rot_neg (a : Row) : rot (neg a) = neg (rot a) := rfl
@[simp] theorem rot_scale (b : Int) (a : Row) : rot (scale b a) = scale b (rot a) := rfl
@[simp] theorem rot3 (a : Row) : rot (rot (rot a)) = a := by cases a <;> rfl
@[simp] theorem neg2 (a : Row) : neg (neg a) = a := by cases a <;> simp [neg]

def negSet (P : Row → Prop) : Row → Prop := fun a => P (neg a)

theorem matching_neg {r : Int} {P : Row → Prop} (hp : Matching r P) : Matching r (negSet P) where
  valid := by
    intro a ha
    obtain ⟨hs,hb⟩ := hp.valid (neg a) ha
    constructor
    · simp [total, neg] at hs ⊢; omega
    · intro i; have hi := hb i; simp [inside] at hi ⊢; omega
  cover := by
    intro i x hx
    have hx' : inside r (-x) := by simp [inside] at hx ⊢; omega
    obtain ⟨a,ha,ha'⟩ := hp.cover i (-x) hx'
    exact ⟨neg a, by simpa [negSet] using ha, by simp [ha']⟩
  unique := by
    intro i a b ha hb he
    have h := hp.unique i (neg a) (neg b) ha hb (by simp [he])
    simpa using congrArg neg h

theorem cyclic_neg {P : Row → Prop} (hp : Cyclic P) : Cyclic (negSet P) := by
  intro a ha
  have h := hp (neg a) ha
  simpa [negSet,rot_neg] using h

-- Balanced radix decomposition, not an assumption of uniqueness.
theorem split_digit (b c r x : Int) (hb : (b=7 ∧ c=3) ∨ (b=9 ∧ c=4))
    (hx : inside (b*r+c) x) :
    ∃ d h, inside c d ∧ inside r h ∧ x=b*h+d := by
  rcases hb with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · refine ⟨(x+3)%7-3,(x+3)/7,?_,?_,?_⟩ <;> simp [inside] at hx ⊢ <;> omega
  · refine ⟨(x+4)%9-4,(x+4)/9,?_,?_,?_⟩ <;> simp [inside] at hx ⊢ <;> omega

theorem unique_digit (b c d e h k : Int) (hb : (b=7 ∧ c=3) ∨ (b=9 ∧ c=4))
    (hd : inside c d) (he : inside c e) (hEq : b*h+d=b*k+e) : d=e ∧ h=k := by
  rcases hb with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> simp [inside] at hd he <;> omega

def prod (b : Int) (D : Row → Prop) (H : Row → Row → Prop) : Row → Prop :=
  fun a => ∃ d h, D d ∧ H d h ∧ a=join b d h

theorem matching_prod {b c r : Int} {D : Row → Prop} {H : Row → Row → Prop}
    (hb : (b=7 ∧ c=3) ∨ (b=9 ∧ c=4)) (hd : Matching c D)
    (hh : ∀ d, D d → Matching r (H d)) : Matching (b*r+c) (prod b D H) where
  valid := by
    intro a ha
    obtain ⟨d,h,hd',hh',rfl⟩ := ha
    obtain ⟨sd,bd⟩ := hd.valid d hd'
    obtain ⟨sh,bh⟩ := (hh d hd').valid h hh'
    constructor
    · rcases hb with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> simp [total,join] at sd sh ⊢ <;> omega
    · intro i
      have di := bd i
      have hi := bh i
      simp [inside] at di hi ⊢
      rcases hb with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> omega
  cover := by
    intro i x hx
    obtain ⟨d,h,bd,bh,hx'⟩ := split_digit b c r x hb hx
    obtain ⟨Drow,hd',he⟩ := hd.cover i d bd
    obtain ⟨Hrow,hh',he'⟩ := (hh Drow hd').cover i h bh
    exact ⟨join b Drow Hrow,⟨Drow,Hrow,hd',hh',rfl⟩,by simp [he,he',hx']⟩
  unique := by
    intro i a a' ha ha' he
    obtain ⟨d,h,hd',hh',rfl⟩ := ha
    obtain ⟨e,k,he',hk',rfl⟩ := ha'
    obtain ⟨de,hk⟩ := unique_digit b c (get i d) (get i e) (get i h) (get i k) hb
      ((hd.valid d hd').2 i) ((hd.valid e he').2 i) (by simpa using he)
    have heq := hd.unique i d e hd' he' de
    subst e
    have heq' := (hh d hd').unique i h k hh' hk' hk
    subst k; rfl

theorem cyclic_prod {b : Int} {D : Row → Prop} {H : Row → Row → Prop}
    (hd : Cyclic D) (hh : ∀ d h, D d → H d h → H (rot d) (rot h)) : Cyclic (prod b D H) := by
  intro a ha
  obtain ⟨d,h,hd',hh',rfl⟩ := ha
  exact ⟨rot d,rot h,hd d hd',hh d h hd' hh',rfl⟩

-- A finite table is a matching if every coordinate is a permutation of the interval.
def interval (r : Nat) : List Int := (List.range (2*r+1)).map (fun (n : Nat) => (n:Int)-(r:Int))

theorem mem_interval (r : Nat) (x : Int) : x ∈ interval r ↔ inside (r:Int) x := by
  simp [interval,inside,List.mem_map,List.mem_range]
  constructor
  · rintro ⟨n,hn,rfl⟩; omega
  · intro hx; refine ⟨(x+r).toNat,?_,?_⟩ <;> omega

theorem interval_nodup (r : Nat) : (interval r).Nodup := by
  unfold interval List.Nodup
  rw [List.pairwise_map]
  apply List.Pairwise.imp (R := (· ≠ ·)) (S := fun (a b : Nat) => (a:Int)-(r:Int) ≠ (b:Int)-(r:Int))
  · intro a b h he; apply h; omega
  · exact List.nodup_range

theorem nodup_map_unique {L : List Row} {i : Coord} {a b : Row}
    (hn : (L.map (get i)).Nodup) (ha : a ∈ L) (hb : b ∈ L) (he : get i a = get i b) : a=b := by
  obtain ⟨j,hj,hja⟩ := List.mem_iff_getElem.mp ha
  obtain ⟨k,hk,hkb⟩ := List.mem_iff_getElem.mp hb
  have hn' := List.pairwise_iff_getElem.mp hn
  have hje : j < (L.map (get i)).length := by simpa using hj
  have hke : k < (L.map (get i)).length := by simpa using hk
  have hjk : j=k := by
    by_cases hne : j=k
    · exact hne
    · exfalso
      have hlt : j<k ∨ k<j := by omega
      rcases hlt with hlt | hlt
      · have h := hn' j k hje hke hlt; simp [List.getElem_map,hja,hkb,he] at h
      · have h := hn' k j hke hje hlt; simp [List.getElem_map,hja,hkb,he] at h
  subst k
  exact hja.symm.trans hkb

theorem matching_table (r : Nat) (L : List Row)
    (hs : ∀ a ∈ L, total a=0)
    (hp : ∀ i, (L.map (get i)).Perm (interval r)) : Matching (r:Int) (fun a => a∈L) where
  valid := by
    intro a ha; refine ⟨hs a ha,?_⟩
    intro i
    apply (mem_interval r _).mp
    exact (hp i).mem_iff.mp (List.mem_map.mpr ⟨a,ha,rfl⟩)
  cover := by
    intro i x hx
    exact List.mem_map.mp ((hp i).mem_iff.mpr ((mem_interval r x).mpr hx))
  unique := by
    intro i a b ha hb he
    exact nodup_map_unique ((hp i).nodup_iff.mpr (interval_nodup r)) ha hb he

-- Explicit small tables, checked by the kernel.
def plus7 : List Row := [⟨1,2,-3⟩,⟨2,-3,1⟩,⟨-3,1,2⟩]
def minus7 : List Row := plus7.map neg
def base7 : List Row := plus7 ++ minus7 ++ [⟨0,0,0⟩]
def base9 : List Row := plus7 ++ minus7 ++ [⟨0,4,-4⟩,⟨4,-4,0⟩,⟨-4,0,4⟩]
def zero9 : List Row := [⟨0,0,0⟩,⟨-4,1,3⟩,⟨-3,2,1⟩,⟨-2,4,-2⟩,⟨-1,-3,4⟩,
                         ⟨1,3,-4⟩,⟨2,-4,2⟩,⟨3,-2,-1⟩,⟨4,-1,-3⟩]

theorem base7_match : Matching 3 (fun a => a∈base7) := by
  apply matching_table 3 base7
  · intro a ha
    have h : base7.all (fun a => decide (total a=0)) = true := by decide
    exact of_decide_eq_true (List.all_eq_true.mp h a ha)
  · intro i; cases i <;> decide

theorem base9_match : Matching 4 (fun a => a∈base9) := by
  apply matching_table 4 base9
  · intro a ha
    have h : base9.all (fun a => decide (total a=0)) = true := by decide
    exact of_decide_eq_true (List.all_eq_true.mp h a ha)
  · intro i; cases i <;> decide

theorem zero9_match : Matching 4 (fun a => a∈zero9) := by
  apply matching_table 4 zero9
  · intro a ha
    have h : zero9.all (fun a => decide (total a=0)) = true := by decide
    exact of_decide_eq_true (List.all_eq_true.mp h a ha)
  · intro i; cases i <;> decide


-- Rotation invariance of the finite tables, using literal list checks.
theorem cyclic_table (L : List Row) (h : L.all (fun a => decide (rot a ∈ L)) = true) :
    Cyclic (fun a => a ∈ L) := by
  intro a ha
  exact of_decide_eq_true (List.all_eq_true.mp h a ha)

theorem cyclic7 : Cyclic (fun a => a∈base7) := cyclic_table base7 (by decide)
theorem cyclic9 : Cyclic (fun a => a∈base9) := cyclic_table base9 (by decide)
theorem cyclicPlus7 : Cyclic (fun a => a∈plus7) := cyclic_table plus7 (by decide)
theorem cyclicMinus7 : Cyclic (fun a => a∈minus7) := cyclic_table minus7 (by decide)

-- High digit radius and the repeated-digit scaling factor. The identities
-- 2*radius(s)+1 = 9^s and radius(s)=4*factor(s) follow by induction.
def factor : Nat → Int
  | 0 => 0
  | s+1 => 9*factor s+1

def radius (s : Nat) : Int := 4*factor s

theorem factor_pos (s : Nat) : 0 < factor (s+1) := by
  induction s with
  | zero => decide
  | succ s ih => change 0 < 9*factor (s+1)+1; omega

theorem radius_succ (s : Nat) : radius (s+1)=9*radius s+4 := by
  simp [radius,factor]; omega

def high : Nat → Row → Prop
  | 0 => fun a => a=⟨0,0,0⟩
  | s+1 => prod 9 (fun a => a∈base9) (fun _ => high s)

theorem high_matching (s : Nat) : Matching (radius s) (high s) := by
  induction s with
  | zero =>
    constructor
    · intro a ha; change a=⟨0,0,0⟩ at ha; subst a
      constructor
      · decide
      · intro i; cases i <;> simp [inside,radius,factor,get]
    · intro i x hx
      have he : x=0 := by simp [radius,factor,inside] at hx; omega
      subst x
      exact ⟨⟨0,0,0⟩,rfl,by cases i <;> rfl⟩
    · intro i a b ha hb _; exact ha.trans hb.symm
  | succ s ih =>
    rw [radius_succ]
    exact matching_prod (Or.inr ⟨rfl,rfl⟩) base9_match (fun _ _ => ih)

theorem high_cyclic (s : Nat) : Cyclic (high s) := by
  induction s with
  | zero => intro a ha; change a=⟨0,0,0⟩ at ha; subst a; rfl
  | succ s ih => exact cyclic_prod cyclic9 (fun _ h _ hh => ih h hh)

theorem diag_high (s : Nat) (a : Row) (ha : a∈base9) : high s (scale (factor s) a) := by
  induction s with
  | zero => cases a; simp [high,scale,factor]
  | succ s ih =>
    refine ⟨a,scale (factor s) a,ha,ih,?_⟩
    cases a
    simp [scale,factor,join,Int.add_mul,Int.mul_assoc]

-- Replacing a submatching by another with the same coordinate support is exact.
def patch (P S T : Row → Prop) : Row → Prop := fun a => (P a ∧ ¬S a) ∨ T a

theorem patch_matching {r : Int} {P S T : Row → Prop}
    (hp : Matching r P) (hs : ∀ a, S a → P a)
    (htotal : ∀ a, T a → total a=0)
    (huniq : ∀ i a b, T a → T b → get i a=get i b → a=b)
    (hcover : ∀ i x, (∃ a, S a ∧ get i a=x) ↔ (∃ a, T a ∧ get i a=x)) :
    Matching r (patch P S T) where
  valid := by
    intro a ha
    rcases ha with ha | ha
    · exact hp.valid a ha.1
    · refine ⟨htotal a ha,?_⟩
      intro i
      obtain ⟨b,hb,hb'⟩ := (hcover i (get i a)).mpr ⟨a,ha,rfl⟩
      rw [←hb']
      exact (hp.valid b (hs b hb)).2 i
  cover := by
    intro i x hx
    obtain ⟨a,ha,he⟩ := hp.cover i x hx
    by_cases hsa : S a
    · obtain ⟨b,hb,he'⟩ := (hcover i x).mp ⟨a,hsa,he⟩
      exact ⟨b,Or.inr hb,he'⟩
    · exact ⟨a,Or.inl ⟨ha,hsa⟩,he⟩
  unique := by
    intro i a b ha hb he
    rcases ha with ha | ha <;> rcases hb with hb | hb
    · exact hp.unique i a b ha.1 hb.1 he
    · obtain ⟨c,hc,hc'⟩ := (hcover i (get i b)).mpr ⟨b,hb,rfl⟩
      have h := hp.unique i a c ha.1 (hs c hc) (he.trans hc'.symm)
      subst c
      exact (ha.2 hc).elim
    · obtain ⟨c,hc,hc'⟩ := (hcover i (get i a)).mpr ⟨a,ha,rfl⟩
      have h := hp.unique i b c hb.1 (hs c hc) (he.symm.trans hc'.symm)
      subst c
      exact (hb.2 hc).elim
    · exact huniq i a b ha hb he

theorem cyclic_diff {P S : Row → Prop} (hp : Cyclic P) (hs : Cyclic S) :
    Cyclic (fun a => P a ∧ ¬S a) := by
  intro a ha
  refine ⟨hp a ha.1,?_⟩
  intro h
  have h' := hs (rot a) h
  have h'' := hs (rot (rot a)) h'
  exact ha.2 (by simpa using h'')

def scaledSet (f : Int) (P : Row → Prop) : Row → Prop :=
  fun a => ∃ b, P b ∧ a=scale f b

theorem cyclic_scaled {f : Int} {P : Row → Prop} (hp : Cyclic P) : Cyclic (scaledSet f P) := by
  intro a ha
  obtain ⟨b,hb,rfl⟩ := ha
  exact ⟨rot b,hp b hb,rfl⟩

theorem scaled_total {f : Int} {P : Row → Prop} (hp : ∀ a, P a → total a=0) :
    ∀ a, scaledSet f P a → total a=0 := by
  intro a ha
  obtain ⟨b,hb,rfl⟩ := ha
  have h := hp b hb
  have he : total (scale f b)= f*total b := by simp [scale,total,Int.mul_add]
  rw [he,h,Int.mul_zero]

theorem scaled_unique {r f : Int} {P : Row → Prop} (hf : f ≠ 0) (hp : Matching r P) :
    ∀ i a b, scaledSet f P a → scaledSet f P b → get i a=get i b → a=b := by
  intro i a b ha hb he
  obtain ⟨c,hc,rfl⟩ := ha
  obtain ⟨d,hd,rfl⟩ := hb
  simp only [get_scale] at he
  have he' : get i c=get i d := Int.eq_of_mul_eq_mul_left hf he
  rw [hp.unique i c d hc hd he']

theorem scaled_support {r f : Int} {P Q : Row → Prop} (hp : Matching r P) (hq : Matching r Q) :
    ∀ i x, (∃ a, scaledSet f P a ∧ get i a=x) ↔ (∃ a, scaledSet f Q a ∧ get i a=x) := by
  intro i x
  constructor
  · rintro ⟨a,⟨b,hb,rfl⟩,he⟩
    obtain ⟨c,hc,hc'⟩ := hq.cover i (get i b) ((hp.valid b hb).2 i)
    exact ⟨scale f c,⟨c,hc,rfl⟩,by simpa [hc'] using he⟩
  · rintro ⟨a,⟨b,hb,rfl⟩,he⟩
    obtain ⟨c,hc,hc'⟩ := hp.cover i (get i b) ((hq.valid b hb).2 i)
    exact ⟨scale f c,⟨c,hc,rfl⟩,by simpa [hc'] using he⟩

def diag (s : Nat) : Row → Prop := scaledSet (factor s) (fun a => a∈base9)
def zeroDiag (s : Nat) : Row → Prop := scaledSet (factor s) (fun a => a∈zero9)
def highZero (s : Nat) : Row → Prop := patch (high s) (diag s) (zeroDiag s)

theorem diag_subset (s : Nat) : ∀ a, diag s a → high s a := by
  intro a ha; obtain ⟨b,hb,rfl⟩ := ha
  exact diag_high s b hb

theorem highZero_matching (s : Nat) : Matching (radius (s+1)) (highZero (s+1)) := by
  apply patch_matching (high_matching (s+1)) (diag_subset (s+1))
  · exact scaled_total (fun a ha => (zero9_match.valid a ha).1)
  · exact scaled_unique (Int.ne_of_gt (factor_pos s)) zero9_match
  · exact scaled_support base9_match zero9_match

theorem highZero_good_cyclic (s : Nat) : Cyclic (fun a => high s a ∧ ¬diag s a) :=
  cyclic_diff (high_cyclic s) (cyclic_scaled cyclic9)

theorem highZero_zero (s : Nat) : highZero s ⟨0,0,0⟩ := by
  apply Or.inr
  exact ⟨⟨0,0,0⟩,by decide,by simp [scale]⟩


-- An orientation-dependent high table: the sign-related low-digit orbits use
-- opposite high orientations. Only the zero low digit has a patched high table.
def selectHigh (s : Nat) (d : Row) : Row → Prop :=
  if d∈plus7 then high s else if d∈minus7 then negSet (high s) else highZero s

def selectGood (s : Nat) (d : Row) : Row → Prop :=
  if d∈plus7 then high s else if d∈minus7 then negSet (high s)
  else fun a => high s a ∧ ¬diag s a

def coarse (s : Nat) : Row → Prop := prod 7 (fun a => a∈base7) (selectHigh s)
def coreGood (s : Nat) : Row → Prop := prod 7 (fun a => a∈base7) (selectGood s)
def m (s : Nat) : Int := 7*radius s+3

theorem select_matching (s : Nat) (d : Row) : Matching (radius (s+1)) (selectHigh (s+1) d) := by
  unfold selectHigh
  split
  · exact high_matching _
  · split
    · exact matching_neg (high_matching _)
    · exact highZero_matching _

theorem coarse_matching (s : Nat) : Matching (m (s+1)) (coarse (s+1)) :=
  matching_prod (Or.inl ⟨rfl,rfl⟩) base7_match (fun d _ => select_matching s d)

theorem cyclic_iff {P : Row → Prop} (hp : Cyclic P) (a : Row) : P (rot a) ↔ P a := by
  constructor
  · intro h; have h' := hp (rot a) h; have h'' := hp (rot (rot a)) h'; simpa using h''
  · exact hp a

theorem core_good_cyclic (s : Nat) : Cyclic (coreGood s) := by
  apply cyclic_prod cyclic7
  intro d h _ hh
  by_cases hp : d ∈ plus7
  · have hp' := cyclicPlus7 d hp
    have hi : high s h := by simpa [selectGood,hp] using hh
    simpa [selectGood,hp'] using high_cyclic s h hi
  · have hp' : ¬ rot d ∈ plus7 := fun hr => hp ((cyclic_iff cyclicPlus7 d).mp hr)
    by_cases hn : d ∈ minus7
    · have hn' := cyclicMinus7 d hn
      have hi : negSet (high s) h := by simpa [selectGood,hp,hn] using hh
      simpa [selectGood,hp',hn'] using cyclic_neg (high_cyclic s) h hi
    · have hn' : ¬ rot d ∈ minus7 := fun hr => hn ((cyclic_iff cyclicMinus7 d).mp hr)
      have hi : high s h ∧ ¬ diag s h := by simpa [selectGood,hp,hn] using hh
      simpa [selectGood,hp',hn'] using highZero_good_cyclic s h hi

theorem good_subset (s : Nat) (a : Row) (ha : coreGood s a) : coarse s a := by
  obtain ⟨d,h,hd,hh,rfl⟩ := ha
  refine ⟨d,h,hd,?_,rfl⟩
  by_cases hp : d ∈ plus7
  · simpa [selectHigh,selectGood,hp] using hh
  · by_cases hn : d ∈ minus7
    · simpa [selectHigh,selectGood,hp,hn] using hh
    · have hi : high s h ∧ ¬ diag s h := by simpa [selectGood,hp,hn] using hh
      simpa [selectHigh,hp,hn] using (show highZero s h from Or.inl hi)

theorem low_cases {d : Row} (hd : d∈base7) : d∈plus7 ∨ d∈minus7 ∨ d=⟨0,0,0⟩ := by
  simpa [base7,or_assoc] using hd

theorem coarse_zero (s : Nat) : coarse s ⟨0,0,0⟩ := by
  refine ⟨⟨0,0,0⟩,⟨0,0,0⟩,by decide,?_,rfl⟩
  have hp : ¬ (⟨0,0,0⟩ : Row) ∈ plus7 := by decide
  have hn : ¬ (⟨0,0,0⟩ : Row) ∈ minus7 := by decide
  simpa [selectHigh,hp,hn] using highZero_zero s

theorem core_pos (s : Nat) : coreGood s ⟨1,m s-1,-m s⟩ := by
  refine ⟨⟨1,2,-3⟩,scale (factor s) ⟨0,4,-4⟩,by decide,?_,?_⟩
  · have hp : (⟨1,2,-3⟩ : Row) ∈ plus7 := by decide
    simpa [selectGood,hp] using diag_high s ⟨0,4,-4⟩ (by decide)
  · simp [m,radius,join,scale]; congr <;> omega

theorem core_neg (s : Nat) : coreGood s ⟨-1,-(m s-1),m s⟩ := by
  refine ⟨⟨-1,-2,3⟩,neg (scale (factor s) ⟨0,4,-4⟩),by decide,?_,?_⟩
  · have hp : ¬ (⟨-1,-2,3⟩ : Row) ∈ plus7 := by decide
    have hn : (⟨-1,-2,3⟩ : Row) ∈ minus7 := by decide
    simpa [selectGood,hp,hn,negSet] using diag_high s ⟨0,4,-4⟩ (by decide)
  · simp [m,radius,join,scale,neg]; congr <;> omega

-- The seven-row repair can be deformed from the literal radius-three table.
def label (m x : Int) : Int :=
  if x = -3 then -m else if x = -2 then -(m-1) else if x=2 then m-1 else if x=3 then m else x

def deform (m : Int) (a : Row) : Row := ⟨label m a.x,label m a.y,label m a.z⟩
@[simp] theorem get_deform (i : Coord) (m : Int) (a : Row) : get i (deform m a)=label m (get i a) := by cases i <;> rfl
@[simp] theorem rot_deform (m : Int) (a : Row) : rot (deform m a)=deform m (rot a) := rfl

def new7 : List Row := [⟨-3,1,2⟩,⟨-2,2,0⟩,⟨-1,-2,3⟩,⟨0,3,-3⟩,⟨1,0,-1⟩,⟨2,-3,1⟩,⟨3,-1,-2⟩]

theorem new7_match : Matching 3 (fun a => a∈new7) := by
  apply matching_table 3 new7
  · intro a ha
    have h : new7.all (fun a => decide (total a=0)) = true := by decide
    exact of_decide_eq_true (List.all_eq_true.mp h a ha)
  · intro i; cases i <;> decide

theorem label_inj (m x y : Int) (hm : 3≤m) (hx : inside 3 x) (hy : inside 3 y)
    (he : label m x=label m y) : x=y := by
  simp [inside] at hx hy
  have hx' : x= -3 ∨ x= -2 ∨ x= -1 ∨ x=0 ∨ x=1 ∨ x=2 ∨ x=3 := by omega
  have hy' : y= -3 ∨ y= -2 ∨ y= -1 ∨ y=0 ∨ y=1 ∨ y=2 ∨ y=3 := by omega
  rcases hx' with rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
    rcases hy' with rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> simp [label] at he ⊢ <;> omega

def deformSet (m : Int) (P : Row → Prop) : Row → Prop := fun a => ∃ b,P b ∧ a=deform m b

theorem old_cyclic (m : Int) : Cyclic (deformSet m (fun a => a∈base7)) := by
  intro a ha
  obtain ⟨b,hb,rfl⟩ := ha
  exact ⟨rot b,cyclic7 b hb,rfl⟩

theorem new_total (m : Int) (a : Row) (ha : deformSet m (fun a => a∈new7) a) : total a=0 := by
  obtain ⟨b,hb,rfl⟩ := ha
  simp [new7] at hb
  rcases hb with rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> simp [total,deform,label] <;> omega

theorem new_unique (m : Int) (hm : 3≤m) (i : Coord) (a b : Row)
    (ha : deformSet m (fun a => a∈new7) a) (hb : deformSet m (fun a => a∈new7) b)
    (he : get i a=get i b) : a=b := by
  obtain ⟨c,hc,rfl⟩ := ha
  obtain ⟨d,hd,rfl⟩ := hb
  simp only [get_deform] at he
  have he' := label_inj m (get i c) (get i d) hm ((new7_match.valid c hc).2 i) ((new7_match.valid d hd).2 i) he
  rw [new7_match.unique i c d hc hd he']

theorem old_new_support (m : Int) (i : Coord) (x : Int) :
  (∃ a, deformSet m (fun a => a∈base7) a ∧ get i a=x) ↔
  (∃ a, deformSet m (fun a => a∈new7) a ∧ get i a=x) := by
  constructor
  · rintro ⟨a,⟨b,hb,rfl⟩,he⟩
    obtain ⟨c,hc,hc'⟩ := new7_match.cover i (get i b) ((base7_match.valid b hb).2 i)
    exact ⟨deform m c,⟨c,hc,rfl⟩,by simpa [hc'] using he⟩
  · rintro ⟨a,⟨b,hb,rfl⟩,he⟩
    obtain ⟨c,hc,hc'⟩ := base7_match.cover i (get i b) ((new7_match.valid b hb).2 i)
    exact ⟨deform m c,⟨c,hc,rfl⟩,by simpa [hc'] using he⟩

def oldSpecial (s : Nat) := deformSet (m s) (fun a => a∈base7)
def newSpecial (s : Nat) := deformSet (m s) (fun a => a∈new7)

theorem old_subset (s : Nat) (a : Row) (ha : oldSpecial s a) : coarse s a := by
  obtain ⟨b,hb,rfl⟩ := ha
  have hp := core_pos s
  have hn := core_neg s
  have hp1 := core_good_cyclic s _ hp
  have hp2 := core_good_cyclic s _ hp1
  have hn1 := core_good_cyclic s _ hn
  have hn2 := core_good_cyclic s _ hn1
  simp [base7,plus7,minus7,neg] at hb
  rcases hb with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · apply good_subset s; simpa [deform,label] using hp
  · apply good_subset s; simpa [deform,label,rot] using hp1
  · apply good_subset s; simpa [deform,label,rot] using hp2
  · apply good_subset s; simpa [deform,label] using hn
  · apply good_subset s; simpa [deform,label,rot] using hn1
  · apply good_subset s; simpa [deform,label,rot] using hn2
  · simpa [deform,label] using coarse_zero s

def finalCoarse (s : Nat) := patch (coarse s) (oldSpecial s) (newSpecial s)
def finalGood (s : Nat) : Row → Prop := fun a => coreGood s a ∧ ¬oldSpecial s a

theorem final_matching (s : Nat) : Matching (m (s+1)) (finalCoarse (s+1)) := by
  apply patch_matching (coarse_matching s) (old_subset (s+1))
  · exact new_total _
  · apply new_unique
    have hf := factor_pos s
    simp [m,radius]; omega
  · exact old_new_support _

theorem final_good_cyclic (s : Nat) : Cyclic (finalGood s) :=
  cyclic_diff (core_good_cyclic s) (old_cyclic (m s))

theorem final_good_subset (s : Nat) (a : Row) (ha : finalGood s a) : finalCoarse s a :=
  Or.inl ⟨good_subset s a ha.1,ha.2⟩

theorem extreme_plus (s : Nat) : finalCoarse s ⟨-1,-m s+1,m s⟩ := by
  apply Or.inr
  exact ⟨⟨-1,-2,3⟩,by decide,by simp [deform,label]; congr <;> omega⟩

theorem extreme_minus (s : Nat) : finalCoarse s ⟨0,m s,-m s⟩ := by
  apply Or.inr
  exact ⟨⟨0,3,-3⟩,by decide,by simp [deform,label]⟩

-- All final exceptional rows belong to an explicit list of length 15.
def badList (s : Nat) : List Row :=
  (zero9.tail.map (fun a => join 7 ⟨0,0,0⟩ (scale (factor s) a))) ++
  new7.map (deform (m s))

theorem badList_length (s : Nat) : (badList s).length=15 := by simp [badList,zero9,new7]

theorem exceptional_cover (s : Nat) (a : Row) (ha : finalCoarse s a) (hg : ¬finalGood s a) :
    a ∈ badList s := by
  rcases ha with ha | ha
  · obtain ⟨⟨d,h,hd,hh,rfl⟩,hno⟩ := ha
    have hng : ¬ coreGood s (join 7 d h) := fun h => hg ⟨h,hno⟩
    have hp : ¬ d∈plus7 := by
      intro hp
      apply hng
      exact ⟨d,h,hd,by simpa [selectHigh,selectGood,hp] using hh,rfl⟩
    have hn : ¬ d∈minus7 := by
      intro hn
      apply hng
      exact ⟨d,h,hd,by simpa [selectHigh,selectGood,hp,hn] using hh,rfl⟩
    have dz : d=⟨0,0,0⟩ := by rcases low_cases hd with h|h|h; exact (hp h).elim; exact (hn h).elim; exact h
    subst d
    have hz : highZero s h := by simpa [selectHigh,hp,hn] using hh
    rcases hz with hgood|hbad
    · exact (hng ⟨⟨0,0,0⟩,h,hd,by simpa [selectGood,hp,hn] using hgood,rfl⟩).elim
    · obtain ⟨z,hz,rfl⟩ := hbad
      have hzne : z ≠ ⟨0,0,0⟩ := by
        intro he; subst z
        apply hno
        exact ⟨⟨0,0,0⟩,by decide,by simp [join,scale,deform,label]⟩
      have htail : z∈zero9.tail := by
        have he : z=⟨0,0,0⟩ ∨ z∈zero9.tail := by simpa [zero9] using hz
        exact he.resolve_left hzne
      apply List.mem_append.mpr
      exact Or.inl (List.mem_map.mpr ⟨z,htail,rfl⟩)
  · obtain ⟨b,hb,rfl⟩ := ha
    apply List.mem_append.mpr
    exact Or.inr (List.mem_map.mpr ⟨b,hb,rfl⟩)

theorem special_not_good (s : Nat) (a : Row) (h : newSpecial (s+1) a) : ¬finalGood (s+1) a := by
  intro hg
  obtain ⟨b,hb,he⟩ := (old_new_support (m (s+1)) .x a.x).mpr ⟨a,h,rfl⟩
  have heq := (coarse_matching s).unique .x a b (good_subset _ _ hg.1) (old_subset _ _ hb) (by exact he.symm)
  exact hg.2 (heq ▸ hb)

theorem coarse_width (s : Nat) : 2*m s+1 = 7*(9:Int)^s := by
  have h : 2*radius s+1=(9:Int)^s := by
    induction s with
    | zero => decide
    | succ s ih => rw [radius_succ,Int.pow_succ]; omega
  simp [m]; omega

#print axioms matching_prod
#print axioms patch_matching
#print axioms high_matching
#print axioms highZero_matching
#print axioms final_matching
#print axioms final_good_cyclic
#print axioms final_good_subset
#print axioms extreme_plus
#print axioms extreme_minus
#print axioms exceptional_cover
#print axioms badList_length
#print axioms special_not_good
#print axioms coarse_width

end Coarse19
