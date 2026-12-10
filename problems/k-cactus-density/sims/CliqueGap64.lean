import Std

/-! Core-independent, finite combinatorial parts of the signed clique-gap
reduction. The asymptotic marked-sieve and degree-moment arguments are
in the accompanying manuscript, not claimed formalized here. -/
namespace CliqueGap64

universe u
variable {V : Type u}

inductive Reach (E : V → V → Prop) (s : V) : V → Prop where
  | refl : Reach E s s
  | step {v w : V} : Reach E s v → E v w → Reach E s w

-- A graph with no special-special edge and ordinary degree at most one
-- has only isolated edges, isolated vertices, and stars at special centers.
def UniqueNbr (E : V → V → Prop) (v : V) : Prop :=
  ∀ a b, E v a → E v b → a = b

theorem special_component (E : V → V → Prop) (special : V → Prop)
    (symm : ∀ a b, E a b → E b a)
    (noSS : ∀ a b, special a → special b → ¬ E a b)
    (ord : ∀ v, ¬ special v → UniqueNbr E v)
    {s w : V} (hs : special s) (hw : Reach E s w) :
    w = s ∨ E s w := by
  induction hw with
  | refl => exact Or.inl rfl
  | @step v w _ evw ih =>
    rcases ih with hv | hsv
    · subst v; exact Or.inr evw
    · have hnot : ¬ special v := fun hv => noSS s v hs hv hsv
      have h := ord v hnot s w (symm s v hsv) evw
      exact Or.inl h.symm

theorem ordinary_edge_component (E : V → V → Prop)
    (symm : ∀ a b, E a b → E b a)
    {s a w : V} (hs : UniqueNbr E s) (ha : UniqueNbr E a)
    (esa : E s a) (hw : Reach E s w) : w = s ∨ w = a := by
  induction hw with
  | refl => exact Or.inl rfl
  | @step v w _ evw ih =>
    rcases ih with hv | hv
    · subst v; exact Or.inr (hs w a evw esa)
    · subst v; exact Or.inl (ha w s evw (symm s a esa))

theorem ordinary_isolated_component (E : V → V → Prop)
    {s w : V} (hs : ∀ a, ¬ E s a) (hw : Reach E s w) : w = s := by
  induction hw with
  | refl => rfl
  | @step v w _ evw ih =>
    subst v; exact False.elim (hs w evw)

-- A length-three simple exterior path would have two nonordinary
-- internal vertices; their connecting edge is forbidden.
theorem no_three_edge_path (E : V → V → Prop) (special : V → Prop)
    (symm : ∀ a b, E a b → E b a)
    (noSS : ∀ a b, special a → special b → ¬ E a b)
    (ord : ∀ v, ¬ special v → UniqueNbr E v)
    {a b c d : V} (ab : E a b) (bc : E b c) (cd : E c d)
    (ac : a ≠ c) (bd : b ≠ d) : False := by
  classical
  have hb : special b := by
    apply Classical.byContradiction
    intro hb
    exact ac (ord b hb a c (symm a b ab) bc)
  have hc : special c := by
    apply Classical.byContradiction
    intro hc
    exact bd (ord c hc b d (symm b c bc) cd)
  exact noSS b c hb hc bc

-- If the signed maximum across a surviving core/outside pair is k,
-- a vertex of signed exterior degree k has no nonneighbor of positive
-- signed exterior degree on the other side.  This is the exact step
-- eliminating signed degree two in the many-pendant regime.
theorem saturated_side_neighbors (J : V → V → Prop)
    (Core : V → Prop) (d : V → Int) (k : Int)
    (bound : ∀ v w, Core v → ¬ Core w → ¬ J v w → d v + d w ≤ k)
    {v w : V} (hv : Core v) (hw : ¬ Core w) (hdv : d v = k)
    (hdw : 0 < d w) : J v w := by
  classical
  apply Classical.byContradiction
  intro h
  have hb := bound v w hv hw h
  omega

theorem saturated_other_side_neighbors (J : V → V → Prop)
    (Core : V → Prop) (d : V → Int) (k : Int)
    (bound : ∀ v w, Core v → ¬ Core w → ¬ J v w → d v + d w ≤ k)
    {v w : V} (hv : Core v) (hw : ¬ Core w) (hdv : 0 < d v)
    (hdw : d w = k) : J v w := by
  classical
  apply Classical.byContradiction
  intro h
  have hb := bound v w hv hw h
  omega

-- Degree one on ordinary vertices plus degree two at at most two
-- specials bounds the total exterior stubs in the k=1 saturation case.
theorem small_exterior_obstruction (a b o s : Nat)
    (hLarge : 7 ≤ a+b) (hOrd : o ≤ 2) (hSpecial : s ≤ 4)
    (hStubs : a+2*b ≤ o+s) : False := by omega

-- Each special outside center has one of six core/outside leaf counts;
-- a special core center has one of three allowed counts.
def opts : List (Nat × Nat) :=
  ((List.range 3).flatMap fun i => (List.range 3).map fun j => (i,j)).filter
    (fun p => p.1 + p.2 ≤ 2)
def coreOpts : List (Nat × Nat) := opts.filter fun p => p.1 == 0

theorem six_options : opts = [(0,0),(0,1),(0,2),(1,0),(1,1),(2,0)] := by decide

theorem three_core_options : coreOpts = [(0,0),(0,1),(0,2)] := by decide

theorem template_count : opts.length * opts.length + coreOpts.length * opts.length = 54 := by decide

-- Adjacent candidate budget identity: one new negative and one positive
-- feature.  The indicator term is a negative joint occurrence after the
-- first-order terms cancel under a feature swap.
theorem signed_swap_identity (N P A B C : Int)
    (heq : A = B) (hC : 0 < C) (h : P = N + A - B - C) : P < N := by omega

#print axioms special_component
#print axioms ordinary_edge_component
#print axioms ordinary_isolated_component
#print axioms no_three_edge_path
#print axioms saturated_side_neighbors
#print axioms saturated_other_side_neighbors
#print axioms small_exterior_obstruction
#print axioms six_options
#print axioms three_core_options
#print axioms template_count
#print axioms signed_swap_identity
end CliqueGap64
