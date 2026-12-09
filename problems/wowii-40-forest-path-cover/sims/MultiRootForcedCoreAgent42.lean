import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0

/- Exact finite certificate for the sharp two-fixed-edge obstruction.
   0,1,2 are the marked S vertices; 3 is the star center t;
   4,5 are q1,q2; 6,7 are r1,r2; 8 is the extra leaf z.
   The general forest and min-FVS implications are explained in the manuscript.
-/
namespace MultiRootForcedCoreAgent42

def vs : List Nat := List.range 9

def marked (x : Nat) : Bool := x < 3

def inMask (x mask : Nat) : Bool := (mask / (2 ^ x)) % 2 == 1

def inSide (x : Nat) : Bool := [0,1,2,3,8].contains x

def orientedAdj (x y : Nat) : Bool :=
  ([0,1,3].contains x && [4,5,6,7].contains y) ||
  (x == 2 && [6,7].contains y) || (x == 8 && y == 7)

def adj (x y : Nat) : Bool := orientedAdj x y || orientedAdj y x

def card (mask : Nat) : Nat := (vs.filter (fun x => inMask x mask)).length

def keep (mask : Nat) : List Nat := vs.filter (fun x => !inMask x mask)

def pairs (xs : List Nat) : List (Nat × Nat) :=
  xs.flatMap (fun x => (xs.filter (fun y => x < y)).map (fun y => (x,y)))

def hasFourCycle (xs : List Nat) : Bool :=
  (pairs xs).any fun (a,b) =>
    let ns := xs.filter fun x => x != a && x != b && adj a x && adj b x
    ns.length >= 2

def peelForest (xs : List Nat) : Bool :=
  (List.range 512).all fun mask =>
    let ys := xs.filter (fun x => inMask x mask)
    ys.isEmpty || ys.any (fun y => (ys.filter (adj y)).length <= 1)

def cap (h : Nat) : Nat := if [3,6,7,8].contains h then 1 else 2

def opts (s : Nat) : List (Nat × Nat) := pairs (vs.filter fun h => !marked h && adj s h)

def allChoices : List ((Nat × Nat) × (Nat × Nat) × (Nat × Nat)) :=
  (opts 0).flatMap fun a => (opts 1).flatMap fun b => (opts 2).map fun c => (a,b,c)

def legal (a b c : Nat × Nat) : Bool :=
  vs.all fun h => ([a.1,a.2,b.1,b.2,c.1,c.2].filter (· == h)).length <= cap h

def feasible := allChoices.filter (fun (a,b,c) => legal a b c)

theorem simple_bipartite :
    vs.all (fun a => !adj a a && vs.all (fun b => !adj a b || inSide a != inSide b)) = true := by decide

theorem every_two_deletions_leave_a_square :
    (List.range 512).all (fun mask => !(card mask <= 2) || hasFourCycle (keep mask)) = true := by decide

theorem delete_marked_leaves_forest : peelForest (keep 7) = true := by decide

theorem fixed_edges_disjoint_in_H :
    adj 3 6 && adj 7 8 && [3,6,7,8].all (fun x => !marked x) = true := by decide

theorem unique_feasible : feasible = [((4,5),(4,5),(6,7))] := by decide

theorem selected_square : adj 0 4 && adj 0 5 && adj 1 4 && adj 1 5 = true := by decide

-- Arithmetic underlying the root-free and one-active-root tight-set lemmas.
theorem zeroRootEquality (x k d m : Nat) (heq : 2*x = 2*k+m)
    (hmin : x <= k+d) (hcount : 2*d <= m) : m = 2*d := by omega

theorem oneRootEquality (x k d m : Nat) (heq : 2*x = 2*k+m+1)
    (hmin : x <= k+d+1) (hcount : 2*d <= m) : m = 2*d+1 := by omega

theorem zeroRootRestoreContradiction (x k d m : Nat) (hk : k > 0)
    (heq : 2*x = 2*k+m) (hm : m = 2*d) (hrestore : x <= k-1+d) : False := by omega

theorem oneRootRestoreContradiction (x k d m : Nat)
    (heq : 2*x = 2*k+m+1) (hm : m = 2*d+1) (hrestore : x <= k+d) : False := by omega

#print axioms simple_bipartite
#print axioms every_two_deletions_leave_a_square
#print axioms delete_marked_leaves_forest
#print axioms fixed_edges_disjoint_in_H
#print axioms unique_feasible
#print axioms selected_square
#print axioms zeroRootEquality
#print axioms oneRootEquality
#print axioms zeroRootRestoreContradiction
#print axioms oneRootRestoreContradiction
end MultiRootForcedCoreAgent42
