import Std

namespace CoreSliceAgent81

abbrev Word := List Bool

def marker (m : Nat) : Word := List.replicate m false

/-- A non-pure-b word has a uniquely determined first-a decomposition. -/
structure FirstA where
  lead : Nat
  tail : Word
  deriving DecidableEq

def plain (x : FirstA) : Word := marker x.lead ++ true :: x.tail

def inflate (u : Word) (x : FirstA) : Word :=
  marker x.lead ++ true :: (u ++ x.tail)

def incom (x y : Word) : Prop := ¬ x <+: y ∧ ¬ y <+: x

def prefixFree (P : List Word) : Prop := P.Pairwise incom

def UD (C : List Word) : Prop :=
  ∀ X Y : List Word, (∀ w ∈ X, w ∈ C) → (∀ w ∈ Y, w ∈ C) →
    X.flatten = Y.flatten → X = Y

def weightAt (k : Nat) (w : Word) : Nat :=
  if w.length = k then 2^(w.count true) else 0

def profile (C : List Word) (k : Nat) : Nat := (C.map (weightAt k)).sum

theorem leading_eq_of_prefix (i j : Nat) (u v : Word)
    (h : marker i ++ true :: u <+: marker j ++ true :: v) : i = j := by
  induction i generalizing j with
  | zero =>
    cases j with
    | zero => rfl
    | succ j =>
      obtain ⟨z,hz⟩ := h
      simp [marker, List.replicate_succ] at hz
  | succ i ih =>
    cases j with
    | zero =>
      obtain ⟨z,hz⟩ := h
      simp [marker, List.replicate_succ] at hz
    | succ j =>
      have hp : marker i ++ true :: u <+: marker j ++ true :: v := by
        simpa [marker, List.replicate_succ, List.prefix_cons_inj] using h
      exact congrArg Nat.succ (ih j hp)

theorem inflate_prefix_same (u : Word) (x y : FirstA)
    (h : inflate u x <+: inflate u y) : plain x <+: plain y := by
  have hl := leading_eq_of_prefix x.lead y.lead (u++x.tail) (u++y.tail) h
  have ht : x.tail <+: y.tail := by
    change marker x.lead ++ true :: (u ++ x.tail) <+:
      marker y.lead ++ true :: (u ++ y.tail) at h
    rw [← hl] at h
    simpa [List.prefix_cons_inj] using h
  unfold plain
  rw [← hl]
  simpa [List.prefix_cons_inj] using ht

theorem inflate_incom (u v : Word) (x y : FirstA)
    (h : incom (true::u) (true::v)) : incom (inflate u x) (inflate v y) := by
  have hp : ∀ (u v : Word) (x y : FirstA),
      incom (true::u) (true::v) → ¬ inflate u x <+: inflate v y := by
    intro u v x y hi hxy
    have hl := leading_eq_of_prefix x.lead y.lead (u++x.tail) (v++y.tail) hxy
    change marker x.lead ++ true :: (u ++ x.tail) <+:
      marker y.lead ++ true :: (v ++ y.tail) at hxy
    rw [← hl] at hxy
    have ht : true :: (u ++ x.tail) <+: true :: (v ++ y.tail) := by
      simpa using hxy
    have hu : true :: u <+: true :: (v ++ y.tail) := by
      have hx : true :: u <+: true :: (u ++ x.tail) := by
        simp
      exact hx.trans ht
    have hv : true :: v <+: true :: (v ++ y.tail) := by
      simp
    rcases List.prefix_or_prefix_of_prefix hu hv with huv | hvu
    · exact hi.1 huv
    · exact hi.2 hvu
  exact ⟨hp u v x y h, hp v u y x ⟨h.2,h.1⟩⟩

