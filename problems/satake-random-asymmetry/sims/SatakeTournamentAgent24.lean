import Std

namespace SatakeTournamentAgent24

-- A block is three directed arc bits. For a fixed exterior vertex they
-- are the three directions from the moved vertices to it; for the
-- internal triangle they are directions along the cyclic ordering.
structure Block where
  a : Bool
  b : Bool
  c : Bool
  deriving DecidableEq, Repr

def constant (p : Block) : Prop := p.a = p.b ∧ p.b = p.c
instance (p : Block) : Decidable (constant p) := inferInstanceAs (Decidable (p.a = p.b ∧ p.b = p.c))

def bitDist (a b : Bool) : Nat := if a = b then 0 else 1

def blockDist (p q : Block) : Nat := bitDist p.a q.a + bitDist p.b q.b + bitDist p.c q.c

def mixed (p : Block) : Nat := if constant p then 0 else 1

def major (p : Block) : Bool := (p.a && p.b) || (p.a && p.c) || (p.b && p.c)
def fixBlock (p : Block) : Block := ⟨major p, major p, major p⟩

theorem fixBlock_constant (p : Block) : constant (fixBlock p) := by
  simp [constant, fixBlock]

theorem fixBlock_cost (p : Block) : blockDist p (fixBlock p) = mixed p := by
  rcases p with ⟨a,b,c⟩
  cases a <;> cases b <;> cases c <;> decide

theorem block_lower (p q : Block) (h : constant q) : mixed p ≤ blockDist p q := by
  rcases p with ⟨a,b,c⟩
  rcases q with ⟨d,e,f⟩
  revert h
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide

def totalMixed : List Block → Nat
  | [] => 0
  | p :: ps => mixed p + totalMixed ps

def totalDist : List Block → List Block → Nat
  | [], _ => 0
  | _, [] => 0
  | p::ps, q::qs => blockDist p q + totalDist ps qs

def invariant : List Block → Prop
  | [] => True
  | p::ps => constant p ∧ invariant ps

theorem total_lower (ps qs : List Block) (hLen : ps.length = qs.length) (hInv : invariant qs) :
    totalMixed ps ≤ totalDist ps qs := by
  induction ps generalizing qs with
  | nil => simp [totalMixed, totalDist]
  | cons p ps ih =>
    cases qs with
    | nil => simp at hLen
    | cons q qs =>
      have hq : constant q ∧ invariant qs := hInv
      have hl : ps.length = qs.length := by simpa using hLen
      exact Nat.add_le_add (block_lower p q hq.1) (ih qs hl hq.2)

theorem best_invariant (ps : List Block) : invariant (ps.map fixBlock) := by
  induction ps with
  | nil => trivial
  | cons p ps ih => exact ⟨fixBlock_constant p, ih⟩

theorem best_cost (ps : List Block) : totalDist ps (ps.map fixBlock) = totalMixed ps := by
  induction ps with
  | nil => rfl
  | cons p ps ih => simp [totalDist, totalMixed, fixBlock_cost, ih]

-- Exact minimum over all invariant arc assignments, with no restriction
-- on the number of exterior vertices. The internal triangle is included
-- as an additional Block, using its cyclically directed bits.
theorem exact_local_minimum (ps : List Block) :
    (∃ qs : List Block, qs.length = ps.length ∧ invariant qs ∧ totalDist ps qs = totalMixed ps) ∧
    (∀ qs : List Block, qs.length = ps.length → invariant qs → totalMixed ps ≤ totalDist ps qs) := by
  constructor
  · exact ⟨ps.map fixBlock, by simp, best_invariant ps, best_cost ps⟩
  · intro qs hlen hi
    exact total_lower ps qs hlen.symm hi

def homogeneous (p : Block) : Nat := if constant p then 1 else 0

def totalHomogeneous : List Block → Nat
  | [] => 0
  | p :: ps => homogeneous p + totalHomogeneous ps

theorem homogeneous_mixed (p : Block) : homogeneous p + mixed p = 1 := by
  by_cases h : constant p <;> simp [homogeneous, mixed, h]

theorem total_complement (ps : List Block) : totalHomogeneous ps + totalMixed ps = ps.length := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    have hb := homogeneous_mixed p
    simp only [totalHomogeneous, totalMixed, List.length_cons]
    omega

theorem exact_three_cycle_formula (inside : Block) (outside : List Block) :
    totalMixed (inside :: outside) = outside.length - totalHomogeneous outside + mixed inside := by
  have h := total_complement outside
  simp only [totalMixed]
  omega

-- Sign representation of the centered homogeneous indicator. Multiplying
-- by four avoids rational division and matches the exact identity used in
-- the tournament rate proof.
def sign (b : Bool) : Int := if b then 1 else -1

