import Std

/-! Independent universal reconstruction of the Class 69 high-occurrence fibers.
The literal mesh is represented by open cells of an increasing pair, in
zero-based coordinates.  All counts below range over the full finite domain. -/
namespace Class69
open List
noncomputable section
local instance (p : Prop) : Decidable p := Classical.propDecidable p

abbrev Perm (n : Nat) := Fin n → Fin n

def Invol {n : Nat} (p : Perm n) : Prop := ∀ i, p (p i) = i

theorem invol_inj {n} {p : Perm n} (h : Invol p) : Function.Injective p := by
  intro i j e
  simpa [h i, h j] using congrArg p e

def box {n} (i j x : Fin n) : Nat := if x < i then 0 else if x < j then 1 else 2

def shadeP (x y : Nat) : Prop := (x = 0 ∧ y = 0) ∨ (x = 1 ∧ y = 1) ∨ (x = 1 ∧ y = 2) ∨ (x = 2 ∧ y = 1)
def shadeQ (x y : Nat) : Prop := (x = 0 ∧ y = 2) ∨ (x = 1 ∧ y = 0) ∨ (x = 1 ∧ y = 1) ∨ (x = 2 ∧ y = 1)

def Mesh {n} (shade : Nat → Nat → Prop) (p : Perm n) (i j : Fin n) : Prop :=
  i < j ∧ p i < p j ∧ ∀ x, x ≠ i → x ≠ j → ¬ shade (box i j x) (box (p i) (p j) (p x))

def RecMin {n} (p : Perm n) (i : Fin n) : Prop := ∀ x, x < i → p i < p x

def RecMax {n} (p : Perm n) (i : Fin n) : Prop := ∀ x, x < i → p x < p i

def PRel {n} (p : Perm n) (i j : Fin n) : Prop :=
  i < j ∧ p i < p j ∧ RecMin p i ∧ (∀ x, i < x → x < j → p x < p i) ∧
  ∀ x, p i < p x → p x < p j → x < i

def QRel {n} (p : Perm n) (i j : Fin n) : Prop :=
  i < j ∧ p i < p j ∧ (∀ x, x < i → p x < p j) ∧
  (∀ x, i < x → x < j → p j < p x) ∧ ∀ x, p i < p x → p x < p j → x < i

private theorem fin_trich {n} (a b : Fin n) : a < b ∨ a = b ∨ b < a := by omega
private theorem fin_ne_lt_or_lt {n} {a b : Fin n} (h : a ≠ b) : a < b ∨ b < a := by omega

-- A strict point not on either selected row or column is in precisely one cell.
theorem meshP_iff {n} {p : Perm n} (inj : Function.Injective p) (i j : Fin n) :
    Mesh shadeP p i j ↔ PRel p i j := by
  constructor
  · rintro ⟨hij, hv, hs⟩
    refine ⟨hij, hv, ?_, ?_, ?_⟩
    · intro x hx
      have hxi : x ≠ i := by omega
      have hxj : x ≠ j := by omega
      have hne : p x ≠ p i := fun e => hxi (inj e)
      apply Classical.byContradiction
      intro hn
      have hlt : p x < p i := by omega
      have h := hs x hxi hxj
      simp [box, hx, hlt, shadeP] at h
    · intro x hix hxj
      have hxi : x ≠ i := by omega
      have hxj' : x ≠ j := by omega
      have hne : p x ≠ p i := fun e => hxi (inj e)
      have hn2 : ¬ x < i := by omega
      apply Classical.byContradiction
      intro hn
      have hlt : ¬ p x < p i := hn
      have h := hs x hxi hxj'
      by_cases h2 : p x < p j <;> simp [box, hn2, hxj, hlt, h2, shadeP] at h
    · intro x ha hb
      have hxi : x ≠ i := by intro e; subst x; omega
      have hxj : x ≠ j := by intro e; subst x; omega
      have hn : ¬ p x < p i := by omega
      apply Classical.byContradiction
      intro hx
      have h := hs x hxi hxj
      by_cases h2 : x < j <;> simp [box, hx, h2, hn, hb, shadeP] at h
  · rintro ⟨hij, hv, hr, hm, hb⟩
    refine ⟨hij, hv, ?_⟩
    intro x hxi hxj
    have hn1 : p x ≠ p i := fun e => hxi (inj e)
    have hn2 : p x ≠ p j := fun e => hxj (inj e)
    by_cases h0 : x < i
    · have h := hr x h0
      have hn : ¬ p x < p i := by omega
      by_cases h2 : p x < p j <;> simp [box, h0, hn, h2, shadeP]
    · by_cases h1 : x < j
      · have hix : i < x := by omega
        have h := hm x hix h1
        simp [box, h0, h1, h, shadeP]
      · by_cases h2 : p x < p i
        · simp [box, h0, h1, h2, shadeP]
        · by_cases h3 : p x < p j
          · have hh : p i < p x := by omega
            exact (h0 (hb x hh h3)).elim
          · simp [box, h0, h1, h2, h3, shadeP]

theorem meshQ_iff {n} {p : Perm n} (inj : Function.Injective p) (i j : Fin n) :
    Mesh shadeQ p i j ↔ QRel p i j := by
  constructor
  · rintro ⟨hij, hv, hs⟩
    refine ⟨hij, hv, ?_, ?_, ?_⟩
    · intro x hx
      have hxi : x ≠ i := by omega
      have hxj : x ≠ j := by omega
      have hne : p x ≠ p j := fun e => hxj (inj e)
      apply Classical.byContradiction
      intro hn
      have hn2 : ¬ p x < p i := by omega
      have h := hs x hxi hxj
      simp [box, hx, hn, hn2, shadeQ] at h
    · intro x hix hxj
      have hxi : x ≠ i := by omega
      have hxj' : x ≠ j := by omega
      have hn2 : ¬ x < i := by omega
      have hne : p x ≠ p j := fun e => hxj' (inj e)
      apply Classical.byContradiction
      intro hn
      have hlt : p x < p j := by omega
      have h := hs x hxi hxj'
      by_cases h2 : p x < p i <;> simp [box, hn2, hxj, h2, hlt, shadeQ] at h
    · intro x ha hb
      have hxi : x ≠ i := by intro e; subst x; omega
      have hxj : x ≠ j := by intro e; subst x; omega
      have hn : ¬ p x < p i := by omega
      apply Classical.byContradiction
      intro hx
      have h := hs x hxi hxj
      by_cases h2 : x < j <;> simp [box, hx, h2, hn, hb, shadeQ] at h
  · rintro ⟨hij, hv, hr, hm, hb⟩
    refine ⟨hij, hv, ?_⟩
    intro x hxi hxj
    have hn1 : p x ≠ p i := fun e => hxi (inj e)
    have hn2 : p x ≠ p j := fun e => hxj (inj e)
    by_cases h0 : x < i
    · have h := hr x h0
      by_cases h2 : p x < p i <;> simp [box, h0, h, h2, shadeQ]
    · by_cases h1 : x < j
      · have hix : i < x := by omega
        have h := hm x hix h1
        have h2 : ¬ p x < p i := by omega
        have h3 : ¬ p x < p j := by omega
        simp [box, h0, h1, h2, h3, shadeQ]
      · by_cases h2 : p x < p i
        · simp [box, h0, h1, h2, shadeQ]
        · by_cases h3 : p x < p j
          · have hh : p i < p x := by omega
            exact (h0 (hb x hh h3)).elim
          · simp [box, h0, h1, h2, h3, shadeQ]

-- Good P indices are the smaller endpoints. Good Q indices will be shifted
-- to the next record maximum, not merely the larger endpoint.
def GoodP {n} (p : Perm n) (i : Fin n) : Prop := ∃ j, PRel p i j

