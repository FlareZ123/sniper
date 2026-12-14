import Std

/-!
# Exact prefix rotations of the residual eight-site orbit

This is a finite permutation theorem, not a graph exclusion. Applying it to
endpoint neighbors additionally requires the graph rotation lemma and the
exclusion proofs for the eleven resulting target orbits.

The blue cyclic order is 0,1,6,7,5,3,4,2. Red site order starts at `a` and
runs in either direction around 0,1,...,7. Precisely the first `r` sites
reverse. In the graph application, r counts sites strictly before the target.

Dihedral equivalence is checked using relative labels: translation disappears
on subtracting label zero; two Booleans account for red reflection and blue
orientation, and shift chooses the blue starting point. On labels in 0..7,
this criterion is exactly equality up to those dihedral transformations.
The fact that the computed labels are a permutation is separately proved.
All finite checks use ordinary decide and kernel reduction.
-/

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000

namespace RotationOrbit147

def blueAt (j : Nat) : Nat :=
  match j % 8 with
  | 0 => 0
  | 1 => 1
  | 2 => 6
  | 3 => 7
  | 4 => 5
  | 5 => 3
  | 6 => 4
  | _ => 2

def modDifference (u v : Nat) : Nat := (u + 8 - v) % 8

def positionInOrientedRed (a : Fin 8) (forward : Bool) (v : Nat) : Nat :=
  if forward then modDifference v a.val else modDifference a.val v

def reversePrefixPosition (r : Fin 9) (j : Nat) : Nat :=
  if j < r.val then r.val - 1 - j else j

def rotatedBlue (a : Fin 8) (forward : Bool) (r : Fin 9) (j : Fin 8) : Nat :=
  reversePrefixPosition r (positionInOrientedRed a forward (blueAt j.val))

def blueIndex (shift : Fin 8) (forward : Bool) (j : Fin 8) : Nat :=
  if forward then (shift.val + j.val) % 8
  else (shift.val + 8 - j.val) % 8

/-- Orbit equivalence after removing the uniquely determined red translation. -/
def SameOrbit (B : Fin 8 → Nat) : Prop :=
  ∃ redForward blueForward : Bool, ∃ shift : Fin 8, ∀ j : Fin 8,
    modDifference (B j) (B 0) =
      if redForward then
        modDifference (blueAt (blueIndex shift blueForward j)) (blueAt shift.val)
      else
        modDifference (blueAt shift.val) (blueAt (blueIndex shift blueForward j))

instance (B : Fin 8 → Nat) : Decidable (SameOrbit B) := by
  unfold SameOrbit
  infer_instance

/-- The implemented relabeling is a genuine permutation for all 144 inputs. -/
theorem rotated_blue_is_permutation :
    ∀ a : Fin 8, ∀ forward : Bool, ∀ r : Fin 9,
      (∀ j : Fin 8, rotatedBlue a forward r j < 8) ∧
      (∀ i j : Fin 8,
        rotatedBlue a forward r i = rotatedBlue a forward r j → i = j) := by
  decide

/-- Exactly four prefix lengths preserve the orbit, for all sixteen orientations. -/
theorem rotation_orbit_characterization :
    ∀ a : Fin 8, ∀ forward : Bool, ∀ r : Fin 9,
      SameOrbit (rotatedBlue a forward r) ↔
        r.val = 0 ∨ r.val = 1 ∨ r.val = 7 ∨ r.val = 8 := by
  decide

/-- Reversing any middle prefix leaves the residual orbit. -/
theorem middle_prefix_leaves_orbit
    (a : Fin 8) (forward : Bool) (r : Fin 9)
    (hlo : 2 ≤ r.val) (hhi : r.val ≤ 6) :
    ¬ SameOrbit (rotatedBlue a forward r) := by
  intro h
  have hr := (rotation_orbit_characterization a forward r).mp h
  omega

end RotationOrbit147

#check RotationOrbit147.rotated_blue_is_permutation
#check RotationOrbit147.rotation_orbit_characterization
#check RotationOrbit147.middle_prefix_leaves_orbit
#print axioms RotationOrbit147.rotated_blue_is_permutation
#print axioms RotationOrbit147.rotation_orbit_characterization
#print axioms RotationOrbit147.middle_prefix_leaves_orbit