theorem pair_product_identity (p : Block) :
    4 * (homogeneous p : Int) =
      1 + sign p.a * sign p.b + sign p.a * sign p.c + sign p.b * sign p.c := by
  rcases p with ⟨a,b,c⟩
  cases a <;> cases b <;> cases c <;> decide

-- Internal pair-product contribution H is -3 for cyclic and +1 for
-- transitive triples. Signs x,y,z are the three cyclically oriented arcs.
theorem internal_pair_sum (p : Block) :
    -(sign p.a * sign p.b + sign p.a * sign p.c + sign p.b * sign p.c) =
      (if constant p then -3 else 1 : Int) := by
  rcases p with ⟨a,b,c⟩
  cases a <;> cases b <;> cases c <;> decide

-- Reversing an unordered pair requires both ordered pairs in an
-- inverse-closed toggle set. Count a reversal list and its two directions.
def orderedToggleCount (reversals : List α) : Nat :=
  (reversals.flatMap fun e => [(e, false), (e, true)]).length

theorem ordered_is_twice (reversals : List α) : orderedToggleCount reversals = 2 * reversals.length := by
  induction reversals with
  | nil => rfl
  | cons p ps ih =>
    simp [orderedToggleCount] at ih ⊢
    omega

#print axioms exact_local_minimum
#print axioms exact_three_cycle_formula
#print axioms pair_product_identity
#print axioms internal_pair_sum
#print axioms ordered_is_twice

def sq (x : Rat) : Rat := x*x

theorem sq_nonnegative (x : Rat) : 0 ≤ sq x := by
  unfold sq
  by_cases hx : 0 ≤ x
  · exact Rat.mul_nonneg hx hx
  · have hn : 0 ≤ -x := by grind
    have h := Rat.mul_nonneg hn hn
    have e : (-x)*(-x)=x*x := by grind
    rw [e] at h
    exact h

theorem triangle_rate (a b c : Rat) (h : 3 ≤ a+b+c) : 3 ≤ sq a+sq b+sq c := by
  have ha := sq_nonnegative (a-1)
  have hb := sq_nonnegative (b-1)
  have hc := sq_nonnegative (c-1)
  have ident : sq a+sq b+sq c = sq (a-1)+sq (b-1)+sq (c-1)+2*(a+b+c)-3 := by unfold sq; grind
  grind

theorem shared_pair_rate (u a b c d : Rat) (h₁ : 3 ≤ u+a+b) (h₂ : 3 ≤ u+c+d) :
    9/2 ≤ sq u + sq a + sq b + sq c + sq d := by
  have h0 := sq_nonnegative (u-3/2)
  have h1 := sq_nonnegative (a-3/4)
  have h2 := sq_nonnegative (b-3/4)
  have h3 := sq_nonnegative (c-3/4)
  have h4 := sq_nonnegative (d-3/4)
  have ident : sq u + sq a + sq b + sq c + sq d =
      sq (u-3/2) + sq (a-3/4) + sq (b-3/4) + sq (c-3/4) + sq (d-3/4) +
      (3/2)*(2*u+a+b+c+d) - 9/2 := by unfold sq; grind
  grind

theorem one_new_vertex_rate (u a b : Rat) (hc : u ≤ 3/2) (h : 3 ≤ u+a+b) :
    9/8 ≤ sq a+sq b := by
  have h1 := sq_nonnegative (a-3/4)
  have h2 := sq_nonnegative (b-3/4)
  have ident : sq a + sq b = sq (a-3/4)+sq (b-3/4)+(3/2)*(a+b)-9/8 := by unfold sq; grind
  grind

#print axioms triangle_rate
#print axioms shared_pair_rate
#print axioms one_new_vertex_rate


namespace Literal
abbrev V (n : Nat) := Sum (Fin 3) (Fin n)
structure Tournament (n : Nat) where
  edge : V n → V n → Bool
  loopless : ∀ i, edge i i = false
  opp : ∀ i j, i ≠ j → edge j i = !edge i j

def rot3 (i : Fin 3) : Fin 3 := if i = 0 then 1 else if i = 1 then 2 else 0
def rotate : V n → V n
  | .inl i => .inl (rot3 i)
  | .inr j => .inr j

theorem fin3_cases (i : Fin 3) : i = 0 ∨ i = 1 ∨ i = 2 := by
  have h : i.val = 0 ∨ i.val = 1 ∨ i.val = 2 := by omega
  rcases h with h | h | h
  · exact Or.inl (Fin.ext h)
  · exact Or.inr (Or.inl (Fin.ext h))
  · exact Or.inr (Or.inr (Fin.ext h))

