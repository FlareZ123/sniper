import Std

/-! Rooted pair compression under integer intersecting-submodular capacities,
    followed by full weak hypergraph coloring. Agent 18, 2026-12-07. -/

namespace DensityCompression18

universe u
abbrev Set (V : Type u) := V -> Prop

def Sub {V : Type u} (a b : Set V) : Prop := forall x, a x -> b x

def union {V : Type u} (a b : Set V) : Set V := fun x => a x \/ b x

def inter {V : Type u} (a b : Set V) : Set V := fun x => a x /\ b x

def pair {V : Type u} (v w : V) : Set V := fun x => x = v \/ x = w

def Meets {V : Type u} (a b : Set V) : Prop := Exists fun x => a x /\ b x

noncomputable def ind {V : Type u} (e a : Set V) : Int :=
  @ite Int (Sub e a) (Classical.propDecidable _) 1 0

noncomputable def count {V : Type u} : List (Set V) -> Set V -> Int
  | [], _ => 0
  | e :: es, a => ind e a + count es a

def feasible {V : Type u} (f : Set V -> Int) (es : List (Set V)) : Prop :=
  forall a, count es a <= f a

def submod {V : Type u} (f : Set V -> Int) : Prop :=
  forall a b, Meets a b -> f (union a b) + f (inter a b) <= f a + f b

theorem ind_nonneg {V : Type u} (e a : Set V) : 0 <= ind e a := by
  classical
  unfold ind
  split <;> omega

theorem ind_super {V : Type u} (e a b : Set V) :
    ind e a + ind e b <= ind e (union a b) + ind e (inter a b) := by
  classical
  by_cases ha : Sub e a
  <;> by_cases hb : Sub e b
  · have hu : Sub e (union a b) := fun x hx => Or.inl (ha x hx)
    have hi : Sub e (inter a b) := fun x hx => And.intro (ha x hx) (hb x hx)
    simp [ind, ha, hb, hu, hi]
  · have hu : Sub e (union a b) := fun x hx => Or.inl (ha x hx)
    have hi : Not (Sub e (inter a b)) := fun h => hb (fun x hx => (h x hx).2)
    simp [ind, ha, hb, hu, hi]
  · have hu : Sub e (union a b) := fun x hx => Or.inr (hb x hx)
    have hi : Not (Sub e (inter a b)) := fun h => ha (fun x hx => (h x hx).1)
    simp [ind, ha, hb, hu, hi]
  · have h1 := ind_nonneg e (union a b)
    have h2 := ind_nonneg e (inter a b)
    simp only [ind, ha, hb, ite_false, Int.add_zero]
    omega

theorem ind_cross {V : Type u} (e a b : Set V)
    (ha : Not (Sub e a)) (hb : Not (Sub e b)) (hu : Sub e (union a b)) :
    ind e a + ind e b < ind e (union a b) + ind e (inter a b) := by
  classical
  have hi : Not (Sub e (inter a b)) := fun h => ha (fun x hx => (h x hx).1)
  simp [ind, ha, hb, hu, hi]

theorem count_super {V : Type u} (es : List (Set V)) (a b : Set V) :
    count es a + count es b <= count es (union a b) + count es (inter a b) := by
  induction es with
  | nil => simp [count]
  | cons e es ih =>
    have h := ind_super e a b
    simp only [count]
    omega

theorem count_cross {V : Type u} (es : List (Set V)) (e a b : Set V)
    (he : e ∈ es) (ha : Not (Sub e a)) (hb : Not (Sub e b))
    (hu : Sub e (union a b)) :
    count es a + count es b < count es (union a b) + count es (inter a b) := by
  induction es with
  | nil => simp at he
  | cons d ds ih =>
    rcases List.mem_cons.mp he with h | h
    · subst d
      have hs := count_super ds a b
      have hc := ind_cross e a b ha hb hu
      simp only [count]
      omega
    · have h1 := ih h
      have h2 := ind_super d a b
      simp only [count]
      omega

