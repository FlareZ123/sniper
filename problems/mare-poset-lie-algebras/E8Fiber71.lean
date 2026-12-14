import Std

/-! Finite arithmetic for the E8 root-fiber obstruction. Coordinates are
scaled by two. The Weyl symmetry, cocycle and representation arguments
are proved in the accompanying manuscript, not assumed as Lean theorems. -/
namespace E8Fiber71
abbrev Vec := List Int
def dot (x y : Vec) : Int := (List.zipWith (· * ·) x y).sum
def add (x y : Vec) : Vec := List.zipWith (· + ·) x y
def sub (x y : Vec) : Vec := List.zipWith (· - ·) x y
def root (x : Vec) : Bool := x.length == 8 &&
  (((x.filter (fun t => t != 0)).length == 2 &&
    x.all (fun t => t == 0 || t == 2 || t == -2)) ||
   (x.all (fun t => t == 1 || t == -1) &&
    (x.filter (· == -1)).length % 2 == 0))
def a : Vec := [2,2,0,0,0,0,0,0]
def b : Vec := [2,0,2,0,0,0,0,0]
def c : Vec := [0,2,2,0,0,0,0,0]
def d : Vec := [0,-2,0,2,0,0,0,0]
def cycle : List Vec := [d,add d a,sub (add d a) b,
  add (sub (add d a) b) c, add (sub d b) c, add d c]

theorem acuteCycle :
  (root a && root b && root c && dot a b == 4 &&
    dot b c == 4 && dot c a == 4 && cycle.all root &&
    cycle.eraseDups.length == 6) = true := by decide

-- Orthogonal-pair representatives, up to stabilizer of a and sign.
def orthogonalPairs : List (Vec × Vec) :=
  [([2,-2,0,0,0,0,0,0],[-2,0,2,0,0,0,0,0]),
   ([0,0,2,2,0,0,0,0],[-2,0,-2,0,0,0,0,0]),
   ([1,-1,-1,1,1,1,1,1],[-2,0,0,-2,0,0,0,0])]
def squareOK (p : Vec × Vec) : Bool :=
  let (v,w) := p
  dot a v == 0 && dot a w == -4 && dot v w == -4 &&
    [a,v,w,add w a,add w v,add (add w a) v].all root

theorem orthogonalSquares : orthogonalPairs.all squareOK = true := by decide

-- Cocycle exponents modulo 2. On the six-cycle each generator occurs
-- twice; the remaining exponent is the sum of three commutators.
theorem oddCocycle (ab ba ac ca bc cb : Int)
    (h1 : (ab+ba)%2=1) (h2 : (ac+ca)%2=1) (h3 : (bc+cb)%2=1) :
    (-ab+ac+ba+bc+ca-cb)%2=1 := by omega

-- Cross edges of disconnected orthogonality graph would form K_(a,b).
theorem bipartiteTooLarge (a b : Nat) (ha : 1 ≤ a) (hb : 1 ≤ b)
    (hs : 8 ≤ a+b) : 4 < a*b := by
  have h : (a-1)*(b-1) ≥ 0 := Nat.zero_le _
  have he : a*b = (a-1)*(b-1)+a+b-1 := by
    obtain ⟨x,hx⟩ := Nat.exists_eq_add_of_le ha
    obtain ⟨y,hy⟩ := Nat.exists_eq_add_of_le hb
    subst a; subst b
    simp [Nat.add_mul, Nat.mul_add, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] <;> omega
  omega

theorem noThreeNeighbors (k : Nat) (hk : k > 0) : ¬ 3*k ≤ 2*k := by omega

#print axioms acuteCycle
#print axioms orthogonalSquares
#print axioms oddCocycle
#print axioms bipartiteTooLarge
#print axioms noThreeNeighbors
end E8Fiber71
