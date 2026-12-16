import Std

namespace OneEventInjection17

abbrev Times := List Nat
abbrev W := Nat × Nat

def Sep (x y : W) : Prop := max x.1 x.2 < min y.1 y.2

def Ordered (w : List W) : Prop := w.Pairwise Sep

def Aligned (p q : Times) : Prop :=
  ∃ w : List W, Ordered w ∧ w.map Prod.fst = p ∧ w.map Prod.snd = q

theorem diagonal_ordered (p : Times) (h : p.Pairwise (· < ·)) :
    Ordered (p.map fun t => (t,t)) := by
  apply List.Pairwise.map (fun t => (t,t)) _ h
  intro a b hab
  simpa [Sep] using hab

theorem align_self (p : Times) (h : p.Pairwise (· < ·)) : Aligned p p := by
  refine ⟨p.map (fun t => (t,t)), diagonal_ordered p h, ?_, ?_⟩ <;> simp [List.map_map,Function.comp_def]

theorem sep_bounds {x y : W} (h : Sep x y) :
    x.1 < y.1 ∧ x.1 < y.2 ∧ x.2 < y.1 ∧ x.2 < y.2 := by
  unfold Sep at h
  omega

theorem ordered_maps {w : List W} (h : Ordered w) :
    (w.map Prod.fst).Pairwise (· < ·) ∧ (w.map Prod.snd).Pairwise (· < ·) := by
  exact ⟨List.Pairwise.map Prod.fst (fun _ _ h => (sep_bounds h).1) h,
    List.Pairwise.map Prod.snd (fun _ _ h => (sep_bounds h).2.2.2) h⟩

/-- A time which survives in both lists is paired with itself. -/
theorem common_diagonal {w : List W} (h : Ordered w) {t : Nat}
    (hp : t ∈ w.map Prod.fst) (hq : t ∈ w.map Prod.snd) : (t,t) ∈ w := by
  induction w with
  | nil => simp at hp
  | cons x xs ih =>
    rcases List.pairwise_cons.mp h with ⟨hh,ht⟩
    simp only [List.map_cons,List.mem_cons] at hp hq
    rcases hp with he | hp
    · rcases hq with he' | hq
      · have : x = (t,t) := Prod.ext he.symm he'.symm
        simp [this]
      · obtain ⟨y,hy,hyq⟩ := List.mem_map.mp hq
        have hs := (sep_bounds (hh y hy)).2.1
        omega
    · rcases hq with he' | hq
      · obtain ⟨y,hy,hyp⟩ := List.mem_map.mp hp
        have hs := (sep_bounds (hh y hy)).2.2.1
        omega
      · exact List.mem_cons_of_mem _ (ih ht hp hq)

def count (p : Times) (t : Nat) : Nat := (p.filter (· < t)).length

theorem count_cons (x : Nat) (p : Times) (t : Nat) :
    count (x::p) t = (if x < t then 1 else 0) + count p t := by
  by_cases h : x < t <;> simp [count,h] <;> omega

theorem count_zero (p : Times) (t : Nat) (h : ∀ x ∈ p, t ≤ x) : count p t = 0 := by
  unfold count
  rw [List.filter_eq_nil_iff.mpr (fun x hx => by have := h x hx; simp; omega)]
  rfl

/-- One-sided prefixCount cardinalities of aligned lists differ by at most one. -/
theorem interlace_ordered {w : List W} (h : Ordered w) (t : Nat) :
    count (w.map Prod.fst) t ≤ count (w.map Prod.snd) t + 1 ∧
    count (w.map Prod.snd) t ≤ count (w.map Prod.fst) t + 1 := by
  induction w with
  | nil => simp [count]
  | cons x xs ih =>
    rcases List.pairwise_cons.mp h with ⟨hh,ht⟩
    simp only [List.map_cons,count_cons]
    by_cases hcut : max x.1 x.2 < t
    · have h1 : x.1 < t := by omega
      have h2 : x.2 < t := by omega
      have ht' := ih ht
      simp [h1,h2]; omega
    · have hp : count (xs.map Prod.fst) t = 0 := count_zero _ _ (by
        intro y hy
        obtain ⟨z,hz,hzy⟩ := List.mem_map.mp hy
        have hs := hh z hz
        unfold Sep at hs
        omega)
      have hq : count (xs.map Prod.snd) t = 0 := count_zero _ _ (by
        intro y hy
        obtain ⟨z,hz,hzy⟩ := List.mem_map.mp hy
        have hs := hh z hz
        unfold Sep at hs
        omega)
      rw [hp,hq]
      split <;> split <;> omega

theorem interlace {p q : Times} (h : Aligned p q) (t : Nat) :
    count p t ≤ count q t + 1 ∧ count q t ≤ count p t + 1 := by
  obtain ⟨w,hw,hp,hq⟩ := h
  rw [←hp,←hq]
  exact interlace_ordered hw t

/-- Remove the first event in each aligned word. -/
theorem align_tail {p q : Times} {a b : Nat} (h : Aligned (a::p) (b::q)) :
    Aligned p q := by
  obtain ⟨w,hw,hp,hq⟩ := h
  cases w with
  | nil => simp at hp
  | cons x xs =>
    simp at hp hq
    exact ⟨xs,(List.pairwise_cons.mp hw).2,hp.2,hq.2⟩

/-- All recorded pairs are common diagonal entries; a cross-side deletion merges
    the two adjacent surviving pairs into one. This preserves separation. -/
theorem merge_cross {u v : List W} {l z r : W}
    (h : Ordered (u ++ [l,z,r] ++ v)) :
    Ordered (u ++ [(r.1,l.2)] ++ v) ∧ Ordered (u ++ [(l.1,r.2)] ++ v) := by
  unfold Ordered at *
  have huv := List.pairwise_append.mp h
  have hu := List.pairwise_append.mp huv.1
  have hleft := hu.2.2
  have hright := huv.2.2
  have hcross : ∀ a ∈ u, ∀ b ∈ v, Sep a b := by
    intro a ha b hb
    exact hright a (List.mem_append_left _ ha) b hb
  constructor <;> apply List.pairwise_append.mpr <;> refine ⟨?_,huv.2.1,?_⟩
  · apply List.pairwise_append.mpr
    refine ⟨hu.1,by simp,?_⟩
    intro a ha b hb
    simp at hb; subst b
    have hl := hleft a ha l (by simp)
    have hr := hleft a ha r (by simp)
    unfold Sep at *; omega
  · intro a ha b hb
    rcases List.mem_append.mp ha with hm | hm
    · exact hcross a hm b hb
    · simp at hm; subst a
      have hl := hright l (by simp) b hb
      have hr := hright r (by simp) b hb
      unfold Sep at *; omega
  · apply List.pairwise_append.mpr
    refine ⟨hu.1,by simp,?_⟩
    intro a ha b hb
    simp at hb; subst b
    have hl := hleft a ha l (by simp)
    have hr := hleft a ha r (by simp)
    unfold Sep at *; omega
  · intro a ha b hb
    rcases List.mem_append.mp ha with hm | hm
    · exact hcross a hm b hb
    · simp at hm; subst a
      have hl := hright l (by simp) b hb
      have hr := hright r (by simp) b hb
      unfold Sep at *; omega


