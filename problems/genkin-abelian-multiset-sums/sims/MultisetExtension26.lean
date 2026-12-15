import Std

/-! Exact extension test for anchored unique multiset sums.
A zero label is implicit. B is the list of the other labels; w is the list
of their nonnegative multiplicities. Total weight at most B.length + 1
is equivalent to a multiset of the correct length after padding with zero.
No external algebra library is required: operations and their laws are
explicit parameters. The theorems use only the standard Lean axioms. -/
namespace MultisetExtension26

variable {G : Type}

structure Ops (G : Type) where
  z : G
  add : G → G → G
  smul : Nat → G → G
  sub : G → G → G
  zero_add : ∀ a, add z a = a
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  smul_zero : ∀ a, smul 0 a = z
  smul_one : ∀ a, smul 1 a = a
  smul_succ : ∀ k a, smul (k+1) a = add a (smul k a)
  cancel : ∀ a b c, add a b = add a c → b = c
  sub_iff : ∀ a b c, add b c = a ↔ c = sub a b

variable (o : Ops G)

def wsum : List G → List Nat → G
  | a::B, t::w => o.add (o.smul t a) (wsum B w)
  | _, _ => o.z

def ones (B : List G) : List Nat := List.replicate B.length 1

def target (B : List G) : G := wsum o B (ones B)

def Valid (B : List G) : Prop :=
  ∀ w : List Nat, w.length = B.length → w.sum ≤ B.length + 1 →
    wsum o B w = target o B → w = ones B

def Reach (B : List G) (r : Nat) (y : G) : Prop :=
  ∃ w : List Nat, w.length = B.length ∧ w.sum ≤ r ∧ wsum o B w = y

theorem ones_cons (x : G) (B : List G) :
    ones (x::B) = 1::ones B := by
  simp [ones, List.replicate_succ]

theorem target_cons (x : G) (B : List G) :
    target o (x::B) = o.add x (target o B) := by
  simp [target, ones_cons, wsum, o.smul_one]

/-- The nonzero-label coefficient list may be extended exactly when old
validity holds and no other new-label multiplicity gives the target. -/
theorem valid_cons (x : G) (B : List G) :
    Valid o (x::B) ↔ Valid o B ∧
      ∀ t y, t ≤ B.length + 2 → t ≠ 1 →
        Reach o B (B.length + 2 - t) y →
        o.add (o.smul t x) y ≠ o.add x (target o B) := by
  constructor
  · intro h
    constructor
    · intro w hw hs he
      have eq := h (1::w) (by simp [hw]) (by simp only [List.sum_cons, List.length_cons]; omega)
        (by simp [wsum, target_cons, o.smul_one, he])
      rw [ones_cons] at eq
      exact (List.cons.inj eq).2
    · intro t y ht ht1 hreach he
      obtain ⟨w, hw, hs, hval⟩ := hreach
      have eq := h (t::w) (by simp [hw]) (by simp only [List.sum_cons, List.length_cons]; omega)
        (by simp [wsum, target_cons, hval, he])
      rw [ones_cons] at eq
      exact ht1 (List.cons.inj eq).1
  · rintro ⟨h, hn⟩ w hw hs he
    cases w with
    | nil => simp at hw
    | cons t w =>
      simp only [List.length_cons] at hw hs
      simp only [List.sum_cons] at hs
      simp only [wsum, target_cons] at he
      by_cases ht : t = 1
      · subst t
        rw [o.smul_one] at he
        have eq := h w (by omega) (by omega) (o.cancel x _ _ he)
        rw [ones_cons, eq]
      · exfalso
        exact hn t (wsum o B w) (by omega) ht
          ⟨w, by omega, by omega, rfl⟩ he

