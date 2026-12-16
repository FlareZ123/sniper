import Std

namespace RootDissociation52

-- A-type: counting tails/heads of degree two, and the fact that their
-- incident arc sets are disjoint, proves 3*N <= 4*m.
theorem aBound (m N a b : Nat)
    (ha : N <= m+a) (hb : N <= m+b) (hd : 2*a+2*b <= N) :
    3*N <= 4*m := by omega

-- B/C-type: sign capacities and at most one selected axis per long root.
theorem bcBound (n L S : Nat) (h1 : 2*L+S <= 4*n)
    (h2 : L+2*S <= 4*n) : 3*(L+S) <= 8*n := by omega

-- BC nonreduced: two roots of each signed coordinate attain the bound.
theorem nonreducedBound (n L S : Nat) (h : 2*L+S <= 4*n) :
    L+S <= 4*n := by omega

-- D equality: no support of size one; a support of size three would
-- require a residual single occurrence at either coordinate.
theorem dSaturatedNoTriple (k : Nat) (h : 3+k = 4) (hk : k = 0 \/ k >= 2) : False := by omega

-- Every even-cycle block has equally many same and opposite endpoints.
theorem dEvenSupport (pairs same opposite : Nat) (h : same = opposite) :
    (2*pairs+same+opposite) % 2 = 0 := by omega

-- A real square root of two exceeds 7/5 and is below 17/12;
-- rational endpoint arithmetic used in the F4 spectral certificate.
theorem sqrt2Brackets : (7/5 : Rat)*(7/5) < 2 /\ (17/12 : Rat)*(17/12) > 2 := by grind

-- The three reciprocal constants in the unit-vector rank estimate are
-- (sqrt2-1)/2, (4-sqrt2)/7, 2-sqrt2. These rational lower bounds follow
-- from 7/5 < sqrt2 < 17/12 (slightly stronger than needed).
theorem f4ReciprocalBounds (s : Rat) (hl : 7/5 < s) (hu : s < 17/12) :
    1/5 < (s-1)/2 /\ 11/30 < (4-s)/7 /\ 7/12 < 2-s := by grind

-- Integer bookkeeping for a hypothetical 11-root set in F4. t counts
-- isolated nonorthogonal pairs of full antipodal lines; f counts the
-- remaining full lines. a,b count attached/free singles. A free vertex
-- without a positive partner is forced whenever b is odd.
theorem f4Count (t f a b : Nat) (hn : 4*t+2*f+a+b=11)
    (ha : a <= 2*f) : 120*t+60*f+12*a+22*b+13*(b%2) >= 240 := by
  have hcase : 2*t+f=0 \/ 2*t+f=1 \/ 2*t+f=2 \/ 2*t+f>=3 := by omega
  rcases hcase with h | h | h | h <;> omega

-- G2 gap count: at most half the cyclic gaps may be <=2.
theorem g2Bound (short long : Nat) (h1 : short <= long)
    (h2 : short+3*long <= 12) : short+long <= 6 := by omega

-- Literal witnesses: use doubled integer coordinates for E8/E6 roots.
def dot (x y : List Int) : Int := (x.zipWith (· * ·) y).sum

def good (X : List (List Int)) : Bool :=
  X.Nodup && X.all (fun x => (X.filter (fun y => x != y && dot x y > 0)).length <= 1)

def a4Witness : List (List Int) := [[1,0,-1,0],[1,0,0,-1],[0,-1,1,0],[0,-1,0,1],[-1,1,0,0]]
theorem a4Good : good a4Witness = true := by decide

def d3Witness : List (List Int) := [[1,0,1],[1,1,0],[-1,1,0],[-1,0,1],[0,-1,-1]]
theorem d3Good : good d3Witness = true := by decide

def b3Witness : List (List Int) := [[1,0,0],[-1,0,0],[0,1,0],[0,-1,0],[1,0,1],[-1,0,1],[0,1,-1],[0,-1,-1]]
theorem b3Good : good b3Witness = true := by decide

def b2Witness : List (List Int) := [[1,0],[-1,0],[0,-1],[1,1],[-1,1]]
theorem b2Good : good b2Witness = true := by decide

def e6Axes : List (List Int) := [
 [2,-2,0,0,0,0,0,0], [0,2,-2,0,0,0,0,0],
 [0,0,0,2,-2,0,0,0], [1,1,1,1,-1,1,1,-1],
 [0,0,0,2,2,0,0,0], [1,1,1,1,1,-1,-1,1]]
def e6Witness : List (List Int) := e6Axes ++ e6Axes.map (List.map Neg.neg)

theorem e6Good : good e6Witness = true := by decide

theorem e6OrthogonalModel : e6Witness.all (fun x =>
  dot x x == 8 && dot x [0,0,0,0,0,0,2,2] == 0 &&
  dot x [0,0,0,0,0,2,-2,0] == 0) = true := by decide

#print axioms aBound
#print axioms bcBound
#print axioms nonreducedBound
#print axioms dSaturatedNoTriple
#print axioms dEvenSupport
#print axioms sqrt2Brackets
#print axioms f4ReciprocalBounds
#print axioms f4Count
#print axioms g2Bound
#print axioms a4Good
#print axioms d3Good
#print axioms b3Good
#print axioms b2Good
#print axioms e6Good
#print axioms e6OrthogonalModel
end RootDissociation52