/-- The deletion of two neighboring entries, one being the common record r. -/
def PairDelete (r : Nat) (left : Bool) (p p' : Times) : Prop :=
  ∃ u v a, p = u ++ (if left then [a,r] else [r,a]) ++ v ∧ p' = u ++ v

/-- A common record in a separated alignment has a unique diagonal pair. -/
theorem common_split {w : List W} (h : Ordered w) {r : Nat}
    (hp : r ∈ w.map Prod.fst) (hq : r ∈ w.map Prod.snd) :
    ∃ u v, w = u ++ [(r,r)] ++ v := by
  obtain ⟨u,v,he⟩ := List.mem_iff_append.mp (common_diagonal h hp hq)
  exact ⟨u,v,by simpa using he⟩

/-- A strictly ordered list has a unique split around a specified entry. -/
theorem unique_split {l u v u' v' : Times} {r : Nat}
    (h : l.Pairwise (· < ·)) (h1 : l = u ++ r :: v) (h2 : l = u' ++ r :: v') :
    u = u' ∧ v = v' := by
  subst l
  induction u generalizing u' with
  | nil =>
    cases u' with
    | nil => simpa using h2
    | cons a as =>
      have har : r = a := by simpa using congrArg List.head? h2
      subst a
      have hh := (List.pairwise_cons.mp h).1 r
      have hm : r ∈ v := by
        have : r :: v = r :: (as ++ r :: v') := h2
        have ht : v = as ++ r :: v' := (List.cons.inj this).2
        simp [ht]
      exact False.elim (Nat.lt_irrefl _ (hh hm))
  | cons a as ih =>
    simp only [List.cons_append] at h h2
    cases u' with
    | nil =>
      have har : a = r := by simpa using congrArg List.head? h2
      subst a
      have hh := (List.pairwise_cons.mp h).1 r (by simp)
      exact False.elim (Nat.lt_irrefl _ hh)
    | cons b bs =>
      have he := List.cons.inj h2
      have ht := ih (List.pairwise_cons.mp h).2 he.2
      exact ⟨by simp [he.1,ht.1],ht.2⟩

/-- The record belongs to the original list. -/
theorem pair_record_mem {r : Nat} {s : Bool} {p p' : Times}
    (h : PairDelete r s p p') : r ∈ p := by
  obtain ⟨u,v,a,hp,_⟩ := h
  cases s <;> simp [hp]

theorem left_canonical {u v out : Times} {r : Nat}
    (ho : (u ++ r :: v).Pairwise (· < ·))
    (h : PairDelete r true (u ++ r :: v) out) :
    u ≠ [] ∧ out = u.dropLast ++ v := by
  obtain ⟨p,q,a,hp,hq⟩ := h
  have he : u ++ r :: v = (p ++ [a]) ++ r :: q := by
    simpa [List.append_assoc] using hp
  obtain ⟨hu,hv⟩ := unique_split ho rfl he
  subst u; subst v
  exact ⟨by simp,by simpa using hq⟩

theorem right_canonical {u v out : Times} {r : Nat}
    (ho : (u ++ r :: v).Pairwise (· < ·))
    (h : PairDelete r false (u ++ r :: v) out) :
    v ≠ [] ∧ out = u ++ v.tail := by
  obtain ⟨p,q,a,hp,hq⟩ := h
  have he : u ++ r :: v = p ++ r :: a :: q := by
    simpa [List.append_assoc] using hp
  obtain ⟨hu,hv⟩ := unique_split ho rfl he
  subst u; subst v
  exact ⟨by simp,by simpa using hq⟩

/-- A same-side deletion removes precisely the same two pair indices. -/
theorem same_side_sublist {w : List W} {r : Nat} {s : Bool} {p' q' : Times}
    (ho : Ordered w) (hp : PairDelete r s (w.map Prod.fst) p')
    (hq : PairDelete r s (w.map Prod.snd) q') :
    ∃ w' : List W, w'.Sublist w ∧ w'.map Prod.fst = p' ∧ w'.map Prod.snd = q' := by
  obtain ⟨u,v,hw⟩ := common_split ho (pair_record_mem hp) (pair_record_mem hq)
  subst w
  have hpord := (ordered_maps ho).1
  have hqord := (ordered_maps ho).2
  simp only [List.map_append,List.map_cons,List.append_assoc,List.singleton_append] at hp hq hpord hqord
  cases s with
  | true =>
    obtain ⟨hpn,hp'⟩ := left_canonical hpord hp
    obtain ⟨hqn,hq'⟩ := left_canonical hqord hq
    have hun : u ≠ [] := by intro he; simp [he] at hpn
    rcases List.eq_nil_or_concat u with he | ⟨u0,l,hu⟩
    · exact False.elim (hun he)
    · have huf : u = u0 ++ [l] := by simpa [List.concat_eq_append] using hu
      subst u
      refine ⟨u0 ++ v,?_,?_,?_⟩
      · simpa [List.append_assoc] using (List.Sublist.refl v).cons (r,r) |>.cons l |>.append_left u0
      · simpa [List.map_append,List.append_assoc] using hp'.symm
      · simpa [List.map_append,List.append_assoc] using hq'.symm
  | false =>
    obtain ⟨hpn,hp'⟩ := right_canonical hpord hp
    obtain ⟨hqn,hq'⟩ := right_canonical hqord hq
    have hvn : v ≠ [] := by intro he; simp [he] at hpn
    obtain ⟨z,v0,hv⟩ := List.exists_cons_of_ne_nil hvn
    subst v
    refine ⟨u ++ v0,?_,?_,?_⟩
    · simpa [List.append_assoc] using (List.Sublist.refl v0).cons z |>.cons (r,r) |>.append_left u
    · simpa [List.map_append] using hp'.symm
    · simpa [List.map_append] using hq'.symm

/-- Pair deletion with opposite sides merges the two neighbors. -/
theorem cross_side_align {w : List W} {r : Nat} {p' q' : Times}
    (ho : Ordered w) (hp : PairDelete r true (w.map Prod.fst) p')
    (hq : PairDelete r false (w.map Prod.snd) q') : Aligned p' q' := by
  obtain ⟨u,v,hw⟩ := common_split ho (pair_record_mem hp) (pair_record_mem hq)
  subst w
  have hpord := (ordered_maps ho).1
  have hqord := (ordered_maps ho).2
  simp only [List.map_append,List.map_cons,List.append_assoc,List.singleton_append] at hp hq hpord hqord
  obtain ⟨hpn,hp'⟩ := left_canonical hpord hp
  obtain ⟨hqn,hq'⟩ := right_canonical hqord hq
  have hun : u ≠ [] := by intro he; simp [he] at hpn
  have hvn : v ≠ [] := by intro he; simp [he] at hqn
  rcases List.eq_nil_or_concat u with he | ⟨u0,l,hu⟩
  · exact False.elim (hun he)
  · have huf : u = u0 ++ [l] := by simpa [List.concat_eq_append] using hu
    subst u
    obtain ⟨z,v0,hv⟩ := List.exists_cons_of_ne_nil hvn
    subst v
    have hmerge : Ordered (u0 ++ [l,(r,r),z] ++ v0) := by simpa [List.append_assoc] using ho
    refine ⟨u0 ++ [(z.1,l.2)] ++ v0,(merge_cross hmerge).1,?_,?_⟩
    · simpa [List.map_append,List.append_assoc] using hp'.symm
    · simpa [List.map_append,List.append_assoc] using hq'.symm

theorem align_symm {p q : Times} (h : Aligned p q) : Aligned q p := by
  obtain ⟨w,hw,hp,hq⟩ := h
  refine ⟨w.map Prod.swap,?_,?_,?_⟩
  · apply List.Pairwise.map Prod.swap _ hw
    intro a b hab
    simpa [Sep, Nat.max_comm, Nat.min_comm] using hab
  · simpa [List.map_map,Function.comp_def] using hq
  · simpa [List.map_map,Function.comp_def] using hp

theorem align_delete_pair {p q p' q' : Times} {r : Nat} {s t : Bool}
    (h : Aligned p q) (hp : PairDelete r s p p') (hq : PairDelete r t q q') :
    Aligned p' q' := by
  obtain ⟨w,hw,heqP,heqQ⟩ := h
  subst p; subst q
  by_cases hs : s = t
  · subst t
    obtain ⟨w',hsub,hp',hq'⟩ := same_side_sublist hw hp hq
    exact ⟨w',List.Pairwise.sublist hsub hw,hp',hq'⟩
  · cases s <;> cases t
    · simp at hs
    · have hswap : Aligned (w.map Prod.snd) (w.map Prod.fst) := align_symm ⟨w,hw,rfl,rfl⟩
      obtain ⟨v,hv,hvQ,hvP⟩ := hswap
      rw [←hvQ] at hq; rw [←hvP] at hp
      exact align_symm (cross_side_align hv hq hp)
    · exact cross_side_align hw hp hq
    · simp at hs

/-- Equal second coordinates in a separated list belong to the same pair. -/
theorem unique_second {w : List W} (h : Ordered w) {a b : W}
    (ha : a ∈ w) (hb : b ∈ w) (he : a.2 = b.2) : a = b := by
  induction w with
  | nil => simp at ha
  | cons x xs ih =>
    rcases List.pairwise_cons.mp h with ⟨hx,ht⟩
    rcases List.mem_cons.mp ha with hax | hax
    · subst a
      rcases List.mem_cons.mp hb with hbx | hbx
      · exact hbx.symm
      · have := (sep_bounds (hx b hbx)).2.2.2
        omega
    · rcases List.mem_cons.mp hb with hbx | hbx
      · subst b
        have := (sep_bounds (hx a hax)).2.2.2
        omega
      · exact ih ht hax hbx

/-- The key new alignment fact: a common surviving time deleted on one side
    cannot survive a same-orientation pair deletion on the other side. -/
theorem same_side_preserves_common {p q p' q' : Times} {r a : Nat} {s : Bool}
    (h : Aligned p q) (hp : PairDelete r s p p') (hq : PairDelete r s q q')
    (haP : a ∈ p) (haQ : a ∈ q) (haQ' : a ∈ q') : a ∈ p' := by
  obtain ⟨w,hw,heP,heQ⟩ := h
  subst p; subst q
  have hd := common_diagonal hw haP haQ
  obtain ⟨w',hsub,hp',hq'⟩ := same_side_sublist hw hp hq
  rw [←hq'] at haQ'
  obtain ⟨x,hx,hxe⟩ := List.mem_map.mp haQ'
  have he : x = (a,a) := unique_second hw (hsub.subset hx) hd hxe
  subst x
  rw [←hp']
  exact List.mem_map.mpr ⟨(a,a),hx,rfl⟩


abbrev Word := Nat → Nat

def reduced (P : Word) (N k : Nat) : Times := (List.range N).filter (fun t => P t < k)

theorem reduced_mem {P : Word} {N k t : Nat} :
    t ∈ reduced P N k ↔ t < N ∧ P t < k := by
  simp [reduced]

theorem reduced_ordered (P : Word) (N k : Nat) :
    (reduced P N k).Pairwise (· < ·) :=
  List.Pairwise.filter _ List.pairwise_lt_range

theorem reduced_filter (P : Word) (N j : Nat) :
    reduced P N j = (reduced P N (j+1)).filter (fun t => P t < j) := by
  simp only [reduced,List.filter_filter]
  apply List.filter_congr
  intro x hx
  by_cases h : P x < j <;> simp [h] <;> omega

/-- In a strictly ordered list, a minimal member is its head. -/
theorem minimal_head {l : Times} {a : Nat} (ho : l.Pairwise (· < ·))
    (ha : a ∈ l) (hmin : ∀ x ∈ l, a ≤ x) : ∃ v, l = a :: v := by
  cases l with
  | nil => simp at ha
  | cons x xs =>
    rcases List.mem_cons.mp ha with he | hm
    · subst x; exact ⟨xs,rfl⟩
    · have hlt := (List.pairwise_cons.mp ho).1 a hm
      have hge := hmin x (by simp)
      omega

/-- Adjacent in the filtered label order means no other surviving time is
    strictly between the two occurrences. -/
theorem adjacent_split {l : Times} {a b : Nat} (ho : l.Pairwise (· < ·))
    (ha : a ∈ l) (hb : b ∈ l) (hab : a < b)
    (hmid : ∀ x ∈ l, a < x → x < b → False) :
    ∃ u v, l = u ++ [a,b] ++ v := by
  obtain ⟨u,v,he⟩ := List.mem_iff_append.mp ha
  subst l
  have hsplit := List.pairwise_append.mp ho
  have hbv : b ∈ v := by
    rcases List.mem_append.mp hb with hbu | hba
    · have hlt := hsplit.2.2 b hbu a (by simp)
      omega
    · rcases List.mem_cons.mp hba with he | hm
      · omega
      · exact hm
  have hmin : ∀ x ∈ v, b ≤ x := by
    intro x hx
    have hax := (List.pairwise_cons.mp hsplit.2.1).1 x hx
    apply Classical.byContradiction
    intro hn
    exact hmid x (by simp [hx]) hax (by omega)
  obtain ⟨v0,hv⟩ := minimal_head (List.pairwise_cons.mp hsplit.2.1).2 hbv hmin
  subst v
  exact ⟨u,v0,by simp [List.append_assoc]⟩

/-- A legal pair with explicitly specified two occurrences. -/
structure PairEvents (P : Word) (N j a r : Nat) : Prop where
  ha : a < N
  hr : r < N
  distinct : a ≠ r
  exact_events : ∀ t, t < N → (P t = j ↔ t = a ∨ t = r)
  block : ∀ t, min a r < t → t < max a r → j ≤ P t

theorem pair_reduction {P : Word} {N j a r : Nat} (h : PairEvents P N j a r) :
    PairDelete r (decide (a < r)) (reduced P N (j+1)) (reduced P N j) := by
  have hPa : P a = j := (h.exact_events a h.ha).2 (Or.inl rfl)
  have hPr : P r = j := (h.exact_events r h.hr).2 (Or.inr rfl)
  let l := reduced P N (j+1)
  have ho : l.Pairwise (· < ·) := reduced_ordered P N (j+1)
  have ha : a ∈ l := reduced_mem.mpr ⟨h.ha,by omega⟩
  have hr : r ∈ l := reduced_mem.mpr ⟨h.hr,by omega⟩
  have hmid : ∀ x ∈ l, min a r < x → x < max a r → False := by
    intro x hx h1 h2
    have ⟨hxn,hxj⟩ := reduced_mem.mp hx
    have hb := h.block x h1 h2
    have hxj' : P x = j := by omega
    rcases (h.exact_events x hxn).1 hxj' with he | he <;> omega
  by_cases har : a < r
  · have hm : ∀ x ∈ l, a < x → x < r → False := by
      intro x hx h1 h2
      exact hmid x hx (by omega) (by omega)
    obtain ⟨u,v,he⟩ := adjacent_split ho ha hr har hm
    refine ⟨u,v,a,by simpa [har] using he,?_⟩
    rw [reduced_filter P N j,show reduced P N (j+1)=l from rfl,he]
    have horder : (u ++ [a,r] ++ v).Pairwise (· < ·) := he ▸ ho
    have hsplit := List.pairwise_append.mp horder
    have hpre := List.pairwise_append.mp hsplit.1
    have hu : u.filter (fun t => P t < j) = u := List.filter_eq_self.mpr (by
      intro x hx
      have hxmem : x ∈ l := by simp [he,hx]
      have ⟨hxn,hxj⟩ := reduced_mem.mp hxmem
      have hxa := hpre.2.2 x hx a (by simp)
      have hxne : P x ≠ j := by
        intro hh
        rcases (h.exact_events x hxn).1 hh with he' | he' <;> omega
      simp; omega)
    have hv : v.filter (fun t => P t < j) = v := List.filter_eq_self.mpr (by
      intro x hx
      have hxmem : x ∈ l := by simp [he,hx]
      have ⟨hxn,hxj⟩ := reduced_mem.mp hxmem
      have hrx := hsplit.2.2 r (by simp) x hx
      have hxne : P x ≠ j := by
        intro hh
        rcases (h.exact_events x hxn).1 hh with he' | he' <;> omega
      simp; omega)
    simp [List.filter_append,hu,hv,hPa,hPr]
  · have hra : r < a := by have := h.distinct; omega
    have hm : ∀ x ∈ l, r < x → x < a → False := by
      intro x hx h1 h2
      exact hmid x hx (by omega) (by omega)
    obtain ⟨u,v,he⟩ := adjacent_split ho hr ha hra hm
    refine ⟨u,v,a,by simpa [har] using he,?_⟩
    rw [reduced_filter P N j,show reduced P N (j+1)=l from rfl,he]
    have horder : (u ++ [r,a] ++ v).Pairwise (· < ·) := he ▸ ho
    have hsplit := List.pairwise_append.mp horder
    have hpre := List.pairwise_append.mp hsplit.1
    have hu : u.filter (fun t => P t < j) = u := List.filter_eq_self.mpr (by
      intro x hx
      have hxmem : x ∈ l := by simp [he,hx]
      have ⟨hxn,hxj⟩ := reduced_mem.mp hxmem
      have hxr := hpre.2.2 x hx r (by simp)
      have hxne : P x ≠ j := by
        intro hh
        rcases (h.exact_events x hxn).1 hh with he' | he' <;> omega
      simp; omega)
    have hv : v.filter (fun t => P t < j) = v := List.filter_eq_self.mpr (by
      intro x hx
      have hxmem : x ∈ l := by simp [he,hx]
      have ⟨hxn,hxj⟩ := reduced_mem.mp hxmem
      have hax := hsplit.2.2 a (by simp) x hx
      have hxne : P x ≠ j := by
        intro hh
        rcases (h.exact_events x hxn).1 hh with he' | he' <;> omega
      simp; omega)
    simp [List.filter_append,hu,hv,hPa,hPr]

structure SingleEvent (P : Word) (N j a : Nat) : Prop where
  ha : a < N
  exact_event : ∀ t, t < N → (P t = j ↔ t = a)
  block : ∀ t, t < a → j ≤ P t

theorem single_reduction {P : Word} {N j a : Nat} (h : SingleEvent P N j a) :
    reduced P N (j+1) = a :: reduced P N j := by
  have hPa : P a = j := (h.exact_event a h.ha).2 rfl
  let l := reduced P N (j+1)
  have ho : l.Pairwise (· < ·) := reduced_ordered P N (j+1)
  have ha : a ∈ l := reduced_mem.mpr ⟨h.ha,by omega⟩
  have hmin : ∀ x ∈ l, a ≤ x := by
    intro x hx
    have ⟨hxn,hxj⟩ := reduced_mem.mp hx
    apply Classical.byContradiction
    intro hn
    have hb := h.block x (by omega)
    have he := (h.exact_event x hxn).1 (by omega)
    omega
  obtain ⟨v,he⟩ := minimal_head ho ha hmin
  have hv : v.filter (fun t => P t < j) = v := List.filter_eq_self.mpr (by
    intro x hx
    have hxmem : x ∈ l := by simp [he,hx]
    have ⟨hxn,hxj⟩ := reduced_mem.mp hxmem
    have hor : (a::v).Pairwise (· < ·) := he ▸ ho
    have hax := (List.pairwise_cons.mp hor).1 x hx
    have hxne : P x ≠ j := by
      intro hh
      have he' := (h.exact_event x hxn).1 hh
      omega
    simp; omega)
  rw [reduced_filter P N j,show reduced P N (j+1)=l from rfl,he]
  simp [hPa,hv]

theorem absent_reduction {P : Word} {N j : Nat} (h : ∀ t, t < N → P t ≠ j) :
    reduced P N (j+1) = reduced P N j := by
  unfold reduced
  apply List.filter_congr
  intro t ht
  have hne := h t (List.mem_range.mp ht)
  by_cases hp : P t < j <;> simp [hp] <;> omega

/-- Exact static stack interface: the initial multiplicity of each label is
    zero, one (an inherited singleton), or two with one common recorded time.
    The blocking conditions are precisely reverse Stirling stack legality. -/
def CommonStack (P Q : Word) (N J : Nat) : Prop :=
  (∀ t, t < N → P t < J ∧ Q t < J) ∧
  ∀ j, j < J →
    ((∀ t, t < N → P t ≠ j ∧ Q t ≠ j) ∨
    (∃ a b, SingleEvent P N j a ∧ SingleEvent Q N j b) ∨
    (∃ a b r, PairEvents P N j a r ∧ PairEvents Q N j b r))

theorem aligned_at {P Q : Word} {N J : Nat} (h : CommonStack P Q N J) :
    ∀ k, k ≤ J → Aligned (reduced P N k) (reduced Q N k) := by
  intro k hk
  have hbaseP : reduced P N J = List.range N := List.filter_eq_self.mpr (by
    intro t ht; simp; exact (h.1 t (List.mem_range.mp ht)).1)
  have hbaseQ : reduced Q N J = List.range N := List.filter_eq_self.mpr (by
    intro t ht; simp; exact (h.1 t (List.mem_range.mp ht)).2)
  have hbase : Aligned (reduced P N J) (reduced Q N J) := by
    rw [hbaseP,hbaseQ]
    exact align_self _ List.pairwise_lt_range
  have step : ∀ j, j < J → Aligned (reduced P N (j+1)) (reduced Q N (j+1)) →
      Aligned (reduced P N j) (reduced Q N j) := by
    intro j hj ha
    rcases h.2 j hj with h0 | h1 | h2
    · rwa [absent_reduction (fun t ht => (h0 t ht).1),absent_reduction (fun t ht => (h0 t ht).2)] at ha
    · obtain ⟨a,b,hp,hq⟩ := h1
      rw [single_reduction hp,single_reduction hq] at ha
      exact align_tail ha
    · obtain ⟨a,b,r,hp,hq⟩ := h2
      exact align_delete_pair ha (pair_reduction hp) (pair_reduction hq)
  have hind : ∀ d, d ≤ J → Aligned (reduced P N (J-d)) (reduced Q N (J-d)) := by
    intro d
    induction d with
    | zero => intro _; simpa using hbase
    | succ d ih =>
      intro hd
      have ha := ih (by omega)
      have he : J-d = (J-(d+1))+1 := by omega
      rw [he] at ha
      exact step _ (by omega) ha
  have he : J-(J-k)=k := by omega
  simpa [he] using hind (J-k) (by omega)

/-- A common survivor with different labels forces opposite pair orientations. -/
theorem opposite_at_common_time {P Q : Word} {N J j a b r : Nat}
    (h : CommonStack P Q N J) (hp : PairEvents P N j a r)
    (hq : PairEvents Q N j b r) (hj : j < J) (hlower : Q a < j) :
    (a < r ∧ r < b) ∨ (b < r ∧ r < a) := by
  have hPa := (hp.exact_events a hp.ha).2 (Or.inl rfl)
  have haP : a ∈ reduced P N (j+1) := reduced_mem.mpr ⟨hp.ha,by omega⟩
  have haQ : a ∈ reduced Q N (j+1) := reduced_mem.mpr ⟨hp.ha,by omega⟩
  have haQ' : a ∈ reduced Q N j := reduced_mem.mpr ⟨hp.ha,hlower⟩
  have ha := aligned_at h (j+1) (by omega)
  have hrp := pair_reduction hp
  have hrq := pair_reduction hq
  have hneq : decide (a < r) ≠ decide (b < r) := by
    intro he
    rw [←he] at hrq
    have hm := same_side_preserves_common ha hrp hrq haP haQ haQ'
    have := (reduced_mem.mp hm).2
    omega
  have hpne := hp.distinct
  have hqne := hq.distinct
  by_cases har : a < r <;> by_cases hbr : b < r <;> simp [har,hbr] at hneq ⊢ <;> omega


/-- Prefix counts in the literal finite chronological word. -/
def prefixCount (P : Word) (j t : Nat) : Nat := ((List.range t).filter fun s => P s < j).length

theorem prefix_step (P : Word) (j t : Nat) :
    prefixCount P j (t+1) = prefixCount P j t + (if P t < j then 1 else 0) := by
  unfold prefixCount
  rw [List.range_succ,List.filter_append,List.length_append]
  by_cases h : P t < j <;> simp [h]

theorem prefix_eq_of_agree {P Q : Word} {j t : Nat} (h : ∀ s, s < t → P s = Q s) :
    prefixCount P j t = prefixCount Q j t := by
  unfold prefixCount
  congr 1
  apply List.filter_congr
  intro x hx
  rw [h x (List.mem_range.mp hx)]

theorem prefix_eq_count {P : Word} {N j t : Nat} (ht : t ≤ N) :
    count (reduced P N j) t = prefixCount P j t := by
  have hrange : List.range N = List.range t ++ (List.range (N-t)).map (fun x => t+x) := by
    rw [←List.range_add]
    congr 1; omega
  unfold count reduced prefixCount
  rw [hrange,List.filter_append,List.filter_append]
  have hleft : ((List.range t).filter (fun s => P s < j)).filter (· < t) =
      (List.range t).filter (fun s => P s < j) := List.filter_eq_self.mpr (by
    intro x hx; exact decide_eq_true ((List.mem_range.mp (List.mem_filter.mp hx).1)))
  have hright : (((List.range (N-t)).map (fun x => t+x)).filter (fun s => P s < j)).filter (· < t) = [] := by
    apply List.filter_eq_nil_iff.mpr
    intro x hx
    obtain ⟨y,hy,he⟩ := List.mem_map.mp (List.mem_filter.mp hx).1
    simp; omega
  rw [hleft,hright,List.append_nil]

theorem prefix_rank {P Q : Word} {N J : Nat} (h : CommonStack P Q N J)
    {j t : Nat} (hj : j ≤ J) (ht : t ≤ N) :
    prefixCount P j t ≤ prefixCount Q j t + 1 ∧ prefixCount Q j t ≤ prefixCount P j t + 1 := by
  have h := interlace (aligned_at h j hj) t
  rwa [prefix_eq_count ht,prefix_eq_count ht] at h

/-- Once a prefixCount has reached the interlacing bound, no additional lower event
    can occur in the advanced path while the other path is blocked. -/
theorem saturated_interval {P Q : Word} {N J j a r : Nat} (h : CommonStack P Q N J)
    (hj : j ≤ J) (hr : r ≤ N) (har : a < r)
    (hstart : prefixCount Q j (a+1) = prefixCount P j (a+1)+1)
    (hblock : ∀ t, a < t → t < r → j ≤ P t) :
    ∀ t, a < t → t < r → j ≤ Q t := by
  have hsat : ∀ t, a+1 ≤ t → t ≤ r → prefixCount Q j t = prefixCount P j t + 1 := by
    intro t
    induction t with
    | zero => omega
    | succ t ih =>
      intro hlo hhi
      by_cases he : t = a
      · subst t; exact hstart
      · have htlo : a+1 ≤ t := by omega
        have hs := ih htlo (by omega)
        have hp := hblock t (by omega) (by omega)
        have hrank := prefix_rank h hj (show t+1 ≤ N by omega)
        rw [prefix_step P,prefix_step Q] at hrank ⊢
        have hpn : ¬ P t < j := by omega
        simp [hpn] at hrank ⊢
        by_cases hq : Q t < j
        · simp [hq] at hrank; omega
        · simp [hq]; omega
  intro t hat htr
  have hs := hsat t (by omega) (by omega)
  have hs' := hsat (t+1) (by omega) (by omega)
  rw [prefix_step P,prefix_step Q] at hs'
  have hp := hblock t hat htr
  have hpn : ¬ P t < j := by omega
  simp [hpn] at hs'
  by_cases hq : Q t < j
  · simp [hq] at hs'; omega
  · omega

/-- Strictly ordered finite lists are determined by their membership sets. -/
theorem sorted_ext {u v : Times} (hu : u.Pairwise (· < ·)) (hv : v.Pairwise (· < ·))
    (hm : ∀ x, x ∈ u ↔ x ∈ v) : u = v := by
  induction u generalizing v with
  | nil =>
    cases v with
    | nil => rfl
    | cons b bs => have := (hm b).2 (by simp); simp at this
  | cons a as ih =>
    cases v with
    | nil => have := (hm a).1 (by simp); simp at this
    | cons b bs =>
      have ha := (hm a).1 (by simp)
      have hb := (hm b).2 (by simp)
      have hab : a = b := by
        rcases List.mem_cons.mp ha with he | hmem
        · exact he
        · have hba := (List.pairwise_cons.mp hv).1 a hmem
          rcases List.mem_cons.mp hb with he | hmem'
          · omega
          · have hab := (List.pairwise_cons.mp hu).1 b hmem'
            omega
      subst b
      congr 1
      apply ih (List.pairwise_cons.mp hu).2 (List.pairwise_cons.mp hv).2
      intro x
      constructor
      · intro hx
        have he := (hm x).1 (by simp [hx])
        rcases List.mem_cons.mp he with he | hmem
        · have := (List.pairwise_cons.mp hu).1 x hx; omega
        · exact hmem
      · intro hx
        have he := (hm x).2 (by simp [hx])
        rcases List.mem_cons.mp he with he | hmem
        · have := (List.pairwise_cons.mp hv).1 x hx; omega
        · exact hmem

def occurs (P : Word) (N j : Nat) : Times := (List.range N).filter (fun t => P t = j)

def future (P : Word) (N j t : Nat) : Nat := ((occurs P N j).filter (fun s => t ≤ s)).length

theorem occurs_mem {P : Word} {N j t : Nat} : t ∈ occurs P N j ↔ t < N ∧ P t = j := by
  simp [occurs]

theorem occurs_ordered (P : Word) (N j : Nat) : (occurs P N j).Pairwise (· < ·) :=
  List.Pairwise.filter _ List.pairwise_lt_range

theorem future_absent {P : Word} {N j : Nat} (h : ∀ t, t < N → P t ≠ j) (t : Nat) :
    future P N j t = 0 := by
  have he : occurs P N j = [] := by
    apply List.filter_eq_nil_iff.mpr
    intro x hx
    simp; exact h x (List.mem_range.mp hx)
  simp [future,he]

theorem future_single {P : Word} {N j a : Nat} (h : SingleEvent P N j a) (t : Nat) :
    future P N j t = if t ≤ a then 1 else 0 := by
  have he : occurs P N j = [a] := by
    apply sorted_ext (occurs_ordered P N j) (by simp)
    intro x
    rw [occurs_mem]
    simp only [List.mem_singleton]
    constructor
    · intro hx; exact (h.exact_event x hx.1).1 hx.2
    · intro hx; subst x; exact ⟨h.ha,(h.exact_event a h.ha).2 rfl⟩
  by_cases ht : t ≤ a <;> simp [future,he,ht]

theorem future_pair {P : Word} {N j a r : Nat} (h : PairEvents P N j a r) (t : Nat) :
    future P N j t = (if t ≤ a then 1 else 0) + (if t ≤ r then 1 else 0) := by
  have hne := h.distinct
  by_cases har : a < r
  · have he : occurs P N j = [a,r] := by
      apply sorted_ext (occurs_ordered P N j) (by simp [har])
      intro x
      rw [occurs_mem]
      simp only [List.mem_cons,List.not_mem_nil,or_false]
      constructor
      · intro hx; exact (h.exact_events x hx.1).1 hx.2
      · intro hx
        rcases hx with he | he <;> subst x
        · exact ⟨h.ha,(h.exact_events a h.ha).2 (Or.inl rfl)⟩
        · exact ⟨h.hr,(h.exact_events r h.hr).2 (Or.inr rfl)⟩
    by_cases hta : t ≤ a <;> by_cases htr : t ≤ r <;> simp [future,he,hta,htr]
  · have hra : r < a := by omega
    have he : occurs P N j = [r,a] := by
      apply sorted_ext (occurs_ordered P N j) (by simp [hra])
      intro x
      rw [occurs_mem]
      simp only [List.mem_cons,List.not_mem_nil,or_false]
      constructor
      · intro hx; exact ((h.exact_events x hx.1).1 hx.2).symm
      · intro hx
        rcases hx with he | he <;> subst x
        · exact ⟨h.hr,(h.exact_events r h.hr).2 (Or.inr rfl)⟩
        · exact ⟨h.ha,(h.exact_events a h.ha).2 (Or.inl rfl)⟩
    by_cases hta : t ≤ a <;> by_cases htr : t ≤ r <;> simp [future,he,hta,htr]

/-- At a legal lower event, the two events of a higher pair are either both
    past or both future; the common record decides which. -/
theorem higher_pair_future {P : Word} {N j k a r t : Nat}
    (h : PairEvents P N k a r) (ht : t < N) (hj : P t = j) (hjk : j < k) :
    future P N k t = if t ≤ r then 2 else 0 := by
  have hneA : t ≠ a := by
    intro he; subst t
    have := (h.exact_events a h.ha).2 (Or.inl rfl); omega
  have hneR : t ≠ r := by
    intro he; subst t
    have := (h.exact_events r h.hr).2 (Or.inr rfl); omega
  have hsame : t ≤ a ↔ t ≤ r := by
    constructor <;> intro hh
    · apply Classical.byContradiction
      intro hn
      have hb := h.block t (by omega) (by omega)
      omega
    · apply Classical.byContradiction
      intro hn
      have hb := h.block t (by omega) (by omega)
      omega
  rw [future_pair h]
  by_cases htr : t ≤ r
  · have hta := hsame.mpr htr
    simp [htr,hta]
  · have hta : ¬t ≤ a := fun ha => htr (hsame.mp ha)
    simp [htr,hta]

theorem higher_single_past {P : Word} {N j k a t : Nat}
    (h : SingleEvent P N k a) (ht : t < N) (hj : P t = j) (hjk : j < k) :
    future P N k t = 0 := by
  have hlt : a < t := by
    apply Classical.byContradiction
    intro hn
    by_cases he : t = a
    · subst t; have := (h.exact_event a h.ha).2 rfl; omega
    · have := h.block t (by omega); omega
  simp [future_single h,show ¬t ≤ a by omega]

/-- Identical higher counts at every common recorded event, deduced from
    literal occurrences and stack legality, not assumed as an axiom. -/
theorem common_higher_counts {P Q : Word} {N J t j : Nat}
    (h : CommonStack P Q N J) (ht : t < N) (hp : P t = j) (hq : Q t = j) :
    ∀ k, j < k → future P N k t = future Q N k t := by
  intro k hk
  by_cases hkJ : k < J
  · rcases h.2 k hkJ with h0 | h1 | h2
    · rw [future_absent (fun s hs => (h0 s hs).1),future_absent (fun s hs => (h0 s hs).2)]
    · obtain ⟨a,b,ha,hb⟩ := h1
      rw [higher_single_past ha ht hp hk,higher_single_past hb ht hq hk]
    · obtain ⟨a,b,r,ha,hb⟩ := h2
      rw [higher_pair_future ha ht hp hk,higher_pair_future hb ht hq hk]
  · have ha : ∀ s, s < N → P s ≠ k := by intro s hs; have := (h.1 s hs).1; omega
    have hb : ∀ s, s < N → Q s ≠ k := by intro s hs; have := (h.1 s hs).2; omega
    rw [future_absent ha,future_absent hb]


/-- Carry data of a literal reverse parking history. All counts in the
    Lindley recurrence are the actual remaining occurrences of the word;
    there are no independent free count variables. Labels are zero-based. -/
structure CarryTrace (P d : Word) (N : Nat) (q : Nat → Nat → Nat) : Prop where
  step : ∀ t, t < N → ∀ k,
    q (t+1) k = if P t ≤ k ∧ k < P t+d t then q t k-1 else q t k
  zero : ∀ t, t < N → q t (P t+d t) = 0
  positive : ∀ t, t < N → ∀ k, P t ≤ k → k < P t+d t → 0 < q t k
  recurrence : ∀ t, t < N → ∀ k,
    q t (k+1) = q t k + future P N (k+1) t - 1

theorem carry_prefix_equal {P Q d : Word} {N a : Nat} {p q : Nat → Nat → Nat}
    (hp : CarryTrace P d N p) (hq : CarryTrace Q d N q)
    (hinit : ∀ k, p 0 k = q 0 k) (hagree : ∀ t, t < a → P t = Q t)
    (ha : a ≤ N) : ∀ k, p a k = q a k := by
  have h : ∀ t, t ≤ a → ∀ k, p t k = q t k := by
    intro t
    induction t with
    | zero => intro _; exact hinit
    | succ t ih =>
      intro ht k
      have he := ih (by omega) k
      rw [hp.step t (by omega), hq.step t (by omega), hagree t (by omega), he]
  exact h a (by omega)

/-- Equal first-zero endpoints in identical higher count tails force equal
    carry at their common start. The backward induction includes d=0. -/
theorem same_tail_same_zero {P Q d : Word} {N t j : Nat} {p q : Nat → Nat → Nat}
    (hp : CarryTrace P d N p) (hq : CarryTrace Q d N q) (ht : t < N)
    (hP : P t = j) (hQ : Q t = j)
    (hc : ∀ k, j < k → future P N k t = future Q N k t) : p t j = q t j := by
  have hback : ∀ z, z ≤ d t → p t (j+d t-z) = q t (j+d t-z) := by
    intro z
    induction z with
    | zero =>
      intro _
      have h1 := hp.zero t ht
      have h2 := hq.zero t ht
      simp [hP,hQ] at h1 h2
      simpa using h1.trans h2.symm
    | succ z ih =>
      intro hz
      let k := j+d t-(z+1)
      have hkj : j ≤ k := by dsimp [k]; omega
      have hkb : k < j+d t := by dsimp [k]; omega
      have hk1 : k+1 = j+d t-z := by dsimp [k]; omega
      have he := ih (by omega)
      rw [←hk1] at he
      have hp1 := hp.positive t ht k (by omega) (by omega)
      have hq1 := hq.positive t ht k (by omega) (by omega)
      have hc1 := hc (k+1) (by omega)
      rw [hp.recurrence t ht k,hq.recurrence t ht k,hc1] at he
      have heq : p t k = q t k := by omega
      exact heq
  have hfin := hback (d t) (by omega)
  have he : j+d t-d t = j := by omega
  simpa [he] using hfin

/-- In a common state, two unequal starts with equal positive displacement
    cannot have the lower interval reaching the higher start. -/
theorem lower_ends_before {P Q d : Word} {N a j : Nat} {p q : Nat → Nat → Nat}
    (hp : CarryTrace P d N p) (hq : CarryTrace Q d N q) (ha : a < N)
    (hP : P a = j) (hlower : Q a < j) (hd : 0 < d a)
    (heq : ∀ k, p a k = q a k) : Q a+d a < j := by
  apply Classical.byContradiction
  intro hn
  have hstart : P a ≤ Q a+d a := by omega
  have hend : Q a+d a < P a+d a := by omega
  have hpos := hp.positive a ha (Q a+d a) hstart hend
  have hz := hq.zero a ha
  have he := heq (Q a+d a)
  omega

/-- All events strictly above a label leave its carry unchanged. -/
theorem carry_unchanged {P d : Word} {N a r j : Nat} {q : Nat → Nat → Nat}
    (h : CarryTrace P d N q) (hr : r ≤ N) (har : a ≤ r)
    (hupper : ∀ t, a ≤ t → t < r → j < P t) : q r j = q a j := by
  have he : ∀ t, a ≤ t → t ≤ r → q t j = q a j := by
    intro t
    induction t with
    | zero =>
      intro h0 _
      have he0 : a = 0 := by omega
      rw [he0]
    | succ t ih =>
      intro hlo hhi
      by_cases ht : a = t+1
      · rw [ht]
      · have hat : a ≤ t := by omega
        have hu := hupper t hat (by omega)
        rw [h.step t (by omega)]
        have hne : ¬ (P t ≤ j ∧ j < P t+d t) := by omega
        simp [hne]
        exact ih hat (by omega)
  exact he r har (by omega)

/-- A nonidentical pair of finite words has a first differing time. -/
theorem first_mismatch (P Q : Word) (N : Nat) :
    (∀ t, t < N → P t = Q t) ∨
    (∃ a, a < N ∧ P a ≠ Q a ∧ ∀ t, t < a → P t = Q t) := by
  induction N with
  | zero => exact Or.inl (by omega)
  | succ N ih =>
    rcases ih with hag | ⟨a,ha,hm,hbefore⟩
    · by_cases he : P N = Q N
      · left; intro t ht; by_cases h : t = N
        · simpa [h] using he
        · exact hag t (by omega)
      · exact Or.inr ⟨N,by omega,he,hag⟩
    · exact Or.inr ⟨a,by omega,hm,hbefore⟩

/-- Stack legality and the aligned reduction force the first differing higher
    label to be a hidden opening in P and a recorded opening in Q. -/
theorem first_mismatch_pair {P Q : Word} {N J a j : Nat}
    (h : CommonStack P Q N J) (ha : a < N) (hP : P a = j) (hlower : Q a < j)
    (hagree : ∀ t, t < a → P t = Q t) :
    ∃ b r, PairEvents P N j a r ∧ PairEvents Q N j b r ∧ a < r ∧ r < b := by
  have hj : j < J := by have := (h.1 a ha).1; omega
  rcases h.2 j hj with h0 | h1 | h2
  · exact False.elim ((h0 a ha).1 hP)
  · obtain ⟨u,v,hp,hq⟩ := h1
    have hau : a = u := (hp.exact_event a ha).1 hP
    have hav : a < v := by
      apply Classical.byContradiction
      intro hn
      by_cases he : v = a
      · subst v; have := (hq.exact_event a hq.ha).2 rfl; omega
      · have hvlt : v < a := by omega
        have hvQ := (hq.exact_event v hq.ha).2 rfl
        have hvP : P v = j := by rw [hagree v hvlt,hvQ]
        have := (hp.exact_event v hq.ha).1 hvP
        omega
    have := hq.block a hav
    omega
  · obtain ⟨u,b,r,hp,hq⟩ := h2
    have haeq := (hp.exact_events a ha).1 hP
    have harne : a ≠ r := by
      intro he; subst r
      have := (hq.exact_events a hq.hr).2 (Or.inr rfl); omega
    have hau : a = u := by omega
    subst u
    rcases opposite_at_common_time h hp hq hj hlower with ⟨har,hrb⟩ | ⟨hbr,hra⟩
    · exact ⟨b,r,hp,hq,har,hrb⟩
    · have hba : b < a := by omega
      have hbQ := (hq.exact_events b hq.ha).2 (Or.inl rfl)
      have hbP : P b = j := by rw [hagree b hba,hbQ]
      have := (hp.exact_events b hq.ha).1 hbP
      omega

/-- The complete first mismatch contradiction, with literal finite words,
    initial carry equality, and the actual reverse parking carry recurrence. -/
theorem no_first_high_mismatch {P Q d : Word} {N J a : Nat} {p q : Nat → Nat → Nat}
    (hs : CommonStack P Q N J) (hp : CarryTrace P d N p) (hq : CarryTrace Q d N q)
    (hinit : ∀ k, p 0 k = q 0 k) (ha : a < N) (hlower : Q a < P a)
    (hagree : ∀ t, t < a → P t = Q t) : False := by
  let j := P a
  have hP : P a = j := rfl
  have hj : j < J := (hs.1 a ha).1
  obtain ⟨b,r,hpPair,hqPair,har,hrb⟩ := first_mismatch_pair hs ha hP hlower hagree
  have hqbefore := carry_prefix_equal hp hq hinit hagree (by omega)
  have hfuture : future P N j a = 2 := by
    rw [future_pair hpPair]
    simp [show a ≤ r by omega]
  have hjpos : 0 < j := by omega
  have hrec := hp.recurrence a ha (j-1)
  have he : j-1+1 = j := by omega
  rw [he,hfuture] at hrec
  have hpaPos : 0 < p a j := by omega
  have hdpos : 0 < d a := by
    apply Classical.byContradiction
    intro hn
    have hd0 : d a = 0 := by omega
    have hz := hp.zero a ha
    rw [hP,hd0,Nat.add_zero] at hz
    omega
  have hlowend := lower_ends_before hp hq ha hP hlower hdpos hqbefore
  have hdp : p (a+1) j = p a j-1 := by
    rw [hp.step a ha]
    have ht : P a ≤ j ∧ j < P a+d a := by omega
    simp [ht]
  have hdq : q (a+1) j = q a j := by
    rw [hq.step a ha]
    have ht : ¬(Q a ≤ j ∧ j < Q a+d a) := by omega
    simp [ht]
  have hdiff : q (a+1) j = p (a+1) j+1 := by
    rw [hdp,hdq]
    have heq := hqbefore j
    omega
  have hpre := prefix_eq_of_agree (j:=j) hagree
  have hsaturate : prefixCount Q j (a+1) = prefixCount P j (a+1)+1 := by
    rw [prefix_step P,prefix_step Q]
    simp [show ¬ P a < j by omega,show Q a < j by omega,hpre]
  have hpblock : ∀ t, a < t → t < r → j ≤ P t := by
    intro t ht htr
    exact hpPair.block t (by omega) (by omega)
  have hrN : r < N := hpPair.hr
  have hbN : b < N := hqPair.ha
  have hqblock := saturated_interval hs (by omega : j ≤ J) (by omega : r ≤ N) har hsaturate hpblock
  have hpupper : ∀ t, a+1 ≤ t → t < r → j < P t := by
    intro t ht htr
    have hge := hpblock t (by omega) htr
    apply Classical.byContradiction
    intro hn
    have he := (hpPair.exact_events t (by omega)).1 (by omega)
    omega
  have hqupper : ∀ t, a+1 ≤ t → t < r → j < Q t := by
    intro t ht htr
    have hge := hqblock t (by omega) htr
    apply Classical.byContradiction
    intro hn
    have he := (hqPair.exact_events t (by omega)).1 (by omega)
    omega
  have hpconst := carry_unchanged hp (by omega : r ≤ N) (by omega : a+1 ≤ r) hpupper
  have hqconst := carry_unchanged hq (by omega : r ≤ N) (by omega : a+1 ≤ r) hqupper
  have hpR := (hpPair.exact_events r hpPair.hr).2 (Or.inr rfl)
  have hqR := (hqPair.exact_events r hqPair.hr).2 (Or.inr rfl)
  have htail := common_higher_counts hs hpPair.hr hpR hqR
  have hequal := same_tail_same_zero hp hq hpPair.hr hpR hqR htail
  omega

theorem commonStack_symm {P Q : Word} {N J : Nat} (h : CommonStack P Q N J) :
    CommonStack Q P N J := by
  refine ⟨fun t ht => (h.1 t ht).symm,?_⟩
  intro j hj
  rcases h.2 j hj with h0 | ⟨a,b,ha,hb⟩ | ⟨a,b,r,ha,hb⟩
  · exact Or.inl (fun t ht => (h0 t ht).symm)
  · exact Or.inr (Or.inl ⟨b,a,hb,ha⟩)
  · exact Or.inr (Or.inr ⟨b,a,r,hb,ha⟩)

/-- All-order unrestricted one-event skeleton injection. No assumption on
    the displacement magnitudes, parity, endpoint set, or external carry. -/
theorem one_event_injective (P Q d : Word) (N J : Nat) (p q : Nat → Nat → Nat)
    (hs : CommonStack P Q N J) (hp : CarryTrace P d N p) (hq : CarryTrace Q d N q)
    (hinit : ∀ k, p 0 k = q 0 k) : ∀ t, t < N → P t = Q t := by
  rcases first_mismatch P Q N with heq | ⟨a,ha,hm,hagree⟩
  · exact heq
  · exfalso
    by_cases hlt : Q a < P a
    · exact no_first_high_mismatch hs hp hq hinit ha hlt hagree
    · exact no_first_high_mismatch (commonStack_symm hs) hq hp
        (fun k => (hinit k).symm) ha (by omega) (fun t ht => (hagree t ht).symm)

#print axioms align_delete_pair
#print axioms same_side_preserves_common
#print axioms pair_reduction
#print axioms single_reduction
#print axioms aligned_at
#print axioms opposite_at_common_time
#print axioms prefix_rank
#print axioms saturated_interval
#print axioms common_higher_counts
#print axioms same_tail_same_zero
#print axioms first_mismatch_pair
#print axioms no_first_high_mismatch
#print axioms one_event_injective

/-- The suffix multiplicities fall by exactly one at the deleted label. -/
theorem future_step (P : Word) (N j t : Nat) (ht : t < N) :
    future P N j (t+1) = future P N j t - (if P t = j then 1 else 0) := by
  let l := occurs P N j
  let u := l.filter (fun s => t ≤ s)
  let v := l.filter (fun s => t+1 ≤ s)
  have hu : u.Pairwise (· < ·) := List.Pairwise.filter _ (occurs_ordered P N j)
  have hv : v.Pairwise (· < ·) := List.Pairwise.filter _ (occurs_ordered P N j)
  have hmemu : ∀ s, s ∈ u ↔ s < N ∧ P s = j ∧ t ≤ s := by
    intro s
    simp only [u,l,List.mem_filter,occurs_mem,decide_eq_true_eq]
    omega
  have hmemv : ∀ s, s ∈ v ↔ s < N ∧ P s = j ∧ t+1 ≤ s := by
    intro s
    simp only [v,l,List.mem_filter,occurs_mem,decide_eq_true_eq]
    omega
  change v.length = u.length - (if P t = j then 1 else 0)
  by_cases he : P t = j
  · have hv' : (t::v).Pairwise (· < ·) := by
      apply List.pairwise_cons.mpr
      refine ⟨?_,hv⟩
      intro s hs
      have := (hmemv s).1 hs
      omega
    have huv : u = t::v := by
      apply sorted_ext hu hv'
      intro s
      rw [hmemu,List.mem_cons,hmemv]
      constructor
      · intro hh
        by_cases hst : s = t
        · exact Or.inl hst
        · exact Or.inr ⟨hh.1,hh.2.1,by omega⟩
      · intro hh
        rcases hh with hst | hs
        · subst s; exact ⟨ht,he,by omega⟩
        · exact ⟨hs.1,hs.2.1,by omega⟩
    rw [huv]
    simp [he]
  · have huv : u = v := by
      apply sorted_ext hu hv
      intro s
      rw [hmemu,hmemv]
      constructor
      · intro hh
        have hne : s ≠ t := by intro hst; subst s; exact he hh.2.1
        exact ⟨hh.1,hh.2.1,by omega⟩
      · intro hh; exact ⟨hh.1,hh.2.1,by omega⟩
    simp [huv,he]

/-- Carry after label k, computed directly from the suffix word. The first
    label is 0 and the carry before it is zero. Natural subtraction is truncated. -/
def computedCarry (P : Word) (N t : Nat) : Nat → Nat
  | 0 => future P N 0 t - 1
  | k+1 => computedCarry P N t k + future P N (k+1) t - 1

/-- A numerical word is the actual first-zero displacement word. -/
def FirstZeroWord (P d : Word) (N : Nat) : Prop :=
  ∀ t, t < N → computedCarry P N t (P t+d t) = 0 ∧
    ∀ k, P t ≤ k → k < P t+d t → 0 < computedCarry P N t k

/-- Deleting a preference subtracts one from precisely its positive carry
    interval, ending at the first zero. No carry update is postulated. -/
theorem computed_step (P d : Word) (N : Nat) (h : FirstZeroWord P d N)
    (t : Nat) (ht : t < N) (k : Nat) :
    computedCarry P N (t+1) k =
      if P t ≤ k ∧ k < P t+d t then computedCarry P N t k - 1
      else computedCarry P N t k := by
  have hz := (h t ht).1
  have hp := (h t ht).2
  induction k with
  | zero =>
    rw [computedCarry,computedCarry,future_step P N 0 t ht]
    by_cases hj : P t = 0
    · by_cases hd : d t = 0
      · have hz' : future P N 0 t - 1 = 0 := by
          simpa [hj,hd,computedCarry] using hz
        simp [hj,hd]; omega
      · simp [hj,hd]
    · have hnot : ¬ P t ≤ 0 := by omega
      simp [hj,hnot]
  | succ k ih =>
    rw [computedCarry,computedCarry,future_step P N (k+1) t ht,ih]
    by_cases hj : P t = k+1
    · have hn : ¬ (P t ≤ k ∧ k < P t+d t) := by omega
      rw [if_neg hn]
      by_cases hd : d t = 0
      · have hz' : computedCarry P N t k + future P N (k+1) t - 1 = 0 := by
          simpa [hj,hd,computedCarry] using hz
        simp [hj,hd]; omega
      · have hpos : 0 < d t := by omega
        have hfd : 1 ≤ future P N (k+1) t := by
          have hs := future_step P N (k+1) t ht
          -- The current occurrence belongs to the filtered suffix.
          have hm : t ∈ (occurs P N (k+1)).filter (fun s => t ≤ s) := by
            simp [occurs_mem,ht,hj]
          unfold future
          cases he : (occurs P N (k+1)).filter (fun s => t ≤ s) with
          | nil => simp [he] at hm
          | cons x xs => simp
        simp [hj,show k+1 < k+1+d t by omega]
        omega
    · by_cases hprev : P t ≤ k ∧ k < P t+d t
      · have hpos := hp k hprev.1 hprev.2
        by_cases hnext : P t ≤ k+1 ∧ k+1 < P t+d t
        · simp [hj,hprev,hnext]; omega
        · have hb : k+1 = P t+d t := by omega
          have hz' : computedCarry P N t k + future P N (k+1) t - 1 = 0 := by
            rw [←hb] at hz
            exact hz
          simp [hj,hprev,hnext]; omega
      · have hnext : ¬ (P t ≤ k+1 ∧ k+1 < P t+d t) := by omega
        simp [hj,hprev,hnext]

theorem computed_trace (P d : Word) (N : Nat) (h : FirstZeroWord P d N) :
    CarryTrace P d N (computedCarry P N) := by
  exact ⟨fun t ht k => computed_step P d N h t ht k,
    fun t ht => (h t ht).1,fun t ht => (h t ht).2,fun _ _ _ => rfl⟩

/-- The initial count state is identical, not merely its total size. -/
theorem common_initial_counts {P Q : Word} {N J : Nat} (h : CommonStack P Q N J) :
    ∀ k, future P N k 0 = future Q N k 0 := by
  intro k
  by_cases hk : k < J
  · rcases h.2 k hk with h0 | ⟨a,b,ha,hb⟩ | ⟨a,b,r,ha,hb⟩
    · rw [future_absent (fun s hs => (h0 s hs).1),future_absent (fun s hs => (h0 s hs).2)]
    · simp [future_single ha,future_single hb]
    · simp [future_pair ha,future_pair hb]
  · have ha : ∀ s, s < N → P s ≠ k := by intro s hs; have := (h.1 s hs).1; omega
    have hb : ∀ s, s < N → Q s ≠ k := by intro s hs; have := (h.1 s hs).2; omega
    rw [future_absent ha,future_absent hb]

theorem common_initial_carry {P Q : Word} {N J : Nat} (h : CommonStack P Q N J) :
    ∀ k, computedCarry P N 0 k = computedCarry Q N 0 k := by
  intro k
  induction k with
  | zero => simp [computedCarry,common_initial_counts h]
  | succ k ih => simp [computedCarry,ih,common_initial_counts h]

/-- Literal finite-history formulation. The only hypotheses are the shared
    one-event stack skeleton and actual first-zero displacement words.
    Initial counts, carry dynamics and recorded-event carry equality follow. -/
theorem literal_one_event_injective (P Q d : Word) (N J : Nat)
    (hs : CommonStack P Q N J) (hp : FirstZeroWord P d N) (hq : FirstZeroWord Q d N) :
    ∀ t, t < N → P t = Q t :=
  one_event_injective P Q d N J (computedCarry P N) (computedCarry Q N)
    hs (computed_trace P d N hp) (computed_trace Q d N hq) (common_initial_carry hs)

#print axioms future_step
#print axioms computed_step
#print axioms common_initial_counts
#print axioms literal_one_event_injective

end OneEventInjection17
