import Std

namespace AdjacentCentral43

/-- The finite abelian carrier is enumerated exactly once. -/
structure FiniteAbelian (G : Type) where
  zero : G
  add : G → G → G
  neg : G → G
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  zero_add : ∀ a, add zero a = a
  neg_add : ∀ a, add (neg a) a = zero
  elems : List G
  elems_nodup : elems.Nodup
  elems_complete : ∀ g, g ∈ elems

variable {G : Type} (g : FiniteAbelian G)

theorem add_zero (a : G) : g.add a g.zero = a := by
  rw [g.comm, g.zero_add]

theorem add_neg (a : G) : g.add a (g.neg a) = g.zero := by
  rw [g.comm, g.neg_add]

theorem add_cancel_left (a b c : G) (h : g.add a b = g.add a c) : b = c := by
  have h' := congrArg (g.add (g.neg a)) h
  rw [← g.assoc, ← g.assoc, g.neg_add, g.zero_add, g.zero_add] at h'
  exact h'

theorem neg_unique (a b : G) (h : g.add a b = g.zero) : b = g.neg a := by
  exact add_cancel_left g a b (g.neg a) (h.trans (add_neg g a).symm)

theorem neg_neg (a : G) : g.neg (g.neg a) = a := by
  exact (neg_unique g (g.neg a) a (g.neg_add a)).symm

theorem neg_zero : g.neg g.zero = g.zero := by
  exact (neg_unique g g.zero g.zero (g.zero_add _)).symm

theorem add_shuffle (a b c d : G) :
    g.add (g.add a b) (g.add c d) = g.add (g.add a c) (g.add b d) := by
  rw [g.assoc, ← g.assoc b c d, g.comm b c, g.assoc c b d, ← g.assoc]

theorem neg_add_pair (a b : G) : g.neg (g.add a b) = g.add (g.neg a) (g.neg b) := by
  symm
  apply neg_unique g
  rw [add_shuffle g, add_neg g a, add_neg g b, g.zero_add]

/-- Every length-r sublist, in its original order, exactly once if the
    input has no repetitions. This lists subsets, not ordered tuples. -/
def choices {A : Type} (xs : List A) (r : Nat) : List (List A) :=
  match xs,r with
  | _,0 => [[]]
  | [],_+1 => []
  | x::xs,r+1 => choices xs (r+1) ++ (choices xs r).map (x::·)

theorem choices_sublist {A : Type} (xs : List A) (r : Nat) (s : List A)
    (h : s ∈ choices xs r) : s.Sublist xs := by
  induction xs generalizing r s with
  | nil => cases r <;> simp [choices] at h <;> simp [h]
  | cons x xs ih =>
    cases r with
    | zero => simp [choices] at h; simp [h]
    | succ r =>
      simp only [choices,List.mem_append,List.mem_map] at h
      rcases h with h | ⟨t,ht,rfl⟩
      · exact (ih _ _ h).cons x
      · exact (ih _ _ ht).cons_cons x

theorem choices_length {A : Type} (xs : List A) (r : Nat) (s : List A)
    (h : s ∈ choices xs r) : s.length = r := by
  induction xs generalizing r s with
  | nil => cases r <;> simp [choices] at h <;> simp [h]
  | cons x xs ih =>
    cases r with
    | zero => simp [choices] at h; simp [h]
    | succ r =>
      simp only [choices,List.mem_append,List.mem_map] at h
      rcases h with h | ⟨t,ht,rfl⟩
      · exact ih _ _ h
      · simp [ih _ _ ht]

theorem choices_complete {A : Type} {xs s : List A} (h : s.Sublist xs) :
    s ∈ choices xs s.length := by
  induction h with
  | slnil => simp [choices]
  | cons a h ih =>
    cases hlen : List.length _ with
    | zero =>
      rename_i s xs
      have hs : s=[] := List.length_eq_zero_iff.mp hlen
      subst s
      simp [choices]
    | succ k =>
      rw [hlen] at ih
      simp only [choices,List.mem_append]
      exact Or.inl ih
  | cons_cons a h ih =>
    simp only [List.length_cons,choices,List.mem_append,List.mem_map]
    exact Or.inr ⟨_,ih,rfl⟩

