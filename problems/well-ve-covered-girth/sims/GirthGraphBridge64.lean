import Std

/-! Independent graph-level certificate: all vertex subsets, not merely a
statement about an external mask convention. No Mathlib, no native_decide. -/
namespace GirthGraphBridge64

abbrev Edge (n : Nat) := Fin n × Fin n
abbrev Subset (n : Nat) := Fin n → Bool

def Adj (E : List (Edge n)) (v w : Fin n) : Prop := (v,w) ∈ E ∨ (w,v) ∈ E
def Covered (E : List (Edge n)) (S : Subset n) (w : Fin n) : Prop :=
  ∃ v, S v = true ∧ (v = w ∨ Adj E v w)
def Isolating (E : List (Edge n)) (S : Subset n) : Prop :=
  ∀ e ∈ E, Covered E S e.1 ∨ Covered E S e.2
def Independent (E : List (Edge n)) (S : Subset n) : Prop :=
  ∀ e ∈ E, ¬ (S e.1 = true ∧ S e.2 = true)
def MinimalIsolating (E : List (Edge n)) (S : Subset n) : Prop :=
  Isolating E S ∧ ∀ T : Subset n,
    (∀ v, T v = true → S v = true) →
    (∃ v, S v = true ∧ T v = false) → ¬ Isolating E T
def size (S : Subset n) : Nat := (List.finRange n |>.filter S).length

def CoversEdge (E : List (Edge n)) (e : Edge n) (v : Fin n) : Prop :=
  (v = e.1 ∨ Adj E v e.1) ∨ (v = e.2 ∨ Adj E v e.2)
instance (E : List (Edge n)) (e : Edge n) (v : Fin n) : Decidable (CoversEdge E e v) := by
  unfold CoversEdge Adj
  infer_instance

theorem isolating_iff (E : List (Edge n)) (S : Subset n) :
    Isolating E S ↔ ∀ e ∈ E, ∃ v, S v = true ∧ CoversEdge E e v := by
  constructor
  · intro h e he
    rcases h e he with ⟨v,hv,hc⟩ | ⟨v,hv,hc⟩
    · exact ⟨v,hv,Or.inl hc⟩
    · exact ⟨v,hv,Or.inr hc⟩
  · intro h e he
    obtain ⟨v,hv,hc⟩ := h e he
    rcases hc with hc | hc
    · exact Or.inl ⟨v,hv,hc⟩
    · exact Or.inr ⟨v,hv,hc⟩

theorem minimal_iff_private (E : List (Edge n)) (S : Subset n) :
    MinimalIsolating E S ↔ Isolating E S ∧
      ∀ v, S v = true → ∃ e ∈ E, CoversEdge E e v ∧
        ∀ w, S w = true → CoversEdge E e w → w = v := by
  classical
  constructor
  · rintro ⟨hI,hM⟩
    refine ⟨hI,?_⟩
    intro v hv
    let T : Subset n := fun w => if w = v then false else S w
    have hsub : ∀ w, T w = true → S w = true := by
      intro w hw
      by_cases hwv : w = v
      · simp [T, hwv] at hw
      · simpa [T, hwv] using hw
    have hproper : ∃ w, S w = true ∧ T w = false := ⟨v,hv,by simp [T]⟩
    have hnot := hM T hsub hproper
    rw [isolating_iff] at hnot hI
    obtain ⟨e,hne⟩ := Classical.not_forall.mp hnot
    obtain ⟨he,hzero⟩ := Classical.not_imp.mp hne
    have hzero' : ∀ w, T w = true → ¬ CoversEdge E e w := by
      intro w hw hc
      exact hzero ⟨w,hw,hc⟩
    obtain ⟨w,hw,hc⟩ := hI e he
    have heq : w = v := by
      apply Classical.byContradiction
      intro hn
      exact hzero' w (by simp [T,hn,hw]) hc
    subst w
    refine ⟨e,he,hc,?_⟩
    intro w hw hc'
    apply Classical.byContradiction
    intro hn
    exact hzero' w (by simp [T,hn,hw]) hc'
  · rintro ⟨hI,hP⟩
    refine ⟨hI,?_⟩
    intro T hsub hproper hTI
    obtain ⟨v,hv,hTv⟩ := hproper
    obtain ⟨e,he,_,hunique⟩ := hP v hv
    obtain ⟨w,hw,hc⟩ := (isolating_iff E T).mp hTI e he
    have h := hunique w (hsub w hw) hc
    subst w
    simp [hTv] at hw

-- Minimality among independent isolators is not a weaker notion for an
-- independent set: every subset of an independent set is independent.
def MinimalIndependentIsolating (E : List (Edge n)) (S : Subset n) : Prop :=
  Independent E S ∧ Isolating E S ∧ ∀ T : Subset n,
    Independent E T → (∀ v, T v = true → S v = true) →
    (∃ v, S v = true ∧ T v = false) → ¬ Isolating E T

theorem independent_subset (E : List (Edge n)) (S T : Subset n)
    (hi : Independent E S) (hsub : ∀ v, T v = true → S v = true) : Independent E T := by
  intro e he hboth
  exact hi e he ⟨hsub _ hboth.1,hsub _ hboth.2⟩

theorem minimal_independent_iff (E : List (Edge n)) (S : Subset n) :
    MinimalIndependentIsolating E S ↔ Independent E S ∧ MinimalIsolating E S := by
  constructor
  · rintro ⟨hi,hiso,hmin⟩
    exact ⟨hi,hiso,fun T hs hp => hmin T (independent_subset E S T hi hs) hs hp⟩
  · rintro ⟨hi,hiso,hmin⟩
    exact ⟨hi,hiso,fun T _ hs hp => hmin T hs hp⟩

