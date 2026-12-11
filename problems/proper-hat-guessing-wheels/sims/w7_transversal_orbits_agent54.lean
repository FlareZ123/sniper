import Lean

-- A transversal to the matching x <-> x xor 4 is the graph of
-- a Boolean function on the quotient F_2^2.
def xor2 (x a : Nat) : Nat :=
  ((x % 2 + a % 2) % 2) + 2 * ((x / 2 + a / 2) % 2)

def evalMask (n x : Nat) : Bool :=
  decide (((n / 2^x) % 2) = 1)

-- Translation of the quotient domain by a and optional flip of the
-- coordinate in the {x, x xor 4} fibre.
def translateMask (n a : Nat) (flip : Bool) : Nat :=
  (List.range 4).foldl (fun acc x =>
    let bit := evalMask n (xor2 x a)
    let out := if flip then !bit else bit
    if out then acc + 2^x else acc) 0

-- Convert a Boolean-function mask into the corresponding 4-colour hub set.
def hubMask (n : Nat) : Nat :=
  (List.range 4).foldl (fun acc x =>
    if evalMask n x then acc + 2^(x+4) else acc + 2^x) 0

def transversalReps : List Nat := [0, 10, 12, 6, 8]

-- The 16 Boolean functions fall into five orbits under palette translations:
-- four affine slopes and the single non-affine class.
theorem transversal_orbits :
    forall n : Fin 16,
      exists r, r ∈ transversalReps ∧
        exists a : Fin 4, exists flip : Bool,
          translateMask n.val a.val flip = r := by
  decide

theorem transversal_rep_hub_masks :
    List.map hubMask transversalReps = [15, 165, 195, 105, 135] := by
  decide


def orbitEquivalent (m n : Nat) : Prop :=
  exists a : Fin 4, exists flip : Bool,
    translateMask m a.val flip = n

theorem transversal_reps_inequivalent :
  (not (orbitEquivalent 0 10)) /\
  (not (orbitEquivalent 0 12)) /\
  (not (orbitEquivalent 0 6)) /\
  (not (orbitEquivalent 0 8)) /\
  (not (orbitEquivalent 10 12)) /\
  (not (orbitEquivalent 10 6)) /\
  (not (orbitEquivalent 10 8)) /\
  (not (orbitEquivalent 12 6)) /\
  (not (orbitEquivalent 12 8)) /\
  (not (orbitEquivalent 6 8)) := by
  decide


def isTransversal (m : Nat) : Prop :=
  forall x : Fin 4,
    ((m / 2^x.val) % 2) + ((m / 2^(x.val+4)) % 2) = 1

theorem hubMask_is_transversal :
    forall n : Fin 16, isTransversal (hubMask n.val) := by
  decide

theorem every_transversal_is_hubMask :
    forall m : Fin 256, isTransversal m.val ->
      exists n : Fin 16, hubMask n.val = m.val := by
  decide

theorem hubMask_injective :
    forall n m : Fin 16, hubMask n.val = hubMask m.val -> n = m := by
  decide
