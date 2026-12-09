import Std

/-! Exact finite lower certificates for positive length-three anchored expressions.
Every pattern of length two or three is checked, including all anchors and
adjacency flags. The three zero words force a coefficient to vanish if the
pattern occurs in any of them. The integer linear functional is nonnegative
on every remaining pattern, but strictly negative on the candidate function.
This argument applies to arbitrary nonnegative real coefficients. The Lean
checks below certify the literal finite inequalities, with no numerical solver.
-/
namespace AnchoredTwoLower47
set_option maxHeartbeats 0
set_option maxRecDepth 20000

def permutations : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (permutations n).flatMap fun p =>
      (List.range (n+1)).map fun i => p.insertIdx i n

def masks : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => ((masks n).map (false :: ·)) ++ ((masks n).map (true :: ·))

def choose : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | _+1, [] => []
  | k+1, x::xs => (choose k xs).map (x :: ·) ++ choose (k+1) xs

def standardize (v : List Nat) : List Nat :=
  v.map fun x => v.countP (· < x)

def adjFlags : List Nat → List Bool
  | [] => []
  | [_] => []
  | a::b::xs => (a+1 == b) :: adjFlags (b::xs)

def realized (n : Nat) (ix : List Nat) : List Bool :=
  [ix.head? == some 0] ++ adjFlags ix ++ [ix.getLast? == some (n-1)]

def maskFits (req actual : List Bool) : Bool :=
  (req.zipWith (fun r a => !r || a) actual).all id

structure Pattern where
  rank : List Nat
  required : List Bool
  deriving Repr, DecidableEq

def patterns : List Pattern := [2,3].flatMap fun k =>
  (permutations k).flatMap fun r => (masks (k+1)).map (Pattern.mk r)

def patternCount (w : List Nat) (p : Pattern) : Nat :=
  (choose p.rank.length (List.range w.length)).countP fun ix =>
    maskFits p.required (realized w.length ix) &&
      standardize (ix.map (fun i => w.getD i 0)) == p.rank

def pairType (n i j : Nat) : Nat :=
  if i == 0 then
    if j+1 == n then 2 else if j == 1 then 0 else 3
  else if j+1 == n then
    if i+2 == n then 1 else 4
  else if j == i+1 then 5 else 6

def pairs (n : Nat) : List (Nat × Nat) :=
  (List.range n).flatMap fun i => ((List.range n).filter (i < ·)).map fun j => (i,j)

def value2 (weights : List Int) (w : List Nat) : Int :=
  Int.ofNat (w.length*(w.length-1)/2) +
    ((pairs w.length).map fun (i,j) =>
      weights.getD (pairType w.length i j) 0 * (if w.getD i 0 > w.getD j 0 then 1 else -1)).sum

structure LowerCert where
  weights : List Int
  zeros : List (List Nat)
  terms : List (Int × List Nat)

def linear (terms : List (Int × List Nat)) (F : List Nat → Int) : Int :=
  (terms.map fun (c,w) => c * F w).sum

def excludes (c : LowerCert) (p : Pattern) : Bool :=
  c.zeros.any (fun w => patternCount w p > 0) ||
    (0 ≤ linear c.terms (fun w => Int.ofNat (patternCount w p)))

def verify (c : LowerCert) : Bool :=
  c.zeros.all (fun w => value2 c.weights w == 0) &&
    (linear c.terms (value2 c.weights) < 0) && patterns.all (excludes c)

theorem pattern_count : patterns.length = 112 := by decide +kernel

def cert0 : LowerCert := ⟨[-2,-1,0,-1,-1,1,1],[[2,1,0],[3,1,2,0],[4,1,2,3,0]],[(-1,[3,2,1,0])]⟩
theorem check0 : verify cert0 = true := by decide +kernel

def cert1 : LowerCert := ⟨[-2,-1,0,1,-1,1,1],[[2,1,0],[2,1,3,0],[2,1,3,4,0]],[(-1,[3,2,1,0])]⟩
theorem check1 : verify cert1 = true := by decide +kernel