-- Construct a bounded mask for every Boolean vertex subset, uniformly in n.
def encode : (n : Nat) → Subset n → Nat
  | 0, _ => 0
  | n+1, S => 2 * encode n (fun v => S v.succ) + (S 0).toNat

theorem encode_bound (n : Nat) (S : Subset n) : encode n S < 2^n := by
  induction n with
  | zero => simp [encode]
  | succ n ih =>
    rw [encode, Nat.pow_succ]
    have h := ih (fun v => S v.succ)
    have hb : (S 0).toNat ≤ 1 := by cases S 0 <;> decide
    omega

theorem encode_bit (n : Nat) (S : Subset n) (v : Fin n) :
    (encode n S).testBit v.val = S v := by
  induction n with
  | zero => exact Fin.elim0 v
  | succ n ih =>
    refine Fin.cases ?_ (fun w => ?_) v
    · rw [encode]
      simp only [Fin.val_zero, Nat.testBit_zero]
      cases h : S 0 <;> simp [Bool.toNat] <;> omega
    · rw [encode]
      simp only [Fin.val_succ, Nat.testBit_succ]
      have hb : (S 0).toNat < 2 := by cases S 0 <;> decide
      have hd : (2 * encode n (fun v => S v.succ) + (S 0).toNat)/2 =
          encode n (fun v => S v.succ) := by omega
      rw [hd, ih]

def subsetOf (s : Nat) : Subset n := fun v => s.testBit v.val

theorem decode_encode (n : Nat) (S : Subset n) : subsetOf (encode n S) = S := by
  funext v
  exact encode_bit n S v

def coverMask (E : List (Edge n)) (e : Edge n) : Nat :=
  encode n (fun v => decide (CoversEdge E e v))

theorem mask_bit (E : List (Edge n)) (e : Edge n) (v : Fin n) :
    (coverMask E e).testBit v.val = decide (CoversEdge E e v) :=
  encode_bit n _ v

theorem hit_iff (E : List (Edge n)) (e : Edge n) (s : Nat) :
    s &&& coverMask E e ≠ 0 ↔
      ∃ v : Fin n, subsetOf s v = true ∧ CoversEdge E e v := by
  constructor
  · intro h
    obtain ⟨i,hi⟩ := Nat.exists_testBit_of_ne_zero h
    rw [Nat.testBit_and, Bool.and_eq_true] at hi
    have hlt : i < n := by
      apply Classical.byContradiction
      intro hni
      have hpow : 2^n ≤ 2^i := Nat.pow_le_pow_right (by decide) (by omega)
      have hsmall : coverMask E e < 2^i := Nat.lt_of_lt_of_le (encode_bound n _) hpow
      rw [Nat.testBit_lt_two_pow hsmall] at hi
      simp at hi
    let v : Fin n := ⟨i,hlt⟩
    refine ⟨v,hi.1,?_⟩
    exact of_decide_eq_true ((mask_bit E e v).symm.trans hi.2)
  · rintro ⟨v,hv,hc⟩ hz
    have hbit : (s &&& coverMask E e).testBit v.val = true := by
      change s.testBit v.val = true at hv
      rw [Nat.testBit_and, mask_bit, hv, decide_eq_true hc]
      decide
    rw [hz, Nat.zero_testBit] at hbit
    contradiction

theorem singleton_hit_iff (E : List (Edge n)) (e : Edge n) (s : Nat) (v : Fin n) :
    s &&& coverMask E e = 2^v.val ↔
      subsetOf s v = true ∧ CoversEdge E e v ∧
        ∀ w : Fin n, subsetOf s w = true → CoversEdge E e w → w = v := by
  constructor
  · intro h
    have hbit := congrArg (fun x => x.testBit v.val) h
    rw [Nat.testBit_and, mask_bit, Nat.testBit_two_pow_self, Bool.and_eq_true] at hbit
    refine ⟨hbit.1,of_decide_eq_true hbit.2,?_⟩
    intro w hw hc
    have hwbit := congrArg (fun x => x.testBit w.val) h
    change s.testBit w.val = true at hw
    rw [Nat.testBit_and, mask_bit, hw, decide_eq_true hc, Nat.testBit_two_pow] at hwbit
    exact Fin.ext ((of_decide_eq_true hwbit.symm).symm)
  · rintro ⟨hv,hc,huniq⟩
    apply Nat.eq_of_testBit_eq
    intro i
    by_cases hlt : i < n
    · let w : Fin n := ⟨i,hlt⟩
      change (s &&& coverMask E e).testBit w.val = (2^v.val).testBit w.val
      rw [Nat.testBit_and, mask_bit, Nat.testBit_two_pow]
      by_cases heq : w = v
      · rw [heq]
        change s.testBit v.val = true at hv
        simp [hv, hc]
      · have hn : v.val ≠ w.val := by intro hh; exact heq (Fin.ext hh.symm)
        simp only [hn, decide_false]
        cases hs : s.testBit w.val with
        | false => simp
        | true =>
          have hnc : ¬ CoversEdge E e w := fun h => heq (huniq w hs h)
          simp [hnc]
    · have hp : 2^n ≤ 2^i := Nat.pow_le_pow_right (by decide) (by omega)
      have hsmall : coverMask E e < 2^i := Nat.lt_of_lt_of_le (encode_bound n _) hp
      have hvne : v.val ≠ i := by omega
      simp [Nat.testBit_lt_two_pow hsmall, hvne]

