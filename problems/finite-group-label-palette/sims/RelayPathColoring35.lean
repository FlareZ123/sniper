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


/-- A relation with at most one forbidden intermediate color. -/
def avoidsOption (forbidden : Option Color) (c : Color) : Prop :=
  match forbidden with
  | none => True
  | some x => c != x

/-- The unique intermediate color forbidden by a constant two-color path
    when its left endpoint is fixed. `odd = true` means an odd number
    of internal vertices; otherwise the number is even. -/
def pathForbidden (odd : Bool) (a b endpoint : Color) : Option Color :=
  if odd then
    if endpoint == a then some b else if endpoint == b then some a else none
  else
    if endpoint == a then some a else if endpoint == b then some b else none

def pathAllows (odd : Bool) (a b endpoint middle : Color) : Prop :=
  avoidsOption (pathForbidden odd a b endpoint) middle


def pathRelation (odd : Bool) (a b s t : Color) : Prop :=
  if odd then
    ¬ ((s = a ∧ t = b) ∨ (s = b ∧ t = a))
  else
    ¬ (s = t ∧ (s = a ∨ s = b))

theorem pathRelation_symm (odd : Bool) (a b s t : Color) :
    pathRelation odd a b s t ↔ pathRelation odd a b t s := by
  cases odd <;> simp [pathRelation, eq_comm, and_comm, or_comm]

theorem pathRelation_iff_pathAllows (odd : Bool) (a b s t : Color)
    (hab : a != b) : pathRelation odd a b s t ↔ pathAllows odd a b s t := by
  cases odd <;> cases a <;> cases b <;> cases s <;> cases t <;>
    simp_all [pathRelation, pathAllows, pathForbidden, avoidsOption]

theorem choose_avoids_two_optional_holes (a b : Option Color) :
    ∃ c : Color, avoidsOption a c ∧ avoidsOption b c := by
  cases a with
  | none =>
      cases b with
      | none => exact ⟨c0, trivial, trivial⟩
      | some y => exact ⟨choose2 c0 y, by trivial, (choose2_avoids c0 y).2⟩
  | some x =>
      cases b with
      | none => exact ⟨choose2 x c0, (choose2_avoids x c0).1, by trivial⟩
      | some y => exact ⟨choose2 x y, (choose2_avoids x y).1, (choose2_avoids x y).2⟩

/-- Any two nonfull constant-two-list path factors have a full series
    composition: each factor forbids at most one middle residue, so two
    optional holes cannot exhaust four residues. -/

/-- The two complementary residue pairs available to constant odd-path lists. -/
def bundleHole (odd has01 has11 : Bool) (s : Color) : Option Color :=
  if s == c1 || s == c2 then
    if has01 then pathForbidden odd c1 c2 s else none
  else
    if has11 then pathForbidden odd c3 c0 s else none

def bundleRelation (odd has01 has11 : Bool) (s t : Color) : Prop :=
  (if has01 then pathRelation odd c1 c2 s t else True) ∧
  (if has11 then pathRelation odd c3 c0 s t else True)

theorem bundleRelation_iff (odd has01 has11 : Bool) (s t : Color) :
    bundleRelation odd has01 has11 s t ↔ avoidsOption (bundleHole odd has01 has11 s) t := by
  cases odd <;> cases has01 <;> cases has11 <;> cases s <;> cases t <;>
    simp [bundleRelation, bundleHole, pathRelation, pathForbidden, avoidsOption]

theorem bundleRelation_symm (odd has01 has11 : Bool) (s t : Color) :
    bundleRelation odd has01 has11 s t ↔ bundleRelation odd has01 has11 t s := by
  cases has01 <;> cases has11 <;>
    simp [bundleRelation, pathRelation_symm]

/-- Parallel bundles of constant-pattern paths with one common parity key
    retain at most one forbidden middle color per fixed endpoint. Two such
    bundles therefore compose in series to a full relation. -/
theorem two_parallel_bundles_series_full
    (odd₁ odd₂ has01 has11 has02 has12 : Bool) (s t : Color) :
    ∃ middle : Color,
      bundleRelation odd₁ has01 has11 s middle ∧
      bundleRelation odd₂ has02 has12 middle t := by
  obtain ⟨middle, hleft, hright⟩ :=
    choose_avoids_two_optional_holes
      (bundleHole odd₁ has01 has11 s) (bundleHole odd₂ has02 has12 t)
  refine ⟨middle, ?_, ?_⟩
  · exact (bundleRelation_iff odd₁ has01 has11 s middle).2 hleft
  · rw [bundleRelation_symm odd₂ has02 has12 middle t]
    exact (bundleRelation_iff odd₂ has02 has12 t middle).2 hright


/-- A binary relation has one row hole if each fixed left endpoint excludes
    at most one right-endpoint color. -/
def OneHoleRows (R : Color → Color → Prop) : Prop :=
  ∀ s, ∃ h : Option Color, ∀ t, R s t ↔ avoidsOption h t

/-- A binary relation has one column hole if each fixed right endpoint excludes
    at most one left-endpoint color. -/
def OneHoleCols (R : Color → Color → Prop) : Prop :=
  ∀ t, ∃ h : Option Color, ∀ s, R s t ↔ avoidsOption h s

/-- Any two four-color relations with one hole per row/column compose to a
    full relation in series. -/
theorem series_full_of_one_hole
    (R S : Color → Color → Prop)
    (hR : OneHoleRows R) (hS : OneHoleCols S) :
    ∀ s t, ∃ middle : Color, R s middle ∧ S middle t := by
  intro s t
  obtain ⟨h1, hh1⟩ := hR s
  obtain ⟨h2, hh2⟩ := hS t
  obtain ⟨middle, hm1, hm2⟩ := choose_avoids_two_optional_holes h1 h2
  exact ⟨middle, (hh1 middle).2 hm1, (hh2 middle).2 hm2⟩