theorem tight_union {V : Type u} (f : Set V -> Int) (es : List (Set V))
    (hf : feasible f es) (hs : submod f) (a b : Set V)
    (ha : count es a = f a) (hb : count es b = f b) (hm : Meets a b) :
    count es (union a b) = f (union a b) /\
    count es (inter a b) = f (inter a b) := by
  have h1 := count_super es a b
  have h2 := hs a b hm
  have h3 := hf (union a b)
  have h4 := hf (inter a b)
  omega

theorem tight_no_cross {V : Type u} (f : Set V -> Int) (es : List (Set V))
    (hf : feasible f es) (hs : submod f) (e a b : Set V)
    (he : e ∈ es) (ha : count es a = f a) (hb : count es b = f b)
    (hm : Meets a b) (hna : Not (Sub e a)) (hnb : Not (Sub e b)) :
    Not (Sub e (union a b)) := by
  intro hu
  have h1 := count_cross es e a b he hna hnb hu
  have h2 := hs a b hm
  have h3 := hf (union a b)
  have h4 := hf (inter a b)
  omega

-- A blocker is tight, contains the root, but does not contain the full edge.
def Blocker {V : Type u} (f : Set V -> Int) (es : List (Set V))
    (e : Set V) (v : V) (a : Set V) : Prop :=
  a v /\ count es a = f a /\ Not (Sub e a)

theorem blocker_union {V : Type u} (f : Set V -> Int) (es : List (Set V))
    (hf : feasible f es) (hs : submod f) (e : Set V) (he : e ∈ es)
    (v : V) (a b : Set V) (ha : Blocker f es e v a) (hb : Blocker f es e v b) :
    Blocker f es e v (union a b) := by
  rcases ha with ⟨hav, hat, hae⟩
  rcases hb with ⟨hbv, hbt, hbe⟩
  have hm : Meets a b := ⟨v, hav, hbv⟩
  exact ⟨Or.inl hav, (tight_union f es hf hs a b hat hbt hm).1,
    tight_no_cross f es hf hs e a b he hat hbt hm hae hbe⟩

-- Unite finitely many rooted tight blockers, without ever covering the full edge.
theorem blocker_cover {V : Type u} (f : Set V -> Int) (es : List (Set V))
    (hf : feasible f es) (hs : submod f) (e : Set V) (he : e ∈ es)
    (v : V) (base : Set V) (hbase : Blocker f es e v base)
    (xs : List V)
    (hex : forall x, x ∈ xs -> e x -> Exists fun a => Blocker f es e v a /\ a x) :
    Exists fun a => Blocker f es e v a /\ forall x, x ∈ xs -> e x -> a x := by
  classical
  induction xs with
  | nil =>
    exact ⟨base, hbase, fun x hx => False.elim (List.not_mem_nil hx)⟩
  | cons x xs ih =>
    obtain ⟨a, ha, hac⟩ := ih (fun y hy hey => hex y (List.mem_cons_of_mem x hy) hey)
    by_cases hxe : e x
    · obtain ⟨b, hb, hbx⟩ := hex x (List.mem_cons_self) hxe
      refine ⟨union a b, blocker_union f es hf hs e he v a b ha hb, ?_⟩
      intro y hy hey
      rcases List.mem_cons.mp hy with h | h
      · subst y
        exact Or.inr hbx
      · exact Or.inl (hac y h hey)
    · refine ⟨a, ha, ?_⟩
      intro y hy hey
      rcases List.mem_cons.mp hy with h | h
      · subst y
        exact False.elim (hxe hey)
      · exact hac y h hey

theorem root_pair_unblocked {V : Type u} (f : Set V -> Int) (es : List (Set V))
    (hf : feasible f es) (hs : submod f) (e : Set V) (he : e ∈ es)
    (v w0 : V) (_hv : e v) (hw0 : e w0) (hneq : w0 ≠ v)
    (xs : List V) (hcover : forall x, e x -> x ∈ xs) :
    Exists fun w => e w /\ w ≠ v /\
      forall a, a v -> a w -> Not (Sub e a) -> count es a < f a := by
  classical
  apply Classical.byContradiction
  intro hn
  have hblock : forall w, e w -> w ≠ v ->
      Exists fun a => Blocker f es e v a /\ a w := by
    intro w hw hne
    apply Classical.byContradiction
    intro hno
    apply hn
    refine ⟨w, hw, hne, ?_⟩
    intro a hav haw hae
    have hfa := hf a
    by_cases hlt : count es a < f a
    · exact hlt
    · exact False.elim (hno ⟨a, ⟨hav, by omega, hae⟩, haw⟩)
  obtain ⟨base, hbase, _⟩ := hblock w0 hw0 hneq
  have hforall : forall x, x ∈ xs -> e x ->
      Exists fun a => Blocker f es e v a /\ a x := by
    intro x _ hxe
    by_cases hxv : x = v
    · subst x
      exact ⟨base, hbase, hbase.1⟩
    · exact hblock x hxe hxv
  obtain ⟨a, ha, hac⟩ := blocker_cover f es hf hs e he v base hbase xs hforall
  exact ha.2.2 (fun x hx => hac x (hcover x hx) hx)

