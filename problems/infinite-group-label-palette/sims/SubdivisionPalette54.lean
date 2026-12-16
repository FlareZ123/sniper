import Std

namespace SubdivisionPalette54

abbrev Color := Fin 3

def unit (a i : Color) : Int := if i = a then 1 else 0

def pair (a b i : Color) : Int := unit a i + unit b i

def stdProfile (k : Nat) (i : Color) : Int := if i = 2 then (k : Int) else 1

def UnitDifference (P Q : Color → Int) : Prop :=
  ∃ i, P i - Q i = 1 ∨ P i - Q i = -1

def Primitive (P Q : Color → Int) : Prop :=
  ∀ p : Nat, 2 ≤ p → ¬ ∀ i : Color, (p : Int) ∣ P i - Q i

theorem unit_implies_primitive {P Q : Color → Int} (h : UnitDifference P Q) : Primitive P Q := by
  intro p hp hdiv
  obtain ⟨i, hi⟩ := h
  have hh := hdiv i
  have hp0 : (0 : Int) ≤ p := by omega
  have hd : (p : Int) ∣ (1 : Int) := by
    rcases hi with hi | hi
    · simpa only [hi] using hh
    · rw [hi] at hh
      exact Int.dvd_neg.mp hh
  have he := Int.eq_one_of_dvd_one hp0 hd
  omega

-- The two small coordinates of a standard hub are exactly one.
def Allowed (a b : Color) : Prop := ¬ ((a = 0 ∧ b = 1) ∨ (a = 1 ∧ b = 0))

theorem marker_witness : ∀ a b : Color, Allowed a b →
    ∃ i : Color, i ≠ 2 ∧ (pair a b i = 0 ∨ pair a b i = 2) := by
  unfold Allowed pair unit
  decide

theorem hub_low (k : Nat) (a b : Color) (h : Allowed a b) :
    UnitDifference (stdProfile k) (pair a b) := by
  obtain ⟨i, hi, hval⟩ := marker_witness a b h
  refine ⟨i, ?_⟩
  simp [stdProfile, hi]
  omega

theorem leaf_low (a b : Color) : UnitDifference (unit a) (pair a b) := by
  refine ⟨b, Or.inr ?_⟩
  simp [pair, unit]
  omega

theorem low_low (a b c : Color) (h : a ≠ c) : UnitDifference (pair a b) (pair b c) := by
  refine ⟨a, Or.inl ?_⟩
  simp [pair, unit, h]

theorem hub_leaf_witness : ∀ a : Color, ∃ i : Color, i ≠ 2 ∧ i ≠ a := by decide

theorem hub_leaf (k : Nat) (a : Color) : UnitDifference (stdProfile k) (unit a) := by
  obtain ⟨i, hi, ha⟩ := hub_leaf_witness a
  exact ⟨i, Or.inl (by simp [stdProfile, unit, hi, ha])⟩

-- A boundary condition allows at least two of the three colors.
def HasTwo (A : Color → Prop) : Prop := ∀ x : Color, ∃ y : Color, A y ∧ y ≠ x

theorem allowed_two : ∀ a : Color, HasTwo (Allowed a) := by
  unfold HasTwo Allowed
  decide

theorem third_color : ∀ a b : Color, ∃ c : Color, a ≠ c ∧ b ≠ c := by decide

theorem three_exhaust : ∀ a b c d : Color, a ≠ b → a ≠ c → b ≠ c → d ≠ c → d = a ∨ d = b := by decide

theorem intersect_two {A B : Color → Prop} (hA : HasTwo A) (hB : HasTwo B) : ∃ c, A c ∧ B c := by
  obtain ⟨a, ha, _⟩ := hA 0
  obtain ⟨b, hb, hab⟩ := hA a
  obtain ⟨c, hc, hca⟩ := hB a
  by_cases hcb : c = b
  · exact ⟨b, hb, hcb ▸ hc⟩
  obtain ⟨d, hd, hdc⟩ := hB c
  rcases three_exhaust a b c d (Ne.symm hab) (Ne.symm hca) (Ne.symm hcb) hdc with he | he
  · exact ⟨a, ha, he ▸ hd⟩
  · exact ⟨b, hb, he ▸ hd⟩

-- The literal internal-edge constraint: colors two positions apart differ.
def Good : List Color → Prop
  | a :: b :: c :: rest => a ≠ c ∧ Good (b :: c :: rest)
  | _ => True

