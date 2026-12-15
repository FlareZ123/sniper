import Std

/- Independent finite core for White's ternary skeleton construction.
   Each word lists the *omitted* symbol in every coordinate. -/
namespace WallC3Audit138
abbrev Word := List Nat

def words : Nat → List Word
  | 0 => [[]]
  | n+1 => [0,1,2].flatMap fun a => (words n).map (a :: ·)

def avoids (point omitted : Word) : Bool :=
  point.length == omitted.length && (point.zip omitted).all (fun (a,b) => a != b)

def countAt (T : List Word) (x : Word) : Nat :=
  (T.filter (avoids x)).length

def skeleton (d : Nat) (T : List Word) : Bool :=
  T.Nodup && T.all (fun w => w.length == d && w.all (· < 3)) &&
    (words d).all fun x => countAt T x == 0 || countAt T x == 2

def c3 : List Word := [[0,0,0],[0,1,1],[1,2,0],[1,1,2],[2,2,1],[2,0,2]]
def cut (m : Nat) (i : Nat) : Nat := if i == 0 then 0 else (m / 2^(i-1)) % 2

def cls (m s : Nat) : List Word :=
  ((List.range 6).filter (fun i => cut m i == s)).map (fun i => c3[i]!)

-- The forbidden set consists exactly of two same-class occurrences.
def forbidden (m : Nat) (x : Word) : Bool :=
  countAt (cls m 0) x == 2 || countAt (cls m 1) x == 2

def allowed (m : Nat) : List Word :=
  (words 3).filter fun z => (words 3).all fun x => ! (avoids x z && forbidden m x)

def cross (m : Nat) (x : Word) : Bool :=
  countAt (cls m 0) x == 1 && countAt (cls m 1) x == 1

def exactTrace (m : Nat) : Bool :=
  (words 3).all (fun x => !cross m x || countAt (allowed m) x == 1) &&
  (allowed m).all (fun z => (words 3).any (fun x => cross m x && avoids x z))

def extension (m : Nat) : List Word :=
  ((List.range 6).map (fun i => c3[i]! ++ [cut m i])) ++
  (allowed m).map (· ++ [2])

def cat4 : List Word :=
  [[0,0,0,0],[0,1,1,1],[1,2,0,0],[1,1,2,0],[1,1,1,2],
   [2,2,1,1],[2,0,2,1],[2,0,0,2]]
def simplex : List Word :=
  [0,1,2].flatMap fun a => [0,1,2].map fun b => [a,b,(a+b)%3,(a+2*b)%3]

-- Source-faithful coverage, including exact multiplicities and distinctness.
theorem c3_skeleton : skeleton 3 c3 = true := by decide
theorem cat4_skeleton : skeleton 4 cat4 = true := by decide
theorem simplex_skeleton : skeleton 4 simplex = true := by decide

-- The 31 normalized nontrivial cuts are exhausted, not a sample.
def table : List (Nat × List Word) :=
  (List.range 32).filterMap fun m =>
    if m == 0 || (allowed m).isEmpty then none else some (m, allowed m)

theorem exact_cut_table : table = [
  (1,[[0,1,1]]),(2,[[1,2,0]]),(4,[[1,1,2]]),
  (7,[[1,0,0],[2,1,1]]),(8,[[2,2,1]]),
  (11,[[0,0,1],[1,2,2]]),(13,[[1,1,0],[2,0,1]]),
  (14,[[0,2,1],[1,0,2]]),(16,[[2,0,2]]),
  (19,[[0,2,2],[1,0,1],[2,1,0]]),(21,[[0,1,0],[2,2,2]]),
  (22,[[0,0,2],[1,2,1]]),(25,[[1,1,1],[2,0,0]]),
  (26,[[0,2,0],[2,1,2]]),(28,[[0,1,2],[2,2,0]]),(31,[[0,0,0]])] := by decide