theorem pair_sub_iff {V : Type u} (v w : V) (a : Set V) :
    Sub (pair v w) a <-> a v /\ a w := by
  constructor
  · intro h
    exact ⟨h v (Or.inl rfl), h w (Or.inr rfl)⟩
  · intro h x hx
    rcases hx with h1 | h2
    · subst x
      exact h.1
    · subst x
      exact h.2

theorem compress_head {V : Type u} (f : Set V -> Int) (e : Set V) (es : List (Set V))
    (hf : feasible f (e :: es)) (hs : submod f)
    (v w0 : V) (hv : e v) (hw0 : e w0) (hneq : w0 ≠ v)
    (xs : List V) (hcover : forall x, e x -> x ∈ xs) :
    Exists fun w => e w /\ w ≠ v /\ feasible f (pair v w :: es) := by
  classical
  obtain ⟨w, hw, hne, hunblocked⟩ := root_pair_unblocked f (e :: es) hf hs e
    List.mem_cons_self v w0 hv hw0 hneq xs hcover
  refine ⟨w, hw, hne, ?_⟩
  intro a
  have hfa := hf a
  by_cases hp : Sub (pair v w) a
  · by_cases he : Sub e a
    · simpa [count, ind, hp, he] using hfa
    · have h := (pair_sub_iff v w a).mp hp
      have hlt := hunblocked a h.1 h.2 he
      simp only [count, ind, hp, he, ite_true, ite_false] at hlt ⊢
      omega
  · have he : Not (Sub e a) := fun h => hp ((pair_sub_iff v w a).mpr ⟨h v hv, h w hw⟩)
    simpa [count, ind, hp, he] using hfa

-- A pair refinement preserves every indexed support separately, including repetitions.
def pairSets {V : Type u} (ps : List (V × V)) : List (Set V) :=
  ps.map fun p => pair p.1 p.2

inductive Refines {V : Type u} : List (Set V) -> List (V × V) -> Prop
  | nil : Refines [] []
  | cons {e : Set V} {es : List (Set V)} {ps : List (V × V)}
      {v w : V} (hv : e v) (hw : e w) (hne : w ≠ v)
      (ht : Refines es ps) : Refines (e :: es) ((v,w) :: ps)

theorem count_append {V : Type u} (es ds : List (Set V)) (a : Set V) :
    count (es ++ ds) a = count es a + count ds a := by
  induction es with
  | nil => simp [count]
  | cons e es ih => simp only [List.cons_append, count, ih, Int.add_assoc]

theorem count_move_head {V : Type u} (e : Set V) (pre es : List (Set V)) (a : Set V) :
    count (e :: (pre ++ es)) a = count (pre ++ (e :: es)) a := by
  simp only [count, count_append]
  omega

theorem count_move_tail {V : Type u} (e : Set V) (pre es : List (Set V)) (a : Set V) :
    count ((pre ++ [e]) ++ es) a = count (e :: (pre ++ es)) a := by
  simp only [count, count_append]
  omega

-- All supports have at least two elements and are covered by a common finite list.
def Valid {V : Type u} (xs : List V) (e : Set V) : Prop :=
  (Exists fun v => Exists fun w => e v /\ e w /\ w ≠ v) /\
  (forall x, e x -> x ∈ xs)

