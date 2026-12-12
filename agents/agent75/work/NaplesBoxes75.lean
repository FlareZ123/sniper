import Std

namespace NaplesBoxes75
set_option maxHeartbeats 0

-- Literal strategies and preferences, one coordinate per indexed car.
-- Zero-based streets [0,n); strategy coordinate i is capped by i.
abbrev Word (n : Nat) := Fin n → Nat

def LE {n : Nat} (x y : Word n) : Prop := ∀ i, x i ≤ y i
def Valid {n : Nat} (x : Word n) : Prop := ∀ i, x i ≤ i.val
def Pref {n : Nat} (x : Word n) : Prop := ∀ i, x i < n

def Up {n : Nat} (U : Word n → Prop) : Prop :=
  ∀ x y, Valid x → Valid y → LE x y → U x → U y

def MinU {n : Nat} (U : Word n → Prop) (x : Word n) : Prop :=
  Valid x ∧ U x ∧ ∀ y, Valid y → U y → LE y x → y=x

def MaxNot {n : Nat} (U : Word n → Prop) (x : Word n) : Prop :=
  Valid x ∧ ¬ U x ∧ ∀ y, Valid y → ¬ U y → LE x y → y=x

def score {n : Nat} (x : Word n) : Nat := ((List.finRange n).map x).sum

theorem sum_mono {α : Type} {x y : α → Nat} {xs : List α}
    (hle : ∀ i ∈ xs, x i≤y i) : (xs.map x).sum≤(xs.map y).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have h1 := hle a (by simp)
    have h2 := ih (fun i hi => hle i (by simp [hi]))
    simp only [List.map_cons,List.sum_cons]
    omega

theorem sum_strict {α : Type} {x y : α → Nat} {xs : List α}
    (hle : ∀ i ∈ xs, x i≤y i) (h : ∃ i ∈ xs, x i<y i) :
    (xs.map x).sum<(xs.map y).sum := by
  induction xs with
  | nil => simp at h
  | cons a xs ih =>
    have h1 := hle a (by simp)
    have htail : ∀ i ∈ xs, x i≤y i := fun i hi => hle i (by simp [hi])
    obtain ⟨i,hi,hs⟩ := h
    simp only [List.mem_cons] at hi
    simp only [List.map_cons,List.sum_cons]
    rcases hi with rfl|hi
    · have h2 := sum_mono htail
      omega
    · have h2 := ih htail ⟨i,hi,hs⟩
      omega

theorem score_strict {n : Nat} {x y : Word n} (hle : LE x y) (hne : x≠y) :
    score x<score y := by
  unfold score
  apply sum_strict (fun i _ => hle i)
  apply Classical.byContradiction
  intro h
  apply hne
  funext i
  have hno : ¬ x i<y i := fun hs => h ⟨i,List.mem_finRange i,hs⟩
  have he := hle i
  omega

theorem score_bound {n : Nat} {x : Word n} (hx : Valid x) :
    score x≤score (fun i : Fin n => i.val) := sum_mono (fun i _ => hx i)

theorem min_below {n : Nat} {U : Word n → Prop} {x : Word n}
    (hx : Valid x) (hu : U x) : ∃ y, MinU U y ∧ LE y x := by
  suffices hh : ∀ k (z : Word n), score z=k → Valid z → U z → ∃ y, MinU U y ∧ LE y z by
    exact hh (score x) x rfl hx hu
  intro k
  induction k using Nat.strongRecOn with
  | ind k ih =>
    intro z hk hz hzu
    by_cases hm : MinU U z
    · exact ⟨z,hm,fun i => Nat.le_refl _⟩
    · have hsmall : ∃ w, Valid w ∧ U w ∧ LE w z ∧ w≠z := by
        apply Classical.byContradiction
        intro hn
        apply hm
        refine ⟨hz,hzu,?_⟩
        intro w hw hwu hwz
        apply Classical.byContradiction
        intro hne
        exact hn ⟨w,hw,hwu,hwz,hne⟩
      obtain ⟨w,hw,hwu,hwz,hwne⟩ := hsmall
      have hlt : score w<k := hk ▸ score_strict hwz hwne
      obtain ⟨y,hy,hyw⟩ := ih (score w) hlt w rfl hw hwu
      exact ⟨y,hy,fun i => Nat.le_trans (hyw i) (hwz i)⟩