theorem marker_incom (m : Nat) (u : Word) (x : FirstA) (h : x.lead < m) :
    incom (marker m) (inflate u x) := by
  obtain ⟨i,t⟩ := x
  change i < m at h
  change incom (marker m) (marker i ++ true :: (u ++ t))
  constructor
  · intro hp
    induction i generalizing m with
    | zero =>
      cases m with
      | zero => omega
      | succ m =>
        obtain ⟨z,hz⟩ := hp
        simp [marker,List.replicate_succ] at hz
    | succ i ih =>
      cases m with
      | zero => omega
      | succ m =>
        have ht : marker m <+: marker i ++ true :: (u++t) := by
          simpa [marker,List.replicate_succ,List.prefix_cons_inj] using hp
        exact ih m (by omega) ht
  · intro hp
    induction i generalizing m with
    | zero =>
      cases m with
      | zero => omega
      | succ m =>
        obtain ⟨z,hz⟩ := hp
        simp [marker,List.replicate_succ] at hz
    | succ i ih =>
      cases m with
      | zero => omega
      | succ m =>
        have ht : marker i ++ true :: (u++t) <+: marker m := by
          simpa [marker,List.replicate_succ,List.prefix_cons_inj] using hp
        exact ih m (by omega) ht

theorem inflate_len (u : Word) (x : FirstA) :
    (inflate u x).length = (plain x).length + u.length := by
  simp [inflate,plain,marker]
  omega

theorem inflate_count (u : Word) (x : FirstA) :
    (inflate u x).count true = (plain x).count true + u.count true := by
  simp [inflate,plain,marker,List.count_append,List.count_replicate]
  omega

theorem weightAt_shift (u : Word) (x : FirstA) (k : Nat) :
    weightAt (k+u.length) (inflate u x) = 2^(u.count true) * weightAt k (plain x) := by
  unfold weightAt
  rw [inflate_len, inflate_count]
  by_cases h : (plain x).length = k
  · simp [h,Nat.pow_add,Nat.mul_comm]
  · have hn : (plain x).length + u.length ≠ k+u.length := by omega
    simp [h]

theorem weightAt_early (u : Word) (x : FirstA) (k : Nat) (h : k < u.length) :
    weightAt k (inflate u x) = 0 := by
  unfold weightAt
  rw [inflate_len]
  simp [show (plain x).length + u.length ≠ k by omega]

theorem profile_append (C D : List Word) (k : Nat) :
    profile (C++D) k = profile C k + profile D k := by
  simp [profile,List.sum_append]

theorem profile_shift (u : Word) (X : List FirstA) (k : Nat) :
    profile (X.map (inflate u)) (k+u.length) =
      2^(u.count true) * profile (X.map plain) k := by
  induction X with
  | nil => simp [profile]
  | cons x X ih =>
    simp only [List.map_cons,profile,List.sum_cons] at *
    rw [weightAt_shift,ih,Nat.mul_add]

theorem profile_early (u : Word) (X : List FirstA) (k : Nat) (h : k < u.length) :
    profile (X.map (inflate u)) k = 0 := by
  induction X with
  | nil => simp [profile]
  | cons x X ih =>
    simp only [List.map_cons,profile,List.sum_cons] at *
    rw [weightAt_early u x k h,ih]

theorem same_profile_inflate (u : Word) (X Y : List FirstA)
    (h : ∀ k, profile (X.map plain) k = profile (Y.map plain) k) :
    ∀ k, profile (X.map (inflate u)) k = profile (Y.map (inflate u)) k := by
  intro k
  by_cases he : k < u.length
  · rw [profile_early u X k he,profile_early u Y k he]
  · have hk : k-u.length+u.length=k := by omega
    rw [← hk,profile_shift,profile_shift,h]

/-- Each slice witness has a literal auxiliary source and replacement, and all
replacement words are non-pure-b.  The pure marker is added only once globally. -/
structure Slice where
  coreTail : Word
  orig : List FirstA
  repl : List FirstA