-- Efficiently evaluable exact decision on mask representatives.
def isoB (M : List Nat) (s : Nat) : Bool := M.all (fun m => (s &&& m) != 0)
def minB (n : Nat) (M : List Nat) (s : Nat) : Bool :=
  isoB M s && (List.finRange n).all (fun v => !s.testBit v.val || M.any (fun m => (s &&& m) == 2^v.val))
def indepB (E : List (Edge n)) (s : Nat) : Bool :=
  E.all (fun e => !(s.testBit e.1.val && s.testBit e.2.val))

theorem isoB_correct (E : List (Edge n)) (s : Nat) :
    isoB (E.map (coverMask E)) s = true ↔ Isolating E (subsetOf s) := by
  rw [isoB, List.all_eq_true, isolating_iff]
  constructor
  · intro h e he
    have hh := h (coverMask E e) (List.mem_map.mpr ⟨e,he,rfl⟩)
    exact (hit_iff E e s).mp (by simpa using hh)
  · intro h m hm
    obtain ⟨e,he,rfl⟩ := List.mem_map.mp hm
    have hh := (hit_iff E e s).mpr (h e he)
    simpa using hh

theorem minB_correct (E : List (Edge n)) (s : Nat) :
    minB n (E.map (coverMask E)) s = true ↔ MinimalIsolating E (subsetOf s) := by
  rw [minimal_iff_private, minB, Bool.and_eq_true, isoB_correct]
  constructor
  · rintro ⟨hi,hp⟩
    refine ⟨hi,?_⟩
    intro v hv
    have h := List.all_eq_true.mp hp v (List.mem_finRange v)
    simp [subsetOf] at hv
    simp only [hv, Bool.not_true, Bool.false_or] at h
    obtain ⟨m,hm,hmeq⟩ := List.any_eq_true.mp h
    obtain ⟨e,he,rfl⟩ := List.mem_map.mp hm
    have hs := (singleton_hit_iff E e s v).mp (by simpa using hmeq)
    exact ⟨e,he,hs.2⟩
  · rintro ⟨hi,hp⟩
    refine ⟨hi,List.all_eq_true.mpr ?_⟩
    intro v _
    cases hv : s.testBit v.val with
    | false => simp
    | true =>
      obtain ⟨e,he,hc,hu⟩ := hp v hv
      have heq := (singleton_hit_iff E e s v).mpr ⟨hv,hc,hu⟩
      simp only [Bool.not_true, Bool.false_or]
      exact List.any_eq_true.mpr ⟨coverMask E e,List.mem_map.mpr ⟨e,he,rfl⟩,by simpa using heq⟩

theorem indepB_correct (E : List (Edge n)) (s : Nat) :
    indepB E s = true ↔ Independent E (subsetOf s) := by
  rw [indepB, List.all_eq_true]
  unfold Independent subsetOf
  constructor
  · intro h e he hboth
    have hh := h e he
    simp [hboth.1,hboth.2] at hh
  · intro h e he
    cases h1 : s.testBit e.1.val <;> cases h2 : s.testBit e.2.val <;> simp
    exact False.elim (h e he ⟨h1,h2⟩)


-- Concrete statements for the two literal graphs. The explicit masks are
-- validated from the graph edges, never trusted as an independent input.
set_option maxRecDepth 20000
set_option maxHeartbeats 0

def W : List (Edge 14) := [(0,1),(0,2),(3,4),(3,5),(6,7),(6,8),(6,9),(10,11),(10,12),(10,13),(1,4),(2,7),(2,11),(5,8),(5,12),(9,13)]
def WM : List Nat := [23, 2183, 58, 4408, 964, 992, 9152, 15364, 15392, 15872, 27, 2245, 3205, 4456, 5416, 9792]
theorem WM_correct : W.map (coverMask W) = WM := by decide

def H : List (Edge 14) := [(0,4),(4,1),(0,5),(5,6),(6,7),(7,8),(8,1),(0,2),(1,3),(2,9),(9,3),(2,10),(10,11),(11,12),(12,13),(13,3)]
def HM : List Nat := [55, 283, 117, 225, 480, 450, 410, 1589, 8986, 1549, 8718, 3589, 7172, 15360, 14344, 12810]
theorem HM_correct : H.map (coverMask H) = HM := by decide

-- The graph-level definition of well-ve-covered, and its unrestricted analogue.
def WellVECovered (E : List (Edge n)) : Prop :=
  ∀ S T : Subset n, Independent E S → Independent E T →
    MinimalIsolating E S → MinimalIsolating E T → size S = size T

def WellVEDominated (E : List (Edge n)) : Prop :=
  ∀ S T : Subset n, MinimalIsolating E S → MinimalIsolating E T → size S = size T

