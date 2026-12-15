import Std

namespace ShiftedCoreCertificate12
abbrev Lit := Nat × Bool
inductive Rule where
  | comp (s : Nat) (b : Bool)
  | del (s i : Nat)
  | shift (s i j : Nat)
  deriving DecidableEq, Repr

def source : Rule → Lit
  | .comp s b => (s,b)
  | .del s _ => (s,true)
  | .shift s _ _ => (s,true)

def target (m : Nat) : Rule → Lit
  | .comp s b => (2^m-1-s,!b)
  | .del s i => (s ^^^ 2^i,true)
  | .shift s i j => (s ^^^ 2^j ^^^ 2^i,true)

def allowed (m : Nat) : Rule → Bool
  | .comp s _ => decide (s<2^m)
  | .del s i => decide (s<2^m ∧ i<m) && s.testBit i
  | .shift s i j => decide (s<2^m ∧ i<j ∧ j<m) && !s.testBit i && s.testBit j

def Valid (m : Nat) (f : Nat → Bool) : Prop :=
  ∀ r, allowed m r = true → f (source r).1 = (source r).2 → f (target m r).1 = (target m r).2

def Known (f : Nat → Bool) (xs : List Lit) : Prop := ∀ l ∈ xs, f l.1 = l.2

def propagate (m : Nat) (known : List Lit) : List Rule → Option (List Lit)
  | [] => some known
  | r :: rs => if allowed m r && known.contains (source r) then
      propagate m (target m r :: known) rs
    else none

theorem known_cons (f : Nat → Bool) (xs : List Lit) (l : Lit)
    (h : Known f xs) (hl : f l.1=l.2) : Known f (l::xs) := by
  intro a ha
  simp only [List.mem_cons] at ha
  rcases ha with rfl | ha
  · exact hl
  · exact h a ha

theorem propagate_sound (m : Nat) (f : Nat → Bool) (hv : Valid m f)
    (rs : List Rule) (xs ys : List Lit) (hk : Known f xs)
    (hp : propagate m xs rs = some ys) : Known f ys := by
  induction rs generalizing xs with
  | nil => simp [propagate] at hp; subst ys; exact hk
  | cons r rs ih =>
    unfold propagate at hp
    split at hp
    next h =>
      have hc : allowed m r = true ∧ xs.contains (source r) = true := Bool.and_eq_true_iff.mp h
      have hm : source r ∈ xs := List.contains_iff_mem.mp hc.2
      exact ih _ (known_cons f xs (target m r) hk (hv r hc.1 (hk _ hm))) hp
    next => contradiction

inductive Cert where
  | branch (steps : List Rule) (s : Nat) (yes no : Cert)
  | conflict (steps : List Rule) (s : Nat)
  | leaf (steps : List Rule) (mask : Nat)
  deriving Repr

def check (m : Nat) (templates : List Nat) (xs : List Lit) : Cert → Bool
  | .branch rs s a b =>
    match propagate m xs rs with
    | none => false
    | some ys => check m templates ((s,true)::ys) a && check m templates ((s,false)::ys) b
  | .conflict rs s =>
    match propagate m xs rs with
    | none => false
    | some ys => ys.contains (s,true) && ys.contains (s,false)
  | .leaf rs mask =>
    match propagate m xs rs with
    | none => false
    | some ys => templates.contains mask && (List.range (2^m)).all (fun s => ys.contains (s,mask.testBit s))

theorem check_sound (m : Nat) (templates : List Nat) (f : Nat → Bool)
    (hv : Valid m f) (c : Cert) (xs : List Lit) (hk : Known f xs)
    (hc : check m templates xs c = true) :
    ∃ mask ∈ templates, ∀ s, s<2^m → f s = mask.testBit s := by
  induction c generalizing xs with
  | branch rs s a b ia ib =>
    simp only [check] at hc
    cases hp : propagate m xs rs with
    | none => simp [hp] at hc
    | some ys =>
      simp only [hp, Bool.and_eq_true_iff] at hc
      have hy := propagate_sound m f hv rs xs ys hk hp
      cases hfs : f s with
      | true => exact ia _ (known_cons f ys (s,true) hy hfs) hc.1
      | false => exact ib _ (known_cons f ys (s,false) hy hfs) hc.2
  | conflict rs s =>
    simp only [check] at hc
    cases hp : propagate m xs rs with
    | none => simp [hp] at hc
    | some ys =>
      simp only [hp, Bool.and_eq_true_iff] at hc
      have hy := propagate_sound m f hv rs xs ys hk hp
      have h1 := hy (s,true) (List.contains_iff_mem.mp hc.1)
      have h2 := hy (s,false) (List.contains_iff_mem.mp hc.2)
      simp at h1 h2
      rw [h1] at h2
      contradiction
  | leaf rs mask =>
    simp only [check] at hc
    cases hp : propagate m xs rs with
    | none => simp [hp] at hc
    | some ys =>
      simp only [hp, Bool.and_eq_true_iff] at hc
      refine ⟨mask,List.contains_iff_mem.mp hc.1,?_⟩
      intro s hs
      have hy := propagate_sound m f hv rs xs ys hk hp
      have hm := List.all_eq_true.mp hc.2 s (List.mem_range.mpr hs)
      exact hy (s,mask.testBit s) (List.contains_iff_mem.mp hm)

/-- The mask predicates are exactly the downward/shift/complement implications
that define a shifted self-dual family on the first m bits. -/
def allRules (m : Nat) : List Rule :=
  (List.range (2^m)).flatMap fun s =>
    [Rule.comp s false, Rule.comp s true] ++
    ((List.range m).map fun i => Rule.del s i) ++
    ((List.range m).flatMap fun i => (List.range m).map fun j => Rule.shift s i j)

theorem allowed_mem (m : Nat) (r : Rule) (h : allowed m r=true) : r ∈ allRules m := by
  cases r with
  | comp s b =>
    simp [allowed] at h
    apply List.mem_flatMap.mpr
    refine ⟨s,List.mem_range.mpr h,?_⟩
    cases b <;> simp
  | del s i =>
    simp [allowed] at h
    apply List.mem_flatMap.mpr
    refine ⟨s,List.mem_range.mpr h.1.1,?_⟩
    simp only [List.mem_append]
    exact Or.inl (Or.inr (List.mem_map.mpr ⟨i,List.mem_range.mpr h.1.2,rfl⟩))
  | shift s i j =>
    simp [allowed] at h
    apply List.mem_flatMap.mpr
    refine ⟨s,List.mem_range.mpr h.1.1.1,?_⟩
    simp only [List.mem_append]
    exact Or.inr (List.mem_flatMap.mpr ⟨i,List.mem_range.mpr (by omega),List.mem_map.mpr ⟨j,List.mem_range.mpr h.1.1.2.2,rfl⟩⟩)

