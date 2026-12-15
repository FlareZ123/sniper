import MeetPairs79

/-! Sorted domain-index coverage for A79's 6+7 terminal search.
    No distinctness assumption on the actual sequence or on D. -/
namespace SortedMeet65
open MeetPairs79

theorem total_perm {l r : List V} (h : l.Perm r) : total l = total r := by
  induction h with
  | nil => rfl
  | cons a _ ih => simp [total, ih]
  | swap a b t => simp only [total]; rw [←add_assoc,add_comm b a,add_assoc]
  | trans _ _ h1 h2 => exact h1.trans h2

theorem sums_perm {l r : List V} (h : l.Perm r) : ∀ x, x ∈ sums l ↔ x ∈ sums r := by
  induction h with
  | nil => intro x; rfl
  | cons a _ ih => intro x; simp only [sums,List.mem_append,List.mem_map,ih]
  | swap a b t =>
    intro x
    simp only [sums,List.mem_append,List.mem_map]
    constructor <;> intro H
    · rcases H with (H | ⟨y,hy,hyx⟩) | ⟨y,(hy | ⟨z,hz,hzy⟩),hyx⟩
      · exact Or.inl (Or.inl H)
      · exact Or.inr ⟨y,Or.inl hy,hyx⟩
      · exact Or.inl (Or.inr ⟨y,hy,hyx⟩)
      · exact Or.inr ⟨add b z,Or.inr ⟨z,hz,rfl⟩,by rw [←add_assoc,add_comm a b,add_assoc,hzy,hyx]⟩
    · rcases H with (H | ⟨y,hy,hyx⟩) | ⟨y,(hy | ⟨z,hz,hzy⟩),hyx⟩
      · exact Or.inl (Or.inl H)
      · exact Or.inr ⟨y,Or.inl hy,hyx⟩
      · exact Or.inl (Or.inr ⟨y,hy,hyx⟩)
      · exact Or.inr ⟨add a z,Or.inr ⟨z,hz,rfl⟩,by rw [←add_assoc,add_comm b a,add_assoc,hzy,hyx]⟩
  | trans _ _ h1 h2 => intro x; exact (h1 x).trans (h2 x)

theorem nonempty_perm {l r : List V} (h : l.Perm r) : ∀ x, x ∈ nonemptySums l ↔ x ∈ nonemptySums r := by
  induction h with
  | nil => intro x; rfl
  | cons a h ih => intro x; simp only [nonemptySums,List.mem_append,List.mem_map,ih,sums_perm h]
  | swap a b t =>
    intro x
    simp only [nonemptySums,sums,List.mem_append,List.mem_map]
    constructor <;> intro H
    · rcases H with (H | ⟨y,hy,hyx⟩) | ⟨y,(hy | ⟨z,hz,hzy⟩),hyx⟩
      · exact Or.inl (Or.inl H)
      · exact Or.inr ⟨y,Or.inl hy,hyx⟩
      · exact Or.inl (Or.inr ⟨y,hy,hyx⟩)
      · exact Or.inr ⟨add b z,Or.inr ⟨z,hz,rfl⟩,by rw [←add_assoc,add_comm a b,add_assoc,hzy,hyx]⟩
    · rcases H with (H | ⟨y,hy,hyx⟩) | ⟨y,(hy | ⟨z,hz,hzy⟩),hyx⟩
      · exact Or.inl (Or.inl H)
      · exact Or.inr ⟨y,Or.inl hy,hyx⟩
      · exact Or.inl (Or.inr ⟨y,hy,hyx⟩)
      · exact Or.inr ⟨add a z,Or.inr ⟨z,hz,rfl⟩,by rw [←add_assoc,add_comm b a,add_assoc,hzy,hyx]⟩
  | trans _ _ h1 h2 => intro x; exact (h1 x).trans (h2 x)

theorem good_perm {l r : List V} (h : l.Perm r) (F : V → Prop) : Good l F ↔ Good r F := by
  unfold Good
  simp only [nonempty_perm h]

def value (D : List V) (i : Nat) : V := D[i]?.getD zero

