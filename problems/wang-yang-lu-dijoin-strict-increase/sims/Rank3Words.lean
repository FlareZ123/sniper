import Std

namespace Rank3Words
abbrev U := BitVec 3
abbrev M := BitVec 6

def b (x : U) (i : Nat) : Bool := x.getLsbD i

def dot (x y : U) : Bool := ((b x 0 && b y 0) ^^ (b x 1 && b y 1)) ^^ (b x 2 && b y 2)

def bit (x : Bool) (i : Nat) : M := if x then (1 : M) <<< i else 0

def diag (x : U) : M :=
  bit (b x 0) 0 ||| bit (b x 0 && b x 1) 1 ||| bit (b x 0 && b x 2) 2 |||
  bit (b x 1) 3 ||| bit (b x 1 && b x 2) 4 ||| bit (b x 2) 5

def cross (x y : U) : M :=
  bit ((b x 0 && b y 1) ^^ (b y 0 && b x 1)) 1 |||
  bit ((b x 0 && b y 2) ^^ (b y 0 && b x 2)) 2 |||
  bit ((b x 1 && b y 2) ^^ (b y 1 && b x 2)) 4

def det (a b c : U) : Bool :=
  a != 0 && b != 0 && c != 0 && a != b && a != c && b != c && (a ^^^ b ^^^ c) != 0

-- Use interval differences rather than the prefix labels.
def diff : List U → List U
  | [] => []
  | a :: xs => a :: ((a :: xs).zip xs).map (fun (x,y) => x ^^^ y)

def perm3 : List (List Nat) := [[0,1,2],[0,2,1],[1,0,2],[1,2,0],[2,0,1],[2,1,0]]
def perm4 : List (List Nat) :=
  [[0,1,2,3],[0,1,3,2],[0,2,1,3],[0,2,3,1],[0,3,1,2],[0,3,2,1],
   [1,0,2,3],[1,0,3,2],[1,2,0,3],[1,2,3,0],[1,3,0,2],[1,3,2,0],
   [2,0,1,3],[2,0,3,1],[2,1,0,3],[2,1,3,0],[2,3,0,1],[2,3,1,0],
   [3,0,1,2],[3,0,2,1],[3,1,0,2],[3,1,2,0],[3,2,0,1],[3,2,1,0]]

def permCorr (q : List U) : List Nat → M
  | [] => 0
  | i :: p => (p.foldl (fun s j => if j < i then s ^^^ cross q[i]! q[j]! else s) 0) ^^^ permCorr q p

def diagCorr (q : List U) (r : Nat) : M :=
  (q.zipIdx).foldl (fun s (x,i) => if r.testBit i then s ^^^ diag x else s) 0

def perms (n : Nat) : List (List Nat) := if n == 3 then perm3 else perm4

def can (w : List U) : Bool :=
  (perms w.length).any (fun p => (List.range (2^w.length)).any (fun r =>
    permCorr (diff w) p ^^^ diagCorr (diff w) r == 41))

theorem can_witness (w : List U) (h : can w = true) :
    ∃ p ∈ perms w.length, ∃ r < 2^w.length,
      permCorr (diff w) p ^^^ diagCorr (diff w) r = 41 := by
  obtain ⟨p,hp,hr⟩ := List.any_eq_true.mp h
  obtain ⟨r,hr,he⟩ := List.any_eq_true.mp hr
  exact ⟨p,hp,r,List.mem_range.mp hr,of_decide_eq_true he⟩

-- All entries are indeed permutations of the appropriate interval indices.
theorem perm3_valid : ∀ p ∈ perm3, p.Perm [0,1,2] := by decide

theorem perm4_valid : ∀ p ∈ perm4, p.Perm [0,1,2,3] := by decide

-- Three-letter closed predicate obtained by expanding the inverse Gram test.
-- Instead of using this formula in the proof, check it against literal signed
-- permutations independently over all 512 triples.
def badGram (g : M) : Bool :=
  g == 12 || g == 13 || g == 19 || g == 27 ||
  g == 44 || g == 50 || g == 58 || g == 59

def gram (x y z : U) : M :=
  bit (dot x x) 0 ||| bit (dot x y) 1 ||| bit (dot x z) 2 |||
  bit (dot y y) 3 ||| bit (dot y z) 4 ||| bit (dot z z) 5

def good (a b c : U) : Bool := det a b c && !badGram (gram a b c)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem triple_sound : ∀ a b c : U, good a b c = true → can [a,b,c] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem zero_gap1 : ∀ a b c : U, det a b c = true → can [a,0,b,c] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem zero_gap2 : ∀ a b c : U, det a b c = true → can [a,b,0,c] = true := by decide