@[simp] theorem rot_zero : rot3 0 = 1 := rfl
@[simp] theorem rot_one : rot3 1 = 2 := rfl
@[simp] theorem rot_two : rot3 2 = 0 := rfl

def cycleInvariant (T : Tournament n) : Prop :=
  ∀ i j, T.edge (rotate i) (rotate j) = T.edge i j

def blockInvariant (T : Tournament n) : Prop :=
  (T.edge (.inl 0) (.inl 1) = T.edge (.inl 1) (.inl 2) ∧
   T.edge (.inl 1) (.inl 2) = T.edge (.inl 2) (.inl 0)) ∧
  (∀ w : Fin n, T.edge (.inl 0) (.inr w) = T.edge (.inl 1) (.inr w) ∧
    T.edge (.inl 1) (.inr w) = T.edge (.inl 2) (.inr w))

theorem cycle_to_block (T : Tournament n) (h : cycleInvariant T) : blockInvariant T := by
  constructor
  · constructor
    · exact (h (.inl 0) (.inl 1)).symm
    · exact (h (.inl 1) (.inl 2)).symm
  · intro w
    exact ⟨(h (.inl 0) (.inr w)).symm, (h (.inl 1) (.inr w)).symm⟩

theorem block_to_cycle (T : Tournament n) (h : blockInvariant T) : cycleInvariant T := by
  rcases h with ⟨⟨h01,h12⟩,hExt⟩
  have b01 := T.opp (.inl 0) (.inl 1) (by simp)
  have b12 := T.opp (.inl 1) (.inl 2) (by simp)
  have b20 := T.opp (.inl 2) (.inl 0) (by simp)
  intro i j
  cases i with
  | inl i =>
    cases j with
    | inl j =>
      rcases fin3_cases i with hi|hi|hi <;> rcases fin3_cases j with hj|hj|hj <;> subst i <;> subst j <;> simp only [rotate,rot_zero,rot_one,rot_two]
      all_goals first | rw [T.loopless,T.loopless] | grind
    | inr w =>
      have hw := hExt w
      rcases fin3_cases i with hi|hi|hi <;> subst i <;> simp only [rotate,rot_zero,rot_one,rot_two] <;> grind
  | inr w =>
    cases j with
    | inl j =>
      have hw := hExt w
      have b0 := T.opp (.inl 0) (.inr w) (by simp)
      have b1 := T.opp (.inl 1) (.inr w) (by simp)
      have b2 := T.opp (.inl 2) (.inr w) (by simp)
      rcases fin3_cases j with hj|hj|hj <;> subst j <;> simp only [rotate,rot_zero,rot_one,rot_two] <;> grind
    | inr v => rfl

theorem cycle_iff_block (T : Tournament n) : cycleInvariant T ↔ blockInvariant T :=
  ⟨cycle_to_block T,block_to_cycle T⟩

-- Rotation is actually a permutation, and nonidentity.
theorem rotate_three (i : V n) : rotate (rotate (rotate i)) = i := by
  cases i with
  | inl i => rcases fin3_cases i with hi|hi|hi <;> subst i <;> rfl
  | inr i => rfl

theorem rotate_injective {i j : V n} (h : rotate i = rotate j) : i = j := by
  have h' := congrArg (fun x => rotate (rotate x)) h
  simpa only [rotate_three] using h'

theorem rotate_nonidentity : rotate (.inl 0 : V n) ≠ .inl 0 := by simp [rotate]

#print axioms cycle_iff_block
#print axioms rotate_injective
#print axioms rotate_nonidentity


def inside (T : Tournament n) : Block :=
  ⟨T.edge (.inl 0) (.inl 1), T.edge (.inl 1) (.inl 2), T.edge (.inl 2) (.inl 0)⟩

def exterior (T : Tournament n) (w : Fin n) : Block :=
  ⟨T.edge (.inl 0) (.inr w), T.edge (.inl 1) (.inr w), T.edge (.inl 2) (.inr w)⟩

def blocks (T : Tournament n) : List Block :=
  inside T :: (List.finRange n).map (exterior T)

theorem invariant_iff_mem (ps : List Block) : invariant ps ↔ ∀ p ∈ ps, constant p := by
  induction ps with
  | nil => simp [invariant]
  | cons p ps ih => simp [invariant, ih]

theorem blocks_invariant (T : Tournament n) : invariant (blocks T) ↔ cycleInvariant T := by
  rw [cycle_iff_block, invariant_iff_mem]
  simp [blocks, blockInvariant, inside, exterior, constant]