theorem compress_all_with_prefix {V : Type u} (f : Set V -> Int) (xs : List V)
    (hs : submod f) (todo : List (Set V)) (pre : List (Set V))
    (hf : feasible f (pre ++ todo)) (hv : forall e, e ∈ todo -> Valid xs e) :
    Exists fun ps => Refines todo ps /\ feasible f (pre ++ pairSets ps) := by
  induction todo generalizing pre with
  | nil => exact ⟨[], Refines.nil, hf⟩
  | cons e es ih =>
    obtain ⟨⟨v,w0,hev,hew,hne⟩,hcov⟩ := hv e List.mem_cons_self
    have hhead : feasible f (e :: (pre ++ es)) := by
      intro a
      rw [count_move_head]
      exact hf a
    obtain ⟨w,hw,hnw,hnew⟩ := compress_head f e (pre ++ es) hhead hs v w0 hev hew hne xs hcov
    have hprefix : feasible f ((pre ++ [pair v w]) ++ es) := by
      intro a
      rw [count_move_tail]
      exact hnew a
    obtain ⟨ps,hps,hfeas⟩ := ih (pre ++ [pair v w]) hprefix
      (fun d hd => hv d (List.mem_cons_of_mem e hd))
    refine ⟨(v,w)::ps, Refines.cons hev hw hnw hps, ?_⟩
    simpa [pairSets, List.append_assoc] using hfeas

theorem compress_all {V : Type u} (f : Set V -> Int) (xs : List V)
    (hs : submod f) (es : List (Set V)) (hf : feasible f es)
    (hv : forall e, e ∈ es -> Valid xs e) :
    Exists fun ps => Refines es ps /\ feasible f (pairSets ps) := by
  simpa using compress_all_with_prefix f xs hs es [] hf hv

def singleton {V : Type u} (v : V) : Set V := fun x => x = v

noncomputable def card {V : Type u} (xs : List V) (a : Set V) : Int :=
  count (xs.map singleton) a

theorem singleton_sub {V : Type u} (v : V) (a : Set V) :
    Sub (singleton v) a <-> a v := by
  constructor
  · intro h
    exact h v rfl
  · intro h x hx
    have he : x = v := hx
    subst x
    exact h

theorem card_cons {V : Type u} (v : V) (xs : List V) (a : Set V) :
    card (v::xs) a = (@ite Int (a v) (Classical.propDecidable _) 1 0) + card xs a := by
  classical
  simp [card, count, ind, singleton_sub]

theorem card_modular {V : Type u} (xs : List V) (a b : Set V) :
    card xs (union a b) + card xs (inter a b) = card xs a + card xs b := by
  classical
  induction xs with
  | nil => simp [card, count]
  | cons v xs ih =>
    simp only [card_cons, union, inter]
    by_cases ha : a v <;> by_cases hb : b v <;> simp [ha,hb] <;> omega

-- A capacity d|U|-b on nonempty U (zero at empty) is intersecting modular.
noncomputable def affineCapacity {V : Type u} (xs : List V) (d b : Int) (a : Set V) : Int :=
  d * card xs a - @ite Int (Exists fun v => a v) (Classical.propDecidable _) b 0

theorem affine_submod {V : Type u} (xs : List V) (d b : Int) :
    submod (affineCapacity xs d b) := by
  classical
  intro a c hm
  obtain ⟨v,hva,hvc⟩ := hm
  have ha : Exists fun x => a x := ⟨v,hva⟩
  have hc : Exists fun x => c x := ⟨v,hvc⟩
  have hu : Exists fun x => union a c x := ⟨v,Or.inl hva⟩
  have hi : Exists fun x => inter a c x := ⟨v,hva,hvc⟩
  have h := congrArg (fun q : Int => d*q) (card_modular xs a c)
  simp only [Int.mul_add] at h
  simp only [affineCapacity, ha, hc, hu, hi, ite_true]
  omega

theorem affine_compression {V : Type u} (xs : List V) (d b : Int) (es : List (Set V))
    (hf : feasible (affineCapacity xs d b) es) (hv : forall e, e ∈ es -> Valid xs e) :
    Exists fun ps => Refines es ps /\ feasible (affineCapacity xs d b) (pairSets ps) :=
  compress_all (affineCapacity xs d b) xs (affine_submod xs d b) es hf hv

section GraphColoring
variable {V : Type u} [DecidableEq V]

