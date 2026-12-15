import Std

namespace Block17

abbrev LPoint := Int × (Int × Int)
def la (p q : LPoint) : LPoint := (p.1 + q.1, p.2.1 + q.2.1, p.2.2 + q.2.2)
def ln (p : LPoint) : LPoint := (-p.1, -p.2.1, -p.2.2)
def lp (x : Int) : LPoint := (x, 0, 0)
def aL : LPoint := lp 3

def pairs (f : α → α → β) (l : List α) : List β := l.flatMap (fun x => l.map (f x))
theorem mem_pairs {f : α → α → β} {l : List α} {x : β} :
  x ∈ pairs f l ↔ ∃ p ∈ l, ∃ q ∈ l, f p q = x := by
  simp [pairs, List.mem_flatMap, List.mem_map]

inductive T where
  | tri0 | tri1 | tri2 | axis3 | axis4
  deriving DecidableEq, Repr

def C (odd : Bool) : List Int :=
  if odd then [-7,-6,-5,-2,2,5,6,7] else [-7,-5,-4,0,4,5,7]
def core (odd : Bool) : List LPoint := (C odd).map lp

def pos : T → List LPoint
  | .tri0 => [(0,1,0),(2,1,0),(0,0,1),(4,0,1),(3,1,1)]
  | .tri1 => [(0,1,0),(2,1,0),(0,0,1),(4,0,1),(3,1,1),(5,1,1)]
  | .tri2 => [(-2,1,0),(0,1,0),(2,1,0),(0,0,1),(4,0,1),(3,1,1),(5,1,1)]
  | .axis3 => [(0,1,0),(4,1,0),(8,1,0)]
  | .axis4 => [(0,1,0),(4,1,0),(8,1,0),(12,1,0)]
def row (t : T) : List LPoint := pos t ++ (pos t).map ln
def localB (odd : Bool) (t : T) : List LPoint := core odd ++ row t

def size : T → Nat
  | .tri0 => 10 | .tri1 => 12 | .tri2 => 14 | .axis3 => 6 | .axis4 => 8

def coreSize (odd : Bool) : Nat := if odd then 8 else 7

theorem row_length (t : T) : (row t).length = size t := by cases t <;> decide
theorem core_length (odd : Bool) : (C odd).length = coreSize odd := by cases odd <;> decide
theorem core_nodup (odd : Bool) : (C odd).Nodup := by cases odd <;> decide
theorem row_nodup (t : T) : (row t).Nodup := by cases t <;> decide

theorem core_sym (odd : Bool) : (C odd).all (fun x => decide (-x ∈ C odd)) = true := by
  cases odd <;> decide
theorem row_sym (t : T) : (row t).all (fun x => decide (ln x ∈ row t)) = true := by
  cases t <;> decide
theorem row_nonzero (t : T) : (row t).all (fun x => decide (x.2 ≠ (0,0))) = true := by
  cases t <;> decide
theorem core_covers (odd : Bool) : (core odd).all (fun x => decide (la aL x ∈ pairs la (core odd))) = true := by
  cases odd <;> decide
theorem core_no6 (odd : Bool) : lp 6 ∉ pairs la (core odd) := by cases odd <;> decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem block_covers (odd : Bool) (t : T) :
  (row t).all (fun x => decide (la aL x ∈ pairs la (localB odd t))) = true := by
  cases odd <;> cases t <;> decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem block_no6 (odd : Bool) (t : T) : lp 6 ∉ pairs la (localB odd t) := by
  cases odd <;> cases t <;> decide

theorem row_ne0 {t : T} {x : LPoint} (hx : x ∈ row t) : x.2 ≠ (0,0) := by
  have h := List.all_eq_true.mp (row_nonzero t) x hx
  exact of_decide_eq_true h

theorem core_neg {odd : Bool} {x : Int} (hx : x ∈ C odd) : -x ∈ C odd :=
  of_decide_eq_true (List.all_eq_true.mp (core_sym odd) x hx)
theorem row_neg {t : T} {x : LPoint} (hx : x ∈ row t) : ln x ∈ row t :=
  of_decide_eq_true (List.all_eq_true.mp (row_sym t) x hx)