def normalizedEdge (T : Tournament n) : V n → V n → Bool
  | .inl i, .inl j => if i = j then false else if rot3 i = j then major (inside T) else !(major (inside T))
  | .inl _, .inr w => major (exterior T w)
  | .inr w, .inl _ => !(major (exterior T w))
  | .inr w, .inr v => T.edge (.inr w) (.inr v)

def normalize (T : Tournament n) : Tournament n where
  edge := normalizedEdge T
  loopless := by
    intro i
    cases i with
    | inl i => simp [normalizedEdge]
    | inr i => exact T.loopless (.inr i)
  opp := by
    intro i j h
    cases i with
    | inl i =>
      cases j with
      | inl j =>
        rcases fin3_cases i with hi|hi|hi <;> rcases fin3_cases j with hj|hj|hj <;> subst i <;> subst j <;> simp_all [normalizedEdge]
      | inr w => rfl
    | inr w =>
      cases j with
      | inl i => simp [normalizedEdge]
      | inr v => exact T.opp (.inr w) (.inr v) h

theorem norm_inside (T : Tournament n) : inside (normalize T) = fixBlock (inside T) := by
  simp [inside, normalize, normalizedEdge, fixBlock]

theorem norm_exterior (T : Tournament n) (w : Fin n) : exterior (normalize T) w = fixBlock (exterior T w) := rfl

theorem norm_blocks (T : Tournament n) : blocks (normalize T) = (blocks T).map fixBlock := by
  simp only [blocks, List.map_cons, norm_inside, List.map_map]
  congr 1

theorem norm_invariant (T : Tournament n) : cycleInvariant (normalize T) := by
  rw [← blocks_invariant, norm_blocks]
  exact best_invariant (blocks T)

-- All unordered fixed-fixed pairs are represented once, with i<j.
def fixedRowDist (T U : Tournament n) (i : Fin n) : List (Fin n) → Nat
  | [] => 0
  | j::js => (if i < j then bitDist (T.edge (.inr i) (.inr j)) (U.edge (.inr i) (.inr j)) else 0) + fixedRowDist T U i js

def fixedDistList (T U : Tournament n) : List (Fin n) → Nat
  | [] => 0
  | i::is => fixedRowDist T U i (List.finRange n) + fixedDistList T U is

def reversalDist (T U : Tournament n) : Nat :=
  totalDist (blocks T) (blocks U) + fixedDistList T U (List.finRange n)

theorem norm_fixed_row (T : Tournament n) (i : Fin n) (js : List (Fin n)) :
    fixedRowDist T (normalize T) i js = 0 := by
  induction js with
  | nil => rfl
  | cons j js ih => rw [fixedRowDist, ih]; simp [normalize, normalizedEdge, bitDist]

theorem norm_fixed (T : Tournament n) (is : List (Fin n)) : fixedDistList T (normalize T) is = 0 := by
  induction is with
  | nil => rfl
  | cons i is ih => simp [fixedDistList, norm_fixed_row, ih]

theorem norm_distance (T : Tournament n) : reversalDist T (normalize T) = totalMixed (blocks T) := by
  simp [reversalDist, norm_blocks, best_cost, norm_fixed]

theorem any_invariant_distance (T U : Tournament n) (h : cycleInvariant U) : totalMixed (blocks T) ≤ reversalDist T U := by
  have hl : (blocks T).length = (blocks U).length := by simp [blocks]
  have hi : invariant (blocks U) := (blocks_invariant U).2 h
  have hb := total_lower (blocks T) (blocks U) hl hi
  unfold reversalDist
  omega

-- Literal theorem for loopless, antisymmetric Boolean tournaments on
-- Fin 3 + Fin n. Distance counts each unordered reversed arc exactly
-- once: one block for the internal triangle, n blocks for moved/fixed
-- pairs, and the fixed/fixed upper triangle. The 3-cycle fixes Fin n.
theorem literal_exact_three_cycle (T : Tournament n) :
    (∃ U : Tournament n, cycleInvariant U ∧ reversalDist T U =
      n - totalHomogeneous ((List.finRange n).map (exterior T)) + mixed (inside T)) ∧
    (∀ U : Tournament n, cycleInvariant U →
      n - totalHomogeneous ((List.finRange n).map (exterior T)) + mixed (inside T) ≤ reversalDist T U) := by
  have he : totalMixed (blocks T) = n - totalHomogeneous ((List.finRange n).map (exterior T)) + mixed (inside T) := by
    simpa [blocks] using exact_three_cycle_formula (inside T) ((List.finRange n).map (exterior T))
  constructor
  · exact ⟨normalize T, norm_invariant T, (norm_distance T).trans he⟩
  · intro U h
    rw [← he]
    exact any_invariant_distance T U h

#print axioms literal_exact_three_cycle
end Literal
end SatakeTournamentAgent24