theorem p_unique {n} {p : Perm n} {i j k : Fin n} (h : PRel p i j) (h' : PRel p i k) : j = k := by
  rcases fin_trich j k with hlt | heq | hgt
  · have := h'.2.2.2.1 j h.1 hlt
    have := h.2.1
    omega
  · exact heq
  · have := h.2.2.2.1 k h'.1 hgt
    have := h'.2.1
    omega

theorem q_unique_next {n} {p : Perm n} {i j k : Fin n}
    (_inj : Function.Injective p) (h : QRel p i j) (h' : QRel p i k) : j = k := by
  -- If two larger endpoints follow i, the first is too small for the second,
  -- or its value lies in the forbidden value interval for the second.
  rcases fin_trich j k with hjk | heq | hkj
  · have hval := h'.2.2.2.1 j h.1 hjk
    have hb := h.2.2.2.2 k h'.2.1 hval
    have := h'.1
    omega
  · exact heq
  · have hval := h.2.2.2.1 k h'.1 hkj
    have hb := h'.2.2.2.2 j h.2.1 hval
    have := h.1
    omega

def GoodQ {n} (p : Perm n) (t : Fin n) : Prop := ∃ i j, i.val + 1 = t.val ∧ QRel p i j

theorem goodP_rec {n} {p : Perm n} {i : Fin n} : GoodP p i → RecMin p i := by
  rintro ⟨j,h⟩; exact h.2.2.1

theorem p_nonrecord_partner {n} {p : Perm n} {i j : Fin n} (h : PRel p i j) : ¬ RecMin p j := by
  intro hr
  have := hr i h.1
  have := h.2.1
  omega

theorem q_next_record {n} {p : Perm n} {i j t : Fin n} (ht : t.val = i.val+1) (h : QRel p i j) : RecMax p t := by
  have hij := h.1
  have hit : i < t := by omega
  have htj : t ≤ j := by omega
  have hval : p j ≤ p t := by
    rcases fin_trich t j with hlt | heq | hgt
    · have := h.2.2.2.1 t hit hlt; omega
    · subst t; omega
    · omega
  intro x hx
  have hxi : x ≤ i := by omega
  rcases fin_trich x i with hlt | heq | hgt
  · have := h.2.2.1 x hlt; omega
  · subst x; have := h.2.1; omega
  · omega

theorem goodQ_rec {n} {p : Perm n} {t : Fin n} : GoodQ p t → RecMax p t ∧ 0 < t.val := by
  rintro ⟨i,j,hij,h⟩
  exact ⟨q_next_record (by omega) h, by omega⟩

-- Count all pairs, not just witnesses. Unique-endpoint lemmas ensure the
-- reductions below agree with the literal occurrence statistic.
def count {n} (P : Fin n → Prop) : Nat := (List.finRange n).countP (fun i => decide (P i))

def literalCount {n} (shade : Nat → Nat → Prop) (p : Perm n) : Nat :=
  ((List.finRange n).flatMap (fun i => (List.finRange n).map (fun j => (i,j)))).countP
    (fun z => decide (Mesh shade p z.1 z.2))

def occP {n} (p : Perm n) := count (GoodP p)
def occQ {n} (p : Perm n) := count (GoodQ p)

private def listed {n} (P : Fin n → Prop) : List (Fin n) := (List.finRange n).filter (fun i => decide (P i))
private theorem mem_listed {n} {P : Fin n → Prop} {i : Fin n} : i ∈ listed P ↔ P i := by
  simp [listed, List.mem_finRange]
private theorem nodup_listed {n} (P : Fin n → Prop) : (listed P).Nodup := by
  exact (List.nodup_finRange n).filter _
private theorem count_listed {n} (P : Fin n → Prop) : count P = (listed P).length := by
  exact List.countP_eq_length_filter

private theorem card_by_list {n} (P : Fin n → Prop) (l : List (Fin n)) (hl : l.Nodup)
    (hm : ∀ i, i ∈ l ↔ P i) : count P = l.length := by
  rw [count_listed]
  apply List.Perm.length_eq
  apply (List.perm_ext_iff_of_nodup (nodup_listed P) hl).2
  intro i
  exact mem_listed.trans (hm i).symm

private theorem count_congr {n} {P Q : Fin n → Prop} (h : ∀ i, P i ↔ Q i) : count P = count Q := by
  unfold count
  apply List.countP_congr
  intro i _
  simpa using h i

private theorem count_mono {n} {P Q : Fin n → Prop} (h : ∀ i, P i → Q i) : count P ≤ count Q := by
  unfold count
  apply List.countP_mono_left
  intro i _
  simpa using h i

private theorem count_compl {n} (P : Fin n → Prop) : count P + count (fun i => ¬ P i) = n := by
  unfold count
  have h := List.length_eq_countP_add_countP (fun (i : Fin n) => decide (P i)) (l:=List.finRange n)
  simp only [List.length_finRange] at h
  apply Eq.trans _ h.symm
  congr 1
  apply List.countP_congr
  intro i _
  simp

private theorem count_all {n} (P : Fin n → Prop) (h : ∀ i, P i) : count P = n := by
  unfold count
  rw [List.countP_eq_length.mpr (by intro i _; simpa using h i), List.length_finRange]

private theorem count_zero_iff {n} (P : Fin n → Prop) : count P = 0 ↔ ∀ i, ¬ P i := by
  unfold count
  simp [List.countP_eq_zero, List.mem_finRange]

private theorem count_single {n} (a : Fin n) : count (fun i => i = a) = 1 := by
  apply card_by_list _ [a] (by simp)
  simp

private theorem count_pair {n} {a b : Fin n} (hne : a ≠ b) : count (fun i => i = a ∨ i = b) = 2 := by
  apply card_by_list _ [a,b] (by simp [hne])
  simp

private theorem count_one_elim {n} {P : Fin n → Prop} (h : count P = 1) : ∃ a, ∀ i, P i ↔ i = a := by
  rw [count_listed] at h
  cases he : listed P with
  | nil => simp [he] at h
  | cons a t =>
    rw [he] at h
    have ht : t = [] := by
      apply List.length_eq_zero_iff.mp
      simpa only [List.length_cons, Nat.add_eq_right] using h
    refine ⟨a, ?_⟩
    intro i
    rw [← (mem_listed (P:=P) (i:=i)), he, ht]; simp

private theorem count_two_elim {n} {P : Fin n → Prop} (h : count P = 2) :
    ∃ a b, a ≠ b ∧ ∀ i, P i ↔ i = a ∨ i = b := by
  rw [count_listed] at h
  have hn := nodup_listed P
  cases he : listed P with
  | nil => simp [he] at h
  | cons a t =>
    cases ht : t with
    | nil => simp [he,ht] at h
    | cons b r =>
      rw [he, ht] at h hn
      have hr : r = [] := by
        apply List.length_eq_zero_iff.mp
        simp only [List.length_cons] at h
        omega
      rw [hr] at hn
      refine ⟨a,b,by simpa using hn,?_⟩
      intro i
      rw [← (mem_listed (P:=P) (i:=i)), he, ht, hr]; simp

private theorem count_pos_of_mem {n} {P : Fin n → Prop} {i : Fin n} (h : P i) : 0 < count P := by
  have hl := count_mono (P:=fun j => j = i) (Q:=P) (by intro j e; simpa [e] using h)
  rw [count_single] at hl
  omega

private theorem count_ge_two {n} {P : Fin n → Prop} {i j : Fin n} (hne : i ≠ j) (hi : P i) (hj : P j) : 2 ≤ count P := by
  have hl := count_mono (P:=fun k => k = i ∨ k = j) (Q:=P) (by intro k e; rcases e with e|e <;> subst k <;> assumption)
  rwa [count_pair hne] at hl

private theorem nodup_map_on {α β : Type} {l : List α} (f : α → β) (hn : l.Nodup)
    (hi : ∀ a ∈ l, ∀ b ∈ l, f a = f b → a = b) : (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a t ih =>
    simp only [List.nodup_cons, List.map_cons] at hn ⊢
    refine ⟨?_,ih hn.2 (by intro x hx y hy h; exact hi x (List.mem_cons_of_mem _ hx) y (List.mem_cons_of_mem _ hy) h)⟩
    intro h
    obtain ⟨b,hb,he⟩ := List.mem_map.mp h
    have hab := hi b (List.mem_cons_of_mem _ hb) a (List.mem_cons_self ..) he
    exact hn.1 (hab ▸ hb)

private theorem count_bij {n m} {P : Fin n → Prop} {Q : Fin m → Prop} (f : Fin n → Fin m)
    (hi : ∀ i j, P i → P j → f i = f j → i = j)
    (hs : ∀ y, Q y ↔ ∃ x, P x ∧ f x = y) : count P = count Q := by
  have h := card_by_list Q ((listed P).map f)
    (nodup_map_on f (nodup_listed P) (by intro i him j hjm e; exact hi i j (mem_listed.mp him) (mem_listed.mp hjm) e))
    (by intro y; simp only [List.mem_map, mem_listed]; exact (hs y).symm)
  simpa only [List.length_map, ← count_listed] using h.symm

private theorem count_unique_exists {n} (P : Fin n → Prop) (hu : ∀ i j, P i → P j → i = j) :
    count P = if ∃ i, P i then 1 else 0 := by
  by_cases h : ∃ i, P i
  · obtain ⟨i,hi⟩ := h
    have he : count P = count (fun j => j = i) := count_congr (by intro j; exact ⟨fun hj => hu j i hj hi, fun e => e.symm ▸ hi⟩)
    rw [he, count_single]
    simp [show ∃ j, P j from ⟨i,hi⟩]
  · simp only [h, ↓reduceIte]
    exact (count_zero_iff P).2 (fun i hi => h ⟨i,hi⟩)

private theorem sum_bool {α : Type} (P : α → Prop) (l : List α) :
    (l.map (fun x => if P x then 1 else 0)).sum = l.countP (fun x => decide (P x)) := by
  induction l with
  | nil => simp
  | cons a t ih => by_cases h : P a <;> simp [h,ih,Nat.add_comm]

private theorem count_pairs {n} (R : Fin n → Fin n → Prop)
    (hu : ∀ i j k, R i j → R i k → j = k) :
    ((List.finRange n).flatMap (fun i => (List.finRange n).map (fun j => (i,j)))).countP
      (fun z => decide (R z.1 z.2)) = count (fun i => ∃ j, R i j) := by
  rw [List.countP_flatMap]
  have he : ∀ i : Fin n, ((List.finRange n).map (fun j => (i,j))).countP (fun z => decide (R z.1 z.2)) =
      if ∃ j, R i j then 1 else 0 := by
    intro i
    rw [List.countP_map]
    exact count_unique_exists (R i) (hu i)
  have he' : (fun i : Fin n => (((List.finRange n).map (fun j => (i,j))).countP (fun z => decide (R z.1 z.2)))) =
      (fun i => if ∃ j, R i j then 1 else 0) := funext he
  simp only [Function.comp_def, he']
  unfold count
  have hs := sum_bool (fun i : Fin n => ∃ j, R i j) (List.finRange n)
  rw [← hs]
  congr 1
  apply List.map_congr_left
  intro i _
  by_cases h : ∃ j, R i j <;> simp [h]

theorem literalP_eq {n} {p : Perm n} (h : Invol p) : literalCount shadeP p = occP p := by
  unfold literalCount occP GoodP
  rw [← count_pairs (PRel p) (by intro i j k hj hk; exact p_unique hj hk)]
  apply List.countP_congr
  intro z _
  simpa using meshP_iff (invol_inj h) z.1 z.2

private def next {n} (i : Fin n) : Fin n := if h : i.val + 1 < n then ⟨i.val + 1,h⟩ else i

theorem literalQ_eq {n} {p : Perm n} (h : Invol p) : literalCount shadeQ p = occQ p := by
  unfold literalCount occQ
  have hrel : ((List.finRange n).flatMap (fun i => (List.finRange n).map (fun j => (i,j)))).countP
      (fun z => decide (Mesh shadeQ p z.1 z.2)) =
      ((List.finRange n).flatMap (fun i => (List.finRange n).map (fun j => (i,j)))).countP
      (fun z => decide (QRel p z.1 z.2)) := by
    apply List.countP_congr; intro z _; simpa using meshQ_iff (invol_inj h) z.1 z.2
  rw [hrel, count_pairs (QRel p) (by intro i j k hj hk; exact q_unique_next (invol_inj h) hj hk)]
  apply count_bij (P:=fun i => ∃ j, QRel p i j) (Q:=GoodQ p) next
  · rintro i k ⟨j,hj⟩ ⟨l,hl⟩ he
    have hij := hj.1
    have hkl := hl.1
    have hi : i.val+1<n := by omega
    have hk : k.val+1<n := by omega
    simp [next,hi,hk] at he
    omega
  · intro y
    constructor
    · rintro ⟨i,j,hi,hj⟩
      have hn : i.val+1<n := by omega
      refine ⟨i,⟨j,hj⟩,?_⟩
      apply Fin.ext; simp [next,hi]
    · rintro ⟨i,⟨j,hj⟩,he⟩
      have hij := hj.1
      have hn : i.val+1<n := by omega
      refine ⟨i,j,?_,hj⟩
      rw [← he]; simp [next,hn]

private theorem fin_eq_of_val {n} {a b : Fin n} (h : a.val = b.val) : a = b := Fin.ext h
private theorem count_subset_eq {n} {P Q : Fin n → Prop} (hsub : ∀ i, P i → Q i) (hcard : count P = count Q) :
    ∀ i, P i ↔ Q i := by
  intro i
  refine ⟨hsub i,?_⟩
  intro hi
  apply Classical.byContradiction
  intro hn
  have hn' : (i :: listed P).Nodup := by
    simp only [List.nodup_cons,mem_listed]
    exact ⟨hn,nodup_listed P⟩
  have hs : i :: listed P ⊆ listed Q := by
    intro j hj
    simp only [List.mem_cons,mem_listed] at hj ⊢
    rcases hj with e|hj
    · simpa [e] using hi
    · exact hsub j hj
  have hc := List.Nodup.length_le_of_subset hn' hs
  simp only [List.length_cons,← count_listed] at hc
  omega

private theorem good_count_identity {n} (hn : 1 ≤ n) : occQ (fun i : Fin n => i) = n-1 := by
  have he : ∀ t : Fin n, GoodQ (fun i : Fin n => i) t ↔ 0 < t.val := by
    intro t
    refine ⟨fun h => (goodQ_rec h).2,?_⟩
    intro ht
    let i : Fin n := ⟨t.val-1,by omega⟩
    refine ⟨i,t,by simp [i]; omega,?_⟩
    unfold QRel
    simp only [id_eq]
    have h : i.val+1=t.val := by simp [i]; omega
    refine ⟨by omega,by omega,?_,?_,?_⟩ <;> intro x <;> omega
  unfold occQ
  rw [count_congr he]
  let z : Fin n := ⟨0,by omega⟩
  have hc := count_compl (fun t : Fin n => 0<t.val)
  have he' : count (fun t : Fin n => ¬ 0<t.val) = 1 := by
    rw [← count_single z]
    apply count_congr
    intro t
    rw [Fin.ext_iff]
    change (¬ 0<t.val) ↔ t.val=0
    omega
  omega

private theorem invol_recordmax_identity {n} {p : Perm n} (hp : Invol p) (hr : ∀ i, RecMax p i) :
    p = fun i => i := by
  funext i
  rcases fin_trich i (p i) with hlt | heq | hgt
  · have h := hr (p i) i hlt
    rw [hp i] at h
    omega
  · exact heq.symm
  · have h := hr i (p i) hgt
    rw [hp i] at h
    omega

private def qValue (a i : Nat) : Nat := if i=a then a+1 else if i=a+1 then a else i

private theorem qValue_bound {n a i : Nat} (ha : a+1<n) (hi : i<n) : qValue a i < n := by
  unfold qValue
  split <;> (try omega)
  split <;> omega

def qForm {n : Nat} (a : Nat) (ha : a+1<n) : Perm n :=
  fun i => ⟨qValue a i.val,qValue_bound ha i.isLt⟩

private theorem qForm_val {n a} (ha : a+1<n) (i : Fin n) : (qForm a ha i).val = qValue a i.val := rfl

theorem qForm_invol {n a} (ha : a+1<n) : Invol (qForm a ha) := by
  intro i
  apply Fin.ext
  simp only [qForm_val]
  by_cases h1 : i.val=a
  · simp [qValue,h1,show a+1≠a by omega]
  · by_cases h2 : i.val=a+1
    · simp [qValue,h2,show a+1≠a by omega]
    · simp [qValue,h1,h2]

private theorem qForm_rec {n a} (ha : a+1<n) (t : Fin n) : RecMax (qForm a ha) t ↔ t.val ≠ a+1 := by
  constructor
  · intro h e
    let x : Fin n := ⟨a,by omega⟩
    have hbad := h x (by change a<t.val; omega)
    simp [Fin.lt_def,qForm_val,qValue,x,e] at hbad
    omega
  · intro hn x hx
    simp only [Fin.lt_def,qForm_val]
    have hlt : x.val<t.val := hx
    by_cases hxa : x.val=a <;> by_cases hxb : x.val=a+1 <;>
      by_cases hta : t.val=a <;> simp [qValue,hxa,hxb,hta,hn] <;> omega

private theorem qForm_good {n a} (ha : a+1<n) (t : Fin n) : GoodQ (qForm a ha) t ↔ 0<t.val ∧ t.val≠a+1 := by
  refine ⟨fun h => ⟨(goodQ_rec h).2,(qForm_rec ha t).1 (goodQ_rec h).1⟩,?_⟩
  rintro ⟨ht,hn⟩
  let i : Fin n := ⟨t.val-1,by omega⟩
  let j : Fin n := if h : t.val=a then ⟨a+1,ha⟩ else t
  have hsucc : i.val+1=t.val := by simp [i]; omega
  refine ⟨i,j,hsucc,?_⟩
  unfold QRel
  have htj : j.val = (if t.val=a then a+1 else t.val) := by simp [j]; split <;> rfl
  have hrel : i.val<j.val := by rw [htj]; split <;> omega
  have hjv : (qForm a ha j).val=t.val := by
    rw [qForm_val,htj]
    by_cases hta : t.val=a
    · simp [hta,qValue,show a+1≠a by omega]
    · simp [hta,hn,qValue]
  refine ⟨hrel,?_,?_,?_,?_⟩
  · change (qForm a ha i).val < (qForm a ha j).val
    rw [qForm_val,hjv]
    by_cases hia : i.val=a <;> by_cases hib : i.val=a+1 <;> simp [qValue,hia,hib] <;> omega
  · intro x hx
    change (qForm a ha x).val < (qForm a ha j).val
    rw [qForm_val,hjv]
    have hxi : x.val<i.val := hx
    by_cases hxa : x.val=a <;> by_cases hxb : x.val=a+1 <;> simp [qValue,hxa,hxb] <;> omega
  · intro x hix hxj
    change (qForm a ha j).val < (qForm a ha x).val
    rw [hjv,qForm_val]
    have hix' : i.val<x.val := hix
    have hxj' : x.val<j.val := hxj
    by_cases hta : t.val=a
    · rw [htj,if_pos hta] at hxj'
      by_cases hxa : x.val=a <;> by_cases hxb : x.val=a+1 <;> simp [qValue,hxa,hxb] <;> omega
    · rw [htj,if_neg hta] at hxj'
      omega
  · intro x hx hy
    change (qForm a ha i).val < (qForm a ha x).val at hx
    change (qForm a ha x).val < (qForm a ha j).val at hy
    change x.val<i.val
    rw [qForm_val,qForm_val] at hx
    rw [qForm_val,hjv] at hy
    by_cases hxa : x.val=a <;> by_cases hxb : x.val=a+1 <;>
      by_cases hia : i.val=a <;> by_cases hib : i.val=a+1 <;>
      simp [qValue,hxa,hxb,hia,hib] at hx hy <;> omega

theorem qForm_count {n a} (ha : a+1<n) : occQ (qForm a ha) = n-2 := by
  unfold occQ
  rw [count_congr (qForm_good ha)]
  let z : Fin n := ⟨0,by omega⟩
  let b : Fin n := ⟨a+1,ha⟩
  have hne : z ≠ b := by intro h; have := congrArg Fin.val h; simp [z,b] at this
  have he : count (fun t : Fin n => ¬ (0<t.val ∧ t.val≠a+1)) = 2 := by
    rw [← count_pair hne]
    apply count_congr
    intro t
    simp only [Fin.ext_iff]
    change (¬ (0<t.val ∧ t.val≠a+1)) ↔ t.val=0 ∨ t.val=a+1
    omega
  have hc := count_compl (fun t : Fin n => 0<t.val ∧ t.val≠a+1)
  omega

-- All n-2 Q-occurrence involutions are exactly the adjacent transpositions.
theorem q_classify {n} (hn : 3≤n) {p : Perm n} (hp : Invol p) (hq : occQ p = n-2) :
    ∃ (a : Nat) (ha : a+1<n), p = qForm a ha := by
  have hc := count_compl (GoodQ p)
  have hbad : count (fun t => ¬ GoodQ p t)=2 := by unfold occQ at hq; omega
  obtain ⟨b,c,hbc,hbad⟩ := count_two_elim hbad
  let z : Fin n := ⟨0,by omega⟩
  have hzero : ¬ GoodQ p z := by intro h; have := (goodQ_rec h).2; simp [z] at this
  have hz : z=b ∨ z=c := (hbad z).1 hzero
  have hzr : RecMax p z := by intro x hx; have : x.val<0 := hx; omega
  have hnotall : ¬ ∀ i, RecMax p i := by
    intro hr
    rw [invol_recordmax_identity hp hr,good_count_identity (by omega)] at hq
    omega
  have hsome : ∃ t, ¬ RecMax p t := by
    apply Classical.byContradiction
    intro h
    apply hnotall
    intro i
    apply Classical.byContradiction
    intro hi
    exact h ⟨i,hi⟩
  obtain ⟨d,hd⟩ := hsome
  have hdne : d≠z := by intro e; exact hd (e.symm ▸ hzr)
  have hnr : ∀ t, ¬ RecMax p t ↔ t=d := by
    intro t
    refine ⟨?_,fun e => e.symm ▸ hd⟩
    intro ht
    have htz : t≠z := by intro e; exact ht (e.symm ▸ hzr)
    have h1 := (hbad t).1 (fun h => ht (goodQ_rec h).1)
    have h2 := (hbad d).1 (fun h => hd (goodQ_rec h).1)
    rcases hz with e|e <;> rcases h1 with e1|e1 <;> rcases h2 with e2|e2 <;> subst_vars <;> simp_all
  have hpair : ∀ x, p x≠x → x=d ∨ p x=d := by
    intro x hne
    by_cases hxd : x=d
    · exact Or.inl hxd
    · right
      apply Classical.byContradiction
      intro hpd
      have hx : RecMax p x := by
        apply Classical.byContradiction; intro h; exact hxd ((hnr x).1 h)
      have hy : RecMax p (p x) := by
        apply Classical.byContradiction; intro h; exact hpd ((hnr (p x)).1 h)
      rcases fin_ne_lt_or_lt hne with hlt|hlt
      · have hh := hx (p x) hlt
        rw [hp x] at hh
        omega
      · have hh := hy x hlt
        rw [hp x] at hh
        omega
  have hpd : p d≠d := by
    intro e
    apply hd
    intro x hx
    have hxd : x≠d := by omega
    have hfix : p x=x := by
      apply Classical.byContradiction
      intro h
      rcases hpair x h with he|he
      · exact hxd he
      · have hh := invol_inj hp (he.trans e.symm)
        exact hxd hh
    rw [hfix,e]
    exact hx
  let a := p d
  have had : a≠d := hpd
  have hpa : p a=d := hp d
  have hfix : ∀ x, x≠a → x≠d → p x=x := by
    intro x hxa hxd
    apply Classical.byContradiction
    intro h
    rcases hpair x h with he|he
    · exact hxd he
    · have hh := congrArg p he
      rw [hp x] at hh
      exact hxa hh
  have hadlt : a<d := by
    rcases fin_ne_lt_or_lt had with hlt|hlt
    · exact hlt
    · exfalso
      apply hd
      intro x hx
      have hxa : x≠a := by omega
      have hxd : x≠d := by omega
      rw [hfix x hxa hxd]
      exact (by omega : x<a)
  have hadj : a.val+1=d.val := by
    by_cases h : a.val+1=d.val
    · exact h
    · let x : Fin n := ⟨a.val+1,by omega⟩
      have hxa : x≠a := by intro e; have := congrArg Fin.val e; simp [x] at this
      have hxd : x≠d := by intro e; have := congrArg Fin.val e; simp [x] at this; omega
      have hr : RecMax p x := by apply Classical.byContradiction; intro he; exact hxd ((hnr x).1 he)
      have hx : a<x := by simp [Fin.lt_def,x]
      have hh := hr a hx
      rw [hpa,hfix x hxa hxd] at hh
      have hxv : x.val=a.val+1 := rfl
      omega
  have ha : a.val+1<n := by omega
  refine ⟨a.val,ha,?_⟩
  funext x
  apply Fin.ext
  simp only [qForm_val,qValue]
  by_cases hxa : x=a
  · subst x
    rw [hpa]
    simp [hadj]
  · by_cases hxd : x=d
    · subst x
      have hne : d.val≠a.val := by omega
      simp [hne,← hadj]
      rfl
    · have h1 : x.val≠a.val := fun e => hxa (Fin.ext e)
      have h2 : x.val≠a.val+1 := by intro e; exact hxd (Fin.ext (e.trans hadj))
      simp [h1,h2,hfix x hxa hxd]

-- P is governed by simultaneous coordinate minima of the north-east quadrant.
def NE {n} (p : Perm n) (i j : Fin n) : Prop := i<j ∧ p i<p j

theorem p_quadrant {n} {p : Perm n} (inj : Function.Injective p) (i j : Fin n) :
    PRel p i j ↔ RecMin p i ∧ NE p i j ∧ ∀ x, NE p i x → j≤x ∧ p j≤p x := by
  constructor
  · rintro ⟨hij,hv,hr,hm,hb⟩
    refine ⟨hr,⟨hij,hv⟩,?_⟩
    rintro x ⟨hix,hpx⟩
    constructor
    · by_cases h : x<j
      · have := hm x hix h; omega
      · omega
    · by_cases h : p x<p j
      · have := hb x hpx h; omega
      · omega
  · rintro ⟨hr,⟨hij,hv⟩,hq⟩
    refine ⟨hij,hv,hr,?_,?_⟩
    · intro x hix hxj
      have hne : p i≠p x := fun e => (by omega : i≠x) (inj e)
      by_cases h : p i<p x
      · have := (hq x ⟨hix,h⟩).1; omega
      · omega
    · intro x hpx hxj
      have hne : i≠x := by intro e; subst x; omega
      by_cases h : i<x
      · have := (hq x ⟨h,hpx⟩).2; omega
      · omega

theorem recMin_transpose {n} {p : Perm n} (hp : Invol p) (i : Fin n) :
    RecMin p i ↔ RecMin p (p i) := by
  have hf : ∀ i, RecMin p i → RecMin p (p i) := by
    intro i hi x hx
    rw [hp i]
    by_cases h : p x<i
    · have h' := hi (p x) h
      rw [hp x] at h'
      omega
    · have hne : p x≠i := by intro e; have hh := congrArg p e; rw [hp x] at hh; omega
      omega
  exact ⟨hf i,fun h => by simpa only [hp i] using hf (p i) h⟩

theorem goodP_transpose {n} {p : Perm n} (hp : Invol p) (i : Fin n) :
    GoodP p i ↔ GoodP p (p i) := by
  have hf : ∀ i, GoodP p i → GoodP p (p i) := by
    rintro i ⟨j,hj⟩
    obtain ⟨hr,hne,hmin⟩ := (p_quadrant (invol_inj hp) i j).1 hj
    refine ⟨p j,(p_quadrant (invol_inj hp) (p i) (p j)).2 ?_⟩
    refine ⟨(recMin_transpose hp i).1 hr,?_,?_⟩
    · unfold NE at hne ⊢
      rw [hp i,hp j]
      exact ⟨hne.2,hne.1⟩
    · intro x hx
      have hh : NE p i (p x) := by
        unfold NE at hx ⊢
        rw [hp x]; rw [hp i] at hx
        exact ⟨hx.2,hx.1⟩
      obtain ⟨h1,h2⟩ := hmin (p x) hh
      rw [hp x] at h2
      rw [hp j]
      exact ⟨h2,h1⟩
  exact ⟨hf i,fun h => by simpa only [hp i] using hf (p i) h⟩

private theorem ne_nonrecord {n} {p : Perm n} {i j : Fin n} (h : NE p i j) : ¬ RecMin p j := by
  intro hr
  have := hr i h.1
  have := h.2
  omega

private theorem p_two_nonrecords {n} (hn : 3≤n) {p : Perm n} (hp : Invol p) (ho : occP p=n-2) :
    ∃ a b : Fin n, a≠b ∧ (∀ i, ¬ RecMin p i ↔ i=a ∨ i=b) ∧ (∀ i, RecMin p i ↔ GoodP p i) := by
  have hbadc : count (fun i => ¬ GoodP p i)=2 := by
    have h := count_compl (GoodP p); unfold occP at ho; omega
  have hsub : ∀ i, ¬ RecMin p i → ¬ GoodP p i := fun i hnr hg => hnr (goodP_rec hg)
  have hle := count_mono hsub
  have hpos : 0 < count (GoodP p) := by unfold occP at ho; omega
  have hex : ∃ i, GoodP p i := by
    apply Classical.byContradiction
    intro h
    have hz := (count_zero_iff (GoodP p)).2 (fun i hi => h ⟨i,hi⟩)
    omega
  obtain ⟨g,hg⟩ := hex
  obtain ⟨j,hj⟩ := hg
  have hnrc : 0<count (fun i => ¬ RecMin p i) := count_pos_of_mem (p_nonrecord_partner hj)
  have htwo : count (fun i => ¬ RecMin p i)=2 := by
    by_cases h : count (fun i => ¬ RecMin p i)=2
    · exact h
    · have hone : count (fun i => ¬ RecMin p i)=1 := by omega
      obtain ⟨a,ha⟩ := count_one_elim hone
      have hna := (ha a).2 rfl
      have hpa : p a=a := (ha (p a)).1 (fun h => hna ((recMin_transpose hp a).2 h))
      have hba := hsub a hna
      obtain ⟨u,v,huv,hh⟩ := count_two_elim hbadc
      have hae := (hh a).1 hba
      have hb : ∃ b, b≠a ∧ ∀ i, ¬ GoodP p i ↔ i=a ∨ i=b := by
        rcases hae with e|e
        · subst a; exact ⟨v,Ne.symm huv,hh⟩
        · subst a; exact ⟨u,huv,by intro i; rw [hh]; exact or_comm⟩
      obtain ⟨b,hbne,hb⟩ := hb
      have hnb := (hb b).2 (Or.inr rfl)
      have hbr : RecMin p b := by
        apply Classical.byContradiction
        intro h
        exact hbne ((ha b).1 h)
      have hpb : p b=b := by
        have he := (hb (p b)).1 (fun h => hnb ((goodP_transpose hp b).2 h))
        rcases he with e|e
        · have e' := invol_inj hp (e.trans hpa.symm)
          exact (hbne e').elim
        · exact e
      have hba' : a≤b := by
        by_cases hlt : b<a
        · exfalso
          apply hnb
          refine ⟨a,(p_quadrant (invol_inj hp) b a).2 ?_⟩
          refine ⟨hbr,?_,?_⟩
          · unfold NE; rw [hpa,hpb]; exact ⟨hlt,hlt⟩
          · intro x hx
            have e := (ha x).1 (ne_nonrecord hx)
            subst x; exact ⟨by omega,by omega⟩
        · omega
      have hja : j=a := (ha j).1 (p_nonrecord_partner hj)
      subst j
      have hga := hj.1
      have hgv := hj.2.1
      rw [hpa] at hgv
      have hbg := hbr g (by omega)
      rw [hpb] at hbg
      omega
  obtain ⟨a,b,hab,hf⟩ := count_two_elim htwo
  have heq := count_subset_eq hsub (htwo.trans hbadc.symm)
  refine ⟨a,b,hab,hf,?_⟩
  intro i
  constructor
  · intro h
    apply Classical.byContradiction
    intro hg
    exact (heq i).2 hg h
  · exact goodP_rec

private theorem p_nonrecord_last {n} (hn : 3≤n) {p : Perm n} (hp : Invol p) (ho : occP p=n-2) :
    ∃ a : Fin n, a.val<n-1 ∧
      (∀ i, ¬ RecMin p i ↔ i=a ∨ i.val=n-1) ∧ (∀ i, RecMin p i ↔ GoodP p i) := by
  obtain ⟨a,b,hab,hf,hg⟩ := p_two_nonrecords hn hp ho
  let l : Fin n := ⟨n-1,by omega⟩
  have hl : ¬ RecMin p l := by
    intro h
    obtain ⟨j,hj⟩ := (hg l).1 h
    have hj' := hj.1
    have hlv : l.val=n-1 := rfl
    omega
  rcases (hf l).1 hl with e|e
  · subst a
    refine ⟨b,by have hlv : l.val=n-1 := rfl; omega,?_,hg⟩
    intro i; rw [hf]
    have he : i=l ↔ i.val=n-1 := by rw [Fin.ext_iff]
    rw [he]; exact or_comm
  · subst b
    refine ⟨a,by have hlv : l.val=n-1 := rfl; omega,?_,hg⟩
    intro i; rw [hf,Fin.ext_iff (a:=i) (b:=l)]

-- Arithmetic coordinates for reversal on the m record indices after deleting
-- a and the last index m+1 from Fin (m+2).
def compress (a i : Nat) : Nat := if i<a then i else i-1
def expand (a i : Nat) : Nat := if i<a then i else i+1

def Records {m : Nat} (a : Nat) (i : Fin (m+2)) : Prop := i.val<m+1 ∧ i.val≠a

private theorem comp_bound {m a i : Nat} (hi : i<m+1) (hne : i≠a) (ha : a<m+1) : compress a i<m := by
  unfold compress
  split <;> omega

private theorem exp_bound {m a i : Nat} (hi : i<m) : expand a i<m+1 := by
  unfold expand; split <;> omega

private theorem exp_ne {a i : Nat} : expand a i≠a := by
  unfold expand; split <;> omega

private theorem comp_exp {a i : Nat} : compress a (expand a i)=i := by
  unfold compress expand
  by_cases h : i<a
  · simp [h]
  · simp [h,show ¬ i+1<a by omega]

private theorem exp_comp {a i : Nat} (h : i≠a) : expand a (compress a i)=i := by
  unfold compress expand
  by_cases h' : i<a
  · simp [h']
  · simp [h',show ¬ i-1<a by omega]
    omega

private theorem comp_lt {a i j : Nat} (hi : i≠a) (hj : j≠a) : compress a i<compress a j ↔ i<j := by
  unfold compress
  by_cases hi' : i<a <;> by_cases hj' : j<a <;> simp [hi',hj'] <;> omega

private theorem exp_lt {a i j : Nat} : expand a i<expand a j ↔ i<j := by
  unfold expand
  by_cases hi : i<a <;> by_cases hj : j<a <;> simp [hi,hj] <;> omega

private theorem exp_side {a i : Nat} : expand a i<a ↔ i<a := by
  unfold expand; split <;> omega

private theorem strict_decreasing_reverse {m} (q : Fin m→Fin m) (h:∀ i j,i<j→q j<q i) (i : Fin m):
    (q i).val = m-1-i.val := by
  have diff : ∀ d:Nat, ∀ u v:Fin m, v.val=u.val+d → (q v).val+d≤(q u).val := by
    intro d
    induction d with
    | zero =>
      intro u v hv
      have e : v=u := Fin.ext (by omega)
      subst v; simp
    | succ d ih =>
      intro u v hv
      let w : Fin m := ⟨u.val+d,by omega⟩
      have hw : w.val=u.val+d := rfl
      have h1 := ih u w hw
      have h2 := h w v (by change w.val<v.val; omega)
      omega
  let z : Fin m := ⟨0,by have := i.isLt; omega⟩
  let l : Fin m := ⟨m-1,by have := i.isLt; omega⟩
  have hz : z.val=0 := rfl
  have hl : l.val=m-1 := rfl
  have upper := diff i.val z i (by omega)
  have lower := diff (l.val-i.val) i l (by omega)
  have := (q z).isLt
  omega

private theorem rec_reverse {m a : Nat} (ha : a<m+1) {p : Perm (m+2)} (hp : Invol p)
    (hr : ∀ i, RecMin p i ↔ Records a i) (i : Fin (m+2)) (hi : Records a i) :
    (p i).val = expand a (m-1-compress a i.val) := by
  let e (x : Fin m) : Fin (m+2) := ⟨expand a x.val,by have := exp_bound (a:=a) x.isLt; omega⟩
  have he (x : Fin m) : Records a (e x) := ⟨exp_bound x.isLt,exp_ne⟩
  have hpe (x : Fin m) : Records a (p (e x)) := (hr _).1 ((recMin_transpose hp _).1 ((hr _).2 (he x)))
  let q (x : Fin m) : Fin m := ⟨compress a (p (e x)).val,comp_bound (hpe x).1 (hpe x).2 ha⟩
  have hq : ∀ u v, u<v → q v<q u := by
    intro u v huv
    have hlt : e u<e v := (exp_lt (a:=a)).2 huv
    have hh := (hr _).2 (he v) (e u) hlt
    exact (comp_lt (hpe v).2 (hpe u).2).2 hh
  let x : Fin m := ⟨compress a i.val,comp_bound hi.1 hi.2 ha⟩
  have hei : e x=i := Fin.ext (exp_comp hi.2)
  have hx := strict_decreasing_reverse q hq x
  change compress a (p (e x)).val=m-1-compress a i.val at hx
  rw [hei] at hx
  have hpi : Records a (p i) := (hr _).1 ((recMin_transpose hp _).1 ((hr _).2 hi))
  rw [← hx,exp_comp hpi.2]

private theorem records_of_two {m : Nat} {a : Fin (m+2)} (ha : a.val<m+1) {p : Perm (m+2)}
    (h : ∀ i, ¬ RecMin p i ↔ i=a ∨ i.val=m+1) : ∀ i, RecMin p i ↔ Records a.val i := by
  intro i
  have h' := h i
  rw [Fin.ext_iff] at h'
  unfold Records
  constructor
  · intro hi
    have hni : ¬ (i.val=a.val ∨ i.val=m+1) := fun h'' => (h'.2 h'') hi
    constructor <;> omega
  · rintro ⟨hi,hne⟩
    apply Classical.byContradiction
    intro hh
    have h'' := h'.1 hh
    omega

-- The only freedom is the smaller nonrecord a. At the boundary 2a=m the
-- two nonrecords are transposed, above the boundary both are fixed.
def pValue (m a i : Nat) : Nat :=
  if i=a then (if 2*a=m then m+1 else a)
  else if i=m+1 then (if 2*a=m then a else m+1)
  else expand a (m-1-compress a i)

private theorem pValue_bound {m a i : Nat} (ha : a<m+1) (hi : i<m+2) : pValue m a i<m+2 := by
  unfold pValue
  by_cases hia : i=a
  · by_cases h : 2*a=m <;> simp [hia,h] <;> omega
  · by_cases hil : i=m+1
    · by_cases h : 2*a=m <;> simp [hia,hil,h,show m+1≠a by omega] <;> omega
    · have hpos : 0<m := by omega
      have hb : m-1-compress a i<m := by omega
      have := exp_bound (a:=a) hb
      simp [hia,hil]; omega

def pForm {m : Nat} (a : Nat) (ha : a<m+1) : Perm (m+2) :=
  fun i => ⟨pValue m a i.val,pValue_bound ha i.isLt⟩

private theorem pForm_val {m a} (ha : a<m+1) (i : Fin (m+2)) : (pForm a ha i).val = pValue m a i.val := rfl

private theorem pForm_recval {m a} (ha : a<m+1) (i : Fin (m+2)) (hi : Records a i) :
    (pForm a ha i).val = expand a (m-1-compress a i.val) := by
  obtain ⟨h1,h2⟩ := hi
  rw [pForm_val]
  simp [pValue,h2,show i.val≠m+1 by omega]

private theorem pForm_recmem {m a} (ha : a<m+1) (i : Fin (m+2)) (hi : Records a i) : Records a (pForm a ha i) := by
  have hb := comp_bound hi.1 hi.2 ha
  have h : m-1-compress a i.val<m := by omega
  unfold Records
  rw [pForm_recval ha i hi]
  exact ⟨exp_bound h,exp_ne⟩

theorem pForm_invol {m a} (ha : a<m+1) : Invol (pForm a ha) := by
  intro i
  apply Fin.ext
  by_cases hia : i.val=a
  · rw [pForm_val,pForm_val]
    by_cases h : 2*a=m
    · simp [pValue,hia,h,show m+1≠a by omega]
    · simp [pValue,hia,h]
  · by_cases hil : i.val=m+1
    · rw [pForm_val,pForm_val]
      by_cases h : 2*a=m
      · simp [pValue,hil,h,show m+1≠a by omega]
      · simp [pValue,hil,h,show m+1≠a by omega]
    · have hi : Records a i := ⟨by omega,hia⟩
      have hp := pForm_recmem ha i hi
      rw [pForm_recval ha _ hp,pForm_recval ha i hi,comp_exp]
      have hb := comp_bound hi.1 hi.2 ha
      have h : m-1-(m-1-compress a i.val)=compress a i.val := by omega
      rw [h,exp_comp hi.2]

private theorem p_classify_aux {m} (hm : 1≤m) {p : Perm (m+2)} (hp : Invol p) (ho : occP p=m) :
    ∃ (a : Nat) (ha : a<m+1), m≤2*a ∧ p=pForm a ha := by
  have hn : 3≤m+2 := by omega
  obtain ⟨a,ha,hnr,hg⟩ := p_nonrecord_last hn hp (by simpa using ho)
  have hav : a.val<m+1 := by omega
  let l : Fin (m+2) := ⟨m+1,by omega⟩
  have hlv : l.val=m+1 := rfl
  have hnr' : ∀ i, ¬ RecMin p i ↔ i=a ∨ i=l := by
    intro i; rw [hnr,Fin.ext_iff (a:=i) (b:=l)]; rfl
  have hrec : ∀ i, RecMin p i ↔ Records a.val i := records_of_two hav (by simpa using hnr)
  have hpa : p a=a ∨ p a=l := (hnr' (p a)).1 (fun h => ((hnr' a).2 (Or.inl rfl)) ((recMin_transpose hp a).2 h))
  have hrv : ∀ i, Records a.val i → (p i).val=expand a.val (m-1-compress a.val i.val) := rec_reverse hav hp hrec
  have hne : a≠l := by omega
  have hpos : 0<a.val := by
    by_cases h : 0<a.val
    · exact h
    · exfalso; apply (hnr' a).2 (Or.inl rfl)
      intro x hx; omega
  have hf : ∀ i, Records a.val i → GoodP p i := fun i hi => (hg i).1 ((hrec i).2 hi)
  rcases hpa with hpa|hpa
  · have hpl : p l=l := by
      have h := (hnr' (p l)).1 (fun h => ((hnr' l).2 (Or.inr rfl)) ((recMin_transpose hp l).2 h))
      rcases h with e|e
      · have := invol_inj hp (e.trans hpa.symm)
        exact (hne this.symm).elim
      · exact e
    have he : ∃ x, x<a ∧ p x<a := by
      apply Classical.byContradiction
      intro h
      apply (hnr' a).2 (Or.inl rfl)
      intro x hx
      rw [hpa]
      have hh : ¬ p x<a := fun hh => h ⟨x,hx,hh⟩
      have hne' : p x≠a := by intro e; exact (by omega : x≠a) (invol_inj hp (e.trans hpa.symm))
      omega
    obtain ⟨x,hxa,hpxa⟩ := he
    have hxr : Records a.val x := ⟨by omega,by omega⟩
    have hxv := hrv x hxr
    rw [compress,if_pos (show x.val<a.val from hxa)] at hxv
    have hlt : m-1-x.val<a.val := (exp_side (a:=a.val)).1 (by rw [← hxv]; exact hpxa)
    have hstrict : m<2*a.val := by omega
    refine ⟨a.val,hav,by omega,?_⟩
    funext i; apply Fin.ext
    by_cases hia : i=a
    · subst i; rw [hpa,pForm_val]; simp [pValue,show 2*a.val≠m by omega]
    · by_cases hil : i=l
      · subst i; rw [hpl,pForm_val]; simp [pValue,hlv,show m+1≠a.val by omega,show 2*a.val≠m by omega]
      · have hi : Records a.val i := ⟨by omega,by omega⟩
        rw [hrv i hi,pForm_recval hav i hi]
  · have hpl : p l=a := by rw [← hpa,hp a]
    have heq : 2*a.val=m := by
      by_cases hbig : m<2*a.val
      · exfalso
        let x : Fin (m+2) := ⟨a.val-1,by omega⟩
        have hxv : x.val=a.val-1 := rfl
        have hxr : Records a.val x := ⟨by omega,by omega⟩
        have hxa : x<a := by omega
        have hxval := hrv x hxr
        rw [compress,if_pos (show x.val<a.val from hxa)] at hxval
        have hs : m-1-x.val<a.val := by omega
        have hpxa : p x<a := by
          change (p x).val<a.val
          rw [hxval]; exact (exp_side (a:=a.val)).2 hs
        have hna : NE p x a := by unfold NE; rw [hpa]; exact ⟨hxa,by omega⟩
        have hnl : NE p x l := by unfold NE; rw [hpl]; exact ⟨by omega,hpxa⟩
        obtain ⟨j,hj⟩ := hf x hxr
        obtain ⟨_,hnej,hmin⟩ := (p_quadrant (invol_inj hp) x j).1 hj
        rcases (hnr' j).1 (ne_nonrecord hnej) with e|e
        · subst j; have hh := (hmin l hnl).2; rw [hpa,hpl] at hh; omega
        · subst j; have hh := (hmin a hna).1; omega
      · by_cases hsmall : 2*a.val<m
        · exfalso
          let x : Fin (m+2) := ⟨a.val+1,by omega⟩
          have hxv : x.val=a.val+1 := rfl
          have hxr : Records a.val x := ⟨by omega,by omega⟩
          have hxa : a<x := by omega
          have hxval := hrv x hxr
          rw [compress,if_neg (show ¬ x.val<a.val by omega)] at hxval
          have hs : a.val≤m-1-(x.val-1) := by omega
          have hpxa : a<p x := by
            change a.val<(p x).val
            rw [hxval,expand,if_neg (by omega)]
            omega
          obtain ⟨j,hj⟩ := hf x hxr
          rcases (hnr' j).1 (p_nonrecord_partner hj) with e|e
          · subst j; have := hj.1; omega
          · subst j; have hh := hj.2.1; rw [hpl] at hh; omega
        · omega
    refine ⟨a.val,hav,by omega,?_⟩
    funext i; apply Fin.ext
    by_cases hia : i=a
    · subst i; rw [hpa,pForm_val]; simp [pValue,heq,hlv]
    · by_cases hil : i=l
      · subst i; rw [hpl,pForm_val]; simp [pValue,hlv,show m+1≠a.val by omega,heq]
      · have hi : Records a.val i := ⟨by omega,by omega⟩
        rw [hrv i hi,pForm_recval hav i hi]

private theorem pForm_a_val {m a} (ha : a<m+1) (i : Fin (m+2)) (hi : i.val=a) :
    (pForm a ha i).val = (if 2*a=m then m+1 else a) := by rw [pForm_val]; simp [pValue,hi]

private theorem pForm_last_val {m a} (ha : a<m+1) (i : Fin (m+2)) (hi : i.val=m+1) :
    (pForm a ha i).val = (if 2*a=m then a else m+1) := by rw [pForm_val]; simp [pValue,hi,show m+1≠a by omega]

private theorem pForm_side_high {m a} (ha : a<m+1) (hc : m≤2*a) (i : Fin (m+2))
    (hi : Records a i) (hia : a<i.val) : (pForm a ha i).val<a := by
  rw [pForm_recval ha i hi,compress,if_neg (by omega)]
  apply (exp_side (a:=a)).2
  have h : m-1-(i.val-1)<a := by have := hi.1; omega
  exact h

private theorem pForm_side_low_eq {m a} (ha : a<m+1) (hc : 2*a=m) (i : Fin (m+2))
    (hi : Records a i) (hia : i.val<a) : a<(pForm a ha i).val := by
  rw [pForm_recval ha i hi,compress,if_pos hia,expand,if_neg (by omega)]
  omega

private theorem pForm_rec {m a} (ha : a<m+1) (hc : m≤2*a) (i : Fin (m+2)) (hi : Records a i) :
    RecMin (pForm a ha) i := by
  intro x hx
  change (pForm a ha i).val<(pForm a ha x).val
  by_cases hxa : x.val=a
  · rw [pForm_a_val ha x hxa]
    by_cases h : 2*a=m
    · simp [h]; exact (pForm_recmem ha i hi).1
    · simp [h]; exact pForm_side_high ha hc i hi (by omega)
  · have hxr : Records a x := ⟨by have := hi.1; omega,hxa⟩
    rw [pForm_recval ha i hi,pForm_recval ha x hxr]
    apply (exp_lt (a:=a)).2
    have hl := (comp_lt hxr.2 hi.2).2 hx
    have hb := comp_bound hi.1 hi.2 ha
    omega

private theorem pForm_good {m a} (hm : 1≤m) (ha : a<m+1) (hc : m≤2*a) (i : Fin (m+2)) :
    GoodP (pForm a ha) i ↔ Records a i := by
  let p := pForm a ha
  have hpinj := invol_inj (pForm_invol (m:=m) ha)
  let u : Fin (m+2) := ⟨a,by omega⟩
  let l : Fin (m+2) := ⟨m+1,by omega⟩
  have huv : u.val=a := rfl
  have hlv : l.val=m+1 := rfl
  have hpu := pForm_a_val ha u huv
  have hpl := pForm_last_val ha l hlv
  have hpos : 0<a := by omega
  have hnru : ¬ RecMin p u := by
    intro h
    let x : Fin (m+2) := ⟨a-1,by omega⟩
    have hxv : x.val=a-1 := rfl
    have hxr : Records a x := ⟨by omega,by omega⟩
    have hpx := pForm_recval ha x hxr
    have hh := h x (by omega)
    change (pForm a ha u).val < (pForm a ha x).val at hh
    by_cases h' : 2*a=m
    · have hpxr := (pForm_recmem ha x hxr).1
      rw [hpu,if_pos h'] at hh; omega
    · have hpxa : (pForm a ha x).val<a := by
        rw [hpx,compress,if_pos (by omega)]
        exact (exp_side (a:=a)).2 (by omega)
      rw [hpu,if_neg h'] at hh; omega
  constructor
  · intro hg
    by_cases hia : i.val=a
    · have e : i=u := Fin.ext hia
      subst i; exact (hnru (goodP_rec hg)).elim
    · by_cases hil : i.val=m+1
      · obtain ⟨j,hj⟩ := hg
        have := hj.1
        omega
      · exact ⟨by omega,hia⟩
  · intro hi
    have hir := pForm_rec ha hc i hi
    have hpir := pForm_recmem ha i hi
    have hpossible : ∀ j, NE p i j → j=u ∨ j=l := by
      intro j hj
      by_cases hja : j.val=a
      · exact Or.inl (Fin.ext hja)
      · by_cases hjl : j.val=m+1
        · exact Or.inr (Fin.ext hjl)
        · have hjr : Records a j := ⟨by omega,hja⟩
          exact (ne_nonrecord hj (pForm_rec ha hc j hjr)).elim
    by_cases heq : 2*a=m
    · by_cases hia : i.val<a
      · have hpi : a<(p i).val := pForm_side_low_eq ha heq i hi hia
        have hnu : NE p i u := by
          refine ⟨by omega,?_⟩
          change (pForm a ha i).val<(pForm a ha u).val
          rw [hpu,if_pos heq]; exact hpir.1
        have hnl : ¬ NE p i l := by
          rintro ⟨_,hh⟩
          change (p i).val < (pForm a ha l).val at hh
          rw [hpl,if_pos heq] at hh; omega
        refine ⟨u,(p_quadrant hpinj i u).2 ⟨hir,hnu,?_⟩⟩
        intro j hj
        rcases hpossible j hj with e|e
        · subst j; exact ⟨by omega,by omega⟩
        · subst j; exact (hnl hj).elim
      · have hai : a<i.val := by have := hi.2; omega
        have hpi : (p i).val<a := pForm_side_high ha hc i hi hai
        have hnl : NE p i l := by
          refine ⟨by have := hi.1; omega,?_⟩
          change (p i).val<(pForm a ha l).val
          rw [hpl,if_pos heq]; exact hpi
        refine ⟨l,(p_quadrant hpinj i l).2 ⟨hir,hnl,?_⟩⟩
        intro j hj
        rcases hpossible j hj with e|e
        · subst j; have := hj.1; omega
        · subst j; exact ⟨by omega,by omega⟩
    · have hnl : NE p i l := by
        refine ⟨by have := hi.1; omega,?_⟩
        change (p i).val<(pForm a ha l).val
        rw [hpl,if_neg heq]; exact hpir.1
      by_cases hnu : NE p i u
      · refine ⟨u,(p_quadrant hpinj i u).2 ⟨hir,hnu,?_⟩⟩
        intro j hj
        rcases hpossible j hj with e|e
        · subst j; exact ⟨by omega,by omega⟩
        · subst j
          constructor
          · omega
          · change (pForm a ha u).val≤(pForm a ha l).val
            rw [hpu,hpl,if_neg heq,if_neg heq]; omega
      · refine ⟨l,(p_quadrant hpinj i l).2 ⟨hir,hnl,?_⟩⟩
        intro j hj
        rcases hpossible j hj with e|e
        · subst j; exact (hnu hj).elim
        · subst j; exact ⟨by omega,by omega⟩

theorem pForm_count {m a} (hm : 1≤m) (ha : a<m+1) (hc : m≤2*a) : occP (pForm a ha) = m := by
  unfold occP
  rw [count_congr (pForm_good hm ha hc)]
  let u : Fin (m+2) := ⟨a,by omega⟩
  let l : Fin (m+2) := ⟨m+1,by omega⟩
  have hne : u≠l := by intro e; have := congrArg Fin.val e; change a=m+1 at this; omega
  have hcomp := count_compl (Records (m:=m) a)
  have he : count (fun i : Fin (m+2) => ¬ Records a i)=2 := by
    calc
      _ = count (fun i => i=u ∨ i=l) := by
        apply count_congr
        intro i
        unfold Records
        simp only [Fin.ext_iff]
        change (¬ (i.val<m+1 ∧ i.val≠a)) ↔ i.val=a ∨ i.val=m+1
        omega
      _ = 2 := count_pair hne
  omega

-- Exhaustive, duplicate-free enumerations of the literal occurrence fibers.
def pParam {m} (k : Fin ((m+2)/2)) : Perm (m+2) := pForm (m-k.val) (by omega)

def qParam {n} (k : Fin (n-1)) : Perm n := qForm k.val (by omega)

def pFiber (m : Nat) : List (Perm (m+2)) := (List.finRange ((m+2)/2)).map pParam

def qFiber (n : Nat) : List (Perm n) := (List.finRange (n-1)).map qParam

theorem pParam_injective {m} (hm : 1≤m) : Function.Injective (@pParam m) := by
  intro k j he
  have hka : m-k.val<m+1 := by omega
  have hja : m-j.val<m+1 := by omega
  have hkc : m≤2*(m-k.val) := by omega
  have hjc : m≤2*(m-j.val) := by omega
  let i : Fin (m+2) := ⟨m-k.val,by omega⟩
  have hiv : i.val=m-k.val := rfl
  have hb : ¬ GoodP (pParam k) i := by
    change ¬ GoodP (pForm (m-k.val) hka) i
    rw [pForm_good hm hka hkc]
    intro h; exact h.2 hiv
  rw [he] at hb
  change ¬ GoodP (pForm (m-j.val) hja) i at hb
  rw [pForm_good hm hja hjc] at hb
  unfold Records at hb
  apply Fin.ext
  omega

theorem qParam_injective {n} : Function.Injective (@qParam n) := by
  intro k j he
  have hka : k.val+1<n := by omega
  have hja : j.val+1<n := by omega
  let i : Fin n := ⟨k.val+1,hka⟩
  have hiv : i.val=k.val+1 := rfl
  have hb : ¬ RecMax (qParam k) i := by
    change ¬ RecMax (qForm k.val hka) i
    rw [qForm_rec hka i]
    simp [hiv]
  rw [he] at hb
  change ¬ RecMax (qForm j.val hja) i at hb
  rw [qForm_rec hja i] at hb
  apply Fin.ext
  omega

theorem pFiber_nodup {m} (hm : 1≤m) : (pFiber m).Nodup := by
  unfold pFiber
  apply nodup_map_on _ (List.nodup_finRange _)
  intro x _ y _ h
  exact pParam_injective hm h

theorem qFiber_nodup (n : Nat) : (qFiber n).Nodup := by
  unfold qFiber
  apply nodup_map_on _ (List.nodup_finRange _)
  intro x _ y _ h
  exact qParam_injective h

theorem pFiber_mem {m} (hm : 1≤m) (p : Perm (m+2)) :
    p∈pFiber m ↔ Invol p ∧ literalCount shadeP p=m := by
  constructor
  · intro h
    unfold pFiber at h
    obtain ⟨k,_,he⟩ := List.mem_map.mp h
    subst p
    have ha : m-k.val<m+1 := by omega
    have hc : m≤2*(m-k.val) := by omega
    have hp : Invol (pParam k) := pForm_invol ha
    refine ⟨hp,?_⟩
    rw [literalP_eq hp]
    exact pForm_count hm ha hc
  · rintro ⟨hp,ho⟩
    rw [literalP_eq hp] at ho
    obtain ⟨a,ha,hc,he⟩ := p_classify_aux hm hp ho
    let k : Fin ((m+2)/2) := ⟨m-a,by omega⟩
    unfold pFiber
    apply List.mem_map.mpr
    refine ⟨k,List.mem_finRange _,?_⟩
    rw [he]
    unfold pParam
    have hk : m-k.val=a := by change m-(m-a)=a; omega
    funext i; apply Fin.ext
    simp only [pForm_val,hk]

theorem qFiber_mem {n} (hn : 3≤n) (p : Perm n) :
    p∈qFiber n ↔ Invol p ∧ literalCount shadeQ p=n-2 := by
  constructor
  · intro h
    unfold qFiber at h
    obtain ⟨k,_,he⟩ := List.mem_map.mp h
    subst p
    have ha : k.val+1<n := by omega
    have hp : Invol (qParam k) := qForm_invol ha
    refine ⟨hp,?_⟩
    rw [literalQ_eq hp]
    exact qForm_count ha
  · rintro ⟨hp,ho⟩
    rw [literalQ_eq hp] at ho
    obtain ⟨a,ha,he⟩ := q_classify hn hp ho
    let k : Fin (n-1) := ⟨a,by omega⟩
    unfold qFiber
    apply List.mem_map.mpr
    refine ⟨k,List.mem_finRange _,?_⟩
    rw [he]
    rfl

-- Main statement: the literal P and Q n-2 fibers on involutions have
-- exactly floor(n/2) and n-1 elements for every n >= 3, respectively.
theorem exact_high_fibers {n : Nat} (hn : 3≤n) :
    ∃ lp lq : List (Perm n), lp.Nodup ∧ lq.Nodup ∧ lp.length=n/2 ∧ lq.length=n-1 ∧
      (∀ p, p∈lp ↔ Invol p ∧ literalCount shadeP p=n-2) ∧
      (∀ p, p∈lq ↔ Invol p ∧ literalCount shadeQ p=n-2) := by
  obtain ⟨m,hm⟩ : ∃ m : Nat, n=m+2 := ⟨n-2,by omega⟩
  subst n
  have hpos : 1≤m := by omega
  refine ⟨pFiber m,qFiber (m+2),pFiber_nodup hpos,qFiber_nodup _,?_,?_,?_,?_⟩
  · simp [pFiber]
  · simp [qFiber]
  · intro p; simpa using pFiber_mem hpos p
  · exact qFiber_mem hn

-- A disagreement of the literal fibers at every n>=3, without an assumed
-- finite-type cardinality instance or a prior distribution formula.
theorem all_size_separation {n : Nat} (hn : 3≤n) :
    ∀ lp lq : List (Perm n), lp.Nodup → lq.Nodup →
      (∀ p, p∈lp ↔ Invol p ∧ literalCount shadeP p=n-2) →
      (∀ p, p∈lq ↔ Invol p ∧ literalCount shadeQ p=n-2) → lp.length<lq.length := by
  intro lp lq hnp hnq hp hq
  obtain ⟨lp',lq',hnp',hnq',hlp',hlq',hp',hq'⟩ := exact_high_fibers hn
  have e1 : lp.length=lp'.length := List.Perm.length_eq ((List.perm_ext_iff_of_nodup hnp hnp').2 (by intro p; rw [hp,hp']))
  have e2 : lq.length=lq'.length := List.Perm.length_eq ((List.perm_ext_iff_of_nodup hnq hnq').2 (by intro p; rw [hq,hq']))
  omega

#print axioms meshP_iff
#print axioms meshQ_iff
#print axioms literalP_eq
#print axioms literalQ_eq
#print axioms exact_high_fibers
#print axioms all_size_separation

end
end Class69
