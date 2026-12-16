import Std.Tactic

-- The sole T-junction and trivalence follow from the finite cell identities.
theorem pentagon13_counts (v e t : Nat)
    (euler : v + 13 = e + 2)
    (sides : 65 + t = 2*e)
    (minDegree : 3*v <= 2*e) :
    t = 1 /\ v = 22 /\ e = 33 /\ 3*v = 2*e := by omega

-- Multiplying normalized deficits by 13 gives (6,7,1,3,5).
theorem pentagon13_vertex_types (a b c d e : Nat)
    (degree : a+b+c+d+e = 3)
    (deficit : 6*a+7*b+c+3*d+5*e = 13) :
    (a=0 /\ b=0 /\ c=0 /\ d=1 /\ e=2) \/
    (a=0 /\ b=1 /\ c=0 /\ d=2 /\ e=0) \/
    (a=2 /\ b=0 /\ c=1 /\ d=0 /\ e=0) \/
    (a=0 /\ b=1 /\ c=1 /\ d=0 /\ e=1) := by
  have aa : a=0 \/ a=1 \/ a=2 := by omega
  have bb : b=0 \/ b=1 := by omega
  have cc : c=0 \/ c=1 \/ c=2 \/ c=3 := by omega
  rcases aa with h | h | h <;> rcases bb with h2 | h2 <;> rcases cc with h3 | h3 | h3 | h3 <;> omega

-- Multiplicities are forced by the five label balances.
theorem pentagon13_multiplicities (u v w z : Nat)
    (ha : 2*w+1 = 13) (hb : v+z+1 = 13)
    (hc : w+z = 13) (hd : u+2*v = 13) (_he : 2*u+z = 13) :
    u=3 /\ v=5 /\ w=6 /\ z=7 := by omega

-- For each side-length class, a clean vertex counts that length evenly.
theorem pentagon13_corner_parity (a b c d e : Nat)
    (h1 : (d+2*e)%2=0) (h2 : (b+2*d)%2=0)
    (h3 : (2*a+c)%2=0) (h4 : (b+c+e)%2=0)
    (tile : (a+b+c+d+e)%2=0) :
    a%2=0 /\ b%2=0 /\ c%2=0 /\ d%2=0 /\ e%2=0 := by omega

-- With at most two exceptional ordinary vertices, every type of count >=3
-- has a clean occurrence.
theorem pentagon13_clean (count bad : Nat) (hc : 3 <= count)
    (hb : bad <= 2) : bad < count := by omega

#print axioms pentagon13_counts
#print axioms pentagon13_vertex_types
#print axioms pentagon13_multiplicities
#print axioms pentagon13_corner_parity
#print axioms pentagon13_clean
