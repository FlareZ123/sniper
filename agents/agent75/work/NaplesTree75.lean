import Std

namespace NaplesTree75
set_option maxHeartbeats 0

-- Source spots are zero-based, streets half-open. The trace is listed in
-- reverse chronological order so its tail is exactly the already parked cars.
abbrev Pair := Nat × Nat

def Occ (xs : List Pair) (q : Nat) : Prop := q ∈ xs.map Prod.snd

def Between (a p q : Nat) : Prop :=
  (p < q ∧ q ≤ a) ∨ (a ≤ q ∧ q < p)

def Better (a q p : Nat) : Prop :=
  (q ≤ a ∧ (a < p ∨ p < q)) ∨ (a < q ∧ a < p ∧ q < p)

-- Literal greedy rule: among eligible free spots, first preference and
-- descending to its budget wall, then ascending above preference.
def Choice (l h : Nat) (xs : List Pair) (a r p : Nat) : Prop :=
  l ≤ p ∧ p < h ∧ a-r ≤ p ∧ ¬ Occ xs p ∧
  ∀ q, l ≤ q → q < h → a-r ≤ q → Better a q p → Occ xs q

def Inside (l h : Nat) (xs : List Pair) : Prop :=
  ∀ z ∈ xs, l ≤ z.1 ∧ z.1 < h ∧ l ≤ z.2 ∧ z.2 < h

def Path : List Pair → Prop
  | [] => True
  | z::xs => ¬ Occ xs z.2 ∧ (∀ q, Between z.1 z.2 q → Occ xs q) ∧ Path xs

def Literal (l h : Nat) : List Pair → List Nat → Prop
  | [], [] => True
  | z::xs, r::rs => Choice l h xs z.1 r z.2 ∧ Literal l h xs rs
  | _, _ => False

def Canon (xs : List Pair) : List Nat := xs.map (fun z => z.1-z.2)

def Below : List Nat → List Nat → Prop
  | [], [] => True
  | a::as, b::bs => a ≤ b ∧ Below as bs
  | _, _ => False

theorem choice_path {l h a r p : Nat} {xs : List Pair}
    (ha : l ≤ a ∧ a < h) (hc : Choice l h xs a r p) :
    ∀ q, Between a p q → Occ xs q := by
  intro q hq
  unfold Between at hq
  have hp := hc.1
  have hh := hc.2.1
  have he := hc.2.2.1
  apply hc.2.2.2.2 q <;> try omega
  unfold Better
  omega

theorem path_choice {l h a p : Nat} {xs : List Pair}
    (ha : l ≤ a ∧ a < h) (hp : l ≤ p ∧ p < h)
    (hf : ¬ Occ xs p) (hpath : ∀ q, Between a p q → Occ xs q) :
    Choice l h xs a (a-p) p := by
  refine ⟨hp.1,hp.2,by omega,hf,?_⟩
  intro q _ _ he hb
  apply hpath q
  unfold Better at hb
  unfold Between
  omega

theorem literal_path_normalizes {l h : Nat} {xs : List Pair} {rs : List Nat}
    (hi : Inside l h xs) (hl : Literal l h xs rs) :
    Path xs ∧ Literal l h xs (Canon xs) ∧ Below (Canon xs) rs := by
  induction xs generalizing rs with
  | nil => cases rs <;> simp_all [Literal,Path,Canon,Below]
  | cons z xs ih =>
    cases rs with
    | nil => simp [Literal] at hl
    | cons r rs =>
      have hz := hi z (by simp)
      have ht : Inside l h xs := fun q hq => hi q (by simp [hq])
      simp only [Literal] at hl
      obtain ⟨hp,hc,hb⟩ := ih ht hl.2
      have hc' := choice_path ⟨hz.1,hz.2.1⟩ hl.1
      refine ⟨⟨hl.1.2.2.2.1,hc',hp⟩,?_,?_⟩
      · exact ⟨path_choice ⟨hz.1,hz.2.1⟩ ⟨hz.2.2.1,hz.2.2.2⟩ hl.1.2.2.2.1 hc', hc⟩
      · have he := hl.1.2.2.1
        change z.1-z.2 ≤ r ∧ Below (Canon xs) rs
        exact ⟨by omega,hb⟩

