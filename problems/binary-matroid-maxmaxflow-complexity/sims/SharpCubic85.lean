import Std

namespace SharpCubic85

abbrev Bits := Fin 9 → Bool
abbrev Quad := Fin 4 → Bool
abbrev Port := Nat × Fin 3
abbrev Edge := Port × Port

-- A positive edge wants equal bits; a negative one wants unequal bits.
def pos (a b : Bool) : Nat := if a == b then 0 else 1
def neg (a b : Bool) : Nat := if a == b then 1 else 0

def majority (a b c : Bool) : Bool := (a && b) || (a && c) || (b && c)
def rounded (x : Nat → Bits) (v : Nat) : Bool := majority (x v 0) (x v 1) (x v 2)
def portBit (x : Nat → Bits) (p : Port) : Bool := x p.1 ⟨p.2.val, by omega⟩
def penalty (x : Nat → Bits) (p : Port) : Nat := pos (portBit x p) (rounded x p.1)

def cycleCost (g : Bits) : Nat :=
  pos (g 0) (g 1) + pos (g 1) (g 2) + pos (g 2) (g 3) +
  pos (g 3) (g 4) + pos (g 4) (g 5) + pos (g 5) (g 6) +
  pos (g 6) (g 7) + pos (g 7) (g 8) + pos (g 8) (g 0)

structure Link where
  u : Nat
  v : Nat
  u0 : Fin 9
  u1 : Fin 9
  v0 : Fin 9
  v1 : Fin 9

-- Cyclic order a,b,c,d; exactly the b--c edge is negative.
def neutralInternal (a b c d : Bool) : Nat := pos a b + neg b c + pos c d + pos d a

def gadgetCost (x : Nat → Bits) (e : Link) (z : Quad) : Nat :=
  neutralInternal (z 0) (z 1) (z 2) (z 3) +
  pos (x e.u e.u0) (z 0) + pos (x e.u e.u1) (z 1) +
  pos (x e.v e.v0) (z 2) + pos (x e.v e.v1) (z 3)

def constantGroups (y : Nat → Bool) : Nat → Bits := fun v _ => y v

def constantGadgets (y : Nat → Bool) (e : Link) : Quad :=
  fun j => if j.val < 2 then y e.u else y e.v

def inputCost (x : Nat → Bits) (E : List Edge) : Nat :=
  (E.map fun e => neg (portBit x e.1) (portBit x e.2)).sum

def uniformCost (y : Nat → Bool) (E : List Edge) : Nat :=
  (E.map fun e => neg (y e.1.1) (y e.2.1)).sum

def ends : List Edge → List Port
  | [] => []
  | e :: E => e.1 :: e.2 :: ends E

def ports : List Nat → List Port
  | [] => []
  | v :: V => (v, 0) :: (v, 1) :: (v, 2) :: ports V

def penaltySum (x : Nat → Bits) (P : List Port) : Nat := (P.map (penalty x)).sum

def groupCost (x : Nat → Bits) (V : List Nat) : Nat := (V.map fun v => cycleCost (x v)).sum

def scaffoldCost (x : Nat → Bits) (z : Link → Quad) (S : List Link) : Nat :=
  (S.map fun e => gadgetCost x e (z e)).sum

def markedEnergy (V : List Nat) (E : List Edge) (S : List Link)
    (x : Nat → Bits) (z : Link → Quad) : Nat :=
  1 + groupCost x V + inputCost x E + scaffoldCost x z S

-- The single odd cycle forces at least one violation, even for completely
-- arbitrary attachment and internal bits. This is not a finite graph census.
theorem neutral_lower (a b c d : Bool) : 1 ≤ neutralInternal a b c d := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem neutral_equal_pairs (a b : Bool) : neutralInternal a a b b = 1 := by
  cases a <;> cases b <;> decide

theorem gadget_lower (x : Nat → Bits) (e : Link) (z : Quad) : 1 ≤ gadgetCost x e z := by
  unfold gadgetCost
  have h := neutral_lower (z 0) (z 1) (z 2) (z 3)
  omega

theorem gadget_exact (y : Nat → Bool) (e : Link) :
    gadgetCost (constantGroups y) e (constantGadgets y e) = 1 := by
  change neutralInternal (y e.u) (y e.u) (y e.v) (y e.v) +
    pos (y e.u) (y e.u) + pos (y e.u) (y e.u) +
    pos (y e.v) (y e.v) + pos (y e.v) (y e.v) = 1
  simp [neutral_equal_pairs, pos]

-- Rounding three real input ports to their majority costs no more than
-- the first two consecutive equality edges of the nine-cycle.
theorem majority_charge (a b c : Bool) :
    pos a (majority a b c) + pos b (majority a b c) + pos c (majority a b c)
      ≤ pos a b + pos b c := by
  cases a <;> cases b <;> cases c <;> decide

theorem group_charge (x : Nat → Bits) (v : Nat) :
    penalty x (v,0) + penalty x (v,1) + penalty x (v,2) ≤ cycleCost (x v) := by
  have h := majority_charge (x v 0) (x v 1) (x v 2)
  simp [penalty, portBit, rounded, cycleCost] at *
  omega