def checkW (s : Nat) : Bool := !minB 14 WM s || size (subsetOf (n:=14) s) == 4
def checkH (s : Nat) : Bool := !(minB 14 HM s && indepB H s) || size (subsetOf (n:=14) s) == 4
def checkBoth (s : Nat) : Bool := checkW s && checkH s
def chunk (k : Nat) : Bool := (List.range 256).all (fun i => checkBoth (256*k+i))
theorem chunk_0 : chunk 0 = true := by decide
theorem chunk_1 : chunk 1 = true := by decide
theorem chunk_2 : chunk 2 = true := by decide
theorem chunk_3 : chunk 3 = true := by decide
theorem chunk_4 : chunk 4 = true := by decide
theorem chunk_5 : chunk 5 = true := by decide
theorem chunk_6 : chunk 6 = true := by decide
theorem chunk_7 : chunk 7 = true := by decide
theorem chunk_8 : chunk 8 = true := by decide
theorem chunk_9 : chunk 9 = true := by decide
theorem chunk_10 : chunk 10 = true := by decide
theorem chunk_11 : chunk 11 = true := by decide
theorem chunk_12 : chunk 12 = true := by decide
theorem chunk_13 : chunk 13 = true := by decide
theorem chunk_14 : chunk 14 = true := by decide
theorem chunk_15 : chunk 15 = true := by decide
theorem chunk_16 : chunk 16 = true := by decide
theorem chunk_17 : chunk 17 = true := by decide
theorem chunk_18 : chunk 18 = true := by decide
theorem chunk_19 : chunk 19 = true := by decide
theorem chunk_20 : chunk 20 = true := by decide
theorem chunk_21 : chunk 21 = true := by decide
theorem chunk_22 : chunk 22 = true := by decide
theorem chunk_23 : chunk 23 = true := by decide
theorem chunk_24 : chunk 24 = true := by decide
theorem chunk_25 : chunk 25 = true := by decide
theorem chunk_26 : chunk 26 = true := by decide
theorem chunk_27 : chunk 27 = true := by decide
theorem chunk_28 : chunk 28 = true := by decide
theorem chunk_29 : chunk 29 = true := by decide
theorem chunk_30 : chunk 30 = true := by decide
theorem chunk_31 : chunk 31 = true := by decide
theorem chunk_32 : chunk 32 = true := by decide
theorem chunk_33 : chunk 33 = true := by decide
theorem chunk_34 : chunk 34 = true := by decide
theorem chunk_35 : chunk 35 = true := by decide
theorem chunk_36 : chunk 36 = true := by decide
theorem chunk_37 : chunk 37 = true := by decide
theorem chunk_38 : chunk 38 = true := by decide
theorem chunk_39 : chunk 39 = true := by decide
theorem chunk_40 : chunk 40 = true := by decide
theorem chunk_41 : chunk 41 = true := by decide
theorem chunk_42 : chunk 42 = true := by decide
theorem chunk_43 : chunk 43 = true := by decide
theorem chunk_44 : chunk 44 = true := by decide
theorem chunk_45 : chunk 45 = true := by decide
theorem chunk_46 : chunk 46 = true := by decide
theorem chunk_47 : chunk 47 = true := by decide
theorem chunk_48 : chunk 48 = true := by decide
theorem chunk_49 : chunk 49 = true := by decide
theorem chunk_50 : chunk 50 = true := by decide
theorem chunk_51 : chunk 51 = true := by decide
theorem chunk_52 : chunk 52 = true := by decide
theorem chunk_53 : chunk 53 = true := by decide
theorem chunk_54 : chunk 54 = true := by decide
theorem chunk_55 : chunk 55 = true := by decide
theorem chunk_56 : chunk 56 = true := by decide
theorem chunk_57 : chunk 57 = true := by decide
theorem chunk_58 : chunk 58 = true := by decide
theorem chunk_59 : chunk 59 = true := by decide
theorem chunk_60 : chunk 60 = true := by decide
theorem chunk_61 : chunk 61 = true := by decide
theorem chunk_62 : chunk 62 = true := by decide
theorem chunk_63 : chunk 63 = true := by decide

theorem chunks_complete (k : Nat) (hk : k < 64) : chunk k = true := by
  have h : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 ∨ k = 6 ∨ k = 7 ∨ k = 8 ∨ k = 9 ∨ k = 10 ∨ k = 11 ∨ k = 12 ∨ k = 13 ∨ k = 14 ∨ k = 15 ∨ k = 16 ∨ k = 17 ∨ k = 18 ∨ k = 19 ∨ k = 20 ∨ k = 21 ∨ k = 22 ∨ k = 23 ∨ k = 24 ∨ k = 25 ∨ k = 26 ∨ k = 27 ∨ k = 28 ∨ k = 29 ∨ k = 30 ∨ k = 31 ∨ k = 32 ∨ k = 33 ∨ k = 34 ∨ k = 35 ∨ k = 36 ∨ k = 37 ∨ k = 38 ∨ k = 39 ∨ k = 40 ∨ k = 41 ∨ k = 42 ∨ k = 43 ∨ k = 44 ∨ k = 45 ∨ k = 46 ∨ k = 47 ∨ k = 48 ∨ k = 49 ∨ k = 50 ∨ k = 51 ∨ k = 52 ∨ k = 53 ∨ k = 54 ∨ k = 55 ∨ k = 56 ∨ k = 57 ∨ k = 58 ∨ k = 59 ∨ k = 60 ∨ k = 61 ∨ k = 62 ∨ k = 63 := by omega
  rcases h with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h
  · simpa only [h] using chunk_0
  · simpa only [h] using chunk_1
  · simpa only [h] using chunk_2
  · simpa only [h] using chunk_3
  · simpa only [h] using chunk_4
  · simpa only [h] using chunk_5
  · simpa only [h] using chunk_6
  · simpa only [h] using chunk_7
  · simpa only [h] using chunk_8
  · simpa only [h] using chunk_9
  · simpa only [h] using chunk_10
  · simpa only [h] using chunk_11
  · simpa only [h] using chunk_12
  · simpa only [h] using chunk_13
  · simpa only [h] using chunk_14
  · simpa only [h] using chunk_15
  · simpa only [h] using chunk_16
  · simpa only [h] using chunk_17
  · simpa only [h] using chunk_18
  · simpa only [h] using chunk_19
  · simpa only [h] using chunk_20
  · simpa only [h] using chunk_21
  · simpa only [h] using chunk_22
  · simpa only [h] using chunk_23
  · simpa only [h] using chunk_24
  · simpa only [h] using chunk_25
  · simpa only [h] using chunk_26
  · simpa only [h] using chunk_27
  · simpa only [h] using chunk_28
  · simpa only [h] using chunk_29
  · simpa only [h] using chunk_30
  · simpa only [h] using chunk_31
  · simpa only [h] using chunk_32
  · simpa only [h] using chunk_33
  · simpa only [h] using chunk_34
  · simpa only [h] using chunk_35
  · simpa only [h] using chunk_36
  · simpa only [h] using chunk_37
  · simpa only [h] using chunk_38
  · simpa only [h] using chunk_39
  · simpa only [h] using chunk_40
  · simpa only [h] using chunk_41
  · simpa only [h] using chunk_42
  · simpa only [h] using chunk_43
  · simpa only [h] using chunk_44
  · simpa only [h] using chunk_45
  · simpa only [h] using chunk_46
  · simpa only [h] using chunk_47
  · simpa only [h] using chunk_48
  · simpa only [h] using chunk_49
  · simpa only [h] using chunk_50
  · simpa only [h] using chunk_51
  · simpa only [h] using chunk_52
  · simpa only [h] using chunk_53
  · simpa only [h] using chunk_54
  · simpa only [h] using chunk_55
  · simpa only [h] using chunk_56
  · simpa only [h] using chunk_57
  · simpa only [h] using chunk_58
  · simpa only [h] using chunk_59
  · simpa only [h] using chunk_60
  · simpa only [h] using chunk_61
  · simpa only [h] using chunk_62
  · simpa only [h] using chunk_63