-- Ambient torsion-free additive group: one horizontal integer and an
-- integer pair at each block coordinate.  All constructed points have finite support.
abbrev GPoint := Int × (Nat → Int × Int)
def zeroV : Nat → Int × Int := fun _ => (0,0)
def ga (p q : GPoint) : GPoint := (p.1+q.1, fun i => ((p.2 i).1 + (q.2 i).1, (p.2 i).2 + (q.2 i).2))
def gn (p : GPoint) : GPoint := (-p.1, fun i => (-(p.2 i).1, -(p.2 i).2))
def gs (p q : GPoint) : GPoint := ga p (gn q)
def cp (x : Int) : GPoint := (x,zeroV)
def a : GPoint := cp 3
def emb (i : Nat) (p : LPoint) : GPoint := (p.1, fun j => if j=i then p.2 else (0,0))

theorem cp_emb (i : Nat) (x : Int) : cp x = emb i (lp x) := by
  refine Prod.ext ?_ ?_
  · rfl
  funext j
  simp [cp,zeroV,emb,lp]

theorem emb_add (i : Nat) (p q : LPoint) : emb i (la p q) = ga (emb i p) (emb i q) := by
  refine Prod.ext ?_ ?_
  · rfl
  funext j
  by_cases h : j=i <;> simp [emb,la,ga,h]

theorem emb_neg (i : Nat) (p : LPoint) : emb i (ln p) = gn (emb i p) := by
  refine Prod.ext ?_ ?_
  · rfl
  funext j
  by_cases h : j=i <;> simp [emb,ln,gn,h]

theorem cp_neg (x : Int) : cp (-x) = gn (cp x) := by
  refine Prod.ext ?_ ?_
  · rfl
  funext j; simp [cp,zeroV,gn]

theorem cp_add (x y : Int) : cp (x+y) = ga (cp x) (cp y) := by
  refine Prod.ext ?_ ?_
  · rfl
  funext j; simp [cp,zeroV,ga]

theorem emb_inj {i : Nat} {p q : LPoint} (h : emb i p = emb i q) : p=q := by
  refine Prod.ext ?_ ?_
  · exact congrArg (fun z : GPoint => z.1) h
  have he := congrArg (fun z : GPoint => z.2 i) h
  simpa [emb] using he

theorem ga_comm (p q : GPoint) : ga p q = ga q p := by
  refine Prod.ext ?_ ?_
  · exact Int.add_comm _ _
  funext i; simp [ga,Int.add_comm]

theorem gn_invol (p : GPoint) : gn (gn p) = p := by
  refine Prod.ext ?_ ?_
  · exact Int.neg_neg _
  funext i; simp [gn]

theorem gn_add (p q : GPoint) : gn (ga p q) = ga (gn p) (gn q) := by
  refine Prod.ext ?_ ?_
  · simp [gn,ga,Int.neg_add]
  funext i; simp [gn,ga,Int.neg_add]

theorem add_neg (p : GPoint) : ga p (gn p) = cp 0 := by
  refine Prod.ext ?_ ?_
  · simp [ga,gn,cp]; omega
  funext i; simp [ga,gn,cp,zeroV]; omega

def B (odd : Bool) (n : Nat) (f : Nat → T) : List GPoint :=
  (C odd).map cp ++ (List.range n).flatMap (fun i => (row (f i)).map (emb i))

theorem mem_B {odd n f p} : p ∈ B odd n f ↔
    (∃ h ∈ C odd, cp h = p) ∨ ∃ i < n, ∃ l ∈ row (f i), emb i l = p := by
  simp [B,List.mem_append,List.mem_map,List.mem_flatMap,List.mem_range]

theorem mem_core_ambient {odd n f h} (hh : h ∈ C odd) : cp h ∈ B odd n f :=
  mem_B.mpr (Or.inl ⟨h,hh,rfl⟩)
theorem mem_row_ambient {odd n f i l} (hi : i<n) (hl : l ∈ row (f i)) : emb i l ∈ B odd n f :=
  mem_B.mpr (Or.inr ⟨i,hi,l,hl,rfl⟩)

theorem mem_local_ambient {odd n f i l} (hi : i<n) (hl : l ∈ localB odd (f i)) :
    emb i l ∈ B odd n f := by
  rcases List.mem_append.mp hl with hc | hr
  · obtain ⟨h,hh,rfl⟩ := List.mem_map.mp hc
    rw [← cp_emb]; exact mem_core_ambient hh
  · exact mem_row_ambient hi hr

theorem mem_neg_B {odd n f p} (hp : p ∈ B odd n f) : gn p ∈ B odd n f := by
  rcases mem_B.mp hp with ⟨h,hh,rfl⟩ | ⟨i,hi,l,hl,rfl⟩
  · rw [← cp_neg]; exact mem_core_ambient (core_neg hh)
  · rw [← emb_neg]; exact mem_row_ambient hi (row_neg hl)

