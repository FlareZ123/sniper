import Std

namespace RelayPathColoring35

/-- Four possible residues. -/
inductive Color where
  | c0 | c1 | c2 | c3
  deriving DecidableEq, Repr

open Color

/-- Choose a residue outside two forbidden values. -/
def choose2 (a b : Color) : Color :=
  if c0 != a && c0 != b then c0
  else if c1 != a && c1 != b then c1
  else if c2 != a && c2 != b then c2
  else c3

/-- Choose a residue outside three forbidden values. -/
def choose3 (a b c : Color) : Color :=
  if c0 != a && c0 != b && c0 != c then c0
  else if c1 != a && c1 != b && c1 != c then c1
  else if c2 != a && c2 != b && c2 != c then c2
  else c3

theorem choose2_avoids (a b : Color) :
    choose2 a b != a ∧ choose2 a b != b := by
  cases a <;> cases b <;> decide

theorem choose3_avoids (a b c : Color) :
    choose3 a b c != a ∧ choose3 a b c != b ∧ choose3 a b c != c := by
  cases a <;> cases b <;> cases c <;> decide

/-- Each vertex has a three-element list, represented by its unique forbidden color.
    Endpoints are prescribed and consecutive path colors must differ. -/
def Good : List Color → List Color → Color → Color → Prop
  | [], [], _, _ => True
  | [b], [x], s, t => x != b ∧ x != s ∧ x != t
  | b :: c :: bs, x :: xs, s, t =>
      x != b ∧ x != s ∧ Good (c :: bs) xs x t
  | _, _, _, _ => False

/-- Greedy coloring of a path from left to right, reserving the final step
    to avoid both its predecessor and the prescribed right endpoint. -/
def colorPath : (bads : List Color) → Color → Color → List Color
  | [], _, _ => []
  | [b], s, t => [choose3 b s t]
  | b :: c :: bs, s, t =>
      let x := choose2 b s
      x :: colorPath (c :: bs) x t

/-- Every path with four colors and at most one forbidden color at each
    internal vertex is colorable between arbitrary prescribed endpoint colors.
    This is the generic even-parity relay-path lemma. -/
theorem colorPath_good (bads : List Color) (s t : Color) :
    Good bads (colorPath bads s t) s t := by
  induction bads generalizing s with
  | nil => simp [Good, colorPath]
  | cons b rest ih =>
      cases rest with
      | nil =>
          simp [Good, colorPath, choose3_avoids]
      | cons c bs =>
          simp only [colorPath, Good]
          constructor
          · exact (choose2_avoids b s).1
          constructor
          · exact (choose2_avoids b s).2
          · exact ih (choose2 b s)

/-- A proper path coloring from the greedy construction has one color per vertex. -/
theorem colorPath_length (bads : List Color) (s t : Color) :
    (colorPath bads s t).length = bads.length := by
  induction bads generalizing s with
  | nil => rfl
  | cons b rest ih =>
      cases rest with
      | nil => rfl
      | cons c bs => simp [colorPath, ih]

/-- In a constant two-color list, every proper path coloring is forced to alternate. -/
def Alternating : List Bool → Prop
  | [] => True
  | [_] => True
  | x :: y :: xs => x != y ∧ Alternating (y :: xs)

def alt : Nat → Bool → List Bool
  | 0, _ => []
  | n + 1, b => b :: alt n (!b)

theorem alt_add_two (n : Nat) (b : Bool) :
    alt (n + 2) b = b :: ((!b) :: alt n b) := by
  induction n with
  | zero => rfl
  | succ n ih => simp [alt]

theorem alternating_eq_alt (xs : List Bool) (h : Alternating xs) :
    ∃ b : Bool, xs = alt xs.length b := by
  induction xs with
  | nil => exact ⟨false, rfl⟩
  | cons x xs ih =>
      cases xs with
      | nil => exact ⟨x, rfl⟩
      | cons y ys =>
          simp [Alternating] at h
          rcases h with ⟨hxy, htail⟩
          have hy : y = !x := by cases x <;> cases y <;> simp_all
          obtain ⟨b, hb⟩ := ih htail
          have hb0 : y = b := by
            have hh := congrArg List.head? hb
            simpa [alt] using hh
          subst b
          have htail' : ys = alt ys.length x := by
            have hh := congrArg List.tail hb
            simpa [alt, hy] using hh
          refine ⟨x, ?_⟩
          have hlen : (x :: y :: ys).length = ys.length + 2 := by simp
          rw [hlen, alt_add_two, hy]
          exact congrArg (fun z : List Bool => x :: ((!x) :: z)) htail'

#print axioms RelayPathColoring35.colorPath_good
#print axioms RelayPathColoring35.alternating_eq_alt

end RelayPathColoring35