theorem insert_two (a b c d : Color) (rest : List Color)
    (h : Good (a :: b :: c :: d :: rest)) :
    ∃ x y : Color, Good (a :: b :: x :: y :: c :: d :: rest) := by
  obtain ⟨x, hax, hcx⟩ := third_color a c
  obtain ⟨y, hby, hdy⟩ := third_color b d
  exact ⟨x, y, hax, hby, Ne.symm hcx, Ne.symm hdy, h.2.2⟩

theorem insert_preserve (a b c d : Color) (mid : List Color)
    (h : Good (a :: b :: (mid ++ [c,d]))) :
    ∃ x y : Color, Good (a :: b :: x :: y :: (mid ++ [c,d])) := by
  cases mid with
  | nil => exact insert_two a b c d [] h
  | cons u us =>
    cases us with
    | nil => exact insert_two a b u c [d] h
    | cons v vs => exact insert_two a b u v (vs ++ [c,d]) h

theorem long_path (n : Nat) (a b : Color) (A B : Color → Prop)
    (hA : HasTwo A) (hB : HasTwo B) :
    ∃ c d : Color, ∃ mid : List Color,
      A c ∧ B d ∧ mid.length = n ∧ Good (a :: c :: (mid ++ [d,b])) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    match n with
    | 0 =>
      obtain ⟨c, hc, hcb⟩ := hA b
      obtain ⟨d, hd, hda⟩ := hB a
      exact ⟨c,d,[],hc,hd,rfl,Ne.symm hda,hcb,True.intro⟩
    | 1 =>
      obtain ⟨c,hc,_⟩ := hA 0
      obtain ⟨d,hd,hdc⟩ := hB c
      obtain ⟨x,hax,hbx⟩ := third_color a b
      exact ⟨c,d,[x],hc,hd,rfl,hax,Ne.symm hdc,Ne.symm hbx,True.intro⟩
    | k+2 =>
      obtain ⟨c,d,mid,hc,hd,hm,hgood⟩ := ih k (by omega)
      obtain ⟨x,y,hxy⟩ := insert_preserve a c d b mid hgood
      exact ⟨c,d,x::y::mid,hc,hd,by simp [hm],hxy⟩

theorem three_path (a b : Color) (A B : Color → Prop) (h : a ≠ b)
    (hA : HasTwo A) (hB : HasTwo B) : ∃ c, A c ∧ B c ∧ Good [a,c,b] := by
  obtain ⟨c,hc,hd⟩ := intersect_two hA hB
  exact ⟨c,hc,hd,h,True.intro⟩

abbrev Profile := Color → Int

theorem unit_difference_symm {P Q : Profile} (h : UnitDifference P Q) : UnitDifference Q P := by
  obtain ⟨i, hi⟩ := h
  exact ⟨i, by omega⟩

theorem pair_comm (a b : Color) : pair a b = pair b a := by
  funext i
  simp [pair, Int.add_comm]

-- Literal count vectors of all degree-two vertices of an edge-color word.
def inner : List Color → List Profile
  | a :: b :: rest => pair a b :: inner (b :: rest)
  | _ => []

def Chain : List Profile → Prop
  | P :: Q :: rest => UnitDifference P Q ∧ Chain (Q :: rest)
  | _ => True

def LastBoundary (Q : Profile) : List Color → Prop
  | [a,b] => UnitDifference (pair a b) Q
  | _ :: b :: c :: rest => LastBoundary Q (b :: c :: rest)
  | _ => False

theorem last_boundary_append (Q : Profile) (pre : List Color) (a b : Color)
    (h : UnitDifference Q (pair b a)) : LastBoundary Q (pre ++ [a,b]) := by
  induction pre with
  | nil =>
    rw [pair_comm] at h
    exact unit_difference_symm h
  | cons c cs ih =>
    cases cs with
    | nil => exact ih
    | cons d ds =>
      cases ds <;> exact ih

theorem actual_path_chain (P Q : Profile) (a b : Color) (rest : List Color)
    (hg : Good (a :: b :: rest)) (hl : UnitDifference P (pair a b))
    (hr : LastBoundary Q (a :: b :: rest)) : Chain (P :: (inner (a :: b :: rest) ++ [Q])) := by
  induction rest generalizing P a b with
  | nil => exact ⟨hl, hr, True.intro⟩
  | cons c cs ih =>
    change UnitDifference P (pair a b) ∧ Chain (pair a b :: (inner (b :: c :: cs) ++ [Q]))
    exact ⟨hl, ih (pair a b) b c hg.2 (low_low a b c hg.1) hr⟩

