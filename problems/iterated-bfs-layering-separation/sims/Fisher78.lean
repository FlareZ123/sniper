import Std

namespace Fisher78
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def vs : List Nat := List.range 78
def side (v : Nat) := v / 39
def site (v : Nat) := (v / 3) % 13
def port (v : Nat) := v % 3
def delta (v : Nat) := if port v == 2 then 4 else port v

def adj (u v : Nat) : Bool :=
  if side u == side v then site u == site v && port u != port v
  else if side u == 0 then port u == port v && (site u + delta u) % 13 == site v
  else port u == port v && (site v + delta v) % 13 == site u

def nbr (u : Nat) : List Nat := vs.filter (adj u)

def check (roots : List Nat) (dist : Array Nat) (tri : List Nat) : Bool :=
  dist.size == 78 && tri.length == 3 &&
  vs.all (fun v =>
    let d := dist[v]!
    (d == 0) == roots.contains v &&
    (nbr v).all (fun u => d <= dist[u]! + 1 && dist[u]! <= d+1) &&
    (d == 0 || (nbr v).any (fun u => dist[u]! + 1 == d))) &&
  tri.all (fun v => dist[v]! > 0 && ((nbr v).filter (fun u => dist[u]! == dist[v]!)).length == 2) &&
  tri.all (fun v => tri.all (fun u => u == v || (adj u v && dist[u]! == dist[v]!)))

def d0 : Array Nat := #[0,1,1,4,5,5,8,7,8,5,4,5,4,5,5,8,8,7,8,8,7,8,8,8,8,7,7,4,4,3,5,5,4,8,7,8,4,3,4,1,2,2,3,2,3,7,6,7,6,6,5,3,3,2,7,6,6,9,9,9,7,7,6,7,7,6,5,6,6,6,5,6,7,6,7,5,6,6]
def d1 : Array Nat := #[0,0,1,3,4,4,7,7,8,5,4,5,4,5,5,7,8,7,8,8,7,8,8,7,8,7,7,4,4,3,4,4,3,7,7,7,4,3,4,1,2,2,2,1,2,6,5,6,6,6,5,3,3,2,6,6,5,9,9,9,7,7,6,7,7,6,5,6,6,5,5,6,6,5,6,5,6,6]
def d2 : Array Nat := #[0,1,1,4,5,5,7,6,7,5,4,5,4,5,5,7,7,6,7,7,6,8,8,8,7,6,6,3,3,2,5,5,4,7,6,7,3,2,3,0,1,1,3,2,3,7,6,7,5,5,4,3,3,2,7,6,6,8,8,8,7,7,6,7,7,6,4,5,5,5,4,5,7,6,7,4,5,5]

theorem cubic : vs.all (fun v => (nbr v).length == 3) = true := by decide
theorem vertexCert : check [0] d0 [21,22,23] = true := by decide
theorem triangleEdgeCert : check [0,1] d1 [57,58,59] = true := by decide
theorem matchingEdgeCert : check [0,39] d2 [21,22,23] = true := by decide
#print axioms cubic
#print axioms vertexCert
#print axioms triangleEdgeCert
#print axioms matchingEdgeCert
end Fisher78
