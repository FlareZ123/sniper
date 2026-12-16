
import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace FiveStable111
abbrev Mul := Nat → Nat → Nat
def occupied (mul : Mul) (A B : List Nat) : List Nat :=
  A.flatMap (fun a => B.map (mul a))

-- Literal right subfactor definition on a finite labelled group.
-- Products a*b are distinct, and every new center has a translate
-- meeting an existing translate. The operation must be a group table
-- on 0,...,n-1; the finite census separately constructs those groups.
def RightSubfactor (n : Nat) (mul : Mul) (A B : List Nat) : Prop :=
  A.length = 5 ∧ A.Nodup ∧ B.Nodup ∧
  (∀ a ∈ A, a < n) ∧ (∀ b ∈ B, b < n) ∧
  (occupied mul A B).Nodup ∧
  (∀ v, v < n → ∃ a ∈ A, mul a v ∈ occupied mul A B)

def packCheck (n : Nat) (mul : Mul) (A B : List Nat) : Bool :=
  A.length == 5 && decide A.Nodup && decide B.Nodup &&
  A.all (· < n) && B.all (· < n) &&
  decide (occupied mul A B).Nodup &&
  (List.range n).all (fun v => A.any (fun a =>
    (occupied mul A B).contains (mul a v)))

theorem packCheck_iff (n : Nat) (mul : Mul) (A B : List Nat) :
    packCheck n mul A B = true ↔ RightSubfactor n mul A B := by
  simp [packCheck, RightSubfactor, Bool.and_eq_true, List.all_eq_true,
    List.any_eq_true, List.mem_range, and_assoc]

def unstableCheck (n : Nat) (mul : Mul) (A B C : List Nat) : Bool :=
  packCheck n mul A B && packCheck n mul A C && B.length != C.length

theorem unstableCheck_sound (n : Nat) (mul : Mul) (A B C : List Nat)
    (h : unstableCheck n mul A B C = true) :
    RightSubfactor n mul A B ∧ RightSubfactor n mul A C ∧
      B.length ≠ C.length := by
  simp only [unstableCheck, Bool.and_eq_true, bne_iff_ne] at h
  exact ⟨(packCheck_iff ..).mp h.1.1, (packCheck_iff ..).mp h.1.2, h.2⟩

def tableMul (T : List (List Nat)) : Mul :=
  fun a b => T[a]![b]!

-- Central C2 extension of a given table; row bit m is cocycle f(a,m).
def extMul (mul : Mul) (rows : List Nat) : Mul :=
  fun a b => 2 * mul (a/2) (b/2) +
    ((a+b+(if rows[a/2]!.testBit (b/2) then 1 else 0)) % 2)

def cyclic (n : Nat) : Mul := fun a b => (a+b)%n
def direct (m : Nat) (l r : Mul) : Mul :=
  fun a b => l (a/m) (b/m) * m + r (a%m) (b%m)


def mask (xs : List Nat) : Nat :=
  xs.foldl (fun m x => m ||| (1 <<< x)) 0

def inverse (n : Nat) (mul : Mul) (a : Nat) : Nat :=
  ((List.range n).find? (fun b => mul a b == 0)).getD 0

def neigh (n : Nat) (mul : Mul) (A : List Nat) (left : Bool) : Array Nat :=
  let diffs := A.flatMap (fun a =>
    A.map (fun b => if left then mul a (inverse n mul b)
      else mul (inverse n mul a) b))
  ((List.range n).map (fun v =>
    mask (diffs.map (fun d => if left then mul v d else mul d v)))).toArray

-- Search all maximal independent completions. A vertex is still
-- available exactly when undominated by the centers already chosen.
-- To dominate the first available vertex, branch over all available
-- centers in its closed neighborhood. Each branch removes a nonempty
-- closed neighborhood. Union of singleton size masks is the spectrum.
def specAux (n : Nat) (N : Array Nat) : Nat → Nat → Nat → Nat
  | 0, undom, k => if undom == 0 then 1 <<< k else 0
  | f+1, undom, k =>
    if undom == 0 then 1 <<< k
    else
      let v := ((List.range n).find? (fun x => undom.testBit x)).getD 0
      let cand := undom &&& N[v]!
      (List.range n).foldl (fun acc x =>
        if cand.testBit x then
          acc ||| specAux n N f (undom ^^^ (undom &&& N[x]!)) (k+1)
        else acc) 0