-- These are actual words of the given length, not just endpoint abstractions.
structure Filled (P Q : Profile) (n : Nat) (a b : Color) where
  word : List Color
  size : word.length = n
  first : word.head? = some a
  last : word.getLast? = some b
  robust : Chain (P :: (inner word ++ [Q]))

theorem fill_two (P Q : Profile) (a b : Color)
    (hP : UnitDifference P (pair a b)) (hQ : UnitDifference Q (pair b a)) :
    Nonempty (Filled P Q 2 a b) := by
  refine ⟨⟨[a,b], rfl,rfl,rfl, ?_⟩⟩
  exact actual_path_chain P Q a b [] True.intro hP (last_boundary_append Q [] a b hQ)

theorem fill_three (P Q : Profile) (a b : Color) (hne : a ≠ b)
    (hP : HasTwo (fun c => UnitDifference P (pair a c)))
    (hQ : HasTwo (fun c => UnitDifference Q (pair b c))) :
    Nonempty (Filled P Q 3 a b) := by
  obtain ⟨c,hc,hd,hgood⟩ := three_path a b _ _ hne hP hQ
  refine ⟨⟨[a,c,b], rfl,rfl,rfl, ?_⟩⟩
  exact actual_path_chain P Q a c [b] hgood hc (last_boundary_append Q [a] c b hd)

theorem fill_long (P Q : Profile) (a b : Color) (n : Nat) (hn : 4 ≤ n)
    (hP : HasTwo (fun c => UnitDifference P (pair a c)))
    (hQ : HasTwo (fun c => UnitDifference Q (pair b c))) :
    Nonempty (Filled P Q n a b) := by
  obtain ⟨c,d,mid,hc,hd,hm,hgood⟩ := long_path (n-4) a b _ _ hP hQ
  refine ⟨⟨a :: c :: (mid ++ [d,b]), ?_, rfl, ?_, ?_⟩⟩
  · simp [hm]
    omega
  · exact List.getLast?_eq_some_iff.mpr ⟨a :: c :: (mid ++ [d]), by simp [List.append_assoc]⟩
  · exact actual_path_chain P Q a c (mid ++ [d,b]) hgood hc
      (last_boundary_append Q (a :: c :: mid) d b hd)

theorem hub_boundary_two (k : Nat) (a : Color) : HasTwo (fun c => UnitDifference (stdProfile k) (pair a c)) := by
  intro x
  obtain ⟨y,hy,hne⟩ := allowed_two a x
  exact ⟨y,hub_low k a y hy,hne⟩

theorem leaf_boundary_two (a : Color) : HasTwo (fun c => UnitDifference (unit a) (pair a c)) := by
  intro x
  obtain ⟨y,_,hne⟩ := third_color x x
  exact ⟨y,leaf_low a y,Ne.symm hne⟩

-- Endpoint profiles for the distinct theta constructions.
def otherProfile (k : Nat) (i : Color) : Int := if i = 1 then (k : Int) else 1

def AllowedOther (a b : Color) : Prop := ¬ ((a = 0 ∧ b = 2) ∨ (a = 2 ∧ b = 0))

theorem other_witness : ∀ a b : Color, AllowedOther a b →
    ∃ i : Color, i ≠ 1 ∧ (pair a b i = 0 ∨ pair a b i = 2) := by
  unfold AllowedOther pair unit
  decide

theorem other_low (k : Nat) (a b : Color) (h : AllowedOther a b) :
    UnitDifference (otherProfile k) (pair a b) := by
  obtain ⟨i,hi,hv⟩ := other_witness a b h
  refine ⟨i, ?_⟩
  simp [otherProfile,hi]
  omega

theorem other_allowed_two : ∀ a : Color, HasTwo (AllowedOther a) := by
  unfold HasTwo AllowedOther
  decide

theorem other_boundary_two (k : Nat) (a : Color) : HasTwo (fun c => UnitDifference (otherProfile k) (pair a c)) := by
  intro x
  obtain ⟨y,hy,hne⟩ := other_allowed_two a x
  exact ⟨y,other_low k a y hy,hne⟩

def monoProfile (k : Nat) (i : Color) : Int := if i = 1 then (k : Int) else 0

def twoMarkerProfile (k : Nat) (i : Color) : Int := if i = 0 then 1 else if i = 1 then 2 else (k : Int)

theorem mono_low (k : Nat) (c : Color) (hc : c ≠ 1) : UnitDifference (monoProfile k) (pair 1 c) := by
  exact ⟨c,Or.inr (by simp [monoProfile,pair,unit,hc])⟩