theorem edge_charge (a b a' b' : Bool) : neg a' b' ≤ neg a b + pos a a' + pos b b' := by
  cases a <;> cases b <;> cases a' <;> cases b' <;> decide

theorem total_edge_charge (x : Nat → Bits) (E : List Edge) :
    uniformCost (rounded x) E ≤ inputCost x E + penaltySum x (ends E) := by
  induction E with
  | nil => simp [uniformCost, inputCost, penaltySum, ends]
  | cons e E ih =>
    have h := edge_charge (portBit x e.1) (portBit x e.2) (rounded x e.1.1) (rounded x e.2.1)
    simp [uniformCost, inputCost, penaltySum, ends, penalty] at *
    omega

theorem total_group_charge (x : Nat → Bits) (V : List Nat) :
    penaltySum x (ports V) ≤ groupCost x V := by
  induction V with
  | nil => simp [penaltySum, ports, groupCost]
  | cons v V ih =>
    have h := group_charge x v
    simp [penaltySum, ports, groupCost] at *
    omega

theorem scaffold_lower (x : Nat → Bits) (z : Link → Quad) (S : List Link) :
    S.length ≤ scaffoldCost x z S := by
  induction S with
  | nil => simp [scaffoldCost]
  | cons e S ih =>
    have h := gadget_lower x e (z e)
    simp [scaffoldCost] at *
    omega

theorem scaffold_exact (y : Nat → Bool) (S : List Link) :
    scaffoldCost (constantGroups y) (constantGadgets y) S = S.length := by
  induction S with
  | nil => simp [scaffoldCost]
  | cons e S ih => simp [scaffoldCost, gadget_exact] at *; omega

theorem groups_exact (y : Nat → Bool) (V : List Nat) : groupCost (constantGroups y) V = 0 := by
  induction V with
  | nil => simp [groupCost]
  | cons v V ih => simp [groupCost, cycleCost, constantGroups, pos] at *; exact ih

theorem input_exact (y : Nat → Bool) (E : List Edge) :
    inputCost (constantGroups y) E = uniformCost y E := by
  rfl

theorem perm_sum_nat {l r : List Nat} (h : l.Perm r) : l.sum = r.sum := by
  induction h with
  | nil => rfl
  | cons x h ih => simp [ih]
  | swap x y l => simp; omega
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2

-- Every edge port of a cubic input graph appears once.  This exact
-- permutation hypothesis is the ordinary incidence-to-list translation.
theorem marked_rounding (V : List Nat) (E : List Edge) (S : List Link)
    (incidence : (ends E).Perm (ports V)) (x : Nat → Bits) (z : Link → Quad) :
    1 + S.length + uniformCost (rounded x) E ≤ markedEnergy V E S x z := by
  have he := total_edge_charge x E
  have hg := total_group_charge x V
  have hs := scaffold_lower x z S
  have hp : penaltySum x (ends E) = penaltySum x (ports V) := by
    exact perm_sum_nat (incidence.map (penalty x))
  unfold markedEnergy
  omega

theorem marked_extension (V : List Nat) (E : List Edge) (S : List Link) (y : Nat → Bool) :
    markedEnergy V E S (constantGroups y) (constantGadgets y) =
      1 + S.length + uniformCost y E := by
  simp [markedEnergy, groups_exact, input_exact, scaffold_exact]
  omega

-- Exact threshold equivalence for all finite cubic input graphs and any
-- scaffold links, with no numerical optimization or unverified axiom.
theorem marked_threshold (V : List Nat) (E : List Edge) (S : List Link)
    (incidence : (ends E).Perm (ports V)) (t : Nat) :
    (∃ (x : Nat → Bits) (z : Link → Quad), markedEnergy V E S x z ≤ 1 + S.length + t) ↔
    ∃ y : Nat → Bool, uniformCost y E ≤ t := by
  constructor
  · rintro ⟨x, z, h⟩
    have hr := marked_rounding V E S incidence x z
    exact ⟨rounded x, by omega⟩
  · rintro ⟨y, h⟩
    refine ⟨constantGroups y, constantGadgets y, ?_⟩
    rw [marked_extension]
    omega

-- The cap-two obstruction: an ordinary row in a full-rank representation
-- is a nonzero cocycle; a cosimple matroid has no nonzero cocycle of size 1 or 2.
-- This arithmetic interface is separate from the matroid-theoretic bridge.
theorem cap_two_obstruction (w : Nat) (nonzero : 0 < w) (cap : w ≤ 2)
    (cosimple : 0 < w → 3 ≤ w) : False := by omega

#print axioms neutral_lower
#print axioms majority_charge
#print axioms gadget_exact
#print axioms total_edge_charge
#print axioms total_group_charge
#print axioms scaffold_lower
#print axioms marked_rounding
#print axioms marked_extension
#print axioms marked_threshold
#print axioms cap_two_obstruction

end SharpCubic85