def ofList (xs : List V) : Set V := fun x => x ∈ xs

def inside (ps : List (V × V)) (xs : List V) : List (V × V) :=
  ps.filter (fun p => decide (p.1 ∈ xs /\ p.2 ∈ xs))

def ends : List (V × V) -> List V
  | [] => []
  | (a,b)::ps => a::b::ends ps

omit [DecidableEq V] in
theorem ends_length (ps : List (V × V)) : (ends ps).length = 2*ps.length := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    rcases p with ⟨a,b⟩
    simp only [ends, List.length_cons, ih]
    omega

theorem inside_mem (ps : List (V × V)) (xs : List V) (p : V × V) :
    p ∈ inside ps xs <-> p ∈ ps /\ p.1 ∈ xs /\ p.2 ∈ xs := by
  simp [inside]

theorem count_inside (ps : List (V × V)) (xs : List V) :
    count (pairSets ps) (ofList xs) = Int.ofNat (inside ps xs).length := by
  classical
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    simp only [pairSets, List.map_cons, count, ind, pair_sub_iff, ofList, inside, List.filter_cons]
    by_cases h : p.1 ∈ xs /\ p.2 ∈ xs
    · simp [h]
      have hi := ih
      simp [pairSets, inside] at hi
      omega
    · simp [h]
      have hi := ih
      simp [pairSets, inside] at hi
      omega

theorem count_length_lower (vs ep : List V) (t : Nat) (hd : vs.Nodup)
    (hc : forall x, x ∈ vs -> t <= ep.count x) : t*vs.length <= ep.length := by
  induction vs generalizing ep with
  | nil => simp
  | cons v vs ih =>
    have hnot := (List.nodup_cons.mp hd).1
    have hnd := (List.nodup_cons.mp hd).2
    have hv := hc v List.mem_cons_self
    let rest := ep.filter (fun x => !(x == v))
    have hrest : forall x, x ∈ vs -> t <= rest.count x := by
      intro x hx
      have hne : x ≠ v := fun h => hnot (h ▸ hx)
      have hp : (!(x == v)) = true := by simp [hne]
      change t <= (ep.filter (fun x => !(x == v))).count x
      rw [List.count_filter (p := fun y : V => !(y == v)) (a := x) hp]
      exact hc x (List.mem_cons_of_mem v hx)
    have hr := ih rest hnd hrest
    have hlen : ep.length = ep.count v + rest.length := by
      have h := List.length_eq_countP_add_countP (fun x : V => x == v) (l := ep)
      simpa [List.count_eq_countP, rest, List.countP_eq_length_filter, Bool.beq_eq_decide_eq] using h
    simp only [List.length_cons, Nat.mul_succ]
    omega

theorem low_degree (ps : List (V × V)) (xs : List V) (t : Nat) (hd : xs.Nodup)
    (h : 2*count (pairSets ps) (ofList xs) < Int.ofNat (t*xs.length)) :
    Exists fun v => v ∈ xs /\ (ends (inside ps xs)).count v < t := by
  classical
  apply Classical.byContradiction
  intro hn
  have hhigh : forall v, v ∈ xs -> t <= (ends (inside ps xs)).count v := by
    intro v hv
    by_cases hl : (ends (inside ps xs)).count v < t
    · exact False.elim (hn ⟨v,hv,hl⟩)
    · omega
  have hc := count_length_lower xs (ends (inside ps xs)) t hd hhigh
  have he := ends_length (inside ps xs)
  rw [count_inside] at h
  have hs : t*xs.length <= 2*(inside ps xs).length := by omega
  have hi : Int.ofNat (t*xs.length) <= Int.ofNat (2*(inside ps xs).length) := Int.ofNat_le.mpr hs
  have htwo : Int.ofNat (2*(inside ps xs).length) = 2*Int.ofNat (inside ps xs).length := by rfl
  rw [htwo] at hi
  exact (Int.not_lt_of_ge hi) h

-- The forbidden-color list counts one opposite endpoint per incident indexed pair.
def neighborColors (ps : List (V × V)) (v : V) (c : V -> Nat) : List Nat :=
  ps.filterMap (fun p => if p.1 = v then some (c p.2) else if p.2 = v then some (c p.1) else none)