/-- Three optional holes can always be avoided among four residues. -/
theorem choose_avoids_three_optional_holes (a b c : Option Color) :
    ∃ x : Color, avoidsOption a x ∧ avoidsOption b x ∧ avoidsOption c x := by
  let x := choose3 (a.getD c0) (b.getD c0) (c.getD c0)
  refine ⟨x, ?_, ?_, ?_⟩ <;>
    cases a <;> cases b <;> cases c <;>
    simp [avoidsOption, x, choose3_avoids]

def TwoHoleRows (R : Color → Color → Prop) : Prop :=
  ∀ s, ∃ a b : Option Color, ∀ t,
    R s t ↔ avoidsOption a t ∧ avoidsOption b t

theorem series_full_of_two_holes
    (R S : Color → Color → Prop)
    (hR : TwoHoleRows R) (hS : OneHoleCols S) :
    ∀ s t, ∃ middle : Color, R s middle ∧ S middle t := by
  intro s t
  obtain ⟨a, b, hhR⟩ := hR s
  obtain ⟨c, hhS⟩ := hS t
  obtain ⟨middle, h1, h2, h3⟩ := choose_avoids_three_optional_holes a b c
  exact ⟨middle, (hhR middle).2 ⟨h1, h2⟩, (hhS middle).2 h3⟩


theorem two_nonfull_paths_series_full
    (odd₁ odd₂ : Bool) (a b c d s t : Color) :
    ∃ middle : Color,
      pathAllows odd₁ a b s middle ∧ pathAllows odd₂ c d t middle := by
  exact choose_avoids_two_optional_holes
    (pathForbidden odd₁ a b s) (pathForbidden odd₂ c d t)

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

theorem two_nonfull_path_relations_series_full
    (odd₁ odd₂ : Bool) (a b c d s t : Color)
    (hab : a != b) (hcd : c != d) :
    ∃ middle : Color,
      pathRelation odd₁ a b s middle ∧ pathRelation odd₂ c d middle t := by
  obtain ⟨middle, hleft, hright⟩ :=
    choose_avoids_two_optional_holes
      (pathForbidden odd₁ a b s) (pathForbidden odd₂ c d t)
  refine ⟨middle, ?_, ?_⟩
  · exact (pathRelation_iff_pathAllows odd₁ a b s middle hab).2 hleft
  · rw [pathRelation_symm odd₂ c d middle t]
    exact (pathRelation_iff_pathAllows odd₂ c d t middle hcd).2 hright

#print axioms RelayPathColoring35.colorPath_good
#print axioms RelayPathColoring35.alternating_eq_alt
#print axioms RelayPathColoring35.series_full_of_one_hole
#print axioms RelayPathColoring35.series_full_of_two_holes
#print axioms RelayPathColoring35.two_nonfull_paths_series_full
#print axioms RelayPathColoring35.two_nonfull_path_relations_series_full
#print axioms RelayPathColoring35.two_parallel_bundles_series_full


/-- The path-generated S/P subalgebra has only full relations or one-hole
    parallel bundles with a common parity key. -/
inductive PathSPState where
  | full
  | bundle (odd has01 has11 : Bool)
  deriving Repr, DecidableEq

open PathSPState

def stateRelation : PathSPState → Color → Color → Prop
  | full, _, _ => True
  | bundle odd has01 has11, s, t => bundleRelation odd has01 has11 s t

def parallelState : PathSPState → PathSPState → Option PathSPState
  | full, y => some y
  | x, full => some x
  | bundle odd h0 h1, bundle odd' k0 k1 =>
      if odd == odd' then some (bundle odd (h0 || k0) (h1 || k1)) else none

def seriesRelation (x y : PathSPState) (s t : Color) : Prop :=
  ∃ middle : Color, stateRelation x s middle ∧ stateRelation y middle t

theorem parallelState_correct (x y z : PathSPState) (h : parallelState x y = some z)
    (s t : Color) :
    stateRelation z s t ↔ stateRelation x s t ∧ stateRelation y s t := by
  cases x <;> cases y <;> simp [parallelState] at h <;>
    subst z <;> simp [stateRelation, bundleRelation, h]

theorem bundle_nonempty (odd has01 has11 : Bool) (s : Color) :
    ∃ t : Color, bundleRelation odd has01 has11 s t := by
  obtain ⟨t, h, _⟩ := choose_avoids_two_optional_holes
    (bundleHole odd has01 has11 s) none
  exact ⟨t, (bundleRelation_iff odd has01 has11 s t).2 h⟩

/-- Every series composition of two path-generated S/P states is full. -/
theorem seriesRelation_full (x y : PathSPState) (s t : Color) :
    seriesRelation x y s t := by
  cases x with
  | full =>
      cases y with
      | full => exact ⟨c0, trivial, trivial⟩
      | bundle odd h0 h1 =>
          obtain ⟨u, hu⟩ := bundle_nonempty odd h0 h1 t
          exact ⟨u, trivial, (bundleRelation_symm odd h0 h1 u t).2 hu⟩
  | bundle odd1 h01 h11 =>
      cases y with
      | full =>
          obtain ⟨u, hu⟩ := bundle_nonempty odd1 h01 h11 s
          exact ⟨u, hu, trivial⟩
      | bundle odd2 h02 h12 =>
          obtain ⟨u, hu⟩ := two_parallel_bundles_series_full
            odd1 odd2 h01 h11 h02 h12 s t
          exact ⟨u, hu.1, hu.2⟩

#print axioms RelayPathColoring35.seriesRelation_full

end RelayPathColoring35