theorem mono_boundary_two (k : Nat) : HasTwo (fun c => UnitDifference (monoProfile k) (pair 1 c)) := by
  intro x
  obtain ⟨y,hy1,hyx⟩ := third_color 1 x
  exact ⟨y,mono_low k y (Ne.symm hy1),Ne.symm hyx⟩

theorem std_mono_direct (k l : Nat) : UnitDifference (stdProfile k) (monoProfile l) := by
  exact ⟨0,Or.inl (by simp [stdProfile,monoProfile])⟩

theorem std_twoMarker_direct (k l : Nat) : UnitDifference (stdProfile k) (twoMarkerProfile l) := by
  exact ⟨1,Or.inr (by simp [stdProfile,twoMarkerProfile])⟩

theorem twoMarker_low (k : Nat) (a b : Color) (ha : a ≠ 0) (hb : b ≠ 0) :
    UnitDifference (twoMarkerProfile k) (pair a b) := by
  exact ⟨0,Or.inl (by simp [twoMarkerProfile,pair,unit,Ne.symm ha,Ne.symm hb])⟩

-- Uniform tests for the finite theta endpoint pair templates. The word
-- extension itself has already been proved for unbounded lengths.
theorem theta_std_two (k l : Nat) (a b : Color) (ha : Allowed a b) (hb : AllowedOther b a) :
    Nonempty (Filled (stdProfile k) (otherProfile l) 2 a b) :=
  fill_two _ _ _ _ (hub_low k a b ha) (other_low l b a hb)

theorem theta_std_three (k l : Nat) (a b : Color) (hne : a ≠ b) :
    Nonempty (Filled (stdProfile k) (otherProfile l) 3 a b) :=
  fill_three _ _ _ _ hne (hub_boundary_two k a) (other_boundary_two l b)

theorem theta_std_long (k l : Nat) (a b : Color) (n : Nat) (hn : 4 ≤ n) :
    Nonempty (Filled (stdProfile k) (otherProfile l) n a b) :=
  fill_long _ _ _ _ n hn (hub_boundary_two k a) (other_boundary_two l b)

-- A finite network of disjoint-interior paths: this uses their literal endpoint
-- incidences and all degree-two count vectors, not signed sum surrogates.
structure Request (V : Type) where
  left : V
  right : V
  len : Nat
  a : Color
  b : Color

structure Realized (V : Type) where
  req : Request V
  word : List Color

def Fillable (P Q : Profile) (n : Nat) (a b : Color) : Prop :=
  2 ≤ n ∧
  (n = 2 → UnitDifference P (pair a b) ∧ UnitDifference Q (pair b a)) ∧
  (n = 3 → a ≠ b) ∧
  (3 ≤ n → HasTwo (fun c => UnitDifference P (pair a c)) ∧
             HasTwo (fun c => UnitDifference Q (pair b c)))

theorem fillable_filled (P Q : Profile) (n : Nat) (a b : Color)
    (h : Fillable P Q n a b) : Nonempty (Filled P Q n a b) := by
  by_cases hn : n = 2
  · subst n
    exact fill_two P Q a b (h.2.1 rfl).1 (h.2.1 rfl).2
  have h3 : 3 ≤ n := by have := h.1; omega
  obtain ⟨hP,hQ⟩ := h.2.2.2 h3
  by_cases hn3 : n = 3
  · subst n
    exact fill_three P Q a b (h.2.2.1 rfl) hP hQ
  exact fill_long P Q a b n (by omega) hP hQ

def requested [DecidableEq V] (rs : List (Request V)) (v : V) (i : Color) : Int :=
  (rs.map fun r => (if r.left = v then unit r.a i else 0) +
                    (if r.right = v then unit r.b i else 0)).sum

def actual [DecidableEq V] (fs : List (Realized V)) (v : V) (i : Color) : Int :=
  (fs.map fun f => (if f.req.left = v then (f.word.head?.map fun c => unit c i).getD 0 else 0) +
                    (if f.req.right = v then (f.word.getLast?.map fun c => unit c i).getD 0 else 0)).sum

def Realized.ValidWith (P : V → Profile) (f : Realized V) : Prop :=
  f.word.length = f.req.len ∧ f.word.head? = some f.req.a ∧ f.word.getLast? = some f.req.b ∧
  Chain (P f.req.left :: (inner f.word ++ [P f.req.right]))

