import Std.Tactic

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def lows : List (List Nat) := [[0,1,2,3],[0,1,3,2],[0,2,1,3],
  [0,2,3,1],[0,3,1,2],[0,3,2,1]]
def move (t : List Nat) (s e i : Nat) : Nat :=
  if i < 4 then t.getD i 0 else
  let j := (t.getD (i % 4) 0) ^^^ s
  if i < 8 then 4+4*e+j else 8-4*e+j

def transforms (E : List Nat) : List Nat :=
  (lows.flatMap fun t => (List.range 4).flatMap fun s =>
    (List.range 2).map fun e => (E.map fun i => 2^(move t s e i)).sum).eraseDups

def goodSeeds : List (List Nat) := [[1,2,4,5],[1,2,3,4,8],[1,4,5,6,7],
  [1,6,7,8,9],[3,4,5,6,8]]
def badSeeds : List (List Nat) := [[1,2,3,5,8],[2,3,4,5,8,9],
  [2,3,6,7,8,9],[1,4,5,7,8,9,10]]
def allowedMasks := (goodSeeds.flatMap transforms).eraseDups
def forbiddenMasks := (badSeeds.flatMap transforms).eraseDups

theorem mask_counts : allowedMasks.length = 64 ∧ forbiddenMasks.length = 36 := by decide

def maskCover (m : Nat) : Bool :=
  if m &&& 14 == 0 then true else
  (allowedMasks.any fun a => m &&& a == a) !=
    (forbiddenMasks.any fun b => m &&& b == m)

theorem cover0 : (List.range 512).all (fun n => maskCover (2*n)) = true := by decide
theorem cover1 : (List.range 512).all (fun n => maskCover (2*(n+512))) = true := by decide
theorem cover2 : (List.range 512).all (fun n => maskCover (2*(n+1024))) = true := by decide
theorem cover3 : (List.range 512).all (fun n => maskCover (2*(n+1536))) = true := by decide

theorem no_two_multiple (p k : Int) (hp : 3 <= p) (h : p*k = 2) : False := by
  by_cases hk : k <= 0
  · have hh := Int.mul_nonpos_of_nonneg_of_nonpos (show 0 <= p by omega) hk
    omega
  · have hpos : 0 <= k-1 := by omega
    have hh := Int.mul_nonneg (show 0 <= p by omega) hpos
    grind

theorem bad0_integer (x4 x6 x7 x9 x10 x11 p a b c d e : Int)
    (h1 : x4+x9 = 1+p*a) (h2 : x7+x11 = 1+p*b)
    (h3 : x6+x10 = 1+p*c) (h4 : x4+x9+x10+x11 = 1+p*d)
    (h5 : x4+x9+x6+x7 = 1+p*e) (hp : 3 <= p) : False := by
  have h : p*(d+e-2*a-b-c) = 2 := by grind
  exact no_two_multiple p _ hp h

theorem bad1_integer (x1 x6 x7 x10 x11 p a b c d e : Int)
    (h1 : x7+x11 = 1+p*a) (h2 : x6+x10 = 1+p*b)
    (h3 : x1+x10+x11 = 1+p*c) (h4 : x1+x6+x7 = 1+p*d)
    (h5 : x1 = 1+p*e) (hp : 3 <= p) : False := by
  have h : p*(c+d-a-b-2*e) = 2 := by grind
  exact no_two_multiple p _ hp h

theorem bad2_integer (x1 x4 x5 x10 x11 p a b c d e f : Int)
    (h1 : x10-x11 = p*a) (h2 : x4-x5 = p*b)
    (h3 : x4+x10 = 1+p*c) (h4 : x1+x10+x11 = 1+p*d)
    (h5 : x1+x4+x5 = 1+p*e) (h6 : x1 = 1+p*f)
    (hp : 3 <= p) : False := by
  have h : p*(a+b-2*c+d+e-2*f) = 2 := by grind
  exact no_two_multiple p _ hp h

theorem bad3_integer (x2 x3 x6 x11 p a b c d : Int)
    (h1 : x6+x11 = 1+p*a) (h2 : x2+x3+x6+x11 = 1+p*b)
    (h3 : x2 = 1+p*c) (h4 : x3 = 1+p*d) (hp : 3 <= p) : False := by
  have h : p*(b-a-c-d) = 2 := by grind
  exact no_two_multiple p _ hp h

#print axioms mask_counts
#print axioms cover0
#print axioms cover1
#print axioms cover2
#print axioms cover3
#print axioms no_two_multiple
#print axioms bad0_integer
#print axioms bad1_integer
#print axioms bad2_integer
#print axioms bad3_integer