def validMask (m mask : Nat) : Bool :=
  (allRules m).all fun r =>
    !(allowed m r) || !(mask.testBit (source r).1 == (source r).2) ||
      (mask.testBit (target m r).1 == (target m r).2)

theorem validMask_sound (m mask : Nat) (h : validMask m mask=true) :
    Valid m mask.testBit := by
  intro r ha hs
  have hr := List.all_eq_true.mp h r (allowed_mem m r ha)
  simp [ha, hs] at hr
  exact hr


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def templates5 : List Nat := [65535, 98303, 212991, 466943, 987135, 1513471, 18290559]

def cert5 : Cert :=
(.branch [] 0
  (.branch [.comp 0 true] 1
  (.branch [.comp 1 true] 2
  (.branch [.comp 2 true] 4
  (.branch [.comp 4 true] 3
  (.branch [.comp 3 true] 5
  (.branch [.comp 5 true] 8
  (.branch [.comp 8 true] 6
  (.branch [.comp 6 true] 9
  (.branch [.comp 9 true] 10
  (.branch [.comp 10 true] 7
  (.branch [.comp 7 true] 11
  (.branch [.comp 11 true] 12
  (.branch [.comp 12 true] 13
  (.branch [.comp 13 true] 14
  (.branch [.comp 14 true] 15
  (.leaf [.comp 15 true] 65535)
  (.leaf [.comp 15 false] 98303))
  (.leaf [.comp 14 false, .del 17 0, .comp 16 true] 212991))
  (.leaf [.comp 13 false, .del 18 1, .shift 18 0 1, .comp 16 true, .comp 17 true] 466943))
  (.leaf [.comp 12 false, .del 19 0, .del 19 1, .comp 18 true, .del 18 1, .comp 17 true, .comp 16 true] 987135))
  (.leaf [.comp 11 false, .del 20 2, .shift 20 0 2, .shift 20 1 2, .shift 20 3 4, .comp 16 true, .comp 17 true, .comp 18 true, .comp 12 true] 1513471))
  (.leaf [.comp 7 false, .del 24 3, .shift 24 0 3, .shift 24 1 3, .shift 24 2 3, .shift 24 2 4, .comp 16 true, .comp 17 true, .comp 18 true, .comp 20 true, .comp 12 true] 18290559))
  (.conflict [.comp 10 false, .del 21 0, .del 21 2, .shift 21 1 2, .shift 21 1 4, .shift 21 3 4, .comp 20 true, .del 20 2, .shift 20 1 2, .shift 20 3 4, .comp 17 true, .comp 19 true] 12))
  (.conflict [.comp 9 false, .del 22 1, .shift 22 0 1, .del 22 2, .shift 22 0 2, .shift 22 0 4, .shift 22 3 4, .comp 20 true, .del 20 2, .shift 20 0 2, .shift 20 3 4, .comp 21 true, .shift 21 3 4, .comp 18 true] 13))
  (.conflict [.comp 6 false, .del 25 0, .del 25 3, .shift 25 1 3, .shift 25 2 3, .del 25 4, .shift 25 1 4, .shift 25 2 4, .comp 24 true, .del 24 3, .shift 24 1 3, .shift 24 2 3, .shift 24 1 4, .shift 24 2 4, .comp 17 true, .comp 19 true] 12))
  (.conflict [.comp 8 false, .del 23 0, .del 23 1, .del 23 2, .del 23 4, .shift 23 3 4, .comp 22 true, .del 22 1, .del 22 2, .del 22 4, .shift 22 3 4, .comp 21 true, .del 21 2, .shift 21 3 4, .comp 19 true, .shift 19 3 4, .comp 7 true, .comp 15 true, .comp 20 true] 11))
  (.conflict [.comp 5 false, .del 26 1, .shift 26 0 1, .del 26 3, .shift 26 0 3, .shift 26 2 3, .del 26 4, .shift 26 0 4, .shift 26 2 4, .comp 24 true, .del 24 3, .shift 24 0 3, .shift 24 2 3, .del 24 4, .shift 24 0 4, .shift 24 2 4, .comp 25 true, .shift 25 2 3, .shift 25 2 4, .comp 18 true] 13))
  (.conflict [.comp 3 false, .del 28 2, .shift 28 0 2, .shift 28 1 2, .del 28 3, .shift 28 0 3, .shift 28 1 3, .del 28 4, .shift 28 0 4, .shift 28 1 4, .comp 24 true, .del 24 3, .shift 24 0 3, .shift 24 1 3, .del 24 4, .shift 24 0 4, .shift 24 1 4, .comp 25 true, .shift 25 1 3, .shift 25 1 4, .comp 26 true, .comp 20 true] 11))
  (.conflict [.comp 4 false, .del 27 0, .del 27 1, .del 27 3, .shift 27 2 3, .del 27 4, .shift 27 2 4, .comp 26 true, .del 26 1, .del 26 3, .shift 26 2 3, .del 26 4, .shift 26 2 4, .comp 25 true, .del 25 3, .shift 25 2 3, .del 25 4, .shift 25 2 4, .comp 19 true, .del 19 4, .shift 19 2 4, .comp 23 true, .comp 11 true, .comp 15 true, .comp 24 true] 7))
  (.conflict [.comp 2 false, .del 29 0, .del 29 2, .shift 29 1 2, .del 29 3, .shift 29 1 3, .del 29 4, .shift 29 1 4, .comp 28 true, .del 28 2, .shift 28 1 2, .del 28 3, .shift 28 1 3, .del 28 4, .shift 28 1 4, .comp 25 true, .del 25 3, .shift 25 1 3, .del 25 4, .shift 25 1 4, .comp 27 true, .comp 21 true, .del 21 4, .shift 21 1 4, .comp 23 true, .comp 13 true, .comp 15 true, .comp 24 true] 7))
  (.conflict [.comp 1 false, .del 30 1, .shift 30 0 1, .del 30 2, .shift 30 0 2, .del 30 3, .shift 30 0 3, .del 30 4, .shift 30 0 4, .comp 28 true, .del 28 2, .shift 28 0 2, .del 28 3, .shift 28 0 3, .del 28 4, .shift 28 0 4, .comp 29 true, .comp 26 true, .del 26 3, .shift 26 0 3, .del 26 4, .shift 26 0 4, .comp 27 true, .comp 22 true, .del 22 4, .shift 22 0 4, .comp 23 true, .comp 14 true, .comp 15 true, .comp 24 true] 7))
  (.conflict [.comp 0 false, .del 31 0, .del 31 1, .del 31 2, .del 31 3, .del 31 4, .comp 30 true, .del 30 1, .del 30 2, .del 30 3, .del 30 4, .comp 29 true, .del 29 2, .del 29 3, .del 29 4, .comp 27 true, .del 27 3, .del 27 4, .comp 23 true, .del 23 4, .comp 15 true, .comp 28 true, .del 28 2, .del 28 3, .del 28 4, .comp 26 true, .del 26 3, .del 26 4, .comp 22 true, .del 22 4, .comp 14 true, .comp 25 true] 6))