def oldSlice (s : Slice) : List Word := s.orig.map (inflate s.coreTail)
def newSlice (s : Slice) : List Word := s.repl.map (inflate s.coreTail)
def oldCode (m : Nat) (S : List Slice) : List Word := marker m :: S.flatMap oldSlice
def newCode (m : Nat) (S : List Slice) : List Word := marker m :: S.flatMap newSlice

def goodSlice (m : Nat) (s : Slice) : Prop :=
  prefixFree (s.repl.map plain) ∧
  (∀ x ∈ s.repl, x.lead < m) ∧
  (∀ k, profile (s.orig.map plain) k = profile (s.repl.map plain) k) ∧
  s.repl.length ≤ s.orig.length

theorem slice_profile (s : Slice) (m : Nat) (h : goodSlice m s) :
    ∀ k, profile (oldSlice s) k = profile (newSlice s) k :=
  same_profile_inflate s.coreTail s.orig s.repl h.2.2.1

theorem flat_profile (m : Nat) (S : List Slice)
    (h : ∀ s ∈ S, goodSlice m s) (k : Nat) :
    profile (S.flatMap oldSlice) k = profile (S.flatMap newSlice) k := by
  induction S with
  | nil => rfl
  | cons s S ih =>
    simp only [List.flatMap_cons,profile_append]
    rw [slice_profile s m (h s (by simp)) k, ih (fun t ht => h t (by simp [ht]))]

theorem flat_card (m : Nat) (S : List Slice) (h : ∀ s ∈ S, goodSlice m s) :
    (S.flatMap newSlice).length ≤ (S.flatMap oldSlice).length := by
  induction S with
  | nil => simp
  | cons s S ih =>
    have hs := (h s (by simp)).2.2.2
    have hi := ih (fun t ht => h t (by simp [ht]))
    simp only [List.flatMap_cons,List.length_append,oldSlice,newSlice,List.length_map] at *
    omega

theorem flat_prefix (m : Nat) (S : List Slice)
    (h : ∀ s ∈ S, goodSlice m s)
    (hc : S.Pairwise (fun s t => incom (true::s.coreTail) (true::t.coreTail))) :
    prefixFree (S.flatMap newSlice) := by
  unfold prefixFree
  apply List.pairwise_flatMap.mpr
  constructor
  · intro s hs
    have hp := (h s hs).1
    unfold prefixFree at hp
    unfold newSlice
    rw [List.pairwise_map] at hp ⊢
    exact hp.imp (fun hi => ⟨fun hxy => hi.1 (inflate_prefix_same _ _ _ hxy),
      fun hyx => hi.2 (inflate_prefix_same _ _ _ hyx)⟩)
  · apply hc.imp
    intro s t hi x hx y hy
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hx
    obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hy
    exact inflate_incom s.coreTail t.coreTail a b hi

/-- Full literal assembly: exact lengthwise weighted sums, prefix freeness,
    and cardinality domination, given one valid auxiliary replacement per slice. -/
theorem assemble (m : Nat) (S : List Slice)
    (h : ∀ s ∈ S, goodSlice m s)
    (hc : S.Pairwise (fun s t => incom (true::s.coreTail) (true::t.coreTail))) :
    prefixFree (newCode m S) ∧
    (∀ k, profile (oldCode m S) k = profile (newCode m S) k) ∧
    (newCode m S).length ≤ (oldCode m S).length := by
  refine ⟨?_,?_,?_⟩
  · unfold newCode prefixFree
    apply List.pairwise_cons.mpr
    refine ⟨?_, flat_prefix m S h hc⟩
    intro w hw
    obtain ⟨s,hs,hw⟩ := List.mem_flatMap.mp hw
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hw
    exact marker_incom m s.coreTail x ((h s hs).2.1 x hx)
  · intro k
    unfold oldCode newCode
    simp only [profile,List.map_cons,List.sum_cons]
    have hp := flat_profile m S h k
    unfold profile at hp
    rw [hp]
  · unfold oldCode newCode
    simp only [List.length_cons]
    have hc := flat_card m S h
    omega