theorem mem_sum_B {odd n f p} (hp : p ∈ B odd n f) : ga a p ∈ pairs ga (B odd n f) := by
  rcases mem_B.mp hp with ⟨h,hh,rfl⟩ | ⟨i,hi,l,hl,rfl⟩
  · have hc : lp h ∈ core odd := List.mem_map.mpr ⟨h,hh,rfl⟩
    have he := of_decide_eq_true (List.all_eq_true.mp (core_covers odd) (lp h) hc)
    obtain ⟨u,hu,v,hv,hev⟩ := mem_pairs.mp he
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hu
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hv
    have hexy : x+y=3+h := congrArg Prod.fst hev
    apply mem_pairs.mpr
    refine ⟨cp x,mem_core_ambient hx,cp y,mem_core_ambient hy,?_⟩
    rw [← cp_add,hexy]; exact cp_add 3 h
  · have he := of_decide_eq_true (List.all_eq_true.mp (block_covers odd (f i)) l hl)
    obtain ⟨u,hu,v,hv,hev⟩ := mem_pairs.mp he
    apply mem_pairs.mpr
    refine ⟨emb i u,mem_local_ambient hi hu,emb i v,mem_local_ambient hi hv,?_⟩
    rw [← emb_add,hev,emb_add]
    unfold aL a
    rw [← cp_emb]

theorem no6_B (odd : Bool) (n : Nat) (f : Nat → T) : cp 6 ∉ pairs ga (B odd n f) := by
  intro h
  obtain ⟨p,hp,q,hq,he⟩ := mem_pairs.mp h
  rcases mem_B.mp hp with ⟨x,hx,rfl⟩ | ⟨i,hi,u,hu,rfl⟩
  · rcases mem_B.mp hq with ⟨y,hy,rfl⟩ | ⟨j,hj,v,hv,rfl⟩
    · have hxy : x+y=6 := congrArg Prod.fst he
      apply core_no6 odd
      apply mem_pairs.mpr
      refine ⟨lp x,List.mem_map.mpr ⟨x,hx,rfl⟩,lp y,List.mem_map.mpr ⟨y,hy,rfl⟩,?_⟩
      simp [la,lp,hxy]
    · have h0 := congrArg (fun z : GPoint => z.2 j) he
      apply row_ne0 hv
      rcases v with ⟨x,y,z⟩
      simp [ga,cp,zeroV,emb] at h0
      exact Prod.ext h0.1 h0.2
  · rcases mem_B.mp hq with ⟨y,hy,rfl⟩ | ⟨j,hj,v,hv,rfl⟩
    · have h0 := congrArg (fun z : GPoint => z.2 i) he
      apply row_ne0 hu
      rcases u with ⟨x,y,z⟩
      simp [ga,cp,zeroV,emb] at h0
      exact Prod.ext h0.1 h0.2
    · by_cases hij : i=j
      · subst j
        apply block_no6 odd (f i)
        apply mem_pairs.mpr
        refine ⟨u,List.mem_append_right _ hu,v,List.mem_append_right _ hv,?_⟩
        apply emb_inj (i:=i)
        rw [emb_add,← cp_emb]; exact he
      · have h0 := congrArg (fun z : GPoint => z.2 i) he
        apply row_ne0 hu
        rcases u with ⟨x,y,z⟩
        simp [ga,cp,zeroV,emb,hij] at h0
        exact Prod.ext h0.1 h0.2

theorem a_not_B (odd : Bool) (n : Nat) (f : Nat → T) : a ∉ B odd n f := by
  intro h
  apply no6_B odd n f
  exact mem_pairs.mpr ⟨a,h,a,h,(cp_add 3 3).symm⟩

theorem zero_in_sum_B (odd : Bool) (n : Nat) (f : Nat → T) : cp 0 ∈ pairs ga (B odd n f) := by
  have h : (-7 : Int) ∈ C odd := by cases odd <;> decide
  have hp := mem_core_ambient (n:=n) (f:=f) h
  exact mem_pairs.mpr ⟨cp (-7),hp,gn (cp (-7)),mem_neg_B hp,add_neg _⟩

theorem sum_B_neg {odd n f p} (hp : p ∈ pairs ga (B odd n f)) : gn p ∈ pairs ga (B odd n f) := by
  obtain ⟨u,hu,v,hv,rfl⟩ := mem_pairs.mp hp
  exact mem_pairs.mpr ⟨gn u,mem_neg_B hu,gn v,mem_neg_B hv,(gn_add u v).symm⟩

