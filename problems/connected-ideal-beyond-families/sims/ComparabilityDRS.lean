import Std
set_option maxHeartbeats 0
set_option maxRecDepth 200000
namespace ComparabilityDRS

def V := List.range 8
def E : List (Nat × Nat) := [(0,6),(0,7),(1,5),(1,7),(2,6),(3,5),(3,7),(4,5),(4,6)]
def adj (v w : Nat) : Bool := E.contains (v,w) || E.contains (w,v)
def members (s : Nat) : List Nat := V.filter (fun v => s.testBit v)
def subset (s t : Nat) : Bool := members s |>.all (fun v => t.testBit v)
def conn (s : Nat) : Bool :=
  match members s with
  | [] => false
  | v::_ =>
    let reach := (List.range 8).foldl (fun (R : List Nat) _ =>
      (members s).filter (fun w => R.contains w || R.any (fun u => adj u w))) [v]
    reach.length == (members s).length

def fourSets := (List.range 256).filter (fun s => (members s).length == 4)
def connected := fourSets.filter conn
def disconnected := fourSets.filter (fun s => !(conn s))
def anti (v : Nat) (s : Nat) : Bool := (members s).all (fun u => u != v && !(adj u v))
def noReducer := V.all (fun v => connected.any (anti v))
def bipartite := E.all (fun e => e.1 < 5 && e.2 >= 5 && e.2 < 8)
def simple := E.all (fun e => e.1 < e.2 && e.2 < 8)

def sequence : List Nat := [42,50,35,38,56,41,193,44,168,200,162,161,49,37,52,176,224,196,137,152,133,21,7,11,84,13,76,74,88,67,194,145,148,138,28]
def verifyChordal : List Nat → List Nat → Bool
  | C, [] => C.isEmpty
  | C, e::es =>
    let containing := C.filter (fun s => subset e s)
    let N := containing.foldl (fun x y => x ||| y) e
    (members e).length == 3 && !containing.isEmpty &&
      (fourSets.filter (fun s => subset s N)).all (fun s => C.contains s) &&
      verifyChordal (C.filter (fun s => !(subset e s))) es

def genOrder : List Nat := [184,120,116,114,178,170,58,113,209,169,201,197,85,195,163,139]
def diff (s t : Nat) := (members s).filter (fun v => !(t.testBit v))
def verifyLQ : List Nat → List Nat → Bool
  | _, [] => true
  | old, g::gs =>
    old.all (fun h => old.any (fun k =>
      (diff k g).length == 1 && (diff k g).all (fun v => h.testBit v))) &&
      verifyLQ (g::old) gs

theorem bipartite_exact : bipartite = true := by decide
theorem simple_exact : simple = true := by decide
theorem connected_count : connected.length = 16 := by decide
theorem disconnected_count : disconnected.length = 54 := by decide
theorem no_shedding : noReducer = true := by decide
theorem chordal_certificate : verifyChordal disconnected sequence = true := by decide
theorem lq_certificate : genOrder.length = connected.length ∧ connected.all (fun s => genOrder.contains s) = true ∧ verifyLQ [] genOrder = true := by decide
#print axioms bipartite_exact
#print axioms simple_exact
#print axioms connected_count
#print axioms disconnected_count
#print axioms no_shedding
#print axioms chordal_certificate
#print axioms lq_certificate
end ComparabilityDRS
