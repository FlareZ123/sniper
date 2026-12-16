import Std.Tactic

-- Arithmetic after the disjoint path packing and support construction.
theorem residualBound (r d b u single e : Nat)
    (hUpper : e <= 5*r+2*d)
    (hLower : 2*u <= e+single)
    (hSingle : single+2*b <= 3*r+2*d) :
    u+b <= 4*r+2*d := by omega

theorem packingBound (t d b r u v : Nat)
    (hPartition : t = 3*r+u)
    (hResidual : u+b <= 4*r+2*d)
    (hWitness : v+r <= t+d) :
    7*v+b <= 6*t+9*d := by omega

theorem supportBound (t d b s v : Nat)
    (hPack : t <= 10*s+b)
    (hWitness : v+s <= t+d) :
    10*v <= 9*t+10*d+b := by omega

theorem clawFreeBound (t d b v : Nat)
    (hA : 7*v+b <= 6*t+9*d)
    (hB : 10*v <= 9*t+10*d+b) :
    24*v+b <= 7*(3*t+4*d) := by omega

theorem simpleResidual (r d u single e : Nat)
    (hUpper : e <= 5*r+2*d)
    (hLower : 2*u <= e+single)
    (hSingle : single <= r) :
    u <= 3*r+d := by omega

theorem simplePacking (t d r u v : Nat)
    (hPartition : t = 3*r+u)
    (hResidual : u <= 3*r+d)
    (hWitness : v+r <= t+d) :
    6*v <= 5*t+7*d := by omega

theorem simpleQuotientBound (t d v : Nat)
    (hA : 6*v <= 5*t+7*d)
    (hB : 10*v <= 9*t+10*d) :
    46*v <= 13*(3*t+4*d) := by omega

theorem triangleOnly (t v : Nat) (h : 7*v <= 6*t) :
    7*v <= 2*(3*t) := by omega

theorem simpleTriangleOnly (t v : Nat) (h : 6*v <= 5*t) :
    18*v <= 5*(3*t) := by omega

#print axioms residualBound
#print axioms packingBound
#print axioms supportBound
#print axioms clawFreeBound
#print axioms simpleResidual
#print axioms simplePacking
#print axioms simpleQuotientBound
#print axioms triangleOnly
#print axioms simpleTriangleOnly