def A (odd : Bool) (n : Nat) (f : Nat → T) : List GPoint := a :: B odd n f

theorem sum_A_exact (odd : Bool) (n : Nat) (f : Nat → T) (p : GPoint) :
    p ∈ pairs ga (A odd n f) ↔ p ∈ cp 6 :: pairs ga (B odd n f) := by
  constructor
  · intro hp
    obtain ⟨u,hu,v,hv,rfl⟩ := mem_pairs.mp hp
    rcases List.mem_cons.mp hu with rfl|hu <;> rcases List.mem_cons.mp hv with rfl|hv
    · exact List.mem_cons.mpr (Or.inl (cp_add 3 3).symm)
    · exact List.mem_cons.mpr (Or.inr (mem_sum_B hv))
    · rw [ga_comm]; exact List.mem_cons.mpr (Or.inr (mem_sum_B hu))
    · exact List.mem_cons.mpr (Or.inr (mem_pairs.mpr ⟨u,hu,v,hv,rfl⟩))
  · intro hp
    rcases List.mem_cons.mp hp with rfl | hp
    · exact mem_pairs.mpr ⟨a,by simp [A],a,by simp [A],(cp_add 3 3).symm⟩
    · obtain ⟨u,hu,v,hv,rfl⟩ := mem_pairs.mp hp
      exact mem_pairs.mpr ⟨u,List.mem_cons_of_mem _ hu,v,List.mem_cons_of_mem _ hv,rfl⟩

theorem diff_A_exact (odd : Bool) (n : Nat) (f : Nat → T) (p : GPoint) :
    p ∈ pairs gs (A odd n f) ↔ p ∈ pairs ga (B odd n f) := by
  constructor
  · intro hp
    obtain ⟨u,hu,v,hv,rfl⟩ := mem_pairs.mp hp
    rcases List.mem_cons.mp hu with rfl|hu <;> rcases List.mem_cons.mp hv with rfl|hv
    · change ga a (gn a) ∈ _; rw [add_neg]; exact zero_in_sum_B odd n f
    · exact mem_sum_B (mem_neg_B hv)
    · have h := sum_B_neg (mem_sum_B (mem_neg_B hu))
      rw [gn_add,gn_invol,ga_comm] at h
      exact h
    · exact mem_pairs.mpr ⟨u,hu,gn v,mem_neg_B hv,rfl⟩
  · intro hp
    obtain ⟨u,hu,v,hv,rfl⟩ := mem_pairs.mp hp
    refine mem_pairs.mpr ⟨u,List.mem_cons_of_mem _ hu,gn v,List.mem_cons_of_mem _ (mem_neg_B hv),?_⟩
    simp [gs,gn_invol]

-- Finite-set cardinality ignores repetitions. This generic list construction
-- follows the cardinality infrastructure in Nathanson137.lean.
noncomputable def uniq (l : List α) : List α := by
  classical
  exact match l with
  | [] => []
  | x :: r => if x ∈ uniq r then uniq r else x :: uniq r

theorem mem_uniq {x : α} {l : List α} : x ∈ uniq l ↔ x ∈ l := by
  classical
  induction l generalizing x with
  | nil => simp [uniq]
  | cons y l ih =>
    simp only [uniq]
    split <;> rename_i h
    · have h' : y ∈ l := ih.mp h
      rw [ih,List.mem_cons]
      constructor
      · exact Or.inr
      · rintro (rfl | h'') <;> assumption
    · simp [ih]
theorem nodup_uniq (l : List α) : (uniq l).Nodup := by
  classical
  induction l with
  | nil => simp [uniq]
  | cons a l ih =>
    simp only [uniq]
    split <;> rename_i h
    · exact ih
    · exact List.nodup_cons.mpr ⟨h,ih⟩
noncomputable def card (l : List α) : Nat := (uniq l).length

theorem card_eq_length {l r : List α} (hr : r.Nodup) (h : ∀ a, a ∈ l ↔ a ∈ r) : card l = r.length := by
  apply Nat.le_antisymm
  · apply (nodup_uniq l).length_le_of_subset
    intro a ha; exact (h a).mp (mem_uniq.mp ha)
  · apply hr.length_le_of_subset
    intro a ha; exact mem_uniq.mpr ((h a).mpr ha)

