import Std

namespace OrbitPotential30

-- A score is attached to each distinct unordered binary type, even if several
-- distinct types have equal scores. Joining different types adds 3; joining
-- a type to itself does not.
def pairScores : List Int → List Int
  | [] => []
  | x :: xs => (2*x) :: (xs.map (fun y => x+y+3) ++ pairScores xs)

def insertDesc (x : Int) : List Int → List Int
  | [] => [x]
  | y :: ys => if y ≤ x then x :: y :: ys else y :: insertDesc x ys

def sortDesc : List Int → List Int
  | [] => []
  | x :: xs => insertDesc x (sortDesc xs)

def step (k : Nat) (xs : List Int) : List Int := (sortDesc (pairScores xs)).take k

def topTable : Nat → List Int
  | 0 => [0, -2]
  | h+1 => step (7-h) (topTable h)

theorem top_table_exact : (List.range 8).map topTable =
    [[0,-2], [1,0,-4], [4,2,0,0,-1,-8], [9,8,7,7,6],
      [20,19,19,18], [42,42,41], [87,86], [176]] := by decide

-- Canonical code of an unordered binary type: sort the two child codes and
-- concatenate their fixed-length bit representations. At equal heights this
-- is an exact, collision-free representation of the unordered pair.
structure Ty where
  leaves : Nat
  code : Nat
  zeros : Nat
  exponent : Nat
  deriving DecidableEq, Repr

def z0 : Ty := ⟨1,0,0,0⟩
def z1 : Ty := ⟨1,1,1,0⟩
def join (a b : Ty) : Ty :=
  ⟨a.leaves+b.leaves, min a.code b.code * 2^a.leaves + max a.code b.code,
   a.zeros+b.zeros, a.exponent+b.exponent+(if a.code=b.code then 0 else 1)⟩

def potential (a : Ty) : Int := 3*(a.exponent : Int)-2*(a.zeros : Int)

theorem join_potential (a b : Ty) : potential (join a b) =
    potential a + potential b + (if a.code=b.code then 0 else 3) := by
  simp only [potential, join]
  split <;> omega

theorem join_potential_upper (a b : Ty) (M : Int)
    (ha : potential a ≤ M) (hb : potential b ≤ M) :
    potential (join a b) ≤ 2*M+3 := by
  rw [join_potential]
  split <;> omega

def a0 := join z0 z0
def a1 := join z0 z1
def a2 := join z1 z1
def b0 := join a0 a0
def b1 := join a0 a1
def b2 := join a1 a1
def b3 := join a0 a2
def b4 := join a1 a2
def c0 := join b0 b1
def c1 := join b1 b2
def c2 := join b1 b1
def c3 := join b1 b3
def c4 := join b1 b4
def d0 := join c0 c1
def d1 := join c2 c1
def d2 := join c3 c1
def d3 := join c1 c4
def d4 := join c1 c1
def d5 := join c2 c4
def e0 := join d0 d1
def e1 := join d1 d2
def e2 := join d1 d3
def e3 := join d1 d4
def e4 := join d1 d5
def f0 := join e0 e1
def f1 := join e0 e2
def f2 := join e0 e3
def f3 := join e0 e4
def g0 := join f0 f1
def g1 := join f2 f1
def g2 := join f3 f1

theorem three_witnesses :
    (g0.leaves,g0.zeros,g0.exponent) = (128,41,86) ∧
    (g1.leaves,g1.zeros,g1.exponent) = (128,41,86) ∧
    (g2.leaves,g2.zeros,g2.exponent) = (128,41,86) ∧
    g0.code ≠ g1.code ∧ g0.code ≠ g2.code ∧ g1.code ≠ g2.code := by decide

-- Algebraic induction step for the sharp potential M_h = 179*2^(h-7)-3.
theorem potential_recurrence (x : Int) : 2*(179*x-3)+3=179*(2*x)-3 := by omega

-- If an orbit has size at least 2^d and rank at least d, then e>=d and
-- k<=n-d. The potential upper bound implies the stated finite obstruction.
theorem orbit_dimension_bound (n d k e : Nat) (M : Int)
    (hk : k+d ≤ n) (he : d ≤ e)
    (hM : 3*(e : Int)-2*(k : Int) ≤ M) :
    5*(d : Int) ≤ 2*(n : Int)+M := by omega

theorem block_dimension_bound (B r d : Nat) (h : 5*d ≤ 435*B+5*r) :
    d ≤ 87*B+r := by omega

theorem sharp_family_counts (B : Nat) (hB : 0 < B) :
    (128*B+4)-(41*B+3) = 87*B+1 ∧ (87*B-1)+2=87*B+1 := by omega

#print axioms top_table_exact
#print axioms join_potential
#print axioms join_potential_upper
#print axioms three_witnesses
#print axioms potential_recurrence
#print axioms orbit_dimension_bound
#print axioms block_dimension_bound
#print axioms sharp_family_counts
end OrbitPotential30