-- If an independent triple does not compress, only its reversal can also fail.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem other_orders : ∀ a b c : U, det a b c = true → good a b c = false →
  good a c b = true ∧ good b a c = true ∧ good b c a = true ∧ good c a b = true := by decide

-- Four distinct nonzero symbols containing an independent triple must compress
-- on some triple in its original order.
def hasBasis4 (a b c d : U) : Bool := det a b c || det a b d || det a c d || det b c d

def distinct4 (a b c d : U) : Bool :=
  a != 0 && b != 0 && c != 0 && d != 0 && a != b && a != c && a != d && b != c && b != d && c != d

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem four_distinct : ∀ a b c d : U, distinct4 a b c d = true → hasBasis4 a b c d = true →
  (good a b c || good a b d || good a c d || good b c d) = true := by decide

-- Literal symmetric-matrix bilinear evaluation, with the six independent
-- entries ordered 00,01,02,11,12,22. These bridge the finite certificate
-- to the matrix identity Q M Q^T = I used in the proof.
def entry (m : M) (i : Nat) : Bool := m.getLsbD i

def evalM (m : M) (x y : U) : Bool :=
  (entry m 0 && b x 0 && b y 0) ^^
  (entry m 1 && ((b x 0 && b y 1) ^^ (b x 1 && b y 0))) ^^
  (entry m 2 && ((b x 0 && b y 2) ^^ (b x 2 && b y 0))) ^^
  (entry m 3 && b x 1 && b y 1) ^^
  (entry m 4 && ((b x 1 && b y 2) ^^ (b x 2 && b y 1))) ^^
  (entry m 5 && b x 2 && b y 2)

set_option maxHeartbeats 0 in
theorem eval_identity : ∀ x y : U, evalM 41 x y = dot x y := by decide

set_option maxHeartbeats 0 in
theorem eval_diag : ∀ u x y : U, evalM (diag u) x y = (dot u x && dot u y) := by decide

set_option maxHeartbeats 0 in
theorem eval_cross : ∀ u v x y : U, evalM (cross u v) x y =
  ((dot u x && dot v y) ^^ (dot v x && dot u y)) := by decide

private theorem xor6 (a b c d e f g h i j k l : Bool) :
  ((a ^^ g) ^^ (b ^^ h) ^^ (c ^^ i) ^^ (d ^^ j) ^^ (e ^^ k) ^^ (f ^^ l)) =
  ((a ^^ b ^^ c ^^ d ^^ e ^^ f) ^^ (g ^^ h ^^ i ^^ j ^^ k ^^ l)) := by
  -- A short distributivity lemma on xor alone.
  simp only [Bool.xor_comm,Bool.xor_left_comm]

set_option maxHeartbeats 0 in
theorem eval_xor (m n : M) (x y : U) : evalM (m ^^^ n) x y = (evalM m x y ^^ evalM n x y) := by
  simp only [evalM,entry,BitVec.getLsbD_xor,Bool.and_xor_distrib_right]
  exact xor6 _ _ _ _ _ _ _ _ _ _ _ _

def combine (r a b' c : U) : U :=
  (if b r 0 then a else 0) ^^^ (if b r 1 then b' else 0) ^^^ (if b r 2 then c else 0)

set_option maxHeartbeats 0 in
theorem det_basis : ∀ a b c : U, det a b c = true ↔ ∀ r : U, r ≠ 0 → combine r a b c ≠ 0 := by decide

-- A second small check: every four-vertex tournament can be decycled by
-- one ordinary inversion. The six bits encode its backward pairs in the
-- natural order: 01,02,03,12,13,23. This is used in the rank >=4 reduction.
def pair4 (x : M) (i j : Nat) : Bool :=
  if i == 0 then entry x (j-1) else if i == 1 then entry x (j+1) else entry x 5

def arc4 (x : M) (r i j : Nat) : Bool :=
  if i == j then false else
  (if i < j then !pair4 x i j else pair4 x j i) ^^ (r.testBit i && r.testBit j)

def trans4 (x : M) (r : Nat) : Bool :=
  (List.range 4).all (fun i => (List.range 4).all (fun j => (List.range 4).all (fun k =>
    !(arc4 x r i j && arc4 x r j k) || arc4 x r i k)))

set_option maxHeartbeats 0 in
theorem four_vertices : ∀ x : M, ((List.range 16).any (trans4 x)) = true := by decide

#print axioms can_witness
#print axioms perm3_valid
#print axioms perm4_valid
#print axioms eval_identity
#print axioms eval_diag
#print axioms eval_cross
#print axioms eval_xor
#print axioms det_basis
#print axioms four_vertices
#print axioms triple_sound
#print axioms zero_gap1
#print axioms zero_gap2
#print axioms other_orders
#print axioms four_distinct
end Rank3Words