theorem value_getElem (D : List V) (i : Nat) (hi : i < D.length) :
    value D i = D[i] := by
  simp [value, List.getElem?_eq_getElem hi]

theorem lift_indices (D l : List V) (h : ∀ v ∈ l, v ∈ D) :
    ∃ is : List Nat, is.map (value D) = l ∧ ∀ i ∈ is, i < D.length := by
  induction l with
  | nil => exact ⟨[],rfl,by simp⟩
  | cons a t ih =>
    obtain ⟨i,hi,hia⟩ := List.mem_iff_getElem.mp (h a (by simp))
    obtain ⟨js,hjs,hbound⟩ := ih (fun v hv => h v (by simp [hv]))
    refine ⟨i::js, ?_, ?_⟩
    · simp [value_getElem D i hi, hia, hjs]
    · intro j hj
      rcases List.mem_cons.mp hj with hji | hj
      · simpa [hji] using hi
      · exact hbound j hj

theorem sorted_indices (D l : List V) (h : ∀ v ∈ l, v ∈ D) :
    ∃ is : List Nat, is.length = l.length ∧ is.Pairwise (· ≤ ·) ∧
      (∀ i ∈ is, i < D.length) ∧ (is.map (value D)).Perm l := by
  obtain ⟨js,hmap,hbound⟩ := lift_indices D l h
  let is := js.mergeSort (fun a b => a ≤ b)
  have hs : is.Perm js := List.mergeSort_perm _ _
  have hp := hs.map (value D)
  rw [hmap] at hp
  refine ⟨is, by simpa using hp.length_eq, ?_, ?_, hp⟩
  · have H := List.pairwise_mergeSort (le := fun (a b : Nat) => decide (a ≤ b))
      (by intro a b c hab hbc; simp_all; omega)
      (by intro a b; simp; omega) js
    simpa [is] using H
  · intro i hi
    exact hbound i (hs.mem_iff.mp hi)

-- The C++ index order is the order in D, not a numerical order of vectors.
def safe (F : V → Bool) (S x : V) : Bool :=
  decide (x ≠ zero) && decide (x ≠ S) && !F x

theorem safe_iff (F : V → Bool) (S x : V) :
    safe F S x = true ↔ x ≠ zero ∧ x ≠ S ∧ ¬(F x = true) := by
  simp [safe,and_assoc]

def extendOK (F : V → Bool) (S : V) (l : List V) (a : V) : Bool :=
  (sums l).all (fun x => safe F S (add a x))

theorem halfGood_perm {l r : List V} (h : l.Perm r) (F : V → Prop) (S : V) :
    HalfGood l F S ↔ HalfGood r F S := by
  unfold HalfGood
  simp only [nonempty_perm h]

theorem halfGood_cons_iff (F : V → Bool) (S a : V) (l : List V) :
    HalfGood (a::l) (fun x => F x = true) S ↔
    HalfGood l (fun x => F x = true) S ∧ extendOK F S l a = true := by
  simp only [HalfGood,extendOK,List.all_eq_true,safe_iff,nonemptySums,List.mem_append,List.mem_map]
  constructor
  · intro h
    exact ⟨fun x hx => h x (Or.inl hx), fun x hx => h (add a x) (Or.inr ⟨x,hx,rfl⟩)⟩
  · rintro ⟨h1,h2⟩ x (hx | ⟨y,hy,rfl⟩)
    · exact h1 x hx
    · exact h2 y hy

theorem halfGood_snoc_iff (F : V → Bool) (S a : V) (l : List V) :
    HalfGood (l++[a]) (fun x => F x = true) S ↔
    HalfGood l (fun x => F x = true) S ∧ extendOK F S l a = true := by
  have p : (a::l).Perm (l++[a]) := by simpa using (List.perm_append_comm (l₁ := [a]) (l₂ := l))
  exact (halfGood_perm p _ _).symm.trans (halfGood_cons_iff F S a l)

theorem halfGood_prefix {l r : List V} {F : V → Prop} {S : V}
    (h : HalfGood (l++r) F S) : HalfGood l F S := by
  intro x hx
  exact h x ((mem_nonempty_append l r x).2 (Or.inl ⟨x,zero,hx,zero_mem_sums r,add_zero x⟩))

