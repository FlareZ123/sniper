import Std
namespace NestedRingsPositive

inductive Edge where
  | capChord
  | capRing : Bool → Bool → Edge
  | turnIn : Nat → Edge
  | turnOut : Nat → Edge
  | through : Nat → Bool → Edge
  | mid : Nat → Nat → Bool → Bool → Edge
  | spoke : Nat → Nat → Bool → Edge
  deriving DecidableEq

/-- `gap` is the index of the interval between consecutive reflection rings;
`length gap` is the number of alternating rings strictly inside it. -/
def Valid (length : Nat → Nat) : Edge → Prop
  | .mid gap k _ _ => k < length gap
  | .spoke gap k _ => k ≤ length gap
  | _ => True

def Uses (c : Nat) : Edge → Prop
  | .capChord => c = 0 ∨ c = 1
  | .capRing a b => c = (if a = b then 0 else 1)
  | .turnIn i => c = i
  | .turnOut i => c = i+2
  | .through i _ => c = i+1
  | .mid gap _ a b => c = (if a = b then gap else gap+1)
  | .spoke gap _ _ => c = gap ∨ c = gap+1

/-- The matching consists of the cap chord and inter-ring spokes. -/
def Matching : Edge → Prop
  | .capChord | .spoke _ _ _ => True
  | _ => False

def Even3 (a b m : Prop) : Prop :=
  (¬ a ∧ ¬ b ∧ ¬ m) ∨ (a ∧ b ∧ ¬ m) ∨
  (a ∧ ¬ b ∧ m) ∨ (¬ a ∧ b ∧ m)

/-- Local incidence checks at all six types of vertices. These hold even for
unused stage indices; validity restricts the actual vertices. -/
theorem capIn (c : Nat) (a : Bool) :
    Even3 (Uses c (.capRing a false)) (Uses c (.capRing a true)) (Uses c .capChord) := by
  cases a <;> simp [Uses, Even3] <;> omega

theorem capOut (c : Nat) (b : Bool) :
    Even3 (Uses c (.capRing false b)) (Uses c (.capRing true b)) (Uses c (.spoke 0 0 b)) := by
  cases b <;> simp [Uses, Even3] <;> omega

theorem midIn (c gap k : Nat) (a : Bool) :
    Even3 (Uses c (.mid gap k a false)) (Uses c (.mid gap k a true)) (Uses c (.spoke gap k a)) := by
  cases a <;> simp [Uses, Even3] <;> omega

theorem midOut (c gap k : Nat) (b : Bool) :
    Even3 (Uses c (.mid gap k false b)) (Uses c (.mid gap k true b)) (Uses c (.spoke gap (k+1) b)) := by
  cases b <;> simp [Uses, Even3] <;> omega

theorem reflectIn (length : Nat → Nat) (c i : Nat) (a : Bool) :
    Even3 (Uses c (.turnIn i)) (Uses c (.through i a)) (Uses c (.spoke i (length i) a)) := by
  simp [Uses, Even3]; omega

theorem reflectOut (c i : Nat) (b : Bool) :
    Even3 (Uses c (.turnOut i)) (Uses c (.through i b)) (Uses c (.spoke (i+1) 0 b)) := by
  simp [Uses, Even3]; omega

theorem exactCoverage (e : Edge) :
    (Matching e → ∃ x y : Nat, x ≠ y ∧ ∀ c, Uses c e ↔ c = x ∨ c = y) ∧
    (¬ Matching e → ∃ x : Nat, ∀ c, Uses c e ↔ c = x) := by
  cases e <;> simp [Matching, Uses]
  · exact ⟨0, 1, by decide, fun c => Iff.rfl⟩
  · rename_i a b
    exact ⟨if a = b then 0 else 1, fun c => Iff.rfl⟩
  · rename_i i
    exact ⟨i, fun c => Iff.rfl⟩
  · rename_i i
    exact ⟨i+2, fun c => Iff.rfl⟩
  · rename_i i a
    exact ⟨i+1, fun c => Iff.rfl⟩
  · rename_i gap k a b
    exact ⟨if a = b then gap else gap+1, fun c => Iff.rfl⟩
  · rename_i gap k b
    exact ⟨gap, gap+1, by omega, fun c => Iff.rfl⟩

/-- The support lies in finitely many enumerated gaps and reflection rings. -/
def stage (e : Edge) : Nat :=
  match e with
  | .capChord | .capRing _ _ => 0
  | .turnIn i | .turnOut i | .through i _ => i
  | .mid i _ _ _ | .spoke i _ _ => i

theorem stageBound (c : Nat) (e : Edge) (h : Uses c e) : stage e ≤ c := by
  cases e <;> simp [stage, Uses] at * <;> (try split at h) <;> omega

-- The exact finite enumerator includes every valid edge of stages at most c.
def bools : List Bool := [false, true]
def block (length : Nat → Nat) (i : Nat) : List Edge :=
  [.turnIn i, .turnOut i] ++
  bools.map (.through i) ++
  (List.range (length i)).flatMap (fun k =>
    bools.flatMap (fun a => bools.map (fun b => .mid i k a b))) ++
  (List.range (length i + 1)).flatMap (fun k => bools.map (.spoke i k))

def pool (length : Nat → Nat) (c : Nat) : List Edge :=
  [.capChord] ++ bools.flatMap (fun a => bools.map (.capRing a)) ++
  (List.range (c+1)).flatMap (block length)

theorem mem_bools (a : Bool) : a ∈ bools := by cases a <;> decide

theorem mem_pool (length : Nat → Nat) (c : Nat) (e : Edge)
    (v : Valid length e) (h : stage e ≤ c) : e ∈ pool length c := by
  cases e <;> simp [pool, block, stage, Valid, mem_bools] at * <;> omega

/-- The positive construction has genuinely finite members, not merely a
pointwise solution using infinite walks. -/
theorem finiteSupport (length : Nat → Nat) (c : Nat) :
    ∃ l : List Edge, ∀ e, e ∈ l ↔ Valid length e ∧ Uses c e := by
  classical
  refine ⟨(pool length c).filter (fun e => decide (Valid length e ∧ Uses c e)), ?_⟩
  intro e
  simp only [List.mem_filter, decide_eq_true_eq]
  constructor
  · exact fun h => h.2
  · intro h
    exact ⟨mem_pool length c e h.1 (stageBound c e h.2), h⟩

#print axioms capIn
#print axioms capOut
#print axioms midIn
#print axioms midOut
#print axioms reflectIn
#print axioms reflectOut
#print axioms exactCoverage
#print axioms finiteSupport
end NestedRingsPositive
