import Std

/- Local exact identities for simultaneous agreeing-pair star repairs.
   All pairing values in this file are unscaled (0, plus or minus 2 or 4). -/
namespace ArchdeaconStrongRepair

def s (b : Bool) : Int := if b then 1 else -1
def L1 (a b c d : Int) := a+b-c-d
def L2 (a b c d : Int) := a-b+c-d
def L3 (a b c d : Int) := a-b-c+d
def nz (a : Int) : Nat := if a = 0 then 0 else 1
def abs2 (a : Int) : Prop := a = 2 ∨ a = -2

-- The two controlled coordinates cancel on a target odd quartet.
theorem target_cancel : ∀ a b c d : Bool,
    s a = -s b → s a * s b * s c * s d = -1 →
    L2 (s a) (s b) (s c) (s d) - 2*s a = 0 ∧
    L3 (s a) (s b) (s c) (s d) - 2*s a = 0 := by decide

-- On an off-target even quartet, a nonzero split shift swaps support.
theorem even_swap : ∀ a b c d : Bool,
    s a = -s b → s a * s b * s c * s d = 1 →
    L1 (s a) (s b) (s c) (s d) = 0 ∧
    nz (L2 (s a) (s b) (s c) (s d) - 4*s a) +
      nz (L3 (s a) (s b) (s c) (s d) - 4*s a) =
    nz (L2 (s a) (s b) (s c) (s d)) +
      nz (L3 (s a) (s b) (s c) (s d)) := by decide

-- On an off-target odd quartet, the two nonzero values are negated.
theorem odd_flip : ∀ a b c d : Bool,
    s a = -s b → s a * s b * s c * s d = -1 →
    L2 (s a) (s b) (s c) (s d) - 4*s a = -L2 (s a) (s b) (s c) (s d) ∧
    L3 (s a) (s b) (s c) (s d) - 4*s a = -L3 (s a) (s b) (s c) (s d) ∧
    s c = s d := by decide

-- Two active splits on opposite pairs force even parity; the combined
-- shifts are (-4a-4c,-4a+4c) on coordinates 2,3 in the first ordering.
theorem opposite_splits : ∀ a b c d : Bool,
    s a = -s b → s c = -s d →
    s a * s b * s c * s d = 1 ∧
    L1 (s a) (s b) (s c) (s d) = 0 ∧
    L2 (s a) (s b) (s c) (s d) - 4*s a - 4*s c =
      -L2 (s a) (s b) (s c) (s d) ∧
    L3 (s a) (s b) (s c) (s d) - 4*s a + 4*s c =
      -L3 (s a) (s b) (s c) (s d) := by decide

-- Planar four-core order: A_c >= A_d and B_c >= B_d.
-- With outsider signs D_c=-1, D_d=+1 and no special mask,
-- both pairs agree. Only odd parity is needed.
theorem planar_monotone : ∀ ac bc cc ad bd cd : Bool,
    s ad ≤ s ac → s bd ≤ s bc →
    s ac * s bc * s cc = 1 → s ad * s bd * s cd = -1 →
    ¬ (ac = true ∧ bc = true ∧ cc = true) →
    ¬ (ad = false ∧ bd = false ∧ cd = false) →
    s ac = -s bc ∧ s ad = -s bd := by decide

-- Canonical shift (2D,2D,-2D) on the three pairing coordinates.
-- It leaves zero support for a special odd mask, one otherwise.
theorem canonical_odd : ∀ a b c d : Bool,
    s a * s b * s c * s d = -1 →
    nz (L1 (s a) (s b) (s c) (s d) + 2*s d) +
    nz (L2 (s a) (s b) (s c) (s d) + 2*s d) +
    nz (L3 (s a) (s b) (s c) (s d) - 2*s d) =
    (if s a = -s d ∧ s b = -s d ∧ s c = -s d then 0 else 1) := by decide

-- Two opposite outsider signs shift only one core coordinate.
theorem opposite_canonical_core : ∀ dc dd : Bool,
    s dc = -s dd →
    nz (2*(s dc-s dd)) + nz (2*(s dc+s dd)) + nz (-2*(s dc+s dd)) = 1 := by decide

end ArchdeaconStrongRepair

#print axioms ArchdeaconStrongRepair.target_cancel
#print axioms ArchdeaconStrongRepair.even_swap
#print axioms ArchdeaconStrongRepair.odd_flip
#print axioms ArchdeaconStrongRepair.opposite_splits
#print axioms ArchdeaconStrongRepair.planar_monotone
#print axioms ArchdeaconStrongRepair.canonical_odd
#print axioms ArchdeaconStrongRepair.opposite_canonical_core