/-- The homomorphism used only on the source slice.  It substitutes the
whole core for every marker; in original slice words there is exactly one. -/
def substCore (u : Word) (w : Word) : Word :=
  w.flatMap (fun x => if x then true::u else [false])

theorem subst_append (u x y : Word) :
    substCore u (x++y) = substCore u x ++ substCore u y := by
  simp [substCore,List.flatMap_append]

theorem subst_marker (u : Word) (m : Nat) : substCore u (marker m) = marker m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    simp [marker,List.replicate_succ,substCore] at ih ⊢
    exact ih

theorem subst_injective (u : Word) : Function.Injective (substCore u) := by
  intro x
  induction x with
  | nil =>
    intro y h
    cases y with
    | nil => rfl
    | cons b y => cases b <;> simp [substCore] at h
  | cons a x ih =>
    intro y h
    cases y with
    | nil => cases a <;> simp [substCore] at h
    | cons b y =>
      cases a <;> cases b <;> simp [substCore] at h ⊢ <;>
        exact ih h

theorem subst_plain (u : Word) (x : FirstA)
    (h : x.tail = marker x.tail.length) : substCore u (plain x) = inflate u x := by
  have ht : substCore u x.tail = x.tail := by
    rw [h,subst_marker]
  unfold plain inflate
  rw [subst_append,subst_marker]
  have he : substCore u (true::x.tail) = true::(u++substCore u x.tail) := rfl
  rw [he,ht]

theorem subst_flatten (u : Word) (X : List Word) :
    substCore u X.flatten = (X.map (substCore u)).flatten := by
  induction X with
  | nil => rfl
  | cons x X ih =>
    simp only [List.flatten_cons,List.map_cons,subst_append,ih]

theorem subst_list_injective (u : Word) : Function.Injective (List.map (substCore u)) := by
  intro X
  induction X with
  | nil => intro Y h; cases Y <;> simp at h ⊢
  | cons x X ih =>
    intro Y h
    cases Y with
    | nil => simp at h
    | cons y Y =>
      simp only [List.map_cons,List.cons.injEq] at h ⊢
      exact ⟨subst_injective u h.1, ih h.2⟩

def auxCode (m : Nat) (s : Slice) : List Word := marker m :: s.orig.map plain

/-- UD transfer is literal on arbitrary finite factor lists, not merely a
finite experiment or a check of distinct source words. -/
theorem slice_ud (m : Nat) (S : List Slice) (s : Slice)
    (hs : s ∈ S) (hu : UD (oldCode m S))
    (ht : ∀ x ∈ s.orig, x.tail = marker x.tail.length) : UD (auxCode m s) := by
  have hmem : ∀ w ∈ auxCode m s, substCore s.coreTail w ∈ oldCode m S := by
    intro w hw
    simp only [auxCode,List.mem_cons] at hw
    rcases hw with rfl | hw
    · rw [subst_marker]
      simp [oldCode]
    · obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hw
      rw [subst_plain s.coreTail x (ht x hx)]
      apply List.mem_cons.mpr
      right
      exact List.mem_flatMap.mpr ⟨s,hs,List.mem_map.mpr ⟨x,hx,rfl⟩⟩
  intro X Y hX hY he
  have hmX : ∀ w ∈ X.map (substCore s.coreTail), w ∈ oldCode m S := by
    intro w hw
    obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hw
    exact hmem v (hX v hv)
  have hmY : ∀ w ∈ Y.map (substCore s.coreTail), w ∈ oldCode m S := by
    intro w hw
    obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hw
    exact hmem v (hY v hv)
  apply subst_list_injective s.coreTail
  apply hu _ _ hmX hmY
  rw [← subst_flatten,← subst_flatten,he]

#print axioms slice_ud
#print axioms assemble
#print axioms inflate_incom
#print axioms same_profile_inflate

end CoreSliceAgent81