theorem all_masks (s : Nat) (hs : s < 2^14) : checkBoth s = true := by
  have hk : s / 256 < 64 := by omega
  have hh := List.all_eq_true.mp (chunks_complete (s / 256) hk) (s % 256)
    (List.mem_range.mpr (Nat.mod_lt _ (by decide)))
  have he : 256 * (s / 256) + s % 256 = s := by omega
  rwa [he] at hh

theorem W_uniform (S : Subset 14) (hm : MinimalIsolating W S) : size S = 4 := by
  let s := encode 14 S
  have hdec : subsetOf s = S := decode_encode 14 S
  have hmB : minB 14 WM s = true := by
    rw [← WM_correct, minB_correct, hdec]
    exact hm
  have h := (Bool.and_eq_true _ _).mp (all_masks s (encode_bound 14 S))
  have hc := h.1
  simp [checkW, hmB, hdec] at hc
  exact hc

theorem H_uniform (S : Subset 14) (hi : Independent H S) (hm : MinimalIsolating H S) : size S = 4 := by
  let s := encode 14 S
  have hdec : subsetOf s = S := decode_encode 14 S
  have hmB : minB 14 HM s = true := by
    rw [← HM_correct, minB_correct, hdec]
    exact hm
  have hiB : indepB H s = true := by
    rw [indepB_correct, hdec]
    exact hi
  have hc := ((Bool.and_eq_true _ _).mp (all_masks s (encode_bound 14 S))).2
  simp [checkH, hmB, hiB, hdec] at hc
  exact hc

theorem W_wellVEDominated : WellVEDominated W := by
  intro S T hs ht
  rw [W_uniform S hs, W_uniform T ht]

theorem H_wellVECovered : WellVECovered H := by
  intro S T his hit hs ht
  rw [H_uniform S his hs, H_uniform T hit ht]

-- A genuine proper example, with explicit distinct-cardinality minimal sets.
def H4 : Subset 14 := fun v => [0,3,6,10].contains v.val
def H5 : Subset 14 := fun v => [2,6,8,9,11].contains v.val

theorem H4_min : MinimalIsolating H H4 := by
  rw [← decode_encode 14 H4, ← minB_correct, HM_correct]
  decide

theorem H5_min : MinimalIsolating H H5 := by
  rw [← decode_encode 14 H5, ← minB_correct, HM_correct]
  decide

theorem H_not_wellVEDominated : ¬ WellVEDominated H := by
  intro h
  have hh := h H4 H5 H4_min H5_min
  have h4 : size H4 = 4 := by decide
  have h5 : size H5 = 5 := by decide
  omega

theorem H_proper : WellVECovered H ∧ ¬ WellVEDominated H :=
  ⟨H_wellVECovered, H_not_wellVEDominated⟩

#print axioms minimal_iff_private
#print axioms decode_encode
#print axioms minB_correct
#print axioms indepB_correct
#print axioms W_wellVEDominated
#print axioms H_proper

instance (E : List (Edge n)) (v w : Fin n) : Decidable (Adj E v w) := by
  unfold Adj
  infer_instance

theorem adj_symm {E : List (Edge n)} {a b : Fin n} (h : Adj E a b) : Adj E b a := h.symm

def degree (E : List (Edge n)) (v : Fin n) : Nat :=
  ((List.finRange n).filter (fun w => decide (Adj E v w))).length

-- A path is an explicit sequence of k+1 vertices with consecutive edges.
def PathFrom (E : List (Edge n)) (r : Fin n) : Nat → List (Fin n) → Prop
  | 0, p => p = [r]
  | k+1, p => ∃ v q, Adj E r v ∧ p = r::q ∧ PathFrom E v k q

def paths (E : List (Edge n)) (r : Fin n) : Nat → List (List (Fin n))
  | 0 => [[r]]
  | k+1 => (List.finRange n).flatMap (fun v =>
    if Adj E r v then (paths E v k).map (r::·) else [])

