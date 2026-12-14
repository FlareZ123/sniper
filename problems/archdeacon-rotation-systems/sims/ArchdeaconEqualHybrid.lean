import Std
namespace ArchdeaconEqualHybrid

def s (b : Bool) : Int := if b then 1 else -1
def L1 (a b c d : Int) := a+b-c-d
def L2 (a b c d : Int) := a-b+c-d
def L3 (a b c d : Int) := a-b-c+d
def nz (a : Int) : Int := if a = 0 then 0 else 1

-- Opposite target signs force the two core signs in this off-target
-- quartet to equal -s. The h-shift of 4s toggles even support.
theorem even_toggle : ∀ a c d : Bool,
    s c = s d →
    nz (L1 (-s a) (-s a) (s c) (s d) + 4*s a) -
      nz (L1 (-s a) (-s a) (s c) (s d)) =
      (if s c = -s a then 1 else -1) ∧
    L2 (-s a) (-s a) (s c) (s d) = 0 ∧
    L3 (-s a) (-s a) (s c) (s d) = 0 := by decide

-- On an off-target odd quartet the h-toggle negates L1 only.
theorem odd_toggle : ∀ a c d : Bool,
    s c = -s d →
    L1 (-s a) (-s a) (s c) (s d) + 4*s a =
      -L1 (-s a) (-s a) (s c) (s d) := by decide

-- Cyclic insertion of y into three core neighbors, normalizing the
-- core triple's sign to +: one of three possible raw sign triples.
def arc (i : Fin 3) : Int × Int × Int :=
  if i.val = 0 then (-1,-1,1) else
  if i.val = 1 then (1,-1,-1) else (1,1,1)

theorem one_planar_max : ∀ i : Fin 3,
    (if (arc i).1 = -1 then 1 else 0 : Nat) +
    (if (arc i).2.1 = 1 then 1 else 0 : Nat) +
    (if (arc i).2.2 = -1 then 1 else 0 : Nat) = 1 := by decide

-- Equal-core target residual 2*k plus averaged off-target cost is <= k
-- if the larger sign class is at least three, with at most two odd
-- exceptions over the three possible core pairs.
theorem scalar (k l : Int) (hk : 0 ≤ k) (hl : 3 ≤ l) :
    2*k + (2-k*l)/3 ≤ k := by
  have h : 0 ≤ k*(l-3) := Int.mul_nonneg hk (by omega)
  have h' : k*l ≥ 3*k := by
    rw [Int.mul_sub] at h
    omega
  omega

-- Simultaneous off-target toggles on two opposite pairs force even
-- parity and negate L1, preserving its support rather than adding
-- two individual toggle costs.
theorem double_toggle : ∀ a c : Bool,
    L1 (s a) (s a) (s c) (s c) - 4*s a + 4*s c =
      -L1 (s a) (s a) (s c) (s c) := by decide

-- A split on the first pair and a toggle on the second can both
-- be active only on an odd quartet; together they negate all coordinates.
theorem mixed_overlap : ∀ a c : Bool,
    L1 (s a) (-s a) (s c) (s c) + 4*s c =
      -L1 (s a) (-s a) (s c) (s c) ∧
    L2 (s a) (-s a) (s c) (s c) - 4*s a =
      -L2 (s a) (-s a) (s c) (s c) ∧
    L3 (s a) (-s a) (s c) (s c) - 4*s a =
      -L3 (s a) (-s a) (s c) (s c) := by decide

-- A target of an equal-core pair has opposite remaining coordinates;
-- a split on the opposite pair flips both without touching L1.
theorem equal_target_split : ∀ a c : Bool,
    L2 (s a) (s a) (s c) (-s c) - 4*s c =
      -L2 (s a) (s a) (s c) (-s c) ∧
    L3 (s a) (s a) (s c) (-s c) + 4*s c =
      -L3 (s a) (s a) (s c) (-s c) := by decide

end ArchdeaconEqualHybrid
#print axioms ArchdeaconEqualHybrid.even_toggle
#print axioms ArchdeaconEqualHybrid.odd_toggle
#print axioms ArchdeaconEqualHybrid.one_planar_max
#print axioms ArchdeaconEqualHybrid.scalar
#print axioms ArchdeaconEqualHybrid.double_toggle
#print axioms ArchdeaconEqualHybrid.mixed_overlap
#print axioms ArchdeaconEqualHybrid.equal_target_split