theorem realize_list (rs : List (Request V)) (P : V → Profile)
    (h : ∀ r ∈ rs, Fillable (P r.left) (P r.right) r.len r.a r.b) :
    ∃ fs : List (Realized V), fs.map Realized.req = rs ∧ ∀ f ∈ fs, f.ValidWith P := by
  induction rs with
  | nil => exact ⟨[],rfl,by simp⟩
  | cons r rs ih =>
    obtain ⟨f⟩ := fillable_filled _ _ _ _ _ (h r (by simp))
    obtain ⟨fs,hmap,hvalid⟩ := ih (fun q hq => h q (by simp [hq]))
    let x : Realized V := ⟨r,f.word⟩
    refine ⟨x::fs,by simp [x,hmap],?_⟩
    intro y hy
    rcases List.mem_cons.mp hy with he | hm
    · subst y
      exact ⟨f.size,f.first,f.last,f.robust⟩
    · exact hvalid y hm

theorem actual_equals_requested [DecidableEq V] (fs : List (Realized V)) (P : V → Profile)
    (h : ∀ f ∈ fs, f.ValidWith P) (v : V) (i : Color) :
    actual fs v i = requested (fs.map Realized.req) v i := by
  induction fs with
  | nil => rfl
  | cons f fs ih =>
    have hf := h f (by simp)
    have ht := ih (fun g hg => h g (by simp [hg]))
    simp [actual,requested] at ht ⊢
    rw [hf.2.1,hf.2.2.1]
    simp [ht]

-- extra represents exact incidences of any precolored direct edges.  The
-- conclusion uses the ACTUAL colors of the reconstructed paths for the totals.
theorem realize_network [DecidableEq V] (rs : List (Request V)) (extra : V → Profile)
    (h : ∀ r ∈ rs, Fillable
      (fun i => extra r.left i + requested rs r.left i)
      (fun i => extra r.right i + requested rs r.right i) r.len r.a r.b) :
    ∃ fs : List (Realized V), fs.map Realized.req = rs ∧
      (∀ v i, actual fs v i = requested rs v i) ∧
      ∀ f ∈ fs, f.ValidWith (fun v i => extra v i + actual fs v i) := by
  let P : V → Profile := fun v i => extra v i + requested rs v i
  obtain ⟨fs,hmap,hvalid⟩ := realize_list rs P h
  have hcount : ∀ v i, actual fs v i = requested rs v i := by
    intro v i
    rw [actual_equals_requested fs P hvalid v i,hmap]
  have heq : P = (fun v i => extra v i + actual fs v i) := by
    funext v i
    simp [P,hcount]
  exact ⟨fs,hmap,hcount,heq ▸ hvalid⟩

-- The literal count profiles of the two-special and theta incidence templates.
def counts (cs : List Color) : Profile := fun i => (cs.map fun c => unit c i).sum

theorem counts_std (n : Nat) : counts (0 :: 1 :: List.replicate n 2) = stdProfile n := by
  funext i
  have hi : i = 0 ∨ i = 1 ∨ i = 2 := by
    have h : ∀ i : Color, i = 0 ∨ i = 1 ∨ i = 2 := by decide
    exact h i
  rcases hi with rfl | rfl | rfl <;> simp [counts,unit,stdProfile,List.map_replicate]

theorem counts_other (n : Nat) : counts (0 :: 2 :: List.replicate n 1) = otherProfile n := by
  funext i
  have hi : i = 0 ∨ i = 1 ∨ i = 2 := (by decide : ∀ i : Color, i = 0 ∨ i = 1 ∨ i = 2) i
  rcases hi with rfl | rfl | rfl <;> simp [counts,unit,otherProfile,List.map_replicate]

theorem counts_mono (n : Nat) : counts (List.replicate n 1) = monoProfile n := by
  funext i
  have hi : i = 0 ∨ i = 1 ∨ i = 2 := (by decide : ∀ i : Color, i = 0 ∨ i = 1 ∨ i = 2) i
  rcases hi with rfl | rfl | rfl <;> simp [counts,unit,monoProfile,List.map_replicate]

theorem counts_twoMarker (n : Nat) : counts (0 :: 1 :: 1 :: List.replicate n 2) = twoMarkerProfile n := by
  funext i
  have hi : i = 0 ∨ i = 1 ∨ i = 2 := (by decide : ∀ i : Color, i = 0 ∨ i = 1 ∨ i = 2) i
  rcases hi with rfl | rfl | rfl <;> simp [counts,unit,twoMarkerProfile,List.map_replicate]

#print axioms unit_implies_primitive
#print axioms long_path
#print axioms actual_path_chain
#print axioms fillable_filled
#print axioms realize_network
#print axioms counts_std
#print axioms counts_other
#print axioms counts_mono
#print axioms counts_twoMarker
#print axioms std_mono_direct
#print axioms std_twoMarker_direct

end SubdivisionPalette54
