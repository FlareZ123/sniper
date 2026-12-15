import Std

namespace ArchdeaconVertexCover143

set_option maxRecDepth 10000
set_option maxHeartbeats 0

-- All cyclic rows of the explicit seven-vertex witness.
def rows : List (List Nat) :=
  [[1,2,3,4,5,6], [0,2,3,4,5,6], [0,4,5,6,1,3],
   [0,1,2,4,5,6], [0,2,3,5,6,1], [0,3,4,6,1,2], [0,5,1,2,3,4]]

def pos (r : List Nat) (x : Nat) : Nat := (r.takeWhile (fun y => y != x)).length

def cmp (r : List Nat) (x y : Nat) : Int := if pos r x < pos r y then 1 else -1

def alpha (a x y z : Nat) : Int :=
  let r := rows[a]!
  cmp r x y * cmp r x z * cmp r y z

def adjusted (q : List Nat) : List Int :=
  match q with
  | [a,b,c,d] => [alpha a b c d, -alpha b a c d, alpha c a b d, -alpha d a b c]
  | _ => []

def pairing (A : List Int) : List Int :=
  match A with
  | [a,b,c,d] => [a+b-c-d, a-b+c-d, a-b-c+d]
  | _ => []

def kind (q : List Nat) : Nat :=
  let l := pairing (adjusted q)
  if l.all (fun x => x == 0) then 0 else if l.all (fun x => x % 4 == 0) then 1 else 2

def choose : List Nat → Nat → List (List Nat)
  | _, 0 => [[]]
  | [], _+1 => []
  | x::xs, k+1 => (choose xs k).map (fun r => x::r) ++ choose xs (k+1)

def W : List Nat := [1,2,3,4,5,6]
def Qs := choose (0::W) 4
def Ts := choose W 3
def Ys := choose W 4

def evenTriangles : List (List Nat) := Ts.filter (fun t => kind (0::t) != 2)
def cycle : List (List Nat) :=
  evenTriangles.map (0::·) ++ (evenTriangles.filter (fun t => !t.contains 1)).map (1::·)

def subset (xs ys : List Nat) : Bool := xs.all ys.contains

theorem witness_counts :
    (Qs.filter (fun q => kind q == 0)).length = 1 ∧
    (Qs.filter (fun q => kind q == 1)).length = 24 ∧
    (Qs.filter (fun q => kind q == 2)).length = 10 := by decide

theorem deletion_even : Ys.all (fun q => kind q != 2) = true := by decide

theorem cycle_certificate :
    cycle.length = 15 ∧ cycle.all (fun q => kind q != 2) = true ∧
    (cycle.filter (fun q => kind q == 0)) = [[0,2,3,5]] ∧
    (choose (0::W) 3).all (fun t => ((cycle.filter (subset t)).length % 2) == 0) = true := by decide

def beta (t : List Nat) : Int :=
  (if kind (0::t) == 2 then -1 else 1) * (adjusted (0::t))[0]!

def h (t : List Nat) : Nat :=
  ((pairing (beta t :: (adjusted (0::t)).drop 1)).filter (fun x => x != 0)).length

def B (Y : List Nat) : Bool :=
  match Y with
  | [a,b,c,d] => (beta [b,c,d] - beta [a,c,d] + beta [a,b,d] - beta [a,b,c]) != 0
  | _ => false

def D : List (List Nat) := [[1,3,4],[1,4,5],[2,3,4],[2,3,6]]

theorem repair_cost_certificate :
    (Ts.filter (fun t => kind (0::t) == 2 && h t == 0)).length = 3 ∧
    (Ys.filter B) = [[1,2,3,6],[1,2,4,5],[1,3,4,6],[1,4,5,6],[2,3,4,5],[2,3,5,6]] ∧
    D.all (fun t => h t == 1) = true ∧
    Ys.all (fun Y => ((D.filter (fun t => subset t Y)).length % 2 == 1) == B Y) = true := by decide

theorem complement_bit (L : Int) (hL : L % 4 = 0) :
    ((L+4)/4)%2 = 1-(L/4)%2 := by omega

theorem signed_coboundary_square_zero (ab ac ad bc bd cd : Int) :
    (bc+cd-bd) - (ac+cd-ad) + (ab+bd-ad) - (ab+bc-ac) = 0 := by omega

#print axioms witness_counts
#print axioms deletion_even
#print axioms cycle_certificate
#print axioms repair_cost_certificate
#print axioms complement_bit
#print axioms signed_coboundary_square_zero
end ArchdeaconVertexCover143