theorem card_congr {l r : List α} (h : ∀ a, a ∈ l ↔ a ∈ r) : card l = card r :=
  card_eq_length (nodup_uniq r) (fun a => (h a).trans mem_uniq.symm)

theorem card_nodup {l : List α} (h : l.Nodup) : card l = l.length :=
  card_eq_length h (fun _ => Iff.rfl)

theorem card_cons_new {l : List α} {x : α} (hx : x ∉ l) : card (x::l) = card l + 1 := by
  have hn : (x::uniq l).Nodup := List.nodup_cons.mpr ⟨fun h => hx (mem_uniq.mp h),nodup_uniq l⟩
  rw [card_eq_length hn (fun a => by simp only [List.mem_cons,mem_uniq]),List.length_cons]; rfl

theorem excess_one (odd : Bool) (n : Nat) (f : Nat → T) :
    card (pairs ga (A odd n f)) = card (pairs gs (A odd n f)) + 1 := by
  rw [card_congr (sum_A_exact odd n f),card_congr (diff_A_exact odd n f),card_cons_new (no6_B odd n f)]

-- Cardinality of the disjoint rows and core.
theorem nodup_map_on {l : List α} {f : α → β} (hl : l.Nodup)
    (hf : ∀ a ∈ l, ∀ b ∈ l, f a = f b → a = b) : (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.nodup_cons] at hl
    simp only [List.map_cons,List.nodup_cons]
    constructor
    · intro h
      rcases List.mem_map.mp h with ⟨b,hb,he⟩
      have hab := hf b (List.mem_cons_of_mem _ hb) a (by simp) he
      exact hl.1 (hab ▸ hb)
    · exact ih hl.2 (fun a ha b hb => hf a (List.mem_cons_of_mem _ ha) b (List.mem_cons_of_mem _ hb))

theorem nodup_B (odd : Bool) (n : Nat) (f : Nat → T) : (B odd n f).Nodup := by
  apply List.nodup_append.mpr
  refine ⟨nodup_map_on (core_nodup odd) (fun _ _ _ _ h => congrArg Prod.fst h),?_,?_⟩
  · unfold List.Nodup
    rw [List.pairwise_flatMap]
    constructor
    · intro i hi
      exact nodup_map_on (row_nodup (f i)) (fun _ _ _ _ he => emb_inj he)
    · apply List.Pairwise.imp _ List.nodup_range
      intro i j hij p hp q hq he
      obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hp
      obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hq
      have h := congrArg (fun z : GPoint => z.2 i) he
      exact row_ne0 hu (by simpa [emb,hij] using h)
  · intro p hp q hq he
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hp
    obtain ⟨i,hi,hq⟩ := List.mem_flatMap.mp hq
    obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hq
    have h := congrArg (fun z : GPoint => z.2 i) he
    exact row_ne0 hu (by simpa [cp,zeroV,emb] using h.symm)

theorem card_A (odd : Bool) (n : Nat) (f : Nat → T) :
    card (A odd n f) = coreSize odd + ((List.range n).map (fun i => size (f i))).sum + 1 := by
  unfold A
  rw [card_nodup (List.nodup_cons.mpr ⟨a_not_B odd n f,nodup_B odd n f⟩ : (a :: B odd n f).Nodup)]
  simp [B,List.length_flatMap,core_length,row_length]

-- Each row contains an exact coordinate basis vector. The triangular
-- templates contain both, and the axis templates use only the first.
def tri : T → Bool
  | .tri0 | .tri1 | .tri2 => true
  | .axis3 | .axis4 => false

theorem first_axis (t : T) : (0,1,0) ∈ row t := by cases t <;> decide
theorem second_axis (t : T) (ht : tri t = true) : (0,0,1) ∈ row t := by
  cases t <;> simp [tri] at ht <;> decide

theorem axis_no_second (t : T) (ht : tri t = false) :
    (row t).all (fun p => decide (p.2.2 = 0)) = true := by
  cases t <;> simp [tri] at ht <;> decide

theorem basis_first (odd : Bool) (n : Nat) (f : Nat → T) (i : Nat) (hi : i<n) :
    emb i (0,1,0) ∈ A odd n f :=
  List.mem_cons_of_mem _ (mem_row_ambient hi (first_axis (f i)))

theorem basis_second (odd : Bool) (n : Nat) (f : Nat → T) (i : Nat) (hi : i<n)
    (ht : tri (f i) = true) : emb i (0,0,1) ∈ A odd n f :=
  List.mem_cons_of_mem _ (mem_row_ambient hi (second_axis (f i) ht))