theorem cert5_checks : check 5 templates5 [] cert5=true := by decide

theorem templates5_complete (f : Nat → Bool) (hv : Valid 5 f) :
    ∃ mask ∈ templates5, ∀ s, s<2^5 → f s = mask.testBit s :=
  check_sound 5 templates5 f hv cert5 [] (by simp [Known]) cert5_checks

theorem templates5_valid : templates5.all (validMask 5) = true := by decide

theorem templates5_distinct : templates5.Nodup := by decide

theorem templates5_length : templates5.length = 7 := by decide

def templates6 : List Nat := [4294967295, 6442450943, 13958643711, 30601641983, 64692944895, 99186900991, 133278203903, 270650048511, 545494401023, 1095233437695, 1198690140159, 1232781443071, 1370153287679, 1644997640191, 3569172348927, 282673666818047, 282707758120959, 282845129965567, 283119974318079, 285044149026815, 847994102431743]

def cert6 : Cert :=
(.branch [] 0
  (.branch [.comp 0 true] 1
  (.branch [.comp 1 true] 2
  (.branch [.comp 2 true] 4
  (.branch [.comp 4 true] 3
  (.branch [.comp 3 true] 5
  (.branch [.comp 5 true] 8
  (.branch [.comp 8 true] 9
  (.branch [.comp 9 true] 6
  (.branch [.comp 6 true] 10
  (.branch [.comp 10 true] 16
  (.branch [.comp 16 true] 17
  (.branch [.comp 17 true] 12
  (.branch [.comp 12 true] 18
  (.branch [.comp 18 true] 7
  (.branch [.comp 7 true] 11
  (.branch [.comp 11 true] 20
  (.branch [.comp 20 true] 13
  (.branch [.comp 13 true] 19
  (.branch [.comp 19 true] 21
  (.branch [.comp 21 true] 14
  (.branch [.comp 14 true] 24
  (.branch [.comp 24 true] 29
  (.branch [.comp 29 true, .del 29 0, .del 29 2, .shift 29 1 2, .shift 29 1 3, .shift 29 1 4, .comp 28 true, .shift 28 1 2, .shift 28 1 3, .comp 25 true, .comp 27 true, .comp 23 true, .comp 15 true, .comp 26 true, .comp 22 true] 30
  (.branch [.comp 30 true] 31
  (.leaf [.comp 31 true] 4294967295)
  (.leaf [.comp 31 false] 6442450943))
  (.leaf [.comp 30 false, .del 33 0, .comp 32 true] 13958643711))
  (.branch [.comp 29 false, .del 34 1, .shift 34 0 1, .comp 32 true, .comp 33 true] 22
  (.branch [.comp 22 true] 27
  (.branch [.comp 27 true, .del 27 0, .del 27 1, .shift 27 2 3, .shift 27 2 4, .comp 26 true, .comp 25 true, .comp 23 true, .comp 15 true] 28
  (.leaf [.comp 28 true] 30601641983)
  (.leaf [.comp 28 false] 64692944895))
  (.branch [.comp 27 false] 25
  (.branch [.comp 25 true] 15
  (.branch [.comp 15 true] 26
  (.branch [.comp 26 true] 23
  (.branch [.comp 23 true] 28
  (.leaf [.comp 28 true] 99186900991)
  (.leaf [.comp 28 false] 133278203903))
  (.branch [.comp 23 false] 28
  (.leaf [.comp 28 true] 1198690140159)
  (.leaf [.comp 28 false] 1232781443071)))
  (.branch [.comp 26 false, .shift 37 1 2, .comp 35 true] 23
  (.leaf [.comp 23 true] 270650048511)
  (.leaf [.comp 23 false] 1370153287679)))
  (.branch [.comp 15 false, .shift 48 3 4, .comp 40 true] 26
  (.branch [.comp 26 true] 28
  (.leaf [.comp 28 true] 282673666818047)
  (.leaf [.comp 28 false] 282707758120959))
  (.leaf [.comp 26 false, .shift 37 1 2, .comp 35 true] 282845129965567)))
  (.branch [.comp 25 false, .shift 38 0 1, .shift 38 0 2, .comp 37 true, .comp 35 true] 15
  (.branch [.comp 15 true] 23
  (.leaf [.comp 23 true] 545494401023)
  (.leaf [.comp 23 false] 1644997640191))
  (.leaf [.comp 15 false, .shift 48 3 4, .comp 40 true] 283119974318079))))
  (.branch [.comp 22 false, .del 41 0, .shift 41 1 3, .shift 41 2 3, .shift 41 4 5, .comp 40 true, .shift 40 2 3, .comp 35 true, .comp 37 true, .comp 25 true, .comp 36 true] 15
  (.leaf [.comp 15 true] 3569172348927)
  (.leaf [.comp 15 false] 285044149026815))))
  (.leaf [.comp 24 false, .del 39 0, .del 39 1, .del 39 2, .shift 39 3 5, .shift 39 4 5, .comp 38 true, .del 38 1, .del 38 2, .shift 38 4 5, .comp 37 true, .del 37 2, .comp 35 true, .comp 15 true, .comp 23 true, .comp 36 true, .del 36 2, .comp 34 true, .comp 22 true, .comp 33 true, .comp 32 true] 1095233437695))
  (.leaf [.comp 14 false, .del 49 0, .del 49 4, .shift 49 1 4, .shift 49 2 4, .shift 49 3 4, .shift 49 3 5, .comp 48 true, .del 48 4, .shift 48 1 4, .shift 48 2 4, .shift 48 3 4, .shift 48 3 5, .comp 33 true, .comp 35 true, .comp 37 true, .comp 41 true, .comp 25 true, .comp 32 true, .comp 34 true, .comp 36 true, .comp 40 true, .comp 24 true] 847994102431743))
  (.conflict [.comp 21 false, .del 42 1, .shift 42 0 1, .del 42 3, .shift 42 0 3, .shift 42 2 3, .shift 42 2 5, .shift 42 4 5, .comp 40 true, .del 40 3, .shift 40 0 3, .shift 40 2 3, .shift 40 4 5, .comp 41 true, .shift 41 2 3, .shift 41 4 5, .comp 34 true, .comp 35 true, .comp 38 true] 25))
  (.conflict [.comp 19 false, .del 44 2, .shift 44 0 2, .shift 44 1 2, .del 44 3, .shift 44 0 3, .shift 44 1 3, .shift 44 1 5, .shift 44 4 5, .comp 40 true, .del 40 3, .shift 40 0 3, .shift 40 1 3, .shift 40 4 5, .comp 41 true, .shift 41 1 3, .shift 41 4 5, .comp 42 true, .shift 42 4 5, .comp 36 true, .comp 37 true] 26))
  (.conflict [.comp 13 false, .del 50 1, .shift 50 0 1, .del 50 4, .shift 50 0 4, .shift 50 2 4, .shift 50 3 4, .shift 50 0 5, .shift 50 2 5, .shift 50 3 5, .comp 48 true, .del 48 4, .shift 48 0 4, .shift 48 2 4, .shift 48 3 4, .shift 48 3 5, .comp 49 true, .shift 49 2 4, .shift 49 3 4, .shift 49 2 5, .shift 49 3 5, .comp 34 true, .comp 35 true, .comp 38 true] 25))
  (.conflict [.comp 20 false, .del 43 0, .del 43 1, .del 43 3, .shift 43 2 3, .shift 43 2 5, .shift 43 4 5, .comp 42 true, .del 42 1, .del 42 3, .shift 42 2 3, .shift 42 2 5, .shift 42 4 5, .comp 41 true, .del 41 3, .shift 41 2 3, .shift 41 2 5, .shift 41 4 5, .comp 35 true, .shift 35 4 5, .comp 39 true, .shift 39 4 5, .comp 15 true, .comp 27 true, .comp 40 true] 23))
  (.conflict [.comp 11 false, .del 52 2, .shift 52 0 2, .shift 52 1 2, .del 52 4, .shift 52 0 4, .shift 52 1 4, .shift 52 3 4, .del 52 5, .shift 52 0 5, .shift 52 1 5, .shift 52 3 5, .comp 48 true, .del 48 4, .shift 48 0 4, .shift 48 1 4, .shift 48 3 4, .shift 48 3 5, .comp 49 true, .shift 49 1 4, .shift 49 3 4, .shift 49 1 5, .shift 49 3 5, .comp 50 true, .shift 50 3 4, .shift 50 3 5, .comp 36 true, .comp 37 true] 26))
  (.conflict [.comp 7 false, .del 56 3, .shift 56 0 3, .shift 56 1 3, .shift 56 2 3, .del 56 4, .shift 56 0 4, .shift 56 1 4, .shift 56 2 4, .del 56 5, .shift 56 0 5, .shift 56 1 5, .shift 56 2 5, .comp 48 true, .del 48 4, .shift 48 0 4, .shift 48 1 4, .shift 48 2 4, .shift 48 2 5, .comp 49 true, .shift 49 1 4, .shift 49 2 4, .shift 49 1 5, .shift 49 2 5, .comp 50 true, .shift 50 2 4, .shift 50 2 5, .comp 52 true, .comp 40 true, .comp 41 true] 22))
  (.conflict [.comp 18 false, .del 45 0, .del 45 2, .shift 45 1 2, .del 45 3, .shift 45 1 3, .del 45 5, .shift 45 1 5, .shift 45 4 5, .comp 44 true, .del 44 2, .shift 44 1 2, .del 44 3, .shift 44 1 3, .shift 44 1 5, .shift 44 4 5, .comp 41 true, .del 41 3, .shift 41 1 3, .shift 41 1 5, .shift 41 4 5, .comp 43 true, .shift 43 4 5, .comp 37 true, .shift 37 1 5, .shift 37 4 5, .comp 39 true, .shift 39 4 5, .comp 13 true, .comp 15 true, .comp 29 true, .comp 40 true] 23))
  (.conflict [.comp 12 false, .del 51 0, .del 51 1, .del 51 4, .shift 51 2 4, .shift 51 3 4, .del 51 5, .shift 51 2 5, .shift 51 3 5, .comp 50 true, .del 50 1, .del 50 4, .shift 50 2 4, .shift 50 3 4, .del 50 5, .shift 50 2 5, .shift 50 3 5, .comp 49 true, .del 49 4, .shift 49 2 4, .shift 49 3 4, .shift 49 2 5, .shift 49 3 5, .comp 35 true, .shift 35 2 5, .shift 35 3 5, .comp 39 true, .shift 39 3 5, .comp 43 true, .comp 19 true, .comp 23 true, .comp 27 true, .comp 48 true] 15))
  (.conflict [.comp 17 false, .del 46 1, .shift 46 0 1, .del 46 2, .shift 46 0 2, .del 46 3, .shift 46 0 3, .del 46 5, .shift 46 0 5, .shift 46 4 5, .comp 44 true, .del 44 2, .shift 44 0 2, .del 44 3, .shift 44 0 3, .del 44 5, .shift 44 0 5, .shift 44 4 5, .comp 45 true, .shift 45 4 5, .comp 42 true, .del 42 3, .shift 42 0 3, .shift 42 0 5, .shift 42 4 5, .comp 43 true, .shift 43 4 5, .comp 38 true, .shift 38 0 5, .shift 38 4 5, .comp 39 true, .shift 39 4 5, .comp 14 true, .comp 15 true, .comp 30 true, .comp 40 true] 23))
  (.conflict [.comp 16 false, .del 47 0, .del 47 1, .del 47 2, .del 47 3, .del 47 5, .shift 47 4 5, .comp 46 true, .del 46 1, .del 46 2, .del 46 3, .del 46 5, .shift 46 4 5, .comp 45 true, .del 45 2, .del 45 3, .del 45 5, .shift 45 4 5, .comp 43 true, .del 43 3, .del 43 5, .shift 43 4 5, .comp 39 true, .del 39 5, .shift 39 4 5, .comp 15 true, .comp 31 true, .comp 44 true, .del 44 2, .del 44 3, .del 44 5, .shift 44 4 5, .comp 42 true, .del 42 3, .shift 42 4 5, .comp 38 true, .shift 38 4 5, .comp 14 true, .comp 30 true, .comp 41 true] 22))
  (.conflict [.comp 10 false, .del 53 0, .del 53 2, .shift 53 1 2, .del 53 4, .shift 53 1 4, .shift 53 3 4, .del 53 5, .shift 53 1 5, .shift 53 3 5, .comp 52 true, .del 52 2, .shift 52 1 2, .del 52 4, .shift 52 1 4, .shift 52 3 4, .del 52 5, .shift 52 1 5, .shift 52 3 5, .comp 49 true, .del 49 4, .shift 49 1 4, .shift 49 3 4, .del 49 5, .shift 49 1 5, .shift 49 3 5, .comp 51 true, .shift 51 3 4, .shift 51 3 5, .comp 37 true, .shift 37 1 5, .shift 37 3 5, .comp 39 true, .shift 39 3 5, .comp 45 true, .comp 21 true, .comp 23 true, .comp 29 true, .comp 48 true] 15))
  (.conflict [.comp 6 false, .del 57 0, .del 57 3, .shift 57 1 3, .shift 57 2 3, .del 57 4, .shift 57 1 4, .shift 57 2 4, .del 57 5, .shift 57 1 5, .shift 57 2 5, .comp 56 true, .del 56 3, .shift 56 1 3, .shift 56 2 3, .del 56 4, .shift 56 1 4, .shift 56 2 4, .del 56 5, .shift 56 1 5, .shift 56 2 5, .comp 49 true, .del 49 4, .shift 49 1 4, .shift 49 2 4, .del 49 5, .shift 49 1 5, .shift 49 2 5, .comp 51 true, .shift 51 2 4, .shift 51 2 5, .comp 53 true, .comp 41 true, .shift 41 1 5, .shift 41 2 5, .comp 43 true, .shift 43 2 5, .comp 45 true, .comp 25 true, .comp 27 true, .comp 29 true, .comp 48 true] 15))
  (.conflict [.comp 9 false, .del 54 1, .shift 54 0 1, .del 54 2, .shift 54 0 2, .del 54 4, .shift 54 0 4, .shift 54 3 4, .del 54 5, .shift 54 0 5, .shift 54 3 5, .comp 52 true, .del 52 2, .shift 52 0 2, .del 52 4, .shift 52 0 4, .shift 52 3 4, .del 52 5, .shift 52 0 5, .shift 52 3 5, .comp 53 true, .shift 53 3 4, .shift 53 3 5, .comp 50 true, .del 50 4, .shift 50 0 4, .shift 50 3 4, .del 50 5, .shift 50 0 5, .shift 50 3 5, .comp 51 true, .shift 51 3 4, .shift 51 3 5, .comp 38 true, .del 38 5, .shift 38 0 5, .shift 38 3 5, .comp 39 true, .shift 39 3 5, .comp 46 true, .comp 22 true, .comp 23 true, .comp 30 true, .comp 48 true] 15))
  (.conflict [.comp 8 false, .del 55 0, .del 55 1, .del 55 2, .del 55 4, .shift 55 3 4, .del 55 5, .shift 55 3 5, .comp 54 true, .del 54 1, .del 54 2, .del 54 4, .shift 54 3 4, .del 54 5, .shift 54 3 5, .comp 53 true, .del 53 2, .del 53 4, .shift 53 3 4, .del 53 5, .shift 53 3 5, .comp 51 true, .del 51 4, .shift 51 3 4, .del 51 5, .shift 51 3 5, .comp 39 true, .del 39 5, .shift 39 3 5, .comp 47 true, .comp 23 true, .comp 31 true, .comp 52 true, .del 52 2, .del 52 4, .shift 52 3 4, .del 52 5, .shift 52 3 5, .comp 50 true, .del 50 4, .shift 50 3 4, .del 50 5, .shift 50 3 5, .comp 38 true, .del 38 5, .shift 38 3 5, .comp 46 true, .comp 22 true, .comp 30 true, .comp 49 true] 14))
  (.conflict [.comp 5 false, .del 58 1, .shift 58 0 1, .del 58 3, .shift 58 0 3, .shift 58 2 3, .del 58 4, .shift 58 0 4, .shift 58 2 4, .del 58 5, .shift 58 0 5, .shift 58 2 5, .comp 56 true, .del 56 3, .shift 56 0 3, .shift 56 2 3, .del 56 4, .shift 56 0 4, .shift 56 2 4, .del 56 5, .shift 56 0 5, .shift 56 2 5, .comp 57 true, .shift 57 2 3, .shift 57 2 4, .shift 57 2 5, .comp 50 true, .del 50 4, .shift 50 0 4, .shift 50 2 4, .del 50 5, .shift 50 0 5, .shift 50 2 5, .comp 51 true, .shift 51 2 4, .shift 51 2 5, .comp 54 true, .comp 42 true, .del 42 5, .shift 42 0 5, .shift 42 2 5, .comp 43 true, .shift 43 2 5, .comp 46 true, .comp 26 true, .comp 27 true, .comp 30 true, .comp 48 true] 15))
  (.conflict [.comp 3 false, .del 60 2, .shift 60 0 2, .shift 60 1 2, .del 60 3, .shift 60 0 3, .shift 60 1 3, .del 60 4, .shift 60 0 4, .shift 60 1 4, .del 60 5, .shift 60 0 5, .shift 60 1 5, .comp 56 true, .del 56 3, .shift 56 0 3, .shift 56 1 3, .del 56 4, .shift 56 0 4, .shift 56 1 4, .del 56 5, .shift 56 0 5, .shift 56 1 5, .comp 57 true, .shift 57 1 3, .shift 57 1 4, .shift 57 1 5, .comp 58 true, .comp 52 true, .del 52 4, .shift 52 0 4, .shift 52 1 4, .del 52 5, .shift 52 0 5, .shift 52 1 5, .comp 53 true, .shift 53 1 4, .shift 53 1 5, .comp 54 true, .comp 44 true, .del 44 5, .shift 44 0 5, .shift 44 1 5, .comp 45 true, .shift 45 1 5, .comp 46 true, .comp 28 true, .comp 29 true, .comp 30 true, .comp 48 true] 15))
  (.conflict [.comp 4 false, .del 59 0, .del 59 1, .del 59 3, .shift 59 2 3, .del 59 4, .shift 59 2 4, .del 59 5, .shift 59 2 5, .comp 58 true, .del 58 1, .del 58 3, .shift 58 2 3, .del 58 4, .shift 58 2 4, .del 58 5, .shift 58 2 5, .comp 57 true, .del 57 3, .shift 57 2 3, .del 57 4, .shift 57 2 4, .del 57 5, .shift 57 2 5, .comp 51 true, .del 51 4, .shift 51 2 4, .del 51 5, .shift 51 2 5, .comp 55 true, .comp 43 true, .del 43 5, .shift 43 2 5, .comp 47 true, .comp 27 true, .comp 31 true, .comp 56 true, .del 56 3, .shift 56 2 3, .del 56 4, .shift 56 2 4, .del 56 5, .shift 56 2 5, .comp 50 true, .del 50 4, .shift 50 2 4, .del 50 5, .shift 50 2 5, .comp 54 true, .comp 42 true, .del 42 5, .shift 42 2 5, .comp 46 true, .comp 26 true, .comp 30 true, .comp 49 true] 14))
  (.conflict [.comp 2 false, .del 61 0, .del 61 2, .shift 61 1 2, .del 61 3, .shift 61 1 3, .del 61 4, .shift 61 1 4, .del 61 5, .shift 61 1 5, .comp 60 true, .del 60 2, .shift 60 1 2, .del 60 3, .shift 60 1 3, .del 60 4, .shift 60 1 4, .del 60 5, .shift 60 1 5, .comp 57 true, .del 57 3, .shift 57 1 3, .del 57 4, .shift 57 1 4, .del 57 5, .shift 57 1 5, .comp 59 true, .comp 53 true, .del 53 4, .shift 53 1 4, .del 53 5, .shift 53 1 5, .comp 55 true, .comp 45 true, .del 45 5, .shift 45 1 5, .comp 47 true, .comp 29 true, .comp 31 true, .comp 56 true, .del 56 3, .shift 56 1 3, .del 56 4, .shift 56 1 4, .del 56 5, .shift 56 1 5, .comp 58 true, .comp 52 true, .del 52 4, .shift 52 1 4, .del 52 5, .shift 52 1 5, .comp 54 true, .comp 44 true, .del 44 5, .shift 44 1 5, .comp 46 true, .comp 28 true, .comp 30 true, .comp 49 true] 14))
  (.conflict [.comp 1 false, .del 62 1, .shift 62 0 1, .del 62 2, .shift 62 0 2, .del 62 3, .shift 62 0 3, .del 62 4, .shift 62 0 4, .del 62 5, .shift 62 0 5, .comp 60 true, .del 60 2, .shift 60 0 2, .del 60 3, .shift 60 0 3, .del 60 4, .shift 60 0 4, .del 60 5, .shift 60 0 5, .comp 61 true, .comp 58 true, .del 58 3, .shift 58 0 3, .del 58 4, .shift 58 0 4, .del 58 5, .shift 58 0 5, .comp 59 true, .comp 54 true, .del 54 4, .shift 54 0 4, .del 54 5, .shift 54 0 5, .comp 55 true, .comp 46 true, .del 46 5, .shift 46 0 5, .comp 47 true, .comp 30 true, .comp 31 true, .comp 56 true, .del 56 3, .shift 56 0 3, .del 56 4, .shift 56 0 4, .del 56 5, .shift 56 0 5, .comp 57 true, .comp 52 true, .del 52 4, .shift 52 0 4, .del 52 5, .shift 52 0 5, .comp 53 true, .comp 44 true, .del 44 5, .shift 44 0 5, .comp 45 true, .comp 28 true, .comp 29 true, .comp 50 true] 13))
  (.conflict [.comp 0 false, .del 63 0, .del 63 1, .del 63 2, .del 63 3, .del 63 4, .del 63 5, .comp 62 true, .del 62 1, .del 62 2, .del 62 3, .del 62 4, .del 62 5, .comp 61 true, .del 61 2, .del 61 3, .del 61 4, .del 61 5, .comp 59 true, .del 59 3, .del 59 4, .del 59 5, .comp 55 true, .del 55 4, .del 55 5, .comp 47 true, .del 47 5, .comp 31 true, .comp 60 true, .del 60 2, .del 60 3, .del 60 4, .del 60 5, .comp 58 true, .del 58 3, .del 58 4, .del 58 5, .comp 54 true, .del 54 4, .del 54 5, .comp 46 true, .del 46 5, .comp 30 true, .comp 57 true, .del 57 3, .del 57 4, .del 57 5, .comp 53 true, .del 53 4, .del 53 5, .comp 45 true, .del 45 5, .comp 29 true, .comp 51 true, .del 51 4, .del 51 5, .comp 43 true, .del 43 5, .comp 27 true, .comp 39 true, .del 39 5, .comp 23 true, .comp 15 true, .comp 56 true] 7))