theorem max_above {n : Nat} {U : Word n → Prop} {x : Word n}
    (hx : Valid x) (hu : ¬ U x) : ∃ y, MaxNot U y ∧ LE x y := by
  let cap : Nat := score (fun i : Fin n => i.val)
  suffices hh : ∀ k (z : Word n), cap-score z=k → Valid z → ¬ U z →
      ∃ y, MaxNot U y ∧ LE z y by
    exact hh (cap-score x) x rfl hx hu
  intro k
  induction k using Nat.strongRecOn with
  | ind k ih =>
    intro z hk hz hzu
    by_cases hm : MaxNot U z
    · exact ⟨z,hm,fun i => Nat.le_refl _⟩
    · have hbig : ∃ w, Valid w ∧ ¬ U w ∧ LE z w ∧ w≠z := by
        apply Classical.byContradiction
        intro hn
        apply hm
        refine ⟨hz,hzu,?_⟩
        intro w hw hwu hzw
        apply Classical.byContradiction
        intro hne
        exact hn ⟨w,hw,hwu,hzw,hne⟩
      obtain ⟨w,hw,hwu,hzw,hwne⟩ := hbig
      have h1 := score_strict hzw (Ne.symm hwne)
      have h2 : score w≤cap := score_bound hw
      have hlt : cap-score w<k := by omega
      obtain ⟨y,hy,hwy⟩ := ih (cap-score w) hlt w rfl hw hwu
      exact ⟨y,hy,fun i => Nat.le_trans (hzw i) (hwy i)⟩

-- Checking just both boundary antichains is equivalent to exact equality of
-- upsets on the entire source strategy lattice, including empty/full U.
theorem boundary_iff {n : Nat} {U V : Word n → Prop} (_hu : Up U) (hv : Up V) :
    (∀ x, Valid x → (U x ↔ V x)) ↔
    ((∀ x, MinU U x → V x) ∧ (∀ x, MaxNot U x → ¬ V x)) := by
  constructor
  · intro h
    exact ⟨fun x hx => (h x hx.1).mp hx.2.1,fun x hx hV => hx.2.1 ((h x hx.1).mpr hV)⟩
  · intro h x hx
    constructor
    · intro hU
      obtain ⟨y,hy,hyx⟩ := min_below hx hU
      exact hv y x hy.1 hx hyx (h.1 y hy)
    · intro hV
      apply Classical.byContradiction
      intro hU
      obtain ⟨y,hy,hxy⟩ := max_above hx hU
      exact h.2 y hy (hv x y hx hy.1 hxy hV)

-- Rectangular integer boxes, inclusive endpoints in the zero-based street.
structure Box (n : Nat) where
  lo : Word n
  hi : Word n

def In {n : Nat} (b : Box n) (x : Word n) : Prop :=
  ∀ i, b.lo i≤x i ∧ x i≤b.hi i

def Good {n : Nat} (b : Box n) : Prop :=
  ∀ i, b.lo i≤b.hi i ∧ b.hi i<n

def Compatible {n : Nat} (b c : Box n) : Prop :=
  ∀ i, b.lo i≤c.hi i ∧ c.lo i≤b.hi i

def lower {n : Nat} (bs : List (Box n)) (i : Fin n) : Nat :=
  bs.foldr (fun b t => max (b.lo i) t) 0

def upper {n : Nat} (bs : List (Box n)) (i : Fin n) : Nat :=
  bs.foldr (fun b t => min (b.hi i) t) (n-1)

def meet {n : Nat} (bs : List (Box n)) : Box n := ⟨lower bs,upper bs⟩

theorem lower_spec {n : Nat} (bs : List (Box n)) (i : Fin n) (v : Nat) :
    lower bs i≤v ↔ ∀ b∈bs, b.lo i≤v := by
  induction bs with
  | nil => simp [lower]
  | cons b bs ih =>
    simp only [lower,List.foldr_cons,Nat.max_le,List.mem_cons,forall_eq_or_imp]
    change (b.lo i≤v ∧ lower bs i≤v) ↔ _
    rw [ih]

theorem upper_spec {n : Nat} (bs : List (Box n)) (i : Fin n) (v : Nat) :
    v≤upper bs i ↔ v<n ∧ ∀ b∈bs, v≤b.hi i := by
  induction bs with
  | nil =>
    simp only [upper,List.foldr_nil,List.not_mem_nil,false_implies,implies_true,and_true]
    have hn := i.isLt
    omega
  | cons b bs ih =>
    simp only [upper,List.foldr_cons,Nat.le_min,List.mem_cons,forall_eq_or_imp]
    change (v≤b.hi i ∧ v≤upper bs i) ↔ _
    rw [ih]
    constructor
    · rintro ⟨h1,h2,h3⟩; exact ⟨h2,h1,h3⟩
    · rintro ⟨h1,h2,h3⟩; exact ⟨h2,h1,h3⟩