theorem neighborColors_length_le (ps : List (V × V)) (v : V) (c : V -> Nat) :
    (neighborColors ps v c).length <= (ends ps).count v := by
  induction ps with
  | nil => simp [neighborColors,ends]
  | cons p ps ih =>
    rcases p with ⟨a,b⟩
    by_cases ha : a = v <;> by_cases hb : b = v
    <;> simp [neighborColors, ends, ha, hb] at ih ⊢ <;> omega

theorem neighbor_left (ps : List (V × V)) (p : V × V) (v : V) (c : V -> Nat)
    (hp : p ∈ ps) (hv : p.1 = v) : c p.2 ∈ neighborColors ps v c := by
  unfold neighborColors
  apply List.mem_filterMap.mpr
  exact ⟨p,hp,by simp [hv]⟩

theorem neighbor_right (ps : List (V × V)) (p : V × V) (v : V) (c : V -> Nat)
    (hp : p ∈ ps) (hv : p.2 = v) (hne : p.1 ≠ v) : c p.1 ∈ neighborColors ps v c := by
  unfold neighborColors
  apply List.mem_filterMap.mpr
  exact ⟨p,hp,by simp [hv,hne]⟩

theorem missing_color (cs : List Nat) (t : Nat) (h : cs.length < t) :
    Exists fun i => i < t /\ i ∉ cs := by
  classical
  apply Classical.byContradiction
  intro hn
  have hsub : List.range t ⊆ cs := by
    intro i hi
    by_cases hm : i ∈ cs
    · exact hm
    · exact False.elim (hn ⟨i,List.mem_range.mp hi,hm⟩)
  have hl := List.Nodup.length_le_of_subset List.nodup_range hsub
  simp at hl
  omega

-- Every edge inside xs is proper, with all vertex colors in [0,t).
def Proper (ps : List (V × V)) (xs : List V) (t : Nat) (c : V -> Nat) : Prop :=
  (forall v, v ∈ xs -> c v < t) /\
  (forall p, p ∈ ps -> p.1 ∈ xs -> p.2 ∈ xs -> c p.1 ≠ c p.2)