def cert2 : LowerCert := ⟨[-2,-1,2,1,-1,1,1],[[1,0,2],[1,0,3,2],[1,0,3,4,2]],[(1,[1,0,2,3,4]),(-1,[1,0,3,2,4])]⟩
theorem check2 : verify cert2 = true := by decide +kernel

def cert3 : LowerCert := ⟨[-1,-2,0,-1,-1,1,1],[[2,1,0],[3,1,2,0],[4,1,2,3,0]],[(-1,[3,2,1,0])]⟩
theorem check3 : verify cert3 = true := by decide +kernel

def cert4 : LowerCert := ⟨[-1,-2,0,-1,1,1,1],[[2,1,0],[3,0,2,1],[4,0,1,3,2]],[(-1,[3,2,1,0])]⟩
theorem check4 : verify cert4 = true := by decide +kernel

def cert5 : LowerCert := ⟨[-1,-2,2,-1,1,1,1],[[0,2,1],[1,0,3,2],[2,0,1,4,3]],[(1,[0,1,2,4,3]),(-1,[0,2,1,4,3])]⟩
theorem check5 : verify cert5 = true := by decide +kernel

def cert6 : LowerCert := ⟨[-1,-1,-1,-1,-1,1,1],[[2,1,0],[3,1,2,0],[4,1,2,3,0]],[(-1,[3,2,1,0])]⟩
theorem check6 : verify cert6 = true := by decide +kernel

def cert7 : LowerCert := ⟨[-1,-1,-1,-1,1,1,1],[[2,1,0],[3,0,2,1],[4,0,1,3,2]],[(-1,[3,2,1,0])]⟩
theorem check7 : verify cert7 = true := by decide +kernel

def cert8 : LowerCert := ⟨[-1,-1,-1,1,-1,1,1],[[2,1,0],[2,1,3,0],[2,1,3,4,0]],[(-1,[3,2,1,0])]⟩
theorem check8 : verify cert8 = true := by decide +kernel

def cert9 : LowerCert := ⟨[-1,0,2,-1,1,1,1],[[1,0,2],[2,0,1,3],[3,0,1,2,4]],[(1,[0,2,1]),(-1,[3,0,1,2]),(-1,[1,0,4,2,3]),(1,[2,1,0,3,4]),(1,[2,1,0,4,3]),(-2,[3,0,2,1,4]),(-1,[3,2,0,1,4]),(1,[4,0,3,1,2])]⟩
theorem check9 : verify cert9 = true := by decide +kernel

def cert13 : LowerCert := ⟨[0,-1,2,1,-1,1,1],[[0,2,1],[0,2,3,1],[0,2,3,4,1]],[(1,[1,0,2]),(-1,[2,1,3,0]),(-2,[0,3,2,4,1]),(-1,[0,3,4,2,1]),(2,[1,0,4,3,2]),(-1,[2,1,0,4,3]),(1,[3,2,1,4,0])]⟩
theorem check13 : verify cert13 = true := by decide +kernel

/-- Finite local involution for the exceptional double-endpoint systems. -/
def inv (x y : Nat) : Int := if x > y then 1 else 0

def switched (x y z : Nat) : Nat × Nat :=
  if (min x y < z && z < max x y) then (y,x) else (x,y)

def switchCheck (w : List Nat) : Bool :=
  let x := w.getD 0 0; let y := w.getD 1 0; let z := w.getD 2 0
  let (a,b) := switched x y z
  inv x y + 2 * inv y z == inv a b + inv a z + inv b z

theorem local_involution : (permutations 3).all switchCheck = true := by decide +kernel

#print axioms check0
#print axioms check1
#print axioms check2
#print axioms check3
#print axioms check4
#print axioms check5
#print axioms check6
#print axioms check7
#print axioms check8
#print axioms check9
#print axioms check13
#print axioms local_involution
end AnchoredTwoLower47
