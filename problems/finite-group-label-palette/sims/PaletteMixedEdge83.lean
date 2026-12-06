import Std

namespace PaletteMixedEdge83

abbrev Col := Nat × Nat
abbrev Profile := List Col
abbrev Edge := Nat × Nat

def cols : List Col := (List.range 3).flatMap fun a =>
  (List.range 5).filterMap fun b => if a+b > 0 then some (a,b) else none

def leCol (x y : Col) : Bool := x.1 < y.1 || (x.1 == y.1 && x.2 <= y.2)

def profiles : Nat → Nat → Nat → Col → List Profile
  | 0, a, b, _ => if a+b == 0 then [[]] else []
  | fuel+1, a, b, lo => if a+b == 0 then [[]] else
      cols.flatMap fun c =>
        if leCol lo c && c.1 <= a && c.2 <= b then
          (profiles fuel (a-c.1) (b-c.2) c).map (c :: ·)
        else []

def allProfiles : List Profile := profiles 6 2 4 (0,0)

-- The actual multigraph has one star edge and 2+4 boundary edges.
-- Repeated list entries are distinct edge instances.
def edges (P : Profile) : List Edge := (0,1) ::
  (P.zipIdx.flatMap fun (c,j) => List.replicate c.1 (0,j+2) ++ List.replicate c.2 (1,j+2))

def bit (m j : Nat) : Nat := m / 2^j % 2

def cutSize (es : List Edge) (mask : Nat) : Nat :=
  (es.filter fun e => bit mask e.1 != bit mask e.2).length

-- A nontrivial cut with zero surviving edges detects a disconnected deletion.
def isBridge (P : Profile) (i : Nat) : Bool :=
  let es := (edges P).zipIdx.filterMap fun (e,j) => if i == j then none else some e
  let n := P.length+2
  (List.range (2^n)).any fun m => m != 0 && m != 2^n-1 && cutSize es m == 0

def qBridges (P : Profile) : Nat :=
  ((edges P).zipIdx.filter fun (e,i) => (e.1 == 1 || e.2 == 1) && isBridge P i).length

def redDegree (es : List Edge) (mask v : Nat) : Nat :=
  ((es.zipIdx.filter fun (e,i) => (e.1 == v || e.2 == v) && bit mask i == 1).length)

def parity (m n : Nat) : Nat := ((List.range n).map (bit m)).sum % 2

def columnMask (P : Profile) (mask : Nat) : Nat :=
  ((List.range P.length).map fun j => 2^j * (redDegree (edges P) mask (j+2) % 2)).sum

def good (P : Profile) (mask : Nat) : Bool :=
  let r := redDegree (edges P) mask 0
  let s := redDegree (edges P) mask 1
  r % 2 == 1 && s % 2 == 0 && (3+2*r)%8 != (5+2*s)%8

def missing (P : Profile) : List Nat :=
  (List.range (2^P.length)).filter fun m => parity m P.length == 1 &&
    !(List.range 128).any (fun x => good P x && columnMask P x == m)

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem profileCount : allProfiles.length = 29 := by decide

theorem allEdgeCounts : allProfiles.all (fun P => (edges P).length == 7) = true := by decide

theorem bridgeCensus : (List.range 6).map (fun b =>
    let ps := allProfiles.filter (fun P => qBridges P == b)
    (ps.length, (ps.map (fun P => 2^(P.length-1))).sum)) =
    [(9,23),(9,40),(5,32),(4,48),(0,0),(2,48)] := by decide

theorem exactFailures : (allProfiles.filterMap fun P =>
    let m := missing P
    if m.isEmpty then none else some (P,qBridges P,m)) =
  [ ([(0,1),(0,1),(0,1),(0,1),(1,0),(1,0)],5,[7,11,13,14,16,31,32,47,49,50,52,56]),
    ([(0,1),(0,1),(0,1),(0,1),(2,0)],5,[16,31]),
    ([(0,1),(0,1),(0,1),(1,0),(1,1)],3,[7,8]),
    ([(0,1),(0,1),(0,2),(1,0),(1,0)],3,[7,28])] := by decide

theorem mixedPairLowBridge : (allProfiles.filter (fun P => qBridges P <= 2)).all
    (fun P => (missing P).isEmpty) = true := by decide

-- Arithmetic for the degree-one/cubic mixed pair with its forced blue edge.
theorem leafCubic (r : Nat) (h : r ≤ 2) (hp : r % 2 = 1) :
    (3+2*r)%8 ≠ 1 := by omega

#print axioms profileCount
#print axioms allEdgeCounts
#print axioms bridgeCensus
#print axioms exactFailures
#print axioms mixedPairLowBridge
#print axioms leafCubic

end PaletteMixedEdge83