theorem path_literal {l h : Nat} {xs : List Pair}
    (hi : Inside l h xs) (hp : Path xs) : Literal l h xs (Canon xs) := by
  induction xs with
  | nil => trivial
  | cons z xs ih =>
    have hz := hi z (by simp)
    exact ⟨path_choice ⟨hz.1,hz.2.1⟩ ⟨hz.2.2.1,hz.2.2.2⟩ hp.1 hp.2.1,
      ih (fun q hq => hi q (by simp [hq])) hp.2.2⟩

theorem path_nodup {xs : List Pair} (hp : Path xs) : (xs.map Prod.snd).Nodup := by
  induction xs with
  | nil => simp
  | cons z xs ih =>
    simp only [List.map_cons,List.nodup_cons]
    exact ⟨hp.1,ih hp.2.2⟩

theorem range_mem {l h q : Nat} (hlh : l ≤ h) :
    q ∈ List.range' l (h-l) ↔ l ≤ q ∧ q < h := by
  rw [List.mem_range']
  constructor
  · rintro ⟨i,hi,he⟩; omega
  · intro hq
    exact ⟨q-l,by omega,by omega⟩

theorem budget_cap {xs : List Pair} {a p : Nat}
    (hb : ∀ q, Between a p q → Occ xs q) : a-p ≤ xs.length := by
  have hsub : List.range' (p+1) (a-p) ⊆ xs.map Prod.snd := by
    intro q hq
    obtain ⟨i,hi,he⟩ := List.mem_range'.mp hq
    apply hb q
    unfold Between
    omega
  have hc := (List.nodup_range' (s:=p+1) (n:=a-p)).length_le_of_subset hsub
  simpa using hc

-- Complete literal trace, with genuine integer interval and no duplicate
-- parking positions. Exact coverage is asserted pointwise, not by length alone.
def Cover (l h : Nat) (xs : List Pair) : Prop :=
  ∀ q, Occ xs q ↔ l ≤ q ∧ q < h

theorem cover_length {l h : Nat} {xs : List Pair} (hlh : l ≤ h)
    (hc : Cover l h xs) (hp : Path xs) : xs.length = h-l := by
  have hperm : (xs.map Prod.snd).Perm (List.range' l (h-l)) :=
    (List.perm_ext_iff_of_nodup (path_nodup hp) List.nodup_range').2
      (fun q => (hc q).trans (range_mem hlh).symm)
  simpa using hperm.length_eq

theorem occ_mem {xs : List Pair} {q : Nat} :
    Occ xs q ↔ ∃ z ∈ xs, z.2=q := by
  unfold Occ
  exact List.mem_map

theorem occ_cons {z : Pair} {xs : List Pair} {q : Nat} :
    Occ (z::xs) q ↔ q=z.2 ∨ Occ xs q := by
  simp [Occ]

def Left (p : Nat) (xs : List Pair) := xs.filter (fun z => z.1 < p)
def Right (p : Nat) (xs : List Pair) := xs.filter (fun z => p < z.1)

def Sides (p : Nat) (xs : List Pair) : Prop :=
  ∀ z ∈ xs, (z.1 < p ∧ z.2 < p) ∨ (p < z.1 ∧ p < z.2)

theorem path_barrier {xs : List Pair} {p : Nat}
    (hp : Path xs) (hf : ¬ Occ xs p) : Sides p xs := by
  induction xs with
  | nil => simp [Sides]
  | cons z xs ih =>
    have hne : p ≠ z.2 := fun he => hf (occ_cons.mpr (Or.inl he))
    have hft : ¬ Occ xs p := fun ho => hf (occ_cons.mpr (Or.inr ho))
    have hnb : ¬ Between z.1 z.2 p := fun hb => hft (hp.2.1 p hb)
    have hz : (z.1 < p ∧ z.2 < p) ∨ (p < z.1 ∧ p < z.2) := by
      unfold Between at hnb
      omega
    intro q hq
    simp only [List.mem_cons] at hq
    rcases hq with rfl|hq
    · exact hz
    · exact ih hp.2.2 hft q hq

theorem left_occ {xs : List Pair} {p q : Nat} (hs : Sides p xs) :
    Occ (Left p xs) q ↔ Occ xs q ∧ q<p := by
  constructor
  · intro ho
    obtain ⟨z,hz,he⟩ := occ_mem.mp ho
    have hh := List.mem_filter.mp hz
    have ht := hs z hh.1
    have hlt : z.1 < p := by simpa using hh.2
    exact ⟨occ_mem.mpr ⟨z,hh.1,he⟩,by omega⟩
  · rintro ⟨ho,hq⟩
    obtain ⟨z,hz,he⟩ := occ_mem.mp ho
    have ht := hs z hz
    apply occ_mem.mpr
    refine ⟨z,List.mem_filter.mpr ⟨hz,?_⟩,he⟩
    simp; omega

theorem right_occ {xs : List Pair} {p q : Nat} (hs : Sides p xs) :
    Occ (Right p xs) q ↔ Occ xs q ∧ p<q := by
  constructor
  · intro ho
    obtain ⟨z,hz,he⟩ := occ_mem.mp ho
    have hh := List.mem_filter.mp hz
    have ht := hs z hh.1
    have hlt : p < z.1 := by simpa using hh.2
    exact ⟨occ_mem.mpr ⟨z,hh.1,he⟩,by omega⟩
  · rintro ⟨ho,hq⟩
    obtain ⟨z,hz,he⟩ := occ_mem.mp ho
    have ht := hs z hz
    apply occ_mem.mpr
    refine ⟨z,List.mem_filter.mpr ⟨hz,?_⟩,he⟩
    simp; omega

theorem path_split {xs : List Pair} {p : Nat} (hs : Sides p xs) :
    Path xs ↔ Path (Left p xs) ∧ Path (Right p xs) := by
  induction xs with
  | nil => simp [Path,Left,Right]
  | cons z xs ih =>
    have hst : Sides p xs := fun q hq => hs q (by simp [hq])
    have hi := ih hst
    have hz := hs z (by simp)
    rcases hz with hL|hR
    · have hnot : ¬ p<z.1 := by omega
      simp only [Left,Right,List.filter_cons,hL.1,hnot,decide_true,decide_false,ite_true]
      change (¬ Occ xs z.2 ∧ (∀ q, Between z.1 z.2 q → Occ xs q) ∧ Path xs) ↔
        (¬ Occ (Left p xs) z.2 ∧ (∀ q, Between z.1 z.2 q → Occ (Left p xs) q) ∧ Path (Left p xs)) ∧ Path (Right p xs)
      have hfree : (¬ Occ xs z.2) ↔ ¬ Occ (Left p xs) z.2 := by rw [left_occ hst]; simp [hL.2]
      have hbetween : (∀ q, Between z.1 z.2 q → Occ xs q) ↔
          (∀ q, Between z.1 z.2 q → Occ (Left p xs) q) := by
        constructor
        · intro hb q hq
          apply (left_occ hst).mpr
          refine ⟨hb q hq,?_⟩
          unfold Between at hq; omega
        · intro hb q hq; exact ((left_occ hst).mp (hb q hq)).1
      rw [hfree,hbetween,hi]
      constructor
      · rintro ⟨a,b,c,d⟩; exact ⟨⟨a,b,c⟩,d⟩
      · rintro ⟨⟨a,b,c⟩,d⟩; exact ⟨a,b,c,d⟩
    · have hnot : ¬ z.1<p := by omega
      simp only [Left,Right,List.filter_cons,hR.1,hnot,decide_true,decide_false,ite_true]
      change (¬ Occ xs z.2 ∧ (∀ q, Between z.1 z.2 q → Occ xs q) ∧ Path xs) ↔
        Path (Left p xs) ∧ (¬ Occ (Right p xs) z.2 ∧ (∀ q, Between z.1 z.2 q → Occ (Right p xs) q) ∧ Path (Right p xs))
      have hfree : (¬ Occ xs z.2) ↔ ¬ Occ (Right p xs) z.2 := by rw [right_occ hst]; simp [hR.2]
      have hbetween : (∀ q, Between z.1 z.2 q → Occ xs q) ↔
          (∀ q, Between z.1 z.2 q → Occ (Right p xs) q) := by
        constructor
        · intro hb q hq
          apply (right_occ hst).mpr
          refine ⟨hb q hq,?_⟩
          unfold Between at hq; omega
        · intro hb q hq; exact ((right_occ hst).mp (hb q hq)).1
      rw [hfree,hbetween,hi]
      constructor
      · rintro ⟨a,b,c,d⟩; exact ⟨c,a,b,d⟩
      · rintro ⟨c,a,b,d⟩; exact ⟨a,b,c,d⟩

-- The actual last-hole interval tree. No occurrence is identified by its
-- preference alone: filtering preserves list order and duplicate car entries.
inductive Tree : Nat → Nat → List Pair → Prop where
  | empty (l : Nat) : Tree l l []
  | node {l h : Nat} {z : Pair} {xs : List Pair} :
      l ≤ z.1 → z.1 < h → l ≤ z.2 → z.2 < h → Sides z.2 xs →
      Tree l z.2 (Left z.2 xs) → Tree (z.2+1) h (Right z.2 xs) →
      Tree l h (z::xs)

theorem tree_sound {l h : Nat} {xs : List Pair} (ht : Tree l h xs) :
    l ≤ h ∧ Inside l h xs ∧ Cover l h xs ∧ Path xs := by
  induction ht with
  | empty l =>
    refine ⟨Nat.le_refl _,?_,?_,trivial⟩
    · simp [Inside]
    · intro q; simp [Occ]
  | @node l h z xs hla hah hlp hph hs _ _ ihL ihR =>
    obtain ⟨_,hiL,hcL,hpL⟩ := ihL
    obtain ⟨_,hiR,hcR,hpR⟩ := ihR
    have hpath : Path xs := (path_split hs).mpr ⟨hpL,hpR⟩
    have hfree : ¬ Occ xs z.2 := by
      intro ho
      obtain ⟨q,hq,he⟩ := occ_mem.mp ho
      have hh := hs q hq
      omega
    have hrest : ∀ q, Occ xs q ↔ l≤q ∧ q<h ∧ q≠z.2 := by
      intro q
      by_cases hlt : q<z.2
      · constructor
        · intro ho
          have hb := (hcL q).mp ((left_occ hs).mpr ⟨ho,hlt⟩)
          omega
        · intro hb
          exact ((left_occ hs).mp ((hcL q).mpr (by omega))).1
      · by_cases hgt : z.2<q
        · constructor
          · intro ho
            have hb := (hcR q).mp ((right_occ hs).mpr ⟨ho,hgt⟩)
            omega
          · intro hb
            exact ((right_occ hs).mp ((hcR q).mpr (by omega))).1
        · have he : q=z.2 := by omega
          subst q; simp [hfree]
    refine ⟨by omega,?_,?_,?_⟩
    · intro q hq
      simp only [List.mem_cons] at hq
      rcases hq with rfl|hq
      · exact ⟨hla,hah,hlp,hph⟩
      · rcases hs q hq with hh|hh
        · have hi := hiL q (List.mem_filter.mpr ⟨hq,by simp [hh.1]⟩)
          omega
        · have hi := hiR q (List.mem_filter.mpr ⟨hq,by simp [hh.1]⟩)
          omega
    · intro q
      rw [occ_cons,hrest]
      omega
    · refine ⟨hfree,?_,hpath⟩
      intro q hq
      apply (hrest q).mpr
      unfold Between at hq
      omega

theorem tree_complete {l h : Nat} {xs : List Pair} (hlh : l≤h)
    (hi : Inside l h xs) (hc : Cover l h xs) (hp : Path xs) : Tree l h xs := by
  induction hn : xs.length using Nat.strongRecOn generalizing l h xs with
  | ind n ih =>
    cases xs with
    | nil =>
      have he : l=h := by
        apply Classical.byContradiction
        intro hh
        have hmem := (hc l).mpr ⟨Nat.le_refl _,by omega⟩
        simp [Occ] at hmem
      subst h
      exact Tree.empty l
    | cons z xs =>
      have hz := hi z (by simp)
      have hs := path_barrier hp.2.2 hp.1
      have hsplit := (path_split hs).mp hp.2.2
      have hL : Inside l z.2 (Left z.2 xs) := by
        intro q hq
        have hh := List.mem_filter.mp hq
        have hin := hi q (by simp [hh.1])
        have hside := hs q hh.1
        have hlt : q.1<z.2 := by simpa using hh.2
        omega
      have hR : Inside (z.2+1) h (Right z.2 xs) := by
        intro q hq
        have hh := List.mem_filter.mp hq
        have hin := hi q (by simp [hh.1])
        have hside := hs q hh.1
        have hlt : z.2<q.1 := by simpa using hh.2
        omega
      have hcL : Cover l z.2 (Left z.2 xs) := by
        intro q
        rw [left_occ hs]
        constructor
        · rintro ⟨ho,hq⟩
          have he := (hc q).mp (occ_cons.mpr (Or.inr ho))
          omega
        · intro hq
          have he := occ_cons.mp ((hc q).mpr (by omega))
          rcases he with he|he
          · omega
          · exact ⟨he,hq.2⟩
      have hcR : Cover (z.2+1) h (Right z.2 xs) := by
        intro q
        rw [right_occ hs]
        constructor
        · rintro ⟨ho,hq⟩
          have he := (hc q).mp (occ_cons.mpr (Or.inr ho))
          omega
        · intro hq
          have he := occ_cons.mp ((hc q).mpr (by omega))
          rcases he with he|he
          · omega
          · exact ⟨he,by omega⟩
      apply Tree.node hz.1 hz.2.1 hz.2.2.1 hz.2.2.2 hs
      · apply ih (Left z.2 xs).length (by have := List.length_filter_le (fun q : Pair => q.1<z.2) xs; simp [Left] at *; omega) (by omega) hL hcL hsplit.1 rfl
      · apply ih (Right z.2 xs).length (by have := List.length_filter_le (fun q : Pair => z.2<q.1) xs; simp [Right] at *; omega) (by omega) hR hcR hsplit.2 rfl

-- The exact global equivalence, not a local conditional cancellation check.
theorem interval_tree_iff {l h : Nat} {xs : List Pair} (hlh : l≤h) :
    Tree l h xs ↔ Inside l h xs ∧ Cover l h xs ∧ Literal l h xs (Canon xs) := by
  constructor
  · intro ht
    obtain ⟨_,hi,hc,hp⟩ := tree_sound ht
    exact ⟨hi,hc,path_literal hi hp⟩
  · rintro ⟨hi,hc,hl⟩
    exact tree_complete hlh hi hc (literal_path_normalizes hi hl).1

-- Both children have exactly their geometric interval length; this certifies
-- the numerical admissibility condition at every node of the actual tree.
theorem pivot_counts {l h : Nat} {z : Pair} {xs : List Pair}
    (ht : Tree l h (z::xs)) :
    (Left z.2 xs).length = z.2-l ∧ (Right z.2 xs).length = h-(z.2+1) ∧
    ∀ q ∈ xs, q.1 ≠ z.2 := by
  cases ht with
  | node hla hah hlp hph hs hl hr =>
    have hL := tree_sound hl
    have hR := tree_sound hr
    refine ⟨cover_length hL.1 hL.2.2.1 hL.2.2.2,cover_length hR.1 hR.2.2.1 hR.2.2.2,?_⟩
    intro q hq
    have hh := hs q hq
    omega

-- Prefixes of nested preference filters. Here alpha can be indexed cars, so
-- equal preferences do not identify their arrival labels. This closes the
-- static-car-set bridge rather than treating subproblems as arbitrary lists.
theorem nested_filter_prefix {α : Type} {parent child : α → Bool}
    {xs w : List α} (hp : xs <+: w.filter parent)
    (hc : ∀ a, child a = true → parent a = true) :
    xs.filter child <+: w.filter child := by
  have hf := List.IsPrefix.filter child hp
  rw [List.filter_filter] at hf
  have he : (fun a => child a && parent a) = child := by
    funext a
    cases ha : child a
    · simp
    · simp [hc a ha]
  rw [he] at hf
  exact hf

theorem static_child_first {α : Type} {pref : α → Nat} {xs w : List α}
    {l h a b : Nat} (hlab : l ≤ a ∧ b ≤ h)
    (hp : xs <+: w.filter (fun z => l ≤ pref z && pref z < h))
    (hlen : (xs.filter (fun z => a ≤ pref z && pref z < b)).length = b-a) :
    xs.filter (fun z => a ≤ pref z && pref z < b) =
      (w.filter (fun z => a ≤ pref z && pref z < b)).take (b-a) := by
  have hh := nested_filter_prefix hp (child:=fun z => a ≤ pref z && pref z < b)
    (by intro z hz; simp only [Bool.and_eq_true,decide_eq_true_eq] at hz ⊢; omega)
  have he := List.prefix_iff_eq_take.mp hh
  rwa [hlen] at he

-- A finite interval covered by a legal trace of the right length has no hole.
-- Thus the literal all-cars-success event implies the pointwise Cover used above.
theorem length_cover {l h : Nat} {xs : List Pair} (hlh : l≤h)
    (hi : Inside l h xs) (hp : Path xs) (hn : xs.length=h-l) : Cover l h xs := by
  have hs : xs.map Prod.snd ⊆ List.range' l (h-l) := by
    intro q hq
    obtain ⟨z,hz,rfl⟩ := List.mem_map.mp hq
    exact (range_mem hlh).2 ⟨(hi z hz).2.2.1,(hi z hz).2.2.2⟩
  intro q
  constructor
  · intro hq
    exact (range_mem hlh).1 (hs hq)
  · intro hq
    apply Classical.byContradiction
    intro hnq
    have hr := (range_mem hlh).2 hq
    have hsub : xs.map Prod.snd ⊆ (List.range' l (h-l)).erase q := by
      intro z hz
      exact (List.Nodup.mem_erase_iff List.nodup_range').2
        ⟨fun he => hnq (he ▸ hz), hs hz⟩
    have hb := (path_nodup hp).length_le_of_subset hsub
    rw [List.length_map,List.length_erase_of_mem hr,List.length_range'] at hb
    omega

theorem literal_tree_iff {l h : Nat} {xs : List Pair} (hlh : l≤h) :
    Tree l h xs ↔ Inside l h xs ∧ xs.length=h-l ∧
      ∃ rs, Literal l h xs rs := by
  constructor
  · intro ht
    obtain ⟨_,hi,hc,hp⟩ := tree_sound ht
    exact ⟨hi,cover_length hlh hc hp,Canon xs,path_literal hi hp⟩
  · rintro ⟨hi,hn,rs,hr⟩
    have hp := (literal_path_normalizes hi hr).1
    exact tree_complete hlh hi (length_cover hlh hi hp hn) hp

#print axioms nested_filter_prefix
#print axioms static_child_first
#print axioms length_cover
#print axioms literal_tree_iff
#print axioms choice_path
#print axioms path_choice
#print axioms literal_path_normalizes
#print axioms path_literal
#print axioms path_nodup
#print axioms budget_cap
#print axioms cover_length
#print axioms path_barrier
#print axioms path_split
#print axioms tree_sound
#print axioms tree_complete
#print axioms interval_tree_iff
#print axioms pivot_counts
end NaplesTree75