def choices (D : List V) (lower : Nat) : List Nat :=
  (List.range D.length).filter (fun i => lower ≤ i)

theorem mem_choices (D : List V) (lower i : Nat) :
    i ∈ choices D lower ↔ lower ≤ i ∧ i < D.length := by
  simp [choices, and_comm]

-- Reference DFS with the same nondecreasing-domain-index and extend tests
-- as build/seek in the frozen C++ implementation. p is the forward prefix.
def enumerate (D : List V) (F : V → Bool) (S : V) :
    Nat → Nat → List Nat → List (List Nat)
  | 0, _, p => [p]
  | k+1, lower, p => (choices D lower).flatMap fun i =>
      if extendOK F S (p.map (value D)) (value D i) then
        enumerate D F S k i (p++[i])
      else []

theorem enumerate_complete (D : List V) (F : V → Bool) (S : V)
    (p t : List Nat) (lower : Nat) (ht : t.Pairwise (· ≤ ·))
    (hb : ∀ i ∈ t, lower ≤ i ∧ i < D.length)
    (hg : HalfGood ((p++t).map (value D)) (fun x => F x = true) S) :
    p++t ∈ enumerate D F S t.length lower p := by
  induction t generalizing p lower with
  | nil => simp [enumerate]
  | cons i t ih =>
    have hbi := hb i (by simp)
    have hpw := List.pairwise_cons.mp ht
    have hb' : ∀ j ∈ t, i ≤ j ∧ j < D.length :=
      fun j hj => ⟨hpw.1 j hj,(hb j (by simp [hj])).2⟩
    have hpg : HalfGood ((p++[i]).map (value D)) (fun x => F x = true) S := by
      apply halfGood_prefix (r := t.map (value D))
      simpa [List.map_append,List.append_assoc] using hg
    have he := ((halfGood_snoc_iff F S (value D i) (p.map (value D))).1
      (by simpa using hpg)).2
    simp only [List.length_cons,enumerate,List.mem_flatMap]
    refine ⟨i,(mem_choices D lower i).2 hbi,?_⟩
    rw [if_pos he]
    simpa [List.append_assoc] using ih (p++[i]) i hpw.2 hb' (by simpa [List.append_assoc] using hg)

theorem enumerate_sound (D : List V) (F : V → Bool) (S : V)
    (k lower : Nat) (p x : List Nat)
    (hp : HalfGood (p.map (value D)) (fun x => F x = true) S)
    (hx : x ∈ enumerate D F S k lower p) :
    ∃ t : List Nat, x = p++t ∧ t.length = k ∧ t.Pairwise (· ≤ ·) ∧
      (∀ i ∈ t, lower ≤ i ∧ i < D.length) ∧
      HalfGood (x.map (value D)) (fun x => F x = true) S := by
  induction k generalizing lower p with
  | zero =>
    have hxp : x = p := by simpa [enumerate] using hx
    subst x
    exact ⟨[],by simp, rfl,by simp,by simp,hp⟩
  | succ k ih =>
    simp only [enumerate,List.mem_flatMap] at hx
    obtain ⟨i,hi,hx⟩ := hx
    have hbi := (mem_choices D lower i).1 hi
    by_cases he : extendOK F S (p.map (value D)) (value D i) = true
    · rw [if_pos he] at hx
      have hp' : HalfGood ((p++[i]).map (value D)) (fun x => F x = true) S := by
        simpa using (halfGood_snoc_iff F S (value D i) (p.map (value D))).2 ⟨hp,he⟩
      obtain ⟨t,ht,htk,htw,htb,htg⟩ := ih i (p++[i]) hp' hx
      refine ⟨i::t, by simpa [List.append_assoc] using ht, by simp [htk],
        List.pairwise_cons.mpr ⟨fun j hj => (htb j hj).1,htw⟩, ?_,htg⟩
      intro j hj
      rcases List.mem_cons.mp hj with hji | hj
      · simpa [hji] using hbi
      · exact ⟨Nat.le_trans hbi.1 (htb j hj).1,(htb j hj).2⟩
    · simp [he] at hx