theorem meet_exact {n : Nat} (bs : List (Box n)) (x : Word n) :
    In (meet bs) x ↔ Pref x ∧ ∀ b∈bs, In b x := by
  constructor
  · intro h
    exact ⟨fun i => ((upper_spec bs i (x i)).mp (h i).2).1,
      fun b hb i => ⟨((lower_spec bs i (x i)).mp (h i).1) b hb,
        ((upper_spec bs i (x i)).mp (h i).2).2 b hb⟩⟩
  · intro h i
    exact ⟨(lower_spec bs i (x i)).mpr (fun b hb => (h.2 b hb i).1),
      (upper_spec bs i (x i)).mpr ⟨h.1 i,fun b hb => (h.2 b hb i).2⟩⟩

theorem box_helly {n : Nat} {bs : List (Box n)}
    (hg : ∀ b∈bs, Good b)
    (hc : ∀ b∈bs, ∀ c∈bs, Compatible b c) : Good (meet bs) := by
  intro i
  have hlow : lower bs i<n := by
    have hb := (lower_spec bs i (n-1)).mpr (fun b h => by
      have hh := hg b h i
      omega)
    have hn := i.isLt
    omega
  have hup : upper bs i<n := by
    exact ((upper_spec bs i (upper bs i)).mp (Nat.le_refl _)).1
  refine ⟨(upper_spec bs i (lower bs i)).mpr ⟨hlow,?_⟩,hup⟩
  intro c hc'
  exact (lower_spec bs i (c.hi i)).mpr (fun b hb => (hc b hb c hc' i).1)

-- Every family of boxes with pairwise compatible intervals has a common
-- integer preference word, even when the family is empty.
theorem helly_iff {n : Nat} {bs : List (Box n)} (hg : ∀ b∈bs, Good b) :
    (∃ x, Pref x ∧ ∀ b∈bs, In b x) ↔
    (∀ b∈bs, ∀ c∈bs, Compatible b c) := by
  constructor
  · rintro ⟨x,_,hx⟩ b hb c hc i
    exact ⟨Nat.le_trans (hx b hb i).1 (hx c hc i).2,
      Nat.le_trans (hx c hc i).1 (hx b hb i).2⟩
  · intro hc
    have hh := box_helly hg hc
    have hx : In (meet bs) (meet bs).lo := fun i => ⟨Nat.le_refl _,(hh i).1⟩
    exact ⟨(meet bs).lo,(meet_exact bs _).mp hx⟩

-- Generic boundary trace parts. Each part is a finite list of disjoint
-- preference boxes. The chosen box list has one box from each part.
def Select {n : Nat} : List (List (Box n)) → List (Box n) → Prop
  | [],[] => True
  | part::parts,b::bs => b∈part ∧ Select parts bs
  | _,_ => False

def Hits {n : Nat} (parts : List (List (Box n))) (x : Word n) : Prop :=
  ∀ part∈parts, ∃ b∈part, In b x

def DisjointPart {n : Nat} (part : List (Box n)) : Prop :=
  ∀ b∈part, ∀ c∈part, ∀ x, In b x → In c x → b=c

theorem select_hits {n : Nat} {parts : List (List (Box n))} {x : Word n} :
    Hits parts x ↔ ∃ bs, Select parts bs ∧ ∀ b∈bs, In b x := by
  induction parts with
  | nil =>
    constructor
    · intro _
      exact ⟨[],trivial,by simp⟩
    · intro _
      simp [Hits]
  | cons p ps ih =>
    constructor
    · intro h
      obtain ⟨b,hb,hbx⟩ := h p (by simp)
      have ht : Hits ps x := fun q hq => h q (by simp [hq])
      obtain ⟨bs,hs,hxs⟩ := ih.mp ht
      exact ⟨b::bs,⟨hb,hs⟩,fun c hc => by
        simp only [List.mem_cons] at hc
        rcases hc with rfl|hc
        · exact hbx
        · exact hxs c hc⟩
    · rintro ⟨bs,hs,hxs⟩
      cases bs with
      | nil => simp [Select] at hs
      | cons b bs =>
        have ht := ih.mpr ⟨bs,hs.2,fun c hc => hxs c (by simp [hc])⟩
        intro q hq
        simp only [List.mem_cons] at hq
        rcases hq with rfl|hq
        · exact ⟨b,hs.1,hxs b (by simp)⟩
        · exact ht q hq

theorem selected_good {n : Nat} {parts : List (List (Box n))} {bs : List (Box n)}
    (hs : Select parts bs) (hg : ∀ part∈parts, ∀ b∈part, Good b) :
    ∀ b∈bs, Good b := by
  induction parts generalizing bs with
  | nil => cases bs <;> simp_all [Select]
  | cons p ps ih =>
    cases bs with
    | nil => simp [Select] at hs
    | cons b bs =>
      intro c hc
      simp only [List.mem_cons] at hc
      rcases hc with rfl|hc
      · exact hg p (by simp) c hs.1
      · exact ih hs.2 (fun q hq => hg q (by simp [hq])) c hc

-- Exact transversal clique theorem, with a genuine common preference.
theorem clique_iff {n : Nat} {parts : List (List (Box n))}
    (hg : ∀ part∈parts, ∀ b∈part, Good b) :
    (∃ x, Pref x ∧ Hits parts x) ↔
    (∃ bs, Select parts bs ∧ ∀ b∈bs, ∀ c∈bs, Compatible b c) := by
  constructor
  · rintro ⟨x,hp,hh⟩
    obtain ⟨bs,hs,hx⟩ := select_hits.mp hh
    exact ⟨bs,hs,(helly_iff (selected_good hs hg)).mp ⟨x,hp,hx⟩⟩
  · rintro ⟨bs,hs,hc⟩
    obtain ⟨x,hp,hx⟩ := (helly_iff (selected_good hs hg)).mpr hc
    exact ⟨x,hp,select_hits.mpr ⟨bs,hs,hx⟩⟩

theorem selection_unique {n : Nat} {parts : List (List (Box n))} {bs cs : List (Box n)}
    {x : Word n} (hb : Select parts bs) (hc : Select parts cs)
    (hbx : ∀ b∈bs, In b x) (hcx : ∀ c∈cs, In c x)
    (hd : ∀ part∈parts, DisjointPart part) : bs=cs := by
  induction parts generalizing bs cs with
  | nil => cases bs <;> cases cs <;> simp_all [Select]
  | cons p ps ih =>
    cases bs with
    | nil => simp [Select] at hb
    | cons b bs =>
      cases cs with
      | nil => simp [Select] at hc
      | cons c cs =>
        have he : b=c := hd p (by simp) b hb.1 c hc.1 x (hbx b (by simp)) (hcx c (by simp))
        have ht : bs=cs := ih hb.2 hc.2 (fun v hv => hbx v (by simp [hv]))
          (fun v hv => hcx v (by simp [hv])) (fun q hq => hd q (by simp [hq]))
        simp [he,ht]

-- Exact boxes for all realizers: any preference in a selected intersection
-- hits all parts, and the same preference cannot occur in another selection.
theorem disjoint_union {n : Nat} {parts : List (List (Box n))} {x : Word n}
    (hd : ∀ part∈parts, DisjointPart part) :
    (Pref x ∧ Hits parts x) ↔ ∃ bs, (Select parts bs ∧ In (meet bs) x) ∧
      ∀ cs, Select parts cs ∧ In (meet cs) x → cs=bs := by
  constructor
  · rintro ⟨hp,hh⟩
    obtain ⟨bs,hs,hbx⟩ := select_hits.mp hh
    refine ⟨bs,⟨hs,(meet_exact bs x).mpr ⟨hp,hbx⟩⟩,?_⟩
    intro cs hc
    exact selection_unique hc.1 hs ((meet_exact cs x).mp hc.2).2 hbx hd
  · rintro ⟨bs,⟨hs,hx⟩,_⟩
    have hh := (meet_exact bs x).mp hx
    exact ⟨hh.1,select_hits.mpr ⟨bs,hs,hh.2⟩⟩

#print axioms score_strict
#print axioms min_below
#print axioms max_above
#print axioms boundary_iff
#print axioms meet_exact
#print axioms box_helly
#print axioms helly_iff
#print axioms select_hits
#print axioms clique_iff
#print axioms selection_unique
#print axioms disjoint_union
end NaplesBoxes75