theorem cert6_checks : check 6 templates6 [] cert6=true := by decide

theorem templates6_complete (f : Nat → Bool) (hv : Valid 6 f) :
    ∃ mask ∈ templates6, ∀ s, s<2^6 → f s = mask.testBit s :=
  check_sound 6 templates6 f hv cert6 [] (by simp [Known]) cert6_checks

theorem templates6_valid : templates6.all (validMask 6) = true := by decide

theorem templates6_distinct : templates6.Nodup := by decide

theorem templates6_length : templates6.length = 21 := by decide

end ShiftedCoreCertificate12
#print axioms ShiftedCoreCertificate12.templates5_complete
#print axioms ShiftedCoreCertificate12.templates5_valid
#print axioms ShiftedCoreCertificate12.templates5_distinct
#print axioms ShiftedCoreCertificate12.templates5_length
#print axioms ShiftedCoreCertificate12.templates6_complete
#print axioms ShiftedCoreCertificate12.templates6_valid
#print axioms ShiftedCoreCertificate12.templates6_distinct
#print axioms ShiftedCoreCertificate12.templates6_length


namespace MaskBridge12
abbrev Bits := Nat → Bool

def encode : Nat → Bits → Nat
  | 0, _ => 0
  | n+1, s => if s n then encode n s ||| 2^n else encode n s