def spectrum (n : Nat) (mul : Mul) (A : List Nat) (left : Bool) : Nat :=
  let N := neigh n mul A left
  specAux n N (n/5) (((1 <<< n)-1) ^^^ N[0]!) 1

def stableA (n : Nat) (mul : Mul) (A : List Nat) : Bool :=
  let s := spectrum n mul A false
  s != 0 && (s &&& (s-1)) == 0 && spectrum n mul A true == s

def all4 (n : Nat) : List (List Nat) :=
  (List.range n).flatMap (fun a =>
    (List.range a).flatMap (fun b =>
      (List.range b).flatMap (fun c =>
        (List.range c).filterMap (fun d =>
          if d != 0 then some [0,d,c,b,a] else none))))

-- At order 16 at most 3 centers exist. A single center is maximal iff
-- its closed neighborhood fills the group; an independent pair is
-- maximal iff its two closed neighborhoods fill the group; every
-- independent triple is maximal. This avoids the general search here.
def spectrum16 (n : Nat) (mul : Mul) (A : List Nat) (left : Bool) : Nat :=
  let N := neigh n mul A left
  let full := (1 <<< n)-1
  let D := N[0]!
  if D == full then 2 else
    let pair := (List.range n).any (fun x =>
      !D.testBit x && (D ||| N[x]!) == full)
    let triple := (List.range n).any (fun x =>
      !D.testBit x &&
      (List.range x).any (fun y => !(D ||| N[x]!).testBit y))
    (if pair then 4 else 0) ||| (if triple then 8 else 0)

def stable16A (n : Nat) (mul : Mul) (A : List Nat) : Bool :=
  let s := spectrum16 n mul A false
  (s == 2 || s == 4 || s == 8) && spectrum16 n mul A true == s


def c4e3 : Mul := direct 8 (cyclic 4) (direct 4 (cyclic 2) (direct 2 (cyclic 2) (cyclic 2)))
def q8e2 : Mul := extMul (extMul (tableMul [[0,1,2,3,4,5,6,7],[1,4,7,2,5,0,3,6],[2,3,4,5,6,7,0,1],[3,6,1,4,7,2,5,0],[4,5,6,7,0,1,2,3],[5,0,3,6,1,4,7,2],[6,7,0,1,2,3,4,5],[7,2,5,0,3,6,1,4]]) [0,0,0,0,0,0,0,0]) [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]
def c3cube : Mul := direct 9 (cyclic 3) (direct 3 (cyclic 3) (cyclic 3))
theorem c4e3_reps : ([[0,8,4,2,1],[0,8,12,2,1],[0,8,12,10,1],[0,8,12,10,9]] : List (List Nat)).all (stableA 32 c4e3) = true := by decide
theorem q8e2_reps : ([[0,8,4,2,1],[0,8,4,2,9],[0,8,4,2,5],[0,8,4,2,13],[0,8,4,10,1],[0,8,4,10,9],[0,8,4,10,5],[0,8,4,10,13],[0,8,4,6,1],[0,8,4,6,9],[0,8,4,6,5],[0,8,4,6,13],[0,8,4,14,1],[0,8,4,14,9],[0,8,4,14,5],[0,8,4,14,13]] : List (List Nat)).all (stableA 32 q8e2) = true := by decide
theorem c3cube_reps : ([[0,1,3,9,2],[0,1,3,9,4],[0,1,3,9,5],[0,1,3,9,6],[0,1,3,9,7],[0,1,3,9,8],[0,1,3,9,10],[0,1,3,9,11],[0,1,3,9,12],[0,1,3,9,13],[0,1,3,9,14],[0,1,3,9,15],[0,1,3,9,16],[0,1,3,9,17],[0,1,3,9,18],[0,1,3,9,19],[0,1,3,9,20],[0,1,3,9,21],[0,1,3,9,22],[0,1,3,9,23],[0,1,3,9,24],[0,1,3,9,25],[0,1,3,9,26]] : List (List Nat)).all (stableA 27 c3cube) = true := by decide
#print axioms c4e3_reps
#print axioms q8e2_reps
#print axioms c3cube_reps
end FiveStable111