theorem all_nonempty_fibers_are_exact_extensions :
  table.all (fun (m, _) => exactTrace m && skeleton 4 (extension m)) = true := by decide

-- Explicit coordinate permutations and alphabet permutations for all ten
-- non-singleton extensions; checked by direct equality of finite word sets.
abbrev Iso := List Nat × List (List Nat)
def witnesses : List (Nat × Nat × Iso) := [
  (7,2,([0,2,1,3],[[0,1,2],[1,0,2],[1,0,2],[1,0,2]])),
  (11,2,([2,0,1,3],[[0,1,2],[1,0,2],[1,2,0],[1,0,2]])),
  (13,2,([0,1,3,2],[[0,2,1],[1,0,2],[1,0,2],[1,0,2]])),
  (14,2,([2,0,3,1],[[0,1,2],[1,0,2],[1,0,2],[1,2,0]])),
  (19,3,([0,1,2,3],[[1,0,2],[1,0,2],[2,1,0],[0,1,2]])),
  (21,2,([1,0,2,3],[[0,1,2],[1,2,0],[1,2,0],[1,0,2]])),
  (22,2,([2,1,0,3],[[0,2,1],[1,2,0],[1,0,2],[1,0,2]])),
  (25,2,([0,1,2,3],[[0,2,1],[1,0,2],[1,0,2],[1,0,2]])),
  (26,2,([1,2,0,3],[[0,2,1],[1,2,0],[1,2,0],[1,0,2]])),
  (28,2,([1,0,3,2],[[0,1,2],[1,2,0],[1,0,2],[1,2,0]]))]

def isPerm (n : Nat) (p : List Nat) : Bool :=
  p.length == n && p.Nodup && p.all (· < n)

def goodIso (iso : Iso) : Bool :=
  isPerm 4 iso.1 && iso.2.length == 4 && iso.2.all (isPerm 3)

def transform (iso : Iso) (w : Word) : Word :=
  (List.range 4).map (fun j => (iso.2[j]!)[w[iso.1[j]!]!]!)

def sameSet (T U : List Word) : Bool :=
  T.all U.contains && U.all T.contains

theorem all_nontrivial_cut_witnesses_covered :
  (table.filter (fun (_, z) => z.length > 1)).map (fun (m,z) => (m,z.length)) =
  witnesses.map (fun (m,n,_) => (m,n)) := by decide

theorem all_isomorphisms_valid : witnesses.all (fun (m,n,iso) =>
  goodIso iso && sameSet ((extension m).map (transform iso))
    (if n == 2 then cat4 else simplex)) = true := by decide

-- Strict natural-number accounting for the exact excess recursion.
theorem gluing_excess (s1 s2 c1 c2 a b q1 q2 : Nat)
    (ha : 1 ≤ a) (hb : 1 ≤ b) (hs : 2 ≤ s1+s2)
    (h1 : s1+c1 = a+1+q1) (h2 : s2+c2 = b+1+q2) :
    (s1+s2-2) + (c1+c2+(a-1)*(b-1)) = a*b+1+q1+q2 := by
  have h : (a-1)*(b-1)+a+b = a*b+1 := by
    have ea : a = (a-1)+1 := by omega
    have eb : b = (b-1)+1 := by omega
    calc
      (a-1)*(b-1)+a+b = (a-1)*(b-1)+((a-1)+1)+((b-1)+1) := by omega
      _ = ((a-1)+1)*((b-1)+1)+1 := by
        simp [Nat.add_mul, Nat.mul_add]; omega
      _ = a*b+1 := by rw [← ea, ← eb]
  omega

#print axioms c3_skeleton
#print axioms cat4_skeleton
#print axioms simplex_skeleton
#print axioms exact_cut_table
#print axioms all_nonempty_fibers_are_exact_extensions
#print axioms all_nontrivial_cut_witnesses_covered
#print axioms all_isomorphisms_valid
#print axioms gluing_excess
end WallC3Audit138