theorem mem_paths_iff (E : List (Edge n)) (r : Fin n) (k : Nat) (p : List (Fin n)) :
    p ∈ paths E r k ↔ PathFrom E r k p := by
  induction k generalizing r p with
  | zero => simp [paths, PathFrom]
  | succ k ih =>
    simp only [paths, PathFrom, List.mem_flatMap]
    constructor
    · rintro ⟨v,_,hv⟩
      by_cases h : Adj E r v
      · rw [ite_eq_left h] at hv
        obtain ⟨q,hq,hpq⟩ := List.mem_map.mp hv
        exact ⟨v,q,h,hpq.symm,(ih v q).mp hq⟩
      · simp [h] at hv
    · rintro ⟨v,q,ha,rfl,hq⟩
      refine ⟨v,List.mem_finRange v,?_⟩
      rw [ite_eq_left ha]
      exact List.mem_map.mpr ⟨q,(ih v q).mpr hq,rfl⟩

theorem path_length (E : List (Edge n)) (r : Fin n) (k : Nat) (p : List (Fin n))
    (h : PathFrom E r k p) : p.length = k+1 := by
  induction k generalizing r p with
  | zero => simp [PathFrom] at h; simp [h]
  | succ k ih =>
    obtain ⟨v,q,_,rfl,hq⟩ := h
    simp [ih v q hq]

-- A cycle has k pairwise distinct vertices and also the closing edge.
def CycleOfLength (E : List (Edge n)) (k : Nat) : Prop :=
  3 ≤ k ∧ ∃ r : Fin n, ∃ p : List (Fin n), PathFrom E r (k-1) p ∧ p.Nodup ∧
    ∃ z, p.getLast? = some z ∧ Adj E z r

def closes (E : List (Edge n)) (r : Fin n) (p : List (Fin n)) : Bool :=
  match p.getLast? with
  | none => false
  | some z => decide (Adj E z r)

theorem closes_iff (E : List (Edge n)) (r : Fin n) (p : List (Fin n)) :
    closes E r p = true ↔ ∃ z, p.getLast? = some z ∧ Adj E z r := by
  unfold closes
  cases h : p.getLast? <;> simp

def cycleB (E : List (Edge n)) (k : Nat) : Bool :=
  decide (3 ≤ k) && (List.finRange n).any (fun r =>
    (paths E r (k-1)).any (fun p => decide p.Nodup && closes E r p))

theorem cycleB_correct (E : List (Edge n)) (k : Nat) :
    cycleB E k = true ↔ CycleOfLength E k := by
  simp [cycleB, CycleOfLength, List.any_eq_true, mem_paths_iff, closes_iff,
    List.mem_finRange]

-- Exact girth with no bound on the length of a possible cycle.
def ExactGirth (E : List (Edge n)) (g : Nat) : Prop :=
  CycleOfLength E g ∧ ∀ k, CycleOfLength E k → g ≤ k

inductive Reachable (E : List (Edge n)) : Fin n → Fin n → Prop
  | refl (a) : Reachable E a a
  | step {a b c} : Reachable E a b → Adj E b c → Reachable E a c

