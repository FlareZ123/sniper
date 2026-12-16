import Std

namespace DaviesBoundedLoad99
set_option maxRecDepth 100000
set_option maxHeartbeats 0

/- The exact finite checker supplies the three hypotheses of Certificate below.
   This abstract induction is independent of the widths or number of colors.
   A concrete interface pattern may be an equality partition of wire colors.
   A local tag records all interface bijections as well as the local wiring. -/
structure System where
  W : Type
  Pattern : W → Type
  Tip : W → Type
  Local : W → W → W → Type
  base : {w : W} → Tip w → Pattern w → Prop
  step : {w a b : W} → Local w a b → Pattern w → Pattern a → Pattern b → Prop

inductive Half (A : System) : A.W → Type where
  | leaf {w : A.W} (tag : A.Tip w) : Half A w
  | fork {w a b : A.W} (tag : A.Local w a b) (left : Half A a) (right : Half A b) : Half A w

def feasible (A : System) {w : A.W} : Half A w → A.Pattern w → Prop
  | .leaf tag, p => A.base tag p
  | .fork tag left right, p =>
    ∃ x y, feasible A left x ∧ feasible A right y ∧ A.step tag p x y

abbrev State (A : System) (w : A.W) := A.Pattern w → Prop

structure Certificate (A : System) where
  member : (w : A.W) → State A w → Prop
  leafCovered : ∀ {w} (tag : A.Tip w), ∃ s, member w s ∧ ∀ p, s p → A.base tag p
  forkCovered : ∀ {w a b} (tag : A.Local w a b) (x : State A a) (y : State A b),
    member a x → member b y → ∃ z, member w z ∧ ∀ p, z p →
      ∃ pa pb, x pa ∧ y pb ∧ A.step tag p pa pb
  intersects : ∀ {w} (x y : State A w), member w x → member w y → ∃ p, x p ∧ y p

/-- A downward certificate covers all recursively realizable rooted half trees. -/
theorem half_contains (A : System) (C : Certificate A) {w : A.W} (t : Half A w) :
    ∃ s, C.member w s ∧ ∀ p, s p → feasible A t p := by
  induction t with
  | leaf tag => exact C.leafCovered tag
  | fork tag left right ihL ihR =>
    obtain ⟨x, hx, hL⟩ := ihL
    obtain ⟨y, hy, hR⟩ := ihR
    obtain ⟨z, hz, hZ⟩ := C.forkCovered tag x y hx hy
    refine ⟨z, hz, ?_⟩
    intro p hp
    obtain ⟨pa, pb, hpa, hpb, hstep⟩ := hZ p hp
    exact ⟨pa, pb, hL pa hpa, hR pb hpb, hstep⟩

/-- Root compatibility is a separate, indispensable condition. -/
theorem glued_feasible (A : System) (C : Certificate A) {w : A.W}
    (left right : Half A w) : ∃ p, feasible A left p ∧ feasible A right p := by
  obtain ⟨x, hx, hL⟩ := half_contains A C left
  obtain ⟨y, hy, hR⟩ := half_contains A C right
  obtain ⟨p, hp, hq⟩ := C.intersects x y hx hy
  exact ⟨p, hL p hp, hR p hq⟩

-- The exact literal ten-vertex lower-bound instance, with the nine cut rows
-- obtained from the tree and chord lists by the C++ checker.
def cuts : List (List Nat) := [[2,5],[3,4],[0,5],[1,4],[2,3,4,5],
  [0,1,4,5],[1,2],[0,3],[0,1,2,3]]

def rowGood (q : Nat) (c : List Nat) (row : List Nat) : Bool :=
  (List.range q).any fun color => (row.countP (fun i => c[i]! == color)) % 2 == 1

def good (q : Nat) (c : List Nat) : Bool := cuts.all (rowGood q c)

def choices (q : Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (List.range q).flatMap fun a => (choices q n).map (fun c => a :: c)

/-- No assignment from the literal three-color domain works. -/
theorem no_three : (choices 3 6).all (fun c => !(good 3 c)) = true := by decide

/-- Exactly 336 four-color assignments, with colors named 0--3. -/
theorem four_count : (choices 4 6).countP (good 4) = 336 := by decide

theorem four_witness : good 4 [0,0,1,2,1,3] = true := by decide

/-- The exhaustive generator covers every length-n list of bounded colors. -/
theorem choices_complete {q n : Nat} {c : List Nat} (hlen : c.length = n)
    (hcol : ∀ a ∈ c, a < q) : c ∈ choices q n := by
  induction n generalizing c with
  | zero =>
    have hc : c = [] := List.eq_nil_of_length_eq_zero hlen
    subst c
    simp [choices]
  | succ n ih =>
    cases c with
    | nil => simp at hlen
    | cons a t =>
      have ha : a < q := hcol a (by simp)
      have ht : t.length = n := by simpa using hlen
      have hb : ∀ b ∈ t, b < q := by
        intro b hb
        exact hcol b (by simp [hb])
      have hc : t ∈ choices q n := ih ht hb
      simp [choices, List.mem_flatMap, List.mem_map, ha, hc]

/-- The finite enumeration really excludes every literal bounded assignment. -/
theorem no_three_assignment (c : List Nat) (hlen : c.length = 6)
    (hcol : ∀ a ∈ c, a < 3) : good 3 c = false := by
  have hm := choices_complete hlen hcol
  have h := List.all_eq_true.mp no_three c hm
  cases hg : good 3 c <;> simp_all

#print axioms half_contains
#print axioms glued_feasible
#print axioms no_three
#print axioms four_count
#print axioms four_witness
#print axioms choices_complete
#print axioms no_three_assignment

end DaviesBoundedLoad99
