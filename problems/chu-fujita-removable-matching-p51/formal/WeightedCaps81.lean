import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace WeightedCaps81

inductive Cost where
  | finite (n : Nat)
  | inf
  deriving DecidableEq, Repr, Inhabited
open Cost

def plus : Cost → Cost → Cost
  | finite a, finite b => finite (a+b)
  | _, _ => inf

def low : Cost → Cost → Cost
  | finite a, finite b => finite (min a b)
  | inf, b => b
  | a, inf => a

def shift (q : Nat) : Cost → Cost
  | finite a => finite (q+a)
  | inf => inf

theorem shift_low (q : Nat) (a b : Cost) :
    shift q (low a b) = low (shift q a) (shift q b) := by
  cases a <;> cases b <;> simp [shift, low] <;> omega

theorem shift_plus (p q : Nat) (a b : Cost) :
    plus (shift p a) (shift q b) = shift (p+q) (plus a b) := by
  cases a <;> cases b <;> simp [shift, plus] <;> omega

def costSum : List Cost → Cost
  | [] => finite 0
  | a :: xs => plus a (costSum xs)

def costMin : List Cost → Cost
  | [] => inf
  | a :: xs => low a (costMin xs)

theorem costSum_shift (xs : List (Cost × Nat)) :
    costSum (xs.map (fun x => shift x.2 x.1)) =
      shift (xs.map Prod.snd).sum (costSum (xs.map Prod.fst)) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [List.map_cons, costSum, List.sum_cons, ih]
    exact shift_plus a.2 (xs.map Prod.snd).sum a.1 (costSum (xs.map Prod.fst))

theorem costMin_shift (q : Nat) (xs : List Cost) :
    costMin (xs.map (shift q)) = shift q (costMin xs) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [List.map_cons, costMin, ih]
    exact (shift_low q a (costMin xs)).symm

def perms : List (List Nat) := [
  [0,1,2,3,4,5,6,7,8,9,10,11,12,13],
  [0,4,5,6,1,2,3,7,8,9,10,12,11,13],
  [1,0,2,3,4,7,8,5,6,9,11,10,12,13],
  [1,4,7,8,0,2,3,5,6,9,11,12,10,13],
  [4,0,5,6,1,7,8,2,3,9,12,10,11,13],
  [4,1,7,8,0,5,6,2,3,9,12,11,10,13]]

def mk (xs : List Nat) : List Cost := xs.map fun x => if x == 1000 then inf else finite x

def prototypes : List (Nat × List Cost) := [
  (0,mk [0,0,0,1,0,0,1,0,1,0,0,0,0,2]),
  (1,mk [1,1,0,1000,1,0,1000,0,1000,0,1000,1000,1000,1000]),
  (8,mk [1,1,0,1,1,0,1,1,1,0,1,1,1,2]),
  (9,mk [1,1,1,2,1,1,2,1,2,0,1,1,1,3]),
  (13,mk [1,1,1,2,2,1,2,1,2,0,1,1,1,3])]

def oriented : List (Nat × List Cost) := prototypes.flatMap fun (w,s) =>
  perms.map fun p => (w,p.map fun i => s[i]!)

def pairs : List (Nat × Nat) := [
  (0,0),(1,1),(2,3),(3,2),(4,4),(5,6),(6,5),(7,8),(8,7),
  (9,13),(10,11),(10,12),(11,10),(11,12),(12,10),(12,11),(13,9)]

def glue (a b : List Cost) : Cost :=
  costMin (pairs.map fun (i,j) => plus a[i]! b[j]!)

def closeCheck (a b : Nat × List Cost) : Bool :=
  match glue a.2 b.2 with
  | inf => false
  | finite g => 13*g ≤ a.1+b.1+24

theorem all_pairs : oriented.all (fun a => oriented.all (closeCheck a)) = true := by decide

theorem bound_from_deficit (n q1 q2 w1 w2 g L : Nat)
    (hn : w1+w2+13*(q1+q2) ≤ n)
    (hg : 13*g ≤ w1+w2+24)
    (hl : L ≤ g+q1+q2) : L ≤ (n+24)/13 := by omega

end WeightedCaps81
#print axioms WeightedCaps81.shift_low
#print axioms WeightedCaps81.shift_plus
#print axioms WeightedCaps81.costSum_shift
#print axioms WeightedCaps81.costMin_shift
#print axioms WeightedCaps81.all_pairs
#print axioms WeightedCaps81.bound_from_deficit