-- Exact Boolean cross predicate, including the empty/empty exception.
def crossOK (F : V → Bool) (l r : List V) : Bool :=
  (sums l).all fun x => (sums r).all fun y =>
    !F (add x y) && (decide (x = zero) || decide (add x y ≠ zero))

theorem crossOK_iff (F : V → Bool) (l r : List V) :
    crossOK F l r = true ↔ CrossGood l r (fun x => F x = true) := by
  simp only [crossOK,List.all_eq_true,Bool.and_eq_true,Bool.or_eq_true,
    decide_eq_true_eq, Bool.not_eq_true', CrossGood]
  constructor
  · intro h x y hx hy
    obtain ⟨hF,hz⟩ := h x hx y hy
    refine ⟨by simp [hF],?_⟩
    intro hne
    exact hz.resolve_left hne
  · intro h x hx y hy
    obtain ⟨hF,hz⟩ := h x y hx hy
    refine ⟨by simpa using hF,?_⟩
    by_cases h0 : x = zero
    · exact Or.inl h0
    · exact Or.inr (hz h0)

def orderOK (l r : List Nat) : Bool :=
  decide (l.getLast?.getD 0 ≤ r.head?.getD 0)

def joinOK (D : List V) (F : V → Bool) (S : V) (l r : List Nat) : Bool :=
  decide (add (total (l.map (value D))) (total (r.map (value D))) = S) &&
    orderOK l r && crossOK F (l.map (value D)) (r.map (value D))

theorem joinOK_iff (D : List V) (F : V → Bool) (S : V) (l r : List Nat) :
    joinOK D F S l r = true ↔
    add (total (l.map (value D))) (total (r.map (value D))) = S ∧
    orderOK l r = true ∧ CrossGood (l.map (value D)) (r.map (value D)) (fun x => F x = true) := by
  simp [joinOK, crossOK_iff, and_assoc]

def survivor (D : List V) (F : V → Bool) (S : V) : Bool :=
  let L := enumerate D F S 6 0 []
  let R := enumerate D F S 7 0 []
  L.any (fun l => R.any (joinOK D F S l))

theorem valid_value_mem (D : List V) (i : Nat) (hi : i < D.length) : value D i ∈ D := by
  rw [value_getElem D i hi]
  exact List.getElem_mem hi

theorem empty_half (F : V → Bool) (S : V) : HalfGood [] (fun x => F x = true) S := by
  simp [HalfGood, nonemptySums]

theorem leaf_iff (D : List V) (F : V → Bool) (S : V) (k : Nat) (l : List Nat) :
    l ∈ enumerate D F S k 0 [] ↔
    l.length = k ∧ l.Pairwise (· ≤ ·) ∧ (∀ i ∈ l, i < D.length) ∧
    HalfGood (l.map (value D)) (fun x => F x = true) S := by
  constructor
  · intro h
    obtain ⟨t,ht,htk,htw,htb,htg⟩ := enumerate_sound D F S k 0 [] l (empty_half F S) h
    have hl : l = t := by simpa using ht
    subst t
    exact ⟨htk,htw,fun i hi => (htb i hi).2,htg⟩
  · rintro ⟨hk,hw,hb,hg⟩
    rw [←hk]
    simpa using enumerate_complete D F S [] l 0 hw (fun i hi => ⟨Nat.zero_le i,hb i hi⟩) (by simpa using hg)

-- The exact final Boolean certificate: unlike a literal C++ run, a closed
-- theorem survivor D F S = false implies the mathematical exclusion directly.
theorem survivor_iff (D : List V) (F : V → Bool) (S : V) (hF0 : F zero = false) :
    survivor D F S = true ↔ ∃ l : List V, l.length = 13 ∧
      (∀ v ∈ l, v ∈ D) ∧ total l = S ∧ Good l (fun x => F x = true) := by
  simp only [survivor,List.any_eq_true]
  constructor
  · rintro ⟨l,hl,r,hr,hjoin⟩
    obtain ⟨hll,_,hlb,hlg⟩ := (leaf_iff D F S 6 l).1 hl
    obtain ⟨hrl,_,hrb,hrg⟩ := (leaf_iff D F S 7 r).1 hr
    obtain ⟨ht,_,hc⟩ := (joinOK_iff D F S l r).1 hjoin
    let lv := l.map (value D)
    let rv := r.map (value D)
    refine ⟨lv++rv,by simp [lv,rv,hll,hrl],?_,?_,halves_to_full lv rv _ S hlg hrg hc⟩
    · intro v hv
      have hm : v ∈ lv ∨ v ∈ rv := List.mem_append.mp hv
      rcases hm with hm | hm
      · obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hm
        exact valid_value_mem D i (hlb i hi)
      · obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hm
        exact valid_value_mem D i (hrb i hi)
    · rw [total_append]; exact ht
  · rintro ⟨v,hvlen,hvD,hvt,hvg⟩
    obtain ⟨is,hislen,hisw,hisbound,hperm⟩ := sorted_indices D v hvD
    let l := is.take 6
    let r := is.drop 6
    have his : is.length = 13 := hislen.trans hvlen
    have hll : l.length = 6 := by simp [l,his]
    have hrl : r.length = 7 := by simp [r,his]
    have ha : l++r = is := List.take_append_drop 6 is
    have hmap : l.map (value D) ++ r.map (value D) = is.map (value D) := by
      rw [←List.map_append,ha]
    have ht : total (l.map (value D) ++ r.map (value D)) = S := by
      rw [hmap,total_perm hperm,hvt]
    have hg : Good (l.map (value D) ++ r.map (value D)) (fun x => F x = true) := by
      rw [hmap,good_perm hperm]; exact hvg
    have hlne : l ≠ [] := by intro h; simp [h] at hll
    have hrne : r ≠ [] := by intro h; simp [h] at hrl
    have hlnv : l.map (value D) ≠ [] := by simp [hlne]
    have hrnv : r.map (value D) ≠ [] := by simp [hrne]
    obtain ⟨hlg,hrg,hcross⟩ := full_to_halves (l.map (value D)) (r.map (value D))
      (fun x => F x = true) S hlnv hrnv ht hg (by simp [hF0])
    have hlb : ∀ i ∈ l, i < D.length := fun i hi => hisbound i ((List.take_sublist 6 is).subset hi)
    have hrb : ∀ i ∈ r, i < D.length := fun i hi => hisbound i ((List.drop_sublist 6 is).subset hi)
    refine ⟨l,(leaf_iff D F S 6 l).2 ⟨hll,hisw.take,hlb,hlg⟩,
      r,(leaf_iff D F S 7 r).2 ⟨hrl,hisw.drop,hrb,hrg⟩,?_⟩
    apply (joinOK_iff D F S l r).2
    refine ⟨by simpa [total_append] using ht,?_,hcross⟩
    unfold orderOK
    simp only [List.getLast?_eq_some_getLast hlne,List.head?_eq_some_head hrne,Option.getD_some,decide_eq_true_eq]
    exact hisw.rel_of_mem_take_of_mem_drop (List.getLast_mem hlne) (List.head_mem hrne)

theorem no_survivor (D : List V) (F : V → Bool) (S : V) (hF0 : F zero = false)
    (h : survivor D F S = false) : ∀ l : List V, l.length = 13 →
      (∀ v ∈ l, v ∈ D) → total l = S → ¬Good l (fun x => F x = true) := by
  intro l hl hd hs hg
  have ht := (survivor_iff D F S hF0).2 ⟨l,hl,hd,hs,hg⟩
  simp [h] at ht

#print axioms total_perm
#print axioms sums_perm
#print axioms nonempty_perm
#print axioms good_perm
#print axioms sorted_indices
#print axioms halfGood_snoc_iff
#print axioms enumerate_complete
#print axioms enumerate_sound
#print axioms crossOK_iff
#print axioms leaf_iff
#print axioms survivor_iff
#print axioms no_survivor
end SortedMeet65