theorem core_basis (odd : Bool) (n : Nat) (f : Nat → T) :
    cp 7 ∈ A odd n f ∧ cp (-7) ∈ A odd n f := by
  constructor <;> apply List.mem_cons_of_mem <;> apply mem_core_ambient <;> cases odd <;> decide

theorem finite_support {odd n f p} (hp : p ∈ A odd n f) (j : Nat) (hj : n ≤ j) :
    p.2 j = (0,0) := by
  rcases List.mem_cons.mp hp with rfl | hp
  · rfl
  · rcases mem_B.mp hp with ⟨h,hh,rfl⟩ | ⟨i,hi,l,hl,rfl⟩
    · rfl
    · have hji : j ≠ i := by omega
      simp [emb,hji]

theorem unused_second {odd n f p} (hp : p ∈ A odd n f) (j : Nat) (ht : tri (f j) = false) :
    (p.2 j).2 = 0 := by
  rcases List.mem_cons.mp hp with rfl | hp
  · rfl
  · rcases mem_B.mp hp with ⟨h,hh,rfl⟩ | ⟨i,hi,l,hl,rfl⟩
    · rfl
    · by_cases hji : j=i
      · subst i
        have he := of_decide_eq_true (List.all_eq_true.mp (axis_no_second (f j) ht) l hl)
        simpa [emb] using he
      · simp [emb,hji]

-- A first block of any of the five types followed by r ordinary triangular
-- blocks. Their sizes are 10,12,14,6,8, plus 10 per extra triangle.
def first (t : T) (i : Nat) : T := if i=0 then t else .tri0

theorem size_first (t : T) (r : Nat) :
    ((List.range (r+1)).map (fun i => size (first t i))).sum = size t + 10*r := by
  induction r with
  | zero => simp [first]
  | succ r ih =>
    rw [List.range_succ,List.map_append,List.sum_append,ih]
    simp [first,size]
    omega

theorem family_card (odd : Bool) (t : T) (r : Nat) :
    card (A odd (r+1) (first t)) = coreSize odd + 1 + size t + 10*r := by
  rw [card_A,size_first]
  omega

theorem family_excess (odd : Bool) (t : T) (r : Nat) :
    card (pairs ga (A odd (r+1) (first t))) = card (pairs gs (A odd (r+1) (first t))) + 1 :=
  excess_one odd (r+1) (first t)

def blockDim (t : T) : Nat := if tri t then 2 else 1

theorem rank_formula (t : T) (r : Nat) :
    1 + blockDim t + 2*r = 1 + (size t + 10*r) / 5 := by
  cases t <;> simp [blockDim,tri,size] <;> omega

-- Exactly the five even residue classes modulo 10, with least increments
-- 6,8,10,12,14. This covers all even increments at least six.
theorem all_increments (m : Nat) (hm : 6 ≤ m) (he : m % 2 = 0) :
    ∃ t : T, ∃ r : Nat, m = size t + 10*r := by
  have hrem : m % 10 = 0 ∨ m % 10 = 2 ∨ m % 10 = 4 ∨ m % 10 = 6 ∨ m % 10 = 8 := by omega
  rcases hrem with h|h|h|h|h
  · exact ⟨.tri0,m/10-1,by simp [size]; omega⟩
  · exact ⟨.tri1,m/10-1,by simp [size]; omega⟩
  · exact ⟨.tri2,m/10-1,by simp [size]; omega⟩
  · exact ⟨.axis3,m/10,by simp [size]; omega⟩
  · exact ⟨.axis4,m/10,by simp [size]; omega⟩

theorem uniform_family (odd : Bool) (m : Nat) (hm : 6 ≤ m) (he : m % 2 = 0) :
    ∃ t : T, ∃ r : Nat,
      card (A odd (r+1) (first t)) = coreSize odd + 1 + m ∧
      card (pairs ga (A odd (r+1) (first t))) = card (pairs gs (A odd (r+1) (first t))) + 1 ∧
      1 + blockDim t + 2*r = 1 + m/5 := by
  obtain ⟨t,r,hr⟩ := all_increments m hm he
  exact ⟨t,r,by rw [family_card,hr]; omega,family_excess odd t r,by rw [hr]; exact rank_formula t r⟩

#print axioms excess_one
#print axioms card_A
#print axioms basis_first
#print axioms basis_second
#print axioms finite_support
#print axioms unused_second
#print axioms uniform_family

end Block17
