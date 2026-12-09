import Std

/- Exact finite certificate for the 15-vertex core: P_i-G_i-D_i,
   P cycle step 1, D cycle step 2. Graph bridge analytic. -/
namespace SpokeCore10
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def ix := List.range 5
def verts := List.range 15
def circ (p v : Nat) : Nat := min ((p+5-v)%5) ((v+5-p)%5)
def pd (p v : Nat) : Nat :=
 if v < 5 then 1+circ p v
 else if v < 10 then if v-5 == p then 0 else 3
 else 1+circ ((3*p)%5) ((3*(v-10))%5)
def vectors : Nat → List (List Nat)
 | 0 => [[]]
 | n+1 => (List.range 4).flatMap (fun x => (vectors n).map (fun xs => x::xs))
def cost (w : List Nat) (p v : Nat) : Nat :=
 if w[p]! == 3 then 100 else w[p]! + pd p v
def low (w : List Nat) (v : Nat) := ix.foldl (fun m p => min m (cost w p v)) 100
def win (w : List Nat) (v : Nat) := ix.filter (fun p => cost w p v == low w v)
def legal (w : List Nat) := w.contains 0 && verts.all (fun v => (win w v).length == 1) &&
 ix.all (fun p => w[p]! == 3 || win w (p+5) == [p])
def table := (vectors 5).filter legal

theorem table_complete : table = [[0,0,0,0,0], [0,3,3,3,3], [3,0,3,3,3], [3,3,0,3,3], [3,3,3,0,3], [3,3,3,3,0]] := by decide

def states := List.range table.length

def vals (i : Nat) := verts.map (low table[i]!)
def wins (i : Nat) := verts.map (fun v => (win table[i]! v).head!)
def validMove (i j : Nat) (delta : Int) :=
 verts.all (fun v =>
  let diff := Int.ofNat (vals j)[v]! + delta - Int.ofNat (vals i)[v]!
  (-1 : Int) <= diff && diff <= 1 && (diff == 0 || (wins i)[v]! == (wins j)[v]!))
def down (i j : Nat) (delta : Int) :=
 verts.foldl (fun m v => if Int.ofNat (vals j)[v]! + delta - Int.ofNat (vals i)[v]! == -1 then m + 2^v else m) 0
def fromAll := states.flatMap (fun j => ([-1,0,1] : List Int).filterMap (fun delta =>
 if validMove 0 j delta && !(j == 0 && delta == -1) then some (down 0 j delta) else none))

theorem no_birth : !(fromAll.any (fun a => fromAll.any (fun b => fromAll.any (fun c =>
 (a &&& b) == 0 && (a &&& c) == 0 && (b &&& c) == 0 && (a ||| b ||| c) == 32767)))) = true := by decide

-- Literal graph distances and uniqueness: number of length-k walks, at first positive entry.
def linked (a b : Nat) : Bool :=
 if a < 5 && b < 5 then circ a b == 1
 else if a >= 10 && b >= 10 then circ ((3*(a-10))%5) ((3*(b-10))%5) == 1
 else (a+5 == b && a < 10) || (b+5 == a && b < 10)
def walk (a b : Nat) : Nat → Nat
 | 0 => if a==b then 1 else 0
 | k+1 => (verts.filter (linked a)).foldl (fun s c => s+walk c b k) 0
def firstDistance (a b : Nat) := (List.range 4).find? (fun k => walk a b k != 0)
theorem core_metric : verts.all (fun a => verts.all (fun b =>
 match firstDistance a b with | none => false | some k => walk a b k == 1)) = true := by decide
theorem portal_metric : ix.all (fun p => verts.all (fun v => firstDistance (p+5) v == some (pd p v))) = true := by decide

#print axioms table_complete
#print axioms no_birth
#print axioms core_metric
#print axioms portal_metric
end SpokeCore10