theorem extend_coloring (ps : List (V × V)) (xs : List V) (t : Nat) (v : V)
    (_hd : xs.Nodup) (_hv : v ∈ xs)
    (hloop : forall p, p ∈ ps -> p.1 ≠ p.2)
    (hdeg : (ends (inside ps xs)).count v < t)
    (c : V -> Nat) (hc : Proper ps (xs.erase v) t c) :
    Exists fun c' => Proper ps xs t c' := by
  have hlen := neighborColors_length_le (inside ps xs) v c
  obtain ⟨i,hi,hin⟩ := missing_color (neighborColors (inside ps xs) v c) t (by omega)
  let c' : V -> Nat := fun x => if x = v then i else c x
  refine ⟨c',?_ ,?_⟩
  · intro x hx
    by_cases h : x = v
    · simp [c',h,hi]
    · have hx' : x ∈ xs.erase v := (List.mem_erase_of_ne h).mpr hx
      simp [c',h,hc.1 x hx']
  · intro p hp hpa hpb
    have hp' := (inside_mem ps xs p).mpr ⟨hp,hpa,hpb⟩
    by_cases h1 : p.1 = v
    · have h2 : p.2 ≠ v := fun h => hloop p hp (h1.trans h.symm)
      have hn := neighbor_left (inside ps xs) p v c hp' h1
      have hne : i ≠ c p.2 := fun h => hin (h.symm ▸ hn)
      simpa [c',h1,h2] using hne
    · by_cases h2 : p.2 = v
      · have hn := neighbor_right (inside ps xs) p v c hp' h2 h1
        have hne : c p.1 ≠ i := fun h => hin (h ▸ hn)
        simpa [c',h1,h2] using hne
      · have hpa' : p.1 ∈ xs.erase v := (List.mem_erase_of_ne h1).mpr hpa
        have hpb' : p.2 ∈ xs.erase v := (List.mem_erase_of_ne h2).mpr hpb
        simpa [c',h1,h2] using hc.2 p hp hpa' hpb'

theorem color_from_low_degree (ps : List (V × V)) (ground : List V) (t : Nat)
    (hloop : forall p, p ∈ ps -> p.1 ≠ p.2)
    (hlow : forall xs : List V, xs.Nodup -> xs ⊆ ground -> xs ≠ [] ->
       Exists fun v => v ∈ xs /\ (ends (inside ps xs)).count v < t)
    (n : Nat) : forall xs : List V, xs.length <= n -> xs.Nodup -> xs ⊆ ground ->
    Exists fun c => Proper ps xs t c := by
  induction n with
  | zero =>
    intro xs hlen _ _
    have he : xs = [] := List.length_eq_zero_iff.mp (by omega)
    subst xs
    exact ⟨fun _ => 0, by simp [Proper]⟩
  | succ n ih =>
    intro xs hlen hnd hsub
    by_cases hnil : xs = []
    · subst xs
      exact ⟨fun _ => 0, by simp [Proper]⟩
    · obtain ⟨v,hv,hdeg⟩ := hlow xs hnd hsub hnil
      have hlen' : (xs.erase v).length <= n := by
        rw [List.length_erase_of_mem hv]
        omega
      have hnd' := hnd.erase v
      have hsub' : xs.erase v ⊆ ground := fun _ hx => hsub (List.mem_of_mem_erase hx)
      obtain ⟨c,hc⟩ := ih (xs.erase v) hlen' hnd' hsub'
      exact extend_coloring ps xs t v hnd hv hloop hdeg c hc

end GraphColoring

section WeakColoring
variable {V : Type u} [DecidableEq V]

theorem card_ofList_eq_filter (ground xs : List V) :
    card ground (ofList xs) = Int.ofNat (ground.filter (fun v => decide (v ∈ xs))).length := by
  classical
  induction ground with
  | nil => rfl
  | cons v gs ih =>
    rw [card_cons, ih]
    by_cases h : v ∈ xs <;> simp [ofList,h] <;> omega

theorem card_ofList (ground xs : List V) (hg : ground.Nodup) (hx : xs.Nodup)
    (hsub : xs ⊆ ground) : card ground (ofList xs) = Int.ofNat xs.length := by
  rw [card_ofList_eq_filter]
  let ys := ground.filter (fun v => decide (v ∈ xs))
  have hy : ys.Nodup := List.filter_sublist.nodup hg
  have hp : ys.Perm xs := (List.perm_ext_iff_of_nodup hy hx).mpr (by
    intro v
    simp only [ys,List.mem_filter,decide_eq_true_eq]
    exact ⟨fun h => h.2, fun h => ⟨hsub h,h⟩⟩)
  exact congrArg Int.ofNat hp.length_eq

omit [DecidableEq V] in
theorem refines_loopless {es : List (Set V)} {ps : List (V × V)} (h : Refines es ps) :
    forall p, p ∈ ps -> p.1 ≠ p.2 := by
  induction h with
  | nil => simp
  | @cons e es ps v w hv hw hne ht ih =>
    intro p hp
    rcases List.mem_cons.mp hp with he | hm
    · subst p
      exact Ne.symm hne
    · exact ih p hm

omit [DecidableEq V] in
theorem refines_separated {es : List (Set V)} {ps : List (V × V)} (h : Refines es ps)
    (xs : List V) (t : Nat) (c : V -> Nat) (hc : Proper ps xs t c)
    (hv : forall e, e ∈ es -> forall x, e x -> x ∈ xs) :
    forall e, e ∈ es -> Exists fun v => Exists fun w => e v /\ e w /\ c v ≠ c w := by
  induction h with
  | nil => simp
  | @cons e es ps v w hev hew hne ht ih =>
    intro d hd
    rcases List.mem_cons.mp hd with he | hm
    · subst d
      exact ⟨v,w,hev,hew,hc.2 (v,w) List.mem_cons_self (hv e List.mem_cons_self v hev) (hv e List.mem_cons_self w hew)⟩
    · exact ih ⟨hc.1,fun p hp => hc.2 p (List.mem_cons_of_mem (v,w) hp)⟩
        (fun a ha => hv a (List.mem_cons_of_mem e ha)) d hm

-- The combinatorial coloring theorem does not require representability, or Hall.
theorem affine_weak_coloring (ground : List V) (d b : Int) (es : List (Set V)) (t : Nat)
    (hnd : ground.Nodup) (hf : feasible (affineCapacity ground d b) es)
    (hv : forall e, e ∈ es -> Valid ground e)
    (hbound : forall n : Nat, n > 0 -> 2*(d*Int.ofNat n-b) < Int.ofNat (t*n)) :
    Exists fun c : V -> Nat => (forall x, x ∈ ground -> c x < t) /\
      forall e, e ∈ es -> Exists fun v => Exists fun w => e v /\ e w /\ c v ≠ c w := by
  classical
  obtain ⟨ps,hr,hf'⟩ := affine_compression ground d b es hf hv
  have hl := refines_loopless hr
  have hlow : forall xs : List V, xs.Nodup -> xs ⊆ ground -> xs ≠ [] ->
       Exists fun v => v ∈ xs /\ (ends (inside ps xs)).count v < t := by
    intro xs hx hs hn
    have hne : Exists fun v => ofList xs v := by
      cases xs with
      | nil => exact False.elim (hn rfl)
      | cons x ys => exact ⟨x,List.mem_cons_self⟩
    have hp : xs.length > 0 := by
      cases xs with
      | nil => exact False.elim (hn rfl)
      | cons x ys => simp
    have h := hf' (ofList xs)
    simp only [affineCapacity,card_ofList ground xs hnd hx hs,hne,ite_true] at h
    have hb := hbound xs.length hp
    exact low_degree ps xs t hx (by omega)
  obtain ⟨c,hc⟩ := color_from_low_degree ps ground t hl hlow ground.length ground (Nat.le_refl _) hnd (fun _ hx => hx)
  exact ⟨c,hc.1,refines_separated hr ground t c hc (fun e he => (hv e he).2)⟩

theorem palette_bound_zero (d n : Nat) (hn : n > 0) :
    2*(Int.ofNat d*Int.ofNat n-0) < Int.ofNat ((2*d+1)*n) := by
  have he : Int.ofNat ((2*d+1)*n) = (2*Int.ofNat d+1)*Int.ofNat n := by rfl
  rw [he,Int.add_mul,Int.mul_assoc]
  simp only [Int.sub_zero,Int.one_mul]
  have hn' : (Int.ofNat n) > 0 := Int.ofNat_lt.mpr hn
  omega

theorem palette_bound_one (d n : Nat) :
    2*(Int.ofNat d*Int.ofNat n-1) < Int.ofNat ((2*d)*n) := by
  have he : Int.ofNat ((2*d)*n) = (2*Int.ofNat d)*Int.ofNat n := by rfl
  rw [he,Int.mul_assoc]
  omega

theorem weak_coloring (ground : List V) (d : Nat) (es : List (Set V))
    (hnd : ground.Nodup) (hf : feasible (affineCapacity ground (Int.ofNat d) 0) es)
    (hv : forall e, e ∈ es -> Valid ground e) :
    Exists fun c : V -> Nat => (forall x, x ∈ ground -> c x < 2*d+1) /\
      forall e, e ∈ es -> Exists fun v => Exists fun w => e v /\ e w /\ c v ≠ c w :=
  affine_weak_coloring ground d 0 es (2*d+1) hnd hf hv (palette_bound_zero d)

theorem weak_coloring_strict (ground : List V) (d : Nat) (es : List (Set V))
    (hnd : ground.Nodup) (hf : feasible (affineCapacity ground (Int.ofNat d) 1) es)
    (hv : forall e, e ∈ es -> Valid ground e) :
    Exists fun c : V -> Nat => (forall x, x ∈ ground -> c x < 2*d) /\
      forall e, e ∈ es -> Exists fun v => Exists fun w => e v /\ e w /\ c v ≠ c w :=
  affine_weak_coloring ground d 1 es (2*d) hnd hf hv (fun n _ => palette_bound_one d n)

end WeakColoring

#print axioms root_pair_unblocked
#print axioms compress_all
#print axioms affine_compression
#print axioms color_from_low_degree
#print axioms affine_weak_coloring
#print axioms weak_coloring
#print axioms weak_coloring_strict

end DensityCompression18