theorem choices_nodup {A : Type} (xs : List A) (r : Nat) (hn : xs.Nodup) :
    (choices xs r).Nodup := by
  induction xs generalizing r with
  | nil => cases r <;> simp [choices]
  | cons x xs ih =>
    obtain ⟨hx,hn'⟩ := List.nodup_cons.mp hn
    cases r with
    | zero => simp [choices]
    | succ r =>
      simp only [choices,List.nodup_append]
      refine ⟨ih _ hn',?_,?_⟩
      · rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
        exact List.Pairwise.imp (fun h h' => h (List.cons.inj h').2) (ih _ hn')
      · intro s hs t ht he
        obtain ⟨u,hu,rfl⟩ := List.mem_map.mp ht
        have hs' := choices_sublist xs _ _ hs
        have hm : x ∈ s := by rw [he]; simp
        exact hx (hs'.subset hm)

/-- Sum of a list in the presented group. -/
def sumList (a : List G) : G :=
  match a with
  | [] => g.zero
  | x::xs => g.add x (sumList xs)

def layer (a : List G) (r : Nat) : List G :=
  (choices a r).map (sumList g)

def PerfectExact (a : List G) (r : Nat) : Prop :=
  0 < r ∧ r ≤ a.length ∧ a.Nodup ∧ (layer g a r).Perm g.elems

@[simp] theorem layer_zero (a : List G) : layer g a 0 = [g.zero] := by
  cases a <;> rfl

@[simp] theorem layer_nil_succ (r : Nat) : layer g [] (r+1) = [] := rfl

theorem layer_cons (x : G) (a : List G) (r : Nat) :
    layer g (x::a) (r+1) = layer g a (r+1) ++ (layer g a r).map (g.add x) := by
  simp [layer, choices, List.map_map, sumList, Function.comp_def]

theorem layer_above (a : List G) (r : Nat) (h : a.length < r) : layer g a r = [] := by
  induction a generalizing r with
  | nil => cases r <;> simp_all
  | cons x a ih =>
    cases r with
    | zero => simp at h
    | succ r =>
      rw [layer_cons]
      have h' : a.length < r := by simpa using h
      rw [ih r h', ih (r+1) (by omega)]
      rfl

theorem layer_full (a : List G) : layer g a a.length = [sumList g a] := by
  induction a with
  | nil => rfl
  | cons x a ih =>
    simp only [List.length_cons,layer_cons,layer_above g a (a.length+1) (by omega),ih]
    rfl

def reflect (a : List G) (v : G) : G := g.add (sumList g a) (g.neg v)

theorem reflect_zero (a : List G) : reflect g a g.zero = sumList g a := by
  simp [reflect,neg_zero g,add_zero g]

theorem reflect_full (a : List G) : reflect g a (sumList g a) = g.zero := add_neg g _

theorem reflect_cons (x : G) (a : List G) (v : G) :
    reflect g (x::a) v = g.add x (reflect g a v) := by
  simp only [reflect,sumList,g.assoc]

theorem reflect_cons_add (x : G) (a : List G) (v : G) :
    reflect g (x::a) (g.add x v) = reflect g a v := by
  simp only [reflect,sumList,neg_add_pair g]
  rw [add_shuffle g, add_neg g, g.zero_add]

theorem reflect_involutive (a : List G) (v : G) :
    reflect g a (reflect g a v) = v := by
  simp only [reflect,neg_add_pair g,neg_neg g,← g.assoc,add_neg g,g.zero_add]

/-- Complementing a subset gives the opposite layer. Proven over all
    lists and all feasible radii, even without the distinctness premise. -/
theorem complement_layer (a : List G) (r : Nat) (hr : r ≤ a.length) :
    (layer g a (a.length-r)).Perm ((layer g a r).map (reflect g a)) := by
  induction a generalizing r with
  | nil =>
    have he : r=0 := by simpa using hr
    subst r
    simp [reflect_zero, sumList]
  | cons x a ih =>
    by_cases hz : r=0
    · subst r
      change (layer g (x::a) (x::a).length).Perm _
      rw [layer_full]
      simp [reflect_zero]
    by_cases hf : r=(x::a).length
    · subst r
      rw [Nat.sub_self, layer_full]
      simp [reflect_full]
    have hmid : 0 < r ∧ r ≤ a.length := by simp at hr hf; omega
    obtain ⟨r',rfl⟩ : ∃ r', r = r'+1 := ⟨r-1, by omega⟩
    have he : (x::a).length-(r'+1) = a.length-(r'+1)+1 := by simp; omega
    rw [he, layer_cons, layer_cons, List.map_append]
    have hA := (ih r' (by omega))
    have hB := (ih (r'+1) hmid.2).map (g.add x)
    have hlen : a.length-(r'+1)+1 = a.length-r' := by omega
    rw [hlen]
    have hA' : (layer g a (a.length-r')).Perm
        (((layer g a r').map (g.add x)).map (reflect g (x::a))) := by
      rw [List.map_map]
      simpa only [Function.comp_def,reflect_cons_add g] using hA
    have hB' : ((layer g a (a.length-(r'+1))).map (g.add x)).Perm
        ((layer g a (r'+1)).map (reflect g (x::a))) := by
      rw [List.map_map] at hB
      rw [show (g.add x ∘ reflect g a) = reflect g (x::a) from funext (fun v => (reflect_cons g x a v).symm)] at hB
      exact hB
    exact (hA'.append hB').trans List.perm_append_comm

theorem nodup_map_of_inj {A B : Type} (a : List A) (f : A → B)
    (hn : a.Nodup) (hi : ∀ x y, f x = f y → x=y) : (a.map f).Nodup := by
  rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
  exact List.Pairwise.imp (fun h he => h (hi _ _ he)) hn

theorem reflect_perm (a : List G) : (g.elems.map (reflect g a)).Perm g.elems := by
  have hn := nodup_map_of_inj g.elems (reflect g a) g.elems_nodup (by
    intro x y he
    have he' := congrArg (reflect g a) he
    simpa only [reflect_involutive g] using he')
  apply (List.perm_ext_iff_of_nodup hn g.elems_nodup).2
  intro x
  constructor
  · intro _
    exact g.elems_complete x
  · intro _
    exact List.mem_map.mpr ⟨reflect g a x,g.elems_complete _,reflect_involutive g a x⟩

theorem complement_perfect (a : List G) (r : Nat) (h : PerfectExact g a r)
    (hlt : r < a.length) : PerfectExact g a (a.length-r) := by
  refine ⟨by omega, Nat.sub_le .., h.2.2.1, ?_⟩
  exact (complement_layer g a r h.2.1).trans ((h.2.2.2.map _).trans (reflect_perm g a))

def withBit (b : Bool) (x : G) : G × Bool := (x,b)

def doubleElems : List (G × Bool) :=
  g.elems.map (withBit false) ++ g.elems.map (withBit true)

theorem doubleElems_nodup : (doubleElems g).Nodup := by
  unfold doubleElems
  rw [List.nodup_append]
  refine ⟨nodup_map_of_inj _ _ g.elems_nodup (fun _ _ h => congrArg Prod.fst h),
    nodup_map_of_inj _ _ g.elems_nodup (fun _ _ h => congrArg Prod.fst h),?_⟩
  intro x hx y hy he
  obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hx
  obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hy
  have h := congrArg Prod.snd he
  simp [withBit] at h

def doubleGroup : FiniteAbelian (G × Bool) where
  zero := (g.zero,false)
  add x y := (g.add x.1 y.1, Bool.xor x.2 y.2)
  neg x := (g.neg x.1,x.2)
  assoc := by intro x y z; simp [g.assoc]
  comm := by intro x y; simp [g.comm,Bool.xor_comm]
  zero_add := by intro x; simp [g.zero_add]
  neg_add := by intro x; simp [g.neg_add]
  elems := doubleElems g
  elems_nodup := doubleElems_nodup g
  elems_complete := by
    intro x
    rcases x with ⟨x,b⟩
    cases b <;> simp [doubleElems,withBit,g.elems_complete]

def extendBasis (a : List G) (t : G) : List (G × Bool) :=
  (t,true) :: a.map (withBit false)

theorem extend_nodup (a : List G) (t : G) (h : a.Nodup) :
    (extendBasis a t).Nodup := by
  rw [extendBasis,List.nodup_cons]
  refine ⟨?_,nodup_map_of_inj _ _ h (fun _ _ he => congrArg Prod.fst he)⟩
  intro hm
  obtain ⟨x,_,hx⟩ := List.mem_map.mp hm
  have he := congrArg Prod.snd hx
  simp [withBit] at he

theorem layer_embed (a : List G) (r : Nat) :
    layer (doubleGroup g) (a.map (withBit false)) r =
      (layer g a r).map (withBit false) := by
  induction a generalizing r with
  | nil => cases r <;> rfl
  | cons x a ih =>
    cases r with
    | zero => rfl
    | succ r =>
      simp only [List.map_cons,layer_cons,ih,List.map_append,List.map_map]
      rfl

theorem add_translate_inj (t : G) (x y : G) (h : g.add t x = g.add t y) : x=y :=
  add_cancel_left g t x y h

theorem translation_perm (t : G) : (g.elems.map (g.add t)).Perm g.elems := by
  apply (List.perm_ext_iff_of_nodup (nodup_map_of_inj _ _ g.elems_nodup (add_translate_inj g t)) g.elems_nodup).2
  intro x
  constructor
  · intro _; exact g.elems_complete _
  · intro _
    refine List.mem_map.mpr ⟨g.add (g.neg t) x,g.elems_complete _,?_⟩
    rw [← g.assoc,add_neg g,g.zero_add]

/-- Actual group extension, not a scalar root profile. The extra element
    may have arbitrary first coordinate. Its second coordinate separates it
    from every old basis element, including an old zero if present. -/
theorem adjacent_to_central (a : List G) (r : Nat) (t : G)
    (hm : a.length = 2*r+1) (hp : PerfectExact g a r) :
    PerfectExact (doubleGroup g) (extendBasis a t) (r+1) ∧
      (extendBasis a t).length = 2*(r+1) := by
  have hlt : r < a.length := by omega
  have hc := complement_perfect g a r hp hlt
  have he : a.length-r = r+1 := by omega
  rw [he] at hc
  refine ⟨⟨by omega,?_,extend_nodup a t hp.2.2.1,?_⟩,?_⟩
  · simp [extendBasis]; omega
  · rw [extendBasis,layer_cons,layer_embed,layer_embed,List.map_map]
    change ((layer g a (r+1)).map (withBit false) ++
      (layer g a r).map (fun x => (g.add t x,true))).Perm (doubleElems g)
    have hp0 := hc.2.2.2.map (withBit false)
    have hp1 := hp.2.2.2.map (fun x => (g.add t x,true))
    have ht := (translation_perm g t).map (withBit true)
    rw [List.map_map] at ht
    exact hp0.append (hp1.trans ht)
  · simp [extendBasis]; omega

-- Bridge to the indexed-occurrence formulation used by Q12Incidence.
theorem choices_map {A B : Type} (f : A → B) (a : List A) (r : Nat) :
    choices (a.map f) r = (choices a r).map (List.map f) := by
  induction a generalizing r with
  | nil => cases r <;> rfl
  | cons x a ih =>
    cases r with
    | zero => rfl
    | succ r => simp [choices,ih,List.map_map,Function.comp_def]

def label (a : List G) (i : Nat) : G := a.getD i g.zero

theorem labels_range (a : List G) : (List.range a.length).map (label g a) = a := by
  apply List.ext_getElem (by simp)
  intro i hi hj
  rw [List.getElem_map,List.getElem_range]
  exact (List.getElem_eq_getD g.zero).symm

def indexedSum (a : List G) (s : List Nat) : G :=
  match s with
  | [] => g.zero
  | i::s => g.add (label g a i) (indexedSum a s)

theorem indexedSum_eq (a : List G) (s : List Nat) :
    indexedSum g a s = sumList g (s.map (label g a)) := by
  induction s with
  | nil => rfl
  | cons i s ih => simp [indexedSum,sumList,ih]

theorem layer_indexed (a : List G) (r : Nat) :
    (choices (List.range a.length) r).map (indexedSum g a) = layer g a r := by
  unfold layer
  rw [← labels_range g a,choices_map,List.map_map]
  -- The rewrite also acts in the index expression, so normalize the length.
  simp only [List.length_map,List.length_range,Function.comp_def]
  apply List.map_congr_left
  intro s hs
  rw [indexedSum_eq, labels_range]

def PerfectIndexed (a : List G) (r : Nat) : Prop :=
  0 < r ∧ r ≤ a.length ∧ a.Nodup ∧
  ((choices (List.range a.length) r).map (indexedSum g a)).Perm g.elems

theorem perfect_indexed_iff (a : List G) (r : Nat) :
    PerfectIndexed g a r ↔ PerfectExact g a r := by
  simp [PerfectIndexed,PerfectExact,layer_indexed]

theorem adjacent_to_central_indexed (a : List G) (r : Nat) (t : G)
    (hm : a.length = 2*r+1) (hp : PerfectIndexed g a r) :
    PerfectIndexed (doubleGroup g) (extendBasis a t) (r+1) ∧
      (extendBasis a t).length = 2*(r+1) := by
  obtain ⟨h,hm'⟩ := adjacent_to_central g a r t hm ((perfect_indexed_iff g a r).mp hp)
  exact ⟨(perfect_indexed_iff _ _ _).mpr h,hm'⟩

-- A conditional proof-composition theorem: only central exclusions at
-- radius >=4 are needed to dispose of every adjacent radius >=3.
theorem central_implies_adjacent
    (central : ∀ (H : Type) (h : FiniteAbelian H) (a : List H) (r : Nat),
      4 ≤ r → a.length = 2*r → ¬ PerfectIndexed h a r)
    (a : List G) (r : Nat) (hr : 3 ≤ r) (hm : a.length = 2*r+1) :
    ¬ PerfectIndexed g a r := by
  intro hp
  obtain ⟨h,hl⟩ := adjacent_to_central_indexed g a r g.zero hm hp
  exact central _ _ _ _ (by omega) hl h

#print axioms layer_indexed
#print axioms adjacent_to_central_indexed
#print axioms central_implies_adjacent
#print axioms choices_sublist
#print axioms choices_complete
#print axioms choices_nodup
#print axioms complement_layer
#print axioms complement_perfect
#print axioms doubleGroup
#print axioms adjacent_to_central

end AdjacentCentral43