theorem reach_trans {E : List (Edge n)} {a b c : Fin n} (h : Reachable E a b)
    (h' : Reachable E b c) : Reachable E a c := by
  induction h' with
  | refl => exact h
  | step _ hedg ih => exact Reachable.step ih hedg

theorem reach_symm {E : List (Edge n)} {a b : Fin n} (h : Reachable E a b) : Reachable E b a := by
  induction h with
  | refl => exact Reachable.refl _
  | step _ hedg ih => exact reach_trans (Reachable.step (Reachable.refl _) (adj_symm hedg)) ih

def Connected (E : List (Edge n)) : Prop := ∀ a b, Reachable E a b

theorem connected_of_root {E : List (Edge n)} (r : Fin n) (h : ∀ v, Reachable E r v) : Connected E :=
  fun a b => reach_trans (reach_symm (h a)) (h b)

set_option maxRecDepth 20000
set_option maxHeartbeats 0

theorem W_simple : ∀ v, ¬ Adj W v v := by decide
theorem W_mindeg : ∀ v, 2 ≤ degree W v := by decide
theorem W_cycle : cycleB W 7 = true := by decide
theorem W_no_cycle_3 : cycleB W 3 = false := by decide
theorem W_no_cycle_4 : cycleB W 4 = false := by decide
theorem W_no_cycle_5 : cycleB W 5 = false := by decide
theorem W_no_cycle_6 : cycleB W 6 = false := by decide
theorem W_girth : ExactGirth W 7 := by
  refine ⟨(cycleB_correct W 7).mp W_cycle,?_⟩
  intro k hk
  have hmin := hk.1
  have hc := (cycleB_correct W k).mpr hk
  by_cases hg : 7 ≤ k
  · exact hg
  · have hsmall : k = 3 ∨ k = 4 ∨ k = 5 ∨ k = 6 := by omega
    rcases hsmall with h | h | h | h
    · subst k
      rw [W_no_cycle_3] at hc
      contradiction
    · subst k
      rw [W_no_cycle_4] at hc
      contradiction
    · subst k
      rw [W_no_cycle_5] at hc
      contradiction
    · subst k
      rw [W_no_cycle_6] at hc
      contradiction
theorem W_reach_0 : Reachable W 0 0 := Reachable.refl _
theorem W_reach_1 : Reachable W 0 1 := Reachable.step W_reach_0 (by decide)
theorem W_reach_2 : Reachable W 0 2 := Reachable.step W_reach_0 (by decide)
theorem W_reach_4 : Reachable W 0 4 := Reachable.step W_reach_1 (by decide)
theorem W_reach_7 : Reachable W 0 7 := Reachable.step W_reach_2 (by decide)
theorem W_reach_11 : Reachable W 0 11 := Reachable.step W_reach_2 (by decide)
theorem W_reach_3 : Reachable W 0 3 := Reachable.step W_reach_4 (by decide)
theorem W_reach_6 : Reachable W 0 6 := Reachable.step W_reach_7 (by decide)
theorem W_reach_10 : Reachable W 0 10 := Reachable.step W_reach_11 (by decide)
theorem W_reach_5 : Reachable W 0 5 := Reachable.step W_reach_3 (by decide)
theorem W_reach_8 : Reachable W 0 8 := Reachable.step W_reach_6 (by decide)
theorem W_reach_9 : Reachable W 0 9 := Reachable.step W_reach_6 (by decide)
theorem W_reach_12 : Reachable W 0 12 := Reachable.step W_reach_10 (by decide)
theorem W_reach_13 : Reachable W 0 13 := Reachable.step W_reach_10 (by decide)
theorem W_connected : Connected W := by
  apply connected_of_root 0
  intro v
  have h : v.val = 0 ∨ v.val = 1 ∨ v.val = 2 ∨ v.val = 3 ∨ v.val = 4 ∨ v.val = 5 ∨ v.val = 6 ∨ v.val = 7 ∨ v.val = 8 ∨ v.val = 9 ∨ v.val = 10 ∨ v.val = 11 ∨ v.val = 12 ∨ v.val = 13 := by omega
  rcases h with h | h | h | h | h | h | h | h | h | h | h | h | h | h
  · have he : v = (0 : Fin 14) := Fin.ext h
    rw [he]
    exact W_reach_0
  · have he : v = (1 : Fin 14) := Fin.ext h
    rw [he]
    exact W_reach_1
  · have he : v = (2 : Fin 14) := Fin.ext h
    rw [he]
    exact W_reach_2
  · have he : v = (3 : Fin 14) := Fin.ext h
    rw [he]
    exact W_reach_3
  · have he : v = (4 : Fin 14) := Fin.ext h
    rw [he]
    exact W_reach_4
  · have he : v = (5 : Fin 14) := Fin.ext h
    rw [he]
    exact W_reach_5
  · have he : v = (6 : Fin 14) := Fin.ext h
    rw [he]
    exact W_reach_6
  · have he : v = (7 : Fin 14) := Fin.ext h
    rw [he]
    exact W_reach_7
  · have he : v = (8 : Fin 14) := Fin.ext h
    rw [he]
    exact W_reach_8
  · have he : v = (9 : Fin 14) := Fin.ext h
    rw [he]
    exact W_reach_9
  · have he : v = (10 : Fin 14) := Fin.ext h
    rw [he]
    exact W_reach_10
  · have he : v = (11 : Fin 14) := Fin.ext h
    rw [he]
    exact W_reach_11
  · have he : v = (12 : Fin 14) := Fin.ext h
    rw [he]
    exact W_reach_12
  · have he : v = (13 : Fin 14) := Fin.ext h
    rw [he]
    exact W_reach_13

theorem H_simple : ∀ v, ¬ Adj H v v := by decide
theorem H_mindeg : ∀ v, 2 ≤ degree H v := by decide
theorem H_cycle : cycleB H 6 = true := by decide
theorem H_no_cycle_3 : cycleB H 3 = false := by decide
theorem H_no_cycle_4 : cycleB H 4 = false := by decide
theorem H_no_cycle_5 : cycleB H 5 = false := by decide
theorem H_girth : ExactGirth H 6 := by
  refine ⟨(cycleB_correct H 6).mp H_cycle,?_⟩
  intro k hk
  have hmin := hk.1
  have hc := (cycleB_correct H k).mpr hk
  by_cases hg : 6 ≤ k
  · exact hg
  · have hsmall : k = 3 ∨ k = 4 ∨ k = 5 := by omega
    rcases hsmall with h | h | h
    · subst k
      rw [H_no_cycle_3] at hc
      contradiction
    · subst k
      rw [H_no_cycle_4] at hc
      contradiction
    · subst k
      rw [H_no_cycle_5] at hc
      contradiction
theorem H_reach_0 : Reachable H 0 0 := Reachable.refl _
theorem H_reach_2 : Reachable H 0 2 := Reachable.step H_reach_0 (by decide)
theorem H_reach_4 : Reachable H 0 4 := Reachable.step H_reach_0 (by decide)
theorem H_reach_5 : Reachable H 0 5 := Reachable.step H_reach_0 (by decide)
theorem H_reach_9 : Reachable H 0 9 := Reachable.step H_reach_2 (by decide)
theorem H_reach_10 : Reachable H 0 10 := Reachable.step H_reach_2 (by decide)
theorem H_reach_1 : Reachable H 0 1 := Reachable.step H_reach_4 (by decide)
theorem H_reach_6 : Reachable H 0 6 := Reachable.step H_reach_5 (by decide)
theorem H_reach_3 : Reachable H 0 3 := Reachable.step H_reach_9 (by decide)
theorem H_reach_11 : Reachable H 0 11 := Reachable.step H_reach_10 (by decide)
theorem H_reach_8 : Reachable H 0 8 := Reachable.step H_reach_1 (by decide)
theorem H_reach_7 : Reachable H 0 7 := Reachable.step H_reach_6 (by decide)
theorem H_reach_13 : Reachable H 0 13 := Reachable.step H_reach_3 (by decide)
theorem H_reach_12 : Reachable H 0 12 := Reachable.step H_reach_11 (by decide)
theorem H_connected : Connected H := by
  apply connected_of_root 0
  intro v
  have h : v.val = 0 ∨ v.val = 1 ∨ v.val = 2 ∨ v.val = 3 ∨ v.val = 4 ∨ v.val = 5 ∨ v.val = 6 ∨ v.val = 7 ∨ v.val = 8 ∨ v.val = 9 ∨ v.val = 10 ∨ v.val = 11 ∨ v.val = 12 ∨ v.val = 13 := by omega
  rcases h with h | h | h | h | h | h | h | h | h | h | h | h | h | h
  · have he : v = (0 : Fin 14) := Fin.ext h
    rw [he]
    exact H_reach_0
  · have he : v = (1 : Fin 14) := Fin.ext h
    rw [he]
    exact H_reach_1
  · have he : v = (2 : Fin 14) := Fin.ext h
    rw [he]
    exact H_reach_2
  · have he : v = (3 : Fin 14) := Fin.ext h
    rw [he]
    exact H_reach_3
  · have he : v = (4 : Fin 14) := Fin.ext h
    rw [he]
    exact H_reach_4
  · have he : v = (5 : Fin 14) := Fin.ext h
    rw [he]
    exact H_reach_5
  · have he : v = (6 : Fin 14) := Fin.ext h
    rw [he]
    exact H_reach_6
  · have he : v = (7 : Fin 14) := Fin.ext h
    rw [he]
    exact H_reach_7
  · have he : v = (8 : Fin 14) := Fin.ext h
    rw [he]
    exact H_reach_8
  · have he : v = (9 : Fin 14) := Fin.ext h
    rw [he]
    exact H_reach_9
  · have he : v = (10 : Fin 14) := Fin.ext h
    rw [he]
    exact H_reach_10
  · have he : v = (11 : Fin 14) := Fin.ext h
    rw [he]
    exact H_reach_11
  · have he : v = (12 : Fin 14) := Fin.ext h
    rw [he]
    exact H_reach_12
  · have he : v = (13 : Fin 14) := Fin.ext h
    rw [he]
    exact H_reach_13

#print axioms mem_paths_iff
#print axioms cycleB_correct
#print axioms W_girth
#print axioms H_girth
#print axioms W_connected
#print axioms H_connected
#print axioms W_mindeg
#print axioms H_mindeg

-- The final theorem packages all graph properties for the same literal edge lists.
theorem H_sharpness : Connected H ∧ (∀ v, ¬ Adj H v v) ∧
    (∀ v, 2 ≤ degree H v) ∧ ExactGirth H 6 ∧
    WellVECovered H ∧ ¬ WellVEDominated H :=
  ⟨H_connected,H_simple,H_mindeg,H_girth,H_proper⟩

theorem W_classification_member : Connected W ∧ (∀ v, ¬ Adj W v v) ∧
    (∀ v, 2 ≤ degree W v) ∧ ExactGirth W 7 ∧ WellVEDominated W :=
  ⟨W_connected,W_simple,W_mindeg,W_girth,W_wellVEDominated⟩

-- Four representative exterior-star cases. Each listed set is an independent
-- isolator, has size four, and covers the exterior center 14.

def Wlift : List (Edge 17) := W.map (fun e => (Fin.castLE (by decide : 14 ≤ 17) e.1, Fin.castLE (by decide : 14 ≤ 17) e.2))
def extBase : List (Edge 17) := Wlift ++ [(14,15),(14,16)]

def ext0 : List (Edge 17) := extBase ++ [(7, 15)]
def extS0 : Subset 17 := fun v => [0, 5, 13, 15].contains v.val
theorem ext0_valid : Independent ext0 extS0 ∧ Isolating ext0 extS0 ∧
    size extS0 = 4 ∧ extS0 15 = true := by
  refine ⟨?_,?_,by decide,by decide⟩
  · rw [← decode_encode 17 extS0, ← indepB_correct]
    decide
  · rw [← decode_encode 17 extS0, ← isoB_correct]
    decide

def ext1 : List (Edge 17) := extBase ++ [(9, 15)]
def extS1 : Subset 17 := fun v => [1, 8, 11, 15].contains v.val
theorem ext1_valid : Independent ext1 extS1 ∧ Isolating ext1 extS1 ∧
    size extS1 = 4 ∧ extS1 15 = true := by
  refine ⟨?_,?_,by decide,by decide⟩
  · rw [← decode_encode 17 extS1, ← indepB_correct]
    decide
  · rw [← decode_encode 17 extS1, ← isoB_correct]
    decide

def ext2 : List (Edge 17) := extBase ++ [(7, 15), (12, 16)]
def extS2 : Subset 17 := fun v => [0, 5, 13, 15].contains v.val
theorem ext2_valid : Independent ext2 extS2 ∧ Isolating ext2 extS2 ∧
    size extS2 = 4 ∧ extS2 15 = true := by
  refine ⟨?_,?_,by decide,by decide⟩
  · rw [← decode_encode 17 extS2, ← indepB_correct]
    decide
  · rw [← decode_encode 17 extS2, ← isoB_correct]
    decide

def ext3 : List (Edge 17) := extBase ++ [(7, 15), (13, 16)]
def extS3 : Subset 17 := fun v => [0, 5, 13, 15].contains v.val
theorem ext3_valid : Independent ext3 extS3 ∧ Isolating ext3 extS3 ∧
    size extS3 = 4 ∧ extS3 15 = true := by
  refine ⟨?_,?_,by decide,by decide⟩
  · rw [← decode_encode 17 extS3, ← indepB_correct]
    decide
  · rw [← decode_encode 17 extS3, ← isoB_correct]
    decide

#print axioms minimal_independent_iff
#print axioms H_sharpness
#print axioms W_classification_member
#print axioms ext0_valid
#print axioms ext1_valid
#print axioms ext2_valid
#print axioms ext3_valid
end GirthGraphBridge64
