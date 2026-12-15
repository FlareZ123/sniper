import Std

/-! Core-only semantic checks for the ordinarization encoding and charging proof.
    Predicates on Nat stand for subsets; cardinalities use duplicate-free lists.
    No finite enumeration of numerical semigroups is assumed. -/
namespace OrdinarizationStructure138

abbrev SetN := Nat → Prop

def Card (P : SetN) (n : Nat) : Prop :=
  ∃ l : List Nat, l.Nodup ∧ l.length = n ∧ ∀ x, x ∈ l ↔ P x

def AddClosed (S : SetN) : Prop := ∀ x y, S x → S y → S (x+y)
def Numerical (S : SetN) : Prop := S 0 ∧ AddClosed S ∧ ∃ c, ∀ n ≥ c, S n
def Genus (S : SetN) (g : Nat) : Prop := Card (fun x => ¬ S x) g
def OrdNum (S : SetN) (g r : Nat) : Prop :=
  Card (fun x => 0 < x ∧ x ≤ g ∧ S x) r

theorem card_mono {P Q : SetN} {p q : Nat} (hp : Card P p) (hq : Card Q q)
    (hsub : ∀ x, P x → Q x) : p ≤ q := by
  obtain ⟨l, hl, hlen, hmem⟩ := hp
  obtain ⟨l', hl', hlen', hmem'⟩ := hq
  rw [← hlen, ← hlen']
  exact hl.length_le_of_subset (fun x hx => (hmem' x).2 (hsub x ((hmem x).1 hx)))

theorem card_unique {P : SetN} {a b : Nat} (ha : Card P a) (hb : Card P b) : a = b :=
  Nat.le_antisymm (card_mono ha hb (fun _ h => h)) (card_mono hb ha (fun _ h => h))

theorem card_congr {P Q : SetN} {n : Nat} (h : ∀ x, P x ↔ Q x) : Card P n ↔ Card Q n := by
  constructor <;> intro hc <;> obtain ⟨l, hn, hl, hm⟩ := hc
  · exact ⟨l, hn, hl, fun x => (hm x).trans (h x)⟩
  · exact ⟨l, hn, hl, fun x => (hm x).trans (h x).symm⟩

theorem card_union {P Q : SetN} {p q : Nat} (hp : Card P p) (hq : Card Q q)
    (hd : ∀ x, P x → Q x → False) : Card (fun x => P x ∨ Q x) (p+q) := by
  obtain ⟨l, hn, hl, hm⟩ := hp
  obtain ⟨l', hn', hl', hm'⟩ := hq
  refine ⟨l ++ l', List.nodup_append.2 ⟨hn, hn', ?_⟩, ?_, ?_⟩
  · intro a ha b hb heq
    subst b
    exact hd a ((hm a).1 ha) ((hm' a).1 hb)
  · simp [hl, hl']
  · intro x
    rw [List.mem_append, hm, hm']

private theorem nodup_map_inj_on {f : Nat → Nat} {l : List Nat} (h : l.Nodup)
    (hi : ∀ x, x ∈ l → ∀ y, y ∈ l → f x = f y → x = y) : (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.map_cons, List.nodup_cons] at h ⊢
    constructor
    · intro hm
      obtain ⟨x, hx, he⟩ := List.mem_map.1 hm
      have := hi x (List.mem_cons_of_mem _ hx) a (by simp) he
      exact h.1 (this ▸ hx)
    · exact ih h.2 (fun x hx y hy => hi x (List.mem_cons_of_mem _ hx) y (List.mem_cons_of_mem _ hy))

theorem card_image {P : SetN} {n : Nat} (hp : Card P n) (f : Nat → Nat)
    (hi : ∀ x, P x → ∀ y, P y → f x = f y → x = y) :
    Card (fun z => ∃ x, P x ∧ f x = z) n := by
  obtain ⟨l, hn, hl, hm⟩ := hp
  refine ⟨l.map f, nodup_map_inj_on hn (fun x hx y hy => hi x ((hm x).1 hx) y ((hm y).1 hy)), ?_, ?_⟩
  · simp [hl]
  · intro z
    simp only [List.mem_map, hm]

private theorem filter_partition_length (l : List Nat) (p : Nat → Bool) :
    (l.filter p).length + (l.filter (fun x => !(p x))).length = l.length := by
  induction l with
  | nil => simp
  | cons a l ih => cases h : p a <;> simp [h] <;> omega

theorem card_partition {P : SetN} {n : Nat} (hp : Card P n) (Q : SetN) :
    ∃ a b, Card (fun x => P x ∧ Q x) a ∧ Card (fun x => P x ∧ ¬ Q x) b ∧ a+b=n := by
  classical
  obtain ⟨l, hn, hl, hm⟩ := hp
  let p : Nat → Bool := fun x => decide (Q x)
  let l1 := l.filter p
  let l2 := l.filter (fun x => !(p x))
  refine ⟨l1.length, l2.length, ⟨l1, List.Nodup.sublist (List.filter_sublist) hn, rfl, ?_⟩,
    ⟨l2, List.Nodup.sublist (List.filter_sublist) hn, rfl, ?_⟩, ?_⟩
  · intro x; simp [l1, p, hm]
  · intro x; simp [l2, p, hm]
  · rw [← hl]; exact filter_partition_length l p

theorem card_pos_interval (g : Nat) : Card (fun x => 0 < x ∧ x ≤ g) g := by
  refine ⟨(List.range g).map (fun x => x+1), nodup_map_inj_on List.nodup_range (by omega), by simp, ?_⟩
  intro x
  simp only [List.mem_map, List.mem_range]
  constructor
  · rintro ⟨y, hy, rfl⟩; omega
  · intro hx; exact ⟨x-1, by omega, by omega⟩

theorem low_complement_card {A : SetN} {g r : Nat} (ha : Card A r)
    (hb : ∀ x, A x → 0 < x ∧ x ≤ g) :
    r ≤ g ∧ Card (fun x => 0 < x ∧ x ≤ g ∧ ¬ A x) (g-r) := by
  obtain ⟨a,b,h1,h2,hs⟩ := card_partition (card_pos_interval g) A
  have h1' : Card A a := (card_congr (fun x => show ((0 < x ∧ x ≤ g) ∧ A x) ↔ A x from
    ⟨fun h => h.2, fun h => ⟨hb x h, h⟩⟩)).1 h1
  have he := card_unique ha h1'
  have hb' : b = g-r := by omega
  constructor
  · omega
  · rw [← hb']; exact (card_congr (fun _ => and_assoc)).1 h2

-- The elementary Frobenius bound, including g=0.
theorem frobenius_bound {S : SetN} {g : Nat} (hs : AddClosed S) (hg : Genus S g)
    {n : Nat} (hn : ¬ S n) : n < 2*g := by
  classical
  obtain ⟨l, hnod, hlen, hm⟩ := hg
  have hcover : List.range (n+1) ⊆ l ++ l.map (fun x => n-x) := by
    intro i hi
    have hin := List.mem_range.1 hi
    rw [List.mem_append, List.mem_map]
    by_cases h : S i
    · right
      have hn' : ¬ S (n-i) := by
        intro h2
        have he : i+(n-i)=n := by omega
        exact hn (he ▸ hs i (n-i) h h2)
      exact ⟨n-i,(hm _).2 hn',by omega⟩
    · left; exact (hm _).2 h
  have hlen2 := List.nodup_range.length_le_of_subset hcover
  simp only [List.length_range, List.length_append, List.length_map, hlen] at hlen2
  omega

-- Offset encoding: A are positive non-gaps at most g, B are gaps g+z.
def Bounds (g : Nat) (A B : SetN) : Prop :=
  (∀ x, A x → 0 < x ∧ x ≤ g) ∧ (∀ z, B z → 0 < z ∧ z < g)
def Valid (g : Nat) (A B : SetN) : Prop :=
  (∀ x y, A x → A y → x+y ≤ g → A (x+y)) ∧
  (∀ x y, A x → A y → g < x+y → ¬ B (x+y-g)) ∧
  (∀ x z, A x → B z → x < z → B (z-x))
def Decode (g : Nat) (A B : SetN) : SetN :=
  fun n => n=0 ∨ (0 < n ∧ n ≤ g ∧ A n) ∨ (g < n ∧ ¬ B (n-g))

theorem decode_low {g : Nat} {A B : SetN} {n : Nat} (hn : 0 < n ∧ n ≤ g) :
    Decode g A B n ↔ A n := by
  simp [Decode, Nat.ne_of_gt hn.1, hn.1, hn.2, Nat.not_lt_of_ge hn.2]

theorem decode_high {g : Nat} {A B : SetN} {n : Nat} (hn : g < n) :
    Decode g A B n ↔ ¬ B (n-g) := by
  have hn0 : n ≠ 0 := by omega
  simp [Decode, hn0, hn, Nat.not_le_of_lt hn]

theorem decode_closed_iff {g : Nat} {A B : SetN} (hb : Bounds g A B) :
    AddClosed (Decode g A B) ↔ Valid g A B := by
  classical
  constructor
  · intro hs
    refine ⟨?_,?_,?_⟩
    · intro x y hx hy hxy
      have hx' := hb.1 x hx; have hy' := hb.1 y hy
      exact (decode_low ⟨by omega,hxy⟩).1 (hs x y ((decode_low hx').2 hx) ((decode_low hy').2 hy))
    · intro x y hx hy hxy
      exact (decode_high hxy).1 (hs x y ((decode_low (hb.1 x hx)).2 hx) ((decode_low (hb.1 y hy)).2 hy))
    · intro x z hx hz hxz
      apply Classical.byContradiction
      intro h
      have hy : g < g+(z-x) := by omega
      have hy' : Decode g A B (g+(z-x)) := (decode_high hy).2 (by simpa using h)
      have hs' := hs x (g+(z-x)) ((decode_low (hb.1 x hx)).2 hx) hy'
      have he : x+(g+(z-x))=g+z := by omega
      rw [he] at hs'
      have hz' := (hb.2 z hz).1
      exact ((decode_high (show g<g+z by omega)).1 hs') (by simpa using hz)
  · intro hv x y hx hy
    by_cases hx0 : x=0
    · simpa [hx0] using hy
    by_cases hy0 : y=0
    · simpa [hy0] using hx
    by_cases hxl : x≤g <;> by_cases hyl : y≤g
    · have hxa := (decode_low ⟨by omega,hxl⟩).1 hx
      have hya := (decode_low ⟨by omega,hyl⟩).1 hy
      by_cases hxy : x+y≤g
      · exact (decode_low ⟨by omega,hxy⟩).2 (hv.1 x y hxa hya hxy)
      · exact (decode_high (by omega)).2 (hv.2.1 x y hxa hya (by omega))
    · apply (decode_high (by omega)).2
      intro hgap
      have hxa := (decode_low ⟨by omega,hxl⟩).1 hx
      have hz := hv.2.2 x (x+y-g) hxa hgap (by omega)
      have he : x+y-g-x=y-g := by omega
      rw [he] at hz
      exact ((decode_high (by omega)).1 hy) hz
    · apply (decode_high (by omega)).2
      intro hgap
      have hya := (decode_low ⟨by omega,hyl⟩).1 hy
      have hz := hv.2.2 y (x+y-g) hya hgap (by omega)
      have he : x+y-g-y=x-g := by omega
      rw [he] at hz
      exact ((decode_high (by omega)).1 hx) hz
    · apply (decode_high (by omega)).2
      intro hgap
      have := hb.2 (x+y-g) hgap
      omega

theorem decode_numerical {g : Nat} {A B : SetN} (hb : Bounds g A B) (hv : Valid g A B) :
    Numerical (Decode g A B) := by
  refine ⟨Or.inl rfl,(decode_closed_iff hb).2 hv,2*g,?_⟩
  intro n hn
  by_cases h0 : n=0
  · exact Or.inl h0
  apply (decode_high (by omega)).2
  intro h; have := hb.2 _ h; omega

theorem decode_genus_ord {g r : Nat} {A B : SetN} (hb : Bounds g A B)
    (ha : Card A r) (hc : Card B r) :
    Genus (Decode g A B) g ∧ OrdNum (Decode g A B) g r := by
  classical
  obtain ⟨hr, hlow⟩ := low_complement_card ha hb.1
  have hhigh := card_image hc (fun z => g+z) (by omega)
  have hdis : ∀ x, (0<x ∧ x≤g ∧ ¬ A x) → (∃ z, B z ∧ g+z=x) → False := by
    rintro x hx ⟨z,hz,he⟩; have := hb.2 z hz; omega
  have hu := card_union hlow hhigh hdis
  have hsum : g-r+r=g := by omega
  rw [hsum] at hu
  constructor
  · apply (card_congr (P := fun x => (0<x ∧ x≤g ∧ ¬ A x) ∨ ∃ z, B z ∧ g+z=x) (Q := fun x => ¬ Decode g A B x) ?_).1 hu
    intro x
    by_cases h0 : x=0
    · subst x
      constructor
      · rintro (⟨h0,_,_⟩ | ⟨z,hz,he⟩)
        · exact False.elim (Nat.lt_irrefl 0 h0)
        · exact False.elim (by have hz0 := hb.2 z hz; omega)
      · intro h; exact False.elim (h (Or.inl rfl))
    by_cases hl : x≤g
    · rw [decode_low ⟨by omega,hl⟩]
      constructor
      · rintro (⟨_,_,h⟩ | ⟨z,hz,he⟩)
        · exact h
        · have := hb.2 z hz; omega
      · intro h; exact Or.inl ⟨by omega,hl,h⟩
    · rw [decode_high (by omega), Classical.not_not]
      constructor
      · rintro (⟨_,h,_⟩ | ⟨z,hz,he⟩)
        · omega
        · have he' : x-g=z := by omega
          rw [he']; exact hz
      · intro h; exact Or.inr ⟨x-g,h,by omega⟩
  · apply (card_congr (P := A) (Q := fun x => 0<x ∧ x≤g ∧ Decode g A B x) ?_).1 ha
    intro x
    constructor
    · intro h; exact ⟨(hb.1 x h).1,(hb.1 x h).2,(decode_low (hb.1 x h)).2 h⟩
    · rintro ⟨h0,hl,h⟩; exact (decode_low ⟨h0,hl⟩).1 h

-- Conversely, every numerical semigroup of genus g and ordinarization r
-- is recovered by the same two predicates, with both cardinalities r.
def Low (S : SetN) (g : Nat) : SetN := fun x => 0<x ∧ x≤g ∧ S x
def High (S : SetN) (g : Nat) : SetN := fun z => 0<z ∧ ¬ S (g+z)

theorem encode_decode {S : SetN} {g : Nat} (h0 : S 0) :
    ∀ x, Decode g (Low S g) (High S g) x ↔ S x := by
  classical
  intro x
  by_cases hx : x=0
  · subst x; simp [Decode,h0]
  by_cases hl : x≤g
  · rw [decode_low ⟨by omega,hl⟩]
    simp [Low,show 0<x by omega,hl]
  · rw [decode_high (by omega)]
    have he : g+(x-g)=x := by omega
    simp [High,show 0<x-g by omega,he]

theorem encode_complete {S : SetN} {g r : Nat} (hs : Numerical S)
    (hg : Genus S g) (hr : OrdNum S g r) :
    Bounds g (Low S g) (High S g) ∧ Valid g (Low S g) (High S g) ∧
      Card (Low S g) r ∧ Card (High S g) r := by
  classical
  have hb : Bounds g (Low S g) (High S g) := by
    constructor
    · intro x hx; exact ⟨hx.1,hx.2.1⟩
    · intro z hz
      have := frobenius_bound hs.2.1 hg hz.2
      exact ⟨hz.1,by omega⟩
  refine ⟨hb,(decode_closed_iff hb).1 ?_,hr,?_⟩
  · intro x y hx hy
    exact (encode_decode hs.1 _).2 (hs.2.1 x y ((encode_decode hs.1 _).1 hx) ((encode_decode hs.1 _).1 hy))
  · obtain ⟨hle, hlow⟩ := low_complement_card hr hb.1
    obtain ⟨a,b,ha,hb',hsum⟩ := card_partition hg (fun x => x≤g)
    have hc : Card (fun x => 0<x ∧ x≤g ∧ ¬ Low S g x) a := by
      apply (card_congr (P := fun x => ¬ S x ∧ x≤g) (Q := fun x => 0<x ∧ x≤g ∧ ¬ Low S g x) ?_).1 ha
      intro x
      constructor
      · rintro ⟨hn,hl⟩
        have h0 : x≠0 := by intro e; subst x; exact hn hs.1
        exact ⟨by omega,hl,fun h => hn h.2.2⟩
      · rintro ⟨h0,hl,hn⟩; exact ⟨fun h => hn ⟨h0,hl,h⟩,hl⟩
    have he := card_unique hlow hc
    have hbcard : b=r := by omega
    rw [hbcard] at hb'
    have hi := card_image hb' (fun x => x-g) (by intro x hx y hy he; have hx' := hx.2; have hy' := hy.2; omega)
    apply (card_congr (P := fun z => ∃ x, (¬ S x ∧ ¬ x≤g) ∧ x-g=z) (Q := High S g) ?_).1 hi
    intro z
    constructor
    · rintro ⟨x,⟨hx,hl⟩,he⟩
      have he' : g+z=x := by omega
      exact ⟨by omega,he' ▸ hx⟩
    · rintro ⟨hz,hn⟩
      exact ⟨g+z,⟨hn,by omega⟩,by omega⟩

-- Removing a nondecomposable positive nongap exactly increases genus.
def Delete (S : SetN) (v : Nat) : SetN := fun x => S x ∧ x≠v

theorem card_singleton (v : Nat) : Card (fun x => x=v) 1 := by
  exact ⟨[v],by simp,by simp,by simp⟩

theorem delete_numerical {S : SetN} {v : Nat} (hs : Numerical S) (hv : 0<v)
    (hirr : ∀ x y, 0<x → 0<y → S x → S y → x+y≠v) : Numerical (Delete S v) := by
  obtain ⟨h0,hadd,c,hc⟩ := hs
  refine ⟨⟨h0,by omega⟩,?_,max c (v+1),?_⟩
  · rintro x y ⟨hx,hxv⟩ ⟨hy,hyv⟩
    refine ⟨hadd x y hx hy,?_⟩
    by_cases h0x : x=0
    · simpa [h0x] using hyv
    by_cases h0y : y=0
    · simpa [h0y] using hxv
    exact hirr x y (by omega) (by omega) hx hy
  · intro n hn
    exact ⟨hc n (Nat.le_trans (Nat.le_max_left _ _) hn),by have := Nat.le_trans (Nat.le_max_right c (v+1)) hn; omega⟩

theorem delete_genus {S : SetN} {v g : Nat} (hg : Genus S g) (hv : S v) :
    Genus (Delete S v) (g+1) := by
  classical
  have hc := card_union hg (card_singleton v) (by intro x hx he; subst x; exact hx hv)
  exact (card_congr (P := fun x => ¬ S x ∨ x=v) (Q := fun x => ¬ Delete S v x)
    (by intro x; by_cases h : S x <;> simp [Delete,h])).1 hc

theorem delete_ord {S : SetN} {g r : Nat} (hr : OrdNum S g r) :
    OrdNum (Delete S (g+1)) (g+1) r := by
  apply (card_congr (P := Low S g) (Q := Low (Delete S (g+1)) (g+1)) ?_).1 hr
  intro x
  simp only [Low,Delete]
  constructor
  · rintro ⟨hp,hl,hx⟩; exact ⟨hp,by omega,hx,by omega⟩
  · rintro ⟨hp,hl,hx,hne⟩; exact ⟨hp,by omega,hx⟩

theorem delete_injective {S T : SetN} {v : Nat} (hs : S v) (ht : T v)
    (h : ∀ x, Delete S v x ↔ Delete T v x) : ∀ x, S x ↔ T x := by
  intro x
  by_cases hx : x=v
  · subst x; simp [hs,ht]
  · simpa [Delete,hx] using h x

theorem good_delete {S : SetN} {g r : Nat} (hs : Numerical S) (hg : Genus S g)
    (hr : OrdNum S g r) (hv : S (g+1))
    (hgood : ∀ x y, Low S g x → Low S g y → x+y≠g+1) :
    Numerical (Delete S (g+1)) ∧ Genus (Delete S (g+1)) (g+1) ∧
    OrdNum (Delete S (g+1)) (g+1) r := by
  refine ⟨delete_numerical hs (by omega) ?_, delete_genus hg hv, delete_ord hr⟩
  intro x y hx hy hsx hsy he
  exact hgood x y ⟨hx,by omega,hsx⟩ ⟨hy,by omega,hsy⟩ he

-- Generic shift: forbidden offsets move by one; the required predecessors do not.
def Shift (P : SetN) : SetN := fun z => ∃ x, P x ∧ z=x+1
def Forbidden (g : Nat) (A : SetN) : SetN :=
  fun z => ∃ x y, A x ∧ A y ∧ x+y=g+z ∧ 0<z
def Pred (A U : SetN) : SetN :=
  fun p => ∃ z x, U z ∧ A x ∧ x<z ∧ p=z-x

theorem shift_card {P : SetN} {k : Nat} (h : Card P k) : Card (Shift P) k :=
  (card_congr (fun z => show (∃ x, P x ∧ x+1=z) ↔ Shift P z from
    ⟨fun ⟨x,hx,he⟩ => ⟨x,hx,he.symm⟩,fun ⟨x,hx,he⟩ => ⟨x,hx,he.symm⟩⟩)).1
    (card_image h (fun x => x+1) (by omega))

theorem shift_forbidden {g : Nat} {A : SetN}
    (hgen : ∀ x y, A x → A y → g<x+y) :
    ∀ z, Forbidden (g+1) (Shift A) z ↔ Shift (Forbidden g A) z := by
  intro z
  constructor
  · rintro ⟨_,_,⟨x,hx,rfl⟩,⟨y,hy,rfl⟩,he,hz⟩
    have hg := hgen x y hx hy
    exact ⟨z-1,⟨x,y,hx,hy,by omega,by omega⟩,by omega⟩
  · rintro ⟨w,⟨x,y,hx,hy,he,hw⟩,rfl⟩
    exact ⟨x+1,y+1,⟨x,hx,rfl⟩,⟨y,hy,rfl⟩,by omega,by omega⟩

theorem shift_pred {A U : SetN} : ∀ p, Pred (Shift A) (Shift U) p ↔ Pred A U p := by
  intro p
  constructor
  · rintro ⟨_,_,⟨z,hz,rfl⟩,⟨x,hx,rfl⟩,hlt,he⟩
    exact ⟨z,x,hz,hx,by omega,by omega⟩
  · rintro ⟨z,x,hz,hx,hlt,he⟩
    exact ⟨z+1,x+1,⟨z,hz,rfl⟩,⟨x,hx,rfl⟩,by omega,by omega⟩

theorem pred_small {A U : SetN} {g a : Nat} (hg : g<2*a)
    (ha : ∀ x, A x → a≤x) (hu : ∀ z, U z → z<g) :
    ∀ p, Pred A U p → 0<p ∧ p≤a := by
  rintro p ⟨z,x,hz,hx,hlt,he⟩
  have := ha x hx; have := hu z hz
  omega

def AllowedLow (g a : Nat) (A : SetN) : SetN :=
  fun z => 0<z ∧ z≤a ∧ ¬ Forbidden g A z

theorem allowed_low_shift {g a M : Nat} {A : SetN}
    (hgen : ∀ x y, A x → A y → g<x+y)
    (h : Card (AllowedLow g a A) M) :
    Card (AllowedLow (g+1) (a+1) (Shift A)) (M+1) := by
  have hu := card_union (shift_card h) (card_singleton 1) (by
    rintro z ⟨x,hx,he⟩ hz; have hp := hx.1; omega)
  apply (card_congr (P := fun z => Shift (AllowedLow g a A) z ∨ z=1)
    (Q := AllowedLow (g+1) (a+1) (Shift A)) ?_).1 hu
  intro z
  rw [AllowedLow,shift_forbidden hgen]
  constructor
  · rintro (⟨x,⟨hp,hl,hf⟩,rfl⟩ | rfl)
    · refine ⟨by omega,by omega,?_⟩
      rintro ⟨w,hw,he⟩
      have hwx : w=x := by omega
      exact hf (hwx ▸ hw)
    · refine ⟨by omega,by omega,?_⟩
      rintro ⟨w,⟨x,y,hx,hy,he,hw⟩,hw'⟩; omega
  · rintro ⟨hp,hl,hf⟩
    by_cases hz : z=1
    · exact Or.inr hz
    · refine Or.inl ⟨z-1,⟨by omega,by omega,?_⟩,by omega⟩
      intro hw; exact hf ⟨z-1,hw,by omega⟩

-- Residue chains of a low set. Adding its minimum is always legal below g.
def LowClosed (g : Nat) (A : SetN) : Prop :=
  ∀ x y, A x → A y → x+y≤g → A (x+y)
def Top (g a : Nat) (x : Nat) : Nat := x+a*((g-x)/a)

theorem chain_step {g a : Nat} {A : SetN} (hc : LowClosed g A) (ha : A a)
    {x : Nat} (hx : A x) (k : Nat) (hk : x+a*k≤g) : A (x+a*k) := by
  induction k with
  | zero => simpa using hx
  | succ k ih =>
    rw [Nat.mul_succ] at hk ⊢
    have h := ih (by omega)
    simpa only [Nat.add_assoc] using hc (x+a*k) a h ha (by omega)

theorem chain_top {g a : Nat} {A : SetN} (hc : LowClosed g A) (ha : A a)
    (hapos : 0<a) {x : Nat} (hx : A x) (hxg : x≤g) :
    A (Top g a x) ∧ Top g a x≤g ∧ g<Top g a x+a ∧ Top g a x%a=x%a := by
  have he := Nat.mod_add_div (g-x) a
  have hr := Nat.mod_lt (g-x) hapos
  unfold Top
  refine ⟨chain_step hc ha hx _ (by omega),by omega,by omega,?_⟩
  exact Nat.add_mul_mod_self_left _ _ _

theorem unique_top {g a x y : Nat} (_ha : 0<a)
    (hx : x≤g ∧ g<x+a) (hy : y≤g ∧ g<y+a) (hr : x%a=y%a) : x=y := by
  have he1 := Nat.mod_add_div x a
  have he2 := Nat.mod_add_div y a
  by_cases hd : x/a=y/a
  · rw [hd] at he1; omega
  by_cases hlt : x/a<y/a
  · have hmul := Nat.mul_le_mul_left a (show x/a+1≤y/a by omega)
    rw [Nat.mul_succ] at hmul
    omega
  · have hmul := Nat.mul_le_mul_left a (show y/a+1≤x/a by omega)
    rw [Nat.mul_succ] at hmul
    omega

-- A bad witness cannot consist of two tops. Equal nonzero residue forces
-- a non-top member in its own nonzero chain, not in an unrelated chain.
theorem bad_has_nontop {g a x y : Nat} (h : 2*a≤g) (hs : x+y=g+1) :
    x+a≤g ∨ y+a≤g := by omega

theorem equal_residue_extra {g a x y : Nat} (_ha : 0<a) (h : 2*a≤g)
    (hs : x+y=g+1) (hr : x%a=y%a) (hn : x%a≠0) :
    ∃ z, (z=x ∨ z=y) ∧ z+a≤g ∧ z%a=x%a ∧ z%a≠0 := by
  rcases bad_has_nontop h hs with hx|hy
  · exact ⟨x,Or.inl rfl,hx,rfl,hn⟩
  · exact ⟨y,Or.inr rfl,hy,hr.symm,by simpa [←hr] using hn⟩

-- A residue with 2*s=b mod a has at most two possible values in [0,a).
theorem doubled_residue_form {a s : Nat} (hs : s<a) :
    (2*s<a ∧ (2*s)%a=2*s) ∨ (a≤2*s ∧ (2*s)%a=2*s-a) := by
  by_cases h : 2*s<a
  · exact Or.inl ⟨h,Nat.mod_eq_of_lt h⟩
  · right
    refine ⟨by omega,?_⟩
    rw [Nat.mod_eq_sub_mod (show a≤2*s by omega),Nat.mod_eq_of_lt (by omega)]

theorem doubled_residue_at_most_two {a b x y z : Nat}
    (hx : x<a) (hy : y<a) (hz : z<a)
    (hxb : (2*x)%a=b) (hyb : (2*y)%a=b) (hzb : (2*z)%a=b) :
    x=y ∨ x=z ∨ y=z := by
  rcases doubled_residue_form hx with ⟨h1,h1'⟩|⟨h1,h1'⟩ <;>
    rcases doubled_residue_form hy with ⟨h2,h2'⟩|⟨h2,h2'⟩ <;>
    rcases doubled_residue_form hz with ⟨h3,h3'⟩|⟨h3,h3'⟩ <;> omega

theorem same_residue_witness {a x y g : Nat} (h : x+y=g+1) (hr : x%a=y%a) :
    (2*(x%a))%a=(g+1)%a := by
  rw [← h,Nat.add_mod,← hr]
  congr 1
  omega

-- The offset model has no spurious objects: both encoding maps are inverses.
theorem decode_encode_low {g : Nat} {A B : SetN} (hb : Bounds g A B) :
    ∀ x, Low (Decode g A B) g x ↔ A x := by
  intro x
  constructor
  · rintro ⟨hp,hl,hx⟩; exact (decode_low ⟨hp,hl⟩).1 hx
  · intro hx; have h := hb.1 x hx
    exact ⟨h.1,h.2,(decode_low h).2 hx⟩

theorem decode_encode_high {g : Nat} {A B : SetN} (hb : Bounds g A B) :
    ∀ z, High (Decode g A B) g z ↔ B z := by
  classical
  intro z
  constructor
  · rintro ⟨hp,hn⟩
    have he := decode_high (g := g) (A := A) (B := B) (n := g+z) (by omega)
    have hn' : ¬¬ B z := by
      intro h; exact hn (he.2 (by simpa using h))
    exact Classical.not_not.1 hn'
  · intro hz
    have hp := (hb.2 z hz).1
    exact ⟨hp,fun hn => ((decode_high (show g<g+z by omega)).1 hn) (by simpa using hz)⟩

-- If the two summands of a witness have residue zero, then a divides g+1.
-- Since g/a=t, this is exactly the exceptional minimum g+1=(t+1)a.
theorem zero_witness_exception {g a x y : Nat} (ha : 0<a)
    (hs : x+y=g+1) (hx : x%a=0) (hy : y%a=0) :
    g+1=(g/a+1)*a := by
  have hz : (g+1)%a=0 := by rw [← hs,Nat.add_mod,hx,hy]; simp
  have he := Nat.mod_add_div (g+1) a
  rw [hz,Nat.zero_add] at he
  have hdiv : g/a+1=(g+1)/a := by
    have h1 := Nat.mod_add_div g a
    have h2 := Nat.mod_lt g ha
    by_cases h : (g+1)/a ≤ g/a
    · have h3 := Nat.mul_le_mul_left a h
      omega
    · by_cases heq : g/a+1=(g+1)/a
      · exact heq
      · have h3 := Nat.mul_le_mul_left a (show g/a+2≤(g+1)/a by omega)
        rw [Nat.mul_add] at h3
        omega
  rw [hdiv,Nat.mul_comm]
  exact he.symm

theorem one_zero_witness_residue {g a x y : Nat} (hs : x+y=g+1) (hx : x%a=0) :
    y%a=(g+1)%a := by rw [← hs,Nat.add_mod,hx,Nat.zero_add,Nat.mod_mod]

theorem residue_sum_unique {a b s t : Nat} (_ha : 0<a) (hb : b<a) (hs : s<a) (ht : t<a)
    (he : (b+s)%a=(b+t)%a) : s=t := by
  have hform : ∀ u<a, (b+u<a ∧ (b+u)%a=b+u) ∨ (a≤b+u ∧ (b+u)%a=b+u-a) := by
    intro u hu
    by_cases h : b+u<a
    · exact Or.inl ⟨h,Nat.mod_eq_of_lt h⟩
    · right; refine ⟨by omega,?_⟩
      rw [Nat.mod_eq_sub_mod (show a≤b+u by omega),Nat.mod_eq_of_lt (by omega)]
  rcases hform s hs with ⟨h1,h1'⟩|⟨h1,h1'⟩ <;>
    rcases hform t ht with ⟨h2,h2'⟩|⟨h2,h2'⟩ <;> omega

-- A generic high-offset set U is extended by a low-offset set C. There is
-- no further closure obstruction beyond forbidden sums and predecessors.
theorem generic_valid_iff {g a : Nat} {A U C : SetN}
    (hb : Bounds g A (fun z => U z ∨ C z))
    (hgen : g<2*a) (hmin : ∀ x, A x → a≤x)
    (hu : ∀ z, U z → a<z) (hc : ∀ z, C z → z≤a) :
    Valid g A (fun z => U z ∨ C z) ↔
    (∀ z, U z → ¬ Forbidden g A z) ∧
    (∀ z, C z → ¬ Forbidden g A z) ∧
    (∀ p, Pred A U p → C p) := by
  constructor
  · intro hv
    refine ⟨?_,?_,?_⟩
    · rintro z hz ⟨x,y,hx,hy,he,hp⟩
      exact hv.2.1 x y hx hy (by omega) (by
        have he' : x+y-g=z := by omega
        change U (x+y-g) ∨ C (x+y-g)
        rw [he']; exact Or.inl hz)
    · rintro z hz ⟨x,y,hx,hy,he,hp⟩
      exact hv.2.1 x y hx hy (by omega) (by
        have he' : x+y-g=z := by omega
        change U (x+y-g) ∨ C (x+y-g)
        rw [he']; exact Or.inr hz)
    · rintro p ⟨z,x,hz,hx,hlt,he⟩
      have hp := hv.2.2 x z hx (Or.inl hz) hlt
      rw [← he] at hp
      rcases hp with h|h
      · have := hu p h
        have := hmin x hx
        have := (hb.2 z (Or.inl hz)).2
        omega
      · exact h
  · rintro ⟨huf,hcf,hpred⟩
    refine ⟨?_,?_,?_⟩
    · intro x y hx hy hs
      have := hmin x hx; have := hmin y hy; omega
    · intro x y hx hy hxy hz
      have hforb : Forbidden g A (x+y-g) := ⟨x,y,hx,hy,by omega,by omega⟩
      rcases hz with h|h
      · exact huf _ h hforb
      · exact hcf _ h hforb
    · intro x z hx hz hlt
      rcases hz with h|h
      · exact Or.inr (hpred _ ⟨z,x,h,hx,hlt,rfl⟩)
      · have := hc z h; have := hmin x hx; omega

#print axioms frobenius_bound
#print axioms decode_closed_iff
#print axioms decode_numerical
#print axioms decode_genus_ord
#print axioms encode_complete
#print axioms encode_decode
#print axioms decode_encode_low
#print axioms decode_encode_high
#print axioms good_delete
#print axioms delete_injective
#print axioms shift_forbidden
#print axioms shift_pred
#print axioms allowed_low_shift
#print axioms chain_top
#print axioms unique_top
#print axioms equal_residue_extra
#print axioms doubled_residue_at_most_two
#print axioms same_residue_witness
#print axioms zero_witness_exception
#print axioms one_zero_witness_residue
#print axioms residue_sum_unique
#print axioms generic_valid_iff

end OrdinarizationStructure138