/-- Equivalence with the exact two types of forbidden residue used in C++. -/
theorem extension_test (x : G) (B : List G) :
    Valid o (x::B) ↔ Valid o B ∧
      ¬ Reach o B (B.length+2) (o.add (target o B) x) ∧
      ∀ t, 2 ≤ t → t ≤ B.length+2 →
        ¬ Reach o B (B.length+2-t) (o.sub (target o B) (o.smul (t-1) x)) := by
  rw [valid_cons]
  constructor
  · rintro ⟨h, hn⟩
    refine ⟨h, ?_, ?_⟩
    · intro hr
      apply hn 0 (o.add (target o B) x) (by omega) (by decide)
      · simpa using hr
      · rw [o.smul_zero, o.zero_add, o.comm]
    · intro t ht htmax hr
      apply hn t _ htmax (by omega) hr
      have hts : t = (t-1)+1 := by omega
      have hx : o.smul t x = o.add x (o.smul (t-1) x) := calc
        o.smul t x = o.smul ((t-1)+1) x := congrArg (fun k => o.smul k x) hts
        _ = _ := o.smul_succ _ _
      rw [hx, o.assoc, (o.sub_iff _ _ _).2 rfl]
  · rintro ⟨h, h0, h2⟩
    refine ⟨h, ?_⟩
    intro t y ht ht1 hr he
    by_cases hz : t = 0
    · subst t
      rw [o.smul_zero, o.zero_add, o.comm x] at he
      apply h0
      simpa [he] using hr
    · have hts : t = (t-1)+1 := by omega
      have hx : o.smul t x = o.add x (o.smul (t-1) x) := calc
        o.smul t x = o.smul ((t-1)+1) x := congrArg (fun k => o.smul k x) hts
        _ = _ := o.smul_succ _ _
      rw [hx, o.assoc] at he
      have eq := (o.sub_iff _ _ _).1 (o.cancel x _ _ he)
      exact h2 t (by omega) ht (eq ▸ hr)

/-- Reachability recurrence for a new label; ascending weight order in
an in-place table implements the right-hand branch. -/
theorem reach_cons (x : G) (B : List G) (r : Nat) (y : G) :
    Reach o (x::B) (r+1) y ↔
      Reach o B (r+1) y ∨ ∃ z, Reach o (x::B) r z ∧ y = o.add x z := by
  constructor
  · rintro ⟨w, hw, hs, he⟩
    cases w with
    | nil => simp at hw
    | cons t w =>
      simp only [List.length_cons] at hw
      simp only [List.sum_cons] at hs
      simp only [wsum] at he
      cases t with
      | zero =>
        rw [o.smul_zero, o.zero_add] at he
        exact Or.inl ⟨w, by omega, by omega, he⟩
      | succ t =>
        rw [o.smul_succ, o.assoc] at he
        refine Or.inr ⟨o.add (o.smul t x) (wsum o B w), ?_, he.symm⟩
        exact ⟨t::w, by simp; omega, by simp [List.sum_cons]; omega, rfl⟩
  · intro h
    rcases h with ⟨w, hw, hs, he⟩ | ⟨z, ⟨w, hw, hs, he⟩, hy⟩
    · exact ⟨0::w, by simp [hw], by simpa using hs, by simpa [wsum, o.smul_zero, o.zero_add] using he⟩
    · cases w with
      | nil => simp at hw
      | cons t w =>
        simp only [List.length_cons] at hw
        simp only [List.sum_cons] at hs
        simp only [wsum] at he
        refine ⟨(t+1)::w, by simp; omega, by simp [List.sum_cons]; omega, ?_⟩
        simp [wsum, o.smul_succ, o.assoc, he, hy]

/-- Zero budget: the zero coefficient vector is the sole possibility. -/
theorem reach_zero (B : List G) (y : G) : Reach o B 0 y ↔ y = o.z := by
  induction B generalizing y with
  | nil =>
    constructor
    · rintro ⟨w, hw, _, he⟩
      have : w = [] := List.length_eq_zero_iff.mp hw
      subst w
      exact he.symm
    · intro hy
      exact ⟨[], rfl, by simp, hy.symm⟩
  | cons x B ih =>
    constructor
    · rintro ⟨w, hw, hs, he⟩
      cases w with
      | nil => simp at hw
      | cons t w =>
        simp only [List.length_cons] at hw
        simp only [List.sum_cons] at hs
        have ht : t = 0 := by omega
        subst t
        simp only [wsum, o.smul_zero, o.zero_add] at he
        exact (ih y).1 ⟨w, by omega, by omega, he⟩
    · intro hy
      obtain ⟨w, hw, hs, he⟩ := (ih y).2 hy
      exact ⟨0::w, by simp [hw], by simpa using hs, by simpa [wsum, o.smul_zero, o.zero_add] using he⟩

#print axioms valid_cons
#print axioms extension_test
#print axioms reach_cons
#print axioms reach_zero
end MultisetExtension26