theorem encode_lt (n : Nat) (s : Bits) : encode n s < 2^n := by
  induction n with
  | zero => simp [encode]
  | succ n ih =>
    unfold encode
    rw [Nat.pow_succ]
    split
    · rw [Nat.or_two_pow_eq_add_of_lt ih]
      omega
    · omega

theorem encode_bit (n : Nat) (s : Bits) (i : Nat) :
    (encode n s).testBit i = (decide (i<n) && s i) := by
  induction n with
  | zero => simp [encode]
  | succ n ih =>
    unfold encode
    by_cases h : s n = true
    · simp only [h, ite_true, Nat.testBit_or, Nat.testBit_two_pow, ih]
      by_cases hi : i=n
      · subst i; simp [h]
      · by_cases hi2 : i<n
        · simp [hi2, show n≠i by omega, show i<n+1 by omega]
        · simp [hi2, show n≠i by omega, show ¬i<n+1 by omega]
    · have h' : s n=false := by cases hh:s n <;> simp_all
      simp only [h', Bool.false_eq_true, ite_false, ih]
      by_cases hi : i=n
      · subst i; simp [h']
      · by_cases hi2 : i<n
        · simp [hi2, show i<n+1 by omega]
        · simp [hi2,show ¬i<n+1 by omega]

def Inside (n : Nat) (s : Bits) : Prop := ∀ i, n≤i → s i=false

theorem decode_encode (n : Nat) (s : Bits) (hs : Inside n s) : (encode n s).testBit=s := by
  funext i; rw [encode_bit]
  by_cases hi : i<n
  · simp [hi]
  · simp [hi, hs i (by omega)]

theorem decode_inside (n mask : Nat) (h : mask<2^n) : Inside n mask.testBit := by
  intro i hi
  exact Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le h (Nat.pow_le_pow_right (by decide) hi))

theorem encode_decode (n mask : Nat) (h : mask<2^n) : encode n mask.testBit=mask := by
  apply Nat.eq_of_testBit_eq
  intro i
  exact congrFun (decode_encode n mask.testBit (decode_inside n mask h)) i

def complement (n : Nat) (s : Bits) : Bits := fun i=>decide (i<n) && !s i

def delete (s : Bits) (j : Nat) : Bits := fun i=>if i=j then false else s i

def shift (s : Bits) (i j : Nat) : Bits := fun k=>if k=i then true else if k=j then false else s k

theorem complement_mask (n s : Nat) (hs : s<2^n) :
    (2^n-1-s).testBit = complement n s.testBit := by
  funext i
  unfold complement
  rw [show 2^n-1-s = 2^n-(s+1) by omega]
  exact Nat.testBit_two_pow_sub_succ hs i

theorem delete_mask (s j : Nat) (hs : s.testBit j=true) :
    (s ^^^ 2^j).testBit = delete s.testBit j := by
  funext k
  simp only [delete,Nat.testBit_xor,Nat.testBit_two_pow]
  by_cases h : k=j
  · subst k; simp [hs]
  · simp [h,show j≠k by omega]

theorem shift_mask (s i j : Nat) (hij : i<j) (hi : s.testBit i=false) (hj : s.testBit j=true) :
    (s ^^^ 2^j ^^^ 2^i).testBit=shift s.testBit i j := by
  funext k
  simp only [shift,Nat.testBit_xor,Nat.testBit_two_pow]
  by_cases hik:k=i
  · subst k; simp [hi,show j≠i by omega]
  · by_cases hjk:k=j
    · subst k; simp [hj,show i≠j by omega,show j≠i by omega]
    · simp [hik,hjk,show i≠k by omega,show j≠k by omega]

end MaskBridge12
#print axioms MaskBridge12.decode_encode
#print axioms MaskBridge12.encode_decode
#print axioms MaskBridge12.complement_mask
#print axioms MaskBridge12.delete_mask
#print axioms MaskBridge12.shift_mask

namespace MaskBridge12
open ShiftedCoreCertificate12

/-- Literal bounded subset membership closed under each deletion, each left
shift, and exactly one member of each complementary pair. Iterating deletion
is precisely downward closure. -/
def IsCore (n : Nat) (C : Bits → Bool) : Prop :=
  (∀ s, Inside n s → C (complement n s) = !C s) ∧
  (∀ s j, Inside n s → j<n → s j=true → C s=true → C (delete s j)=true) ∧
  (∀ s i j, Inside n s → i<j → j<n → s i=false → s j=true → C s=true → C (shift s i j)=true)

theorem core_valid (n : Nat) (C : Bits → Bool) (hc : IsCore n C) :
    Valid n (fun s => C s.testBit) := by
  intro r ha hs
  cases r with
  | comp s b =>
    simp [allowed] at ha
    change C s.testBit=b at hs
    change C (2^n-1-s).testBit= !b
    rw [complement_mask n s ha, hc.1 _ (decode_inside n s ha), hs]
  | del s j =>
    simp [allowed] at ha
    change C s.testBit=true at hs
    change C (s ^^^ 2^j).testBit=true
    rw [delete_mask s j ha.2]
    exact hc.2.1 _ _ (decode_inside n s ha.1.1) ha.1.2 ha.2 hs
  | shift s i j =>
    simp [allowed] at ha
    change C s.testBit=true at hs
    change C (s ^^^ 2^j ^^^ 2^i).testBit=true
    rw [shift_mask s i j ha.1.1.2.1 ha.1.2 ha.2]
    exact hc.2.2 _ _ _ (decode_inside n s ha.1.1.1) ha.1.1.2.1 ha.1.1.2.2 ha.1.2 ha.2 hs

theorem valid_core (n : Nat) (f : Nat → Bool) (hv : Valid n f) :
    IsCore n (fun s => f (encode n s)) := by
  refine ⟨?_,?_,?_⟩
  · intro s hs
    let a := encode n s
    have ha : a<2^n := encode_lt n s
    have hd : a.testBit=s := decode_encode n s hs
    have hb : 2^n-1-a<2^n := by omega
    have he : encode n (complement n s)=2^n-1-a := by
      rw [← hd,← complement_mask n a ha,encode_decode n _ hb]
    change f (encode n (complement n s))= ! f a
    rw [he]
    exact hv (.comp a (f a)) (by simp [allowed,ha]) rfl
  · intro s j hs hj hsj hf
    let a := encode n s
    have ha : a<2^n := encode_lt n s
    have hd : a.testBit=s := decode_encode n s hs
    have hbit : a.testBit j=true := by rw [hd];exact hsj
    have hb : a ^^^ 2^j<2^n := Nat.xor_lt_two_pow ha (Nat.pow_lt_pow_right (by decide) hj)
    have he : encode n (delete s j)=a ^^^ 2^j := by
      rw [← hd,← delete_mask a j hbit,encode_decode n _ hb]
    change f (encode n (delete s j))=true
    rw [he]
    exact hv (.del a j) (by simp [allowed,ha,hj,hbit]) hf
  · intro s i j hs hij hj hsi hsj hf
    let a := encode n s
    have ha : a<2^n := encode_lt n s
    have hd : a.testBit=s := decode_encode n s hs
    have hi : a.testBit i=false := by rw [hd];exact hsi
    have hbit : a.testBit j=true := by rw [hd];exact hsj
    have hb : a ^^^ 2^j ^^^ 2^i<2^n :=
      Nat.xor_lt_two_pow (Nat.xor_lt_two_pow ha (Nat.pow_lt_pow_right (by decide) hj))
        (Nat.pow_lt_pow_right (by decide) (by omega))
    have he : encode n (shift s i j)=a ^^^ 2^j ^^^ 2^i := by
      rw [← hd,← shift_mask a i j hij hi hbit,encode_decode n _ hb]
    change f (encode n (shift s i j))=true
    rw [he]
    exact hv (.shift a i j) (by simp [allowed,ha,hij,hj,hi,hbit]) hf

theorem literal_templates5 (C : Bits → Bool) (hc : IsCore 5 C) :
    ∃ mask ∈ templates5, ∀ s, Inside 5 s → C s=mask.testBit (encode 5 s) := by
  obtain ⟨mask,hm,h⟩ := templates5_complete (fun a=>C a.testBit) (core_valid 5 C hc)
  refine ⟨mask,hm,?_⟩
  intro s hs
  simpa only [decode_encode 5 s hs] using h (encode 5 s) (encode_lt 5 s)

theorem literal_templates6 (C : Bits → Bool) (hc : IsCore 6 C) :
    ∃ mask ∈ templates6, ∀ s, Inside 6 s → C s=mask.testBit (encode 6 s) := by
  obtain ⟨mask,hm,h⟩ := templates6_complete (fun a=>C a.testBit) (core_valid 6 C hc)
  refine ⟨mask,hm,?_⟩
  intro s hs
  simpa only [decode_encode 6 s hs] using h (encode 6 s) (encode_lt 6 s)

theorem literal_templates5_valid (mask : Nat) (hm : mask ∈ templates5) :
    IsCore 5 (fun s=>mask.testBit (encode 5 s)) :=
  valid_core 5 _ (validMask_sound 5 mask (List.all_eq_true.mp templates5_valid mask hm))

theorem literal_templates6_valid (mask : Nat) (hm : mask ∈ templates6) :
    IsCore 6 (fun s=>mask.testBit (encode 6 s)) :=
  valid_core 6 _ (validMask_sound 6 mask (List.all_eq_true.mp templates6_valid mask hm))

end MaskBridge12
#print axioms MaskBridge12.literal_templates5
#print axioms MaskBridge12.literal_templates6
#print axioms MaskBridge12.literal_templates5_valid
#print axioms MaskBridge12.literal_templates6_valid

namespace ShiftedCoreCertificate12

def weightedSum (w : List Nat) (s : Nat) : Nat :=
  ((List.range w.length).map fun i=>if s.testBit i then w[i]! else 0).sum

def strictRepresentation (m mask : Nat) (w : List Nat) : Bool :=
  (w.length == m) && w.all (fun a=>0<a) &&
  ((List.range (m-1)).all fun i=>w[i]!≤w[i+1]!) &&
  (List.range (2^m)).all (fun s=>
    if mask.testBit s then 2*weightedSum w s < w.sum
    else w.sum < 2*weightedSum w s)

def weights5 : List (List Nat) := [[1,1,1,1,5],[1,1,1,1,3],[1,2,2,2,4],[1,1,2,2,3],
  [1,1,3,3,3],[1,1,1,2,2],[1,1,1,1,1]]

def weights6 : List (List Nat) := [[1,1,1,1,1,6],[1,1,1,1,1,4],[1,2,2,2,2,6],
  [1,1,2,2,2,5],[1,1,3,3,3,6],[1,1,1,2,2,4],[1,1,2,3,3,5],
  [1,2,2,4,4,6],[1,1,1,3,3,4],[1,1,1,4,4,4],[1,1,1,1,2,3],
  [1,1,2,2,3,4],[1,2,2,3,4,5],[1,1,1,2,3,3],[1,2,2,2,4,4],
  [1,1,1,1,1,2],[1,1,2,2,2,3],[1,2,2,3,3,4],[1,1,1,2,2,2],
  [1,2,2,2,3,3],[1,2,2,2,2,2]]

theorem five_all_strict_weighted : (List.zip templates5 weights5).all
    (fun p=>strictRepresentation 5 p.1 p.2)=true := by decide

theorem six_all_strict_weighted : (List.zip templates6 weights6).all
    (fun p=>strictRepresentation 6 p.1 p.2)=true := by decide

theorem weights5_length : weights5.length=templates5.length := by decide

theorem weights6_length : weights6.length=templates6.length := by decide

-- A known phenomenon (first nonweighted regular self-dual games at nine
-- coordinates); this is an independent explicit balanced-trade example.
def tradeMask9 : Nat := 35264795545773059036885495771113405365176580226471772406271634174632721019465528168783857850698050048590688714489855999

theorem trade_members : [111,216,305,390].all tradeMask9.testBit=true := by decide

theorem trade_balanced : (List.range 9).all (fun i=>
    ([111,216,305,390].filter fun s=>s.testBit i).length == 2)=true := by decide

end ShiftedCoreCertificate12
#print axioms ShiftedCoreCertificate12.five_all_strict_weighted
#print axioms ShiftedCoreCertificate12.six_all_strict_weighted
#print axioms ShiftedCoreCertificate12.trade_members
#print axioms ShiftedCoreCertificate12.trade_balanced
