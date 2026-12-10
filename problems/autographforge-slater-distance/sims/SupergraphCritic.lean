import SlaterMinCritic

namespace SupergraphCritic
open SlaterMinCritic
abbrev Graph := V → V → Bool

def insertEdge (g : Graph) (a b : V) : Graph :=
  fun u v => g u v || (u == a && v == b) || (u == b && v == a)

def closed (g : Graph) (u v : V) : Bool := u == v || g u v

def dist2 (g : Graph) (u v : V) : Bool :=
  (List.finRange 12).any (fun w => closed g u w && closed g w v)

def burnsThree (g : Graph) : Bool :=
  (List.finRange 12).any (fun u =>
    let r := (List.finRange 12).filter (fun w => !dist2 g u w)
    (List.finRange 12).any (fun v => (r.filter (fun w => !closed g v w)).length <= 1))

def safePair (u v : V) : Bool :=
  (2 <= u.val && u.val < 5 && v.val == 5) || (u.val == 5 && 6 <= v.val && v.val < 9)

def isExtra (u v : V) : Bool := 2 <= u.val && u.val < v.val && !adj u v

-- The only six non-hub single-edge additions preserving the obstruction.
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem single_edge_classification : ∀ u v : V, isExtra u v = true →
    burnsThree (insertEdge adj u v) = !safePair u v := by decide

def extras : List (V × V) := [(2,5),(3,5),(4,5),(5,6),(5,7),(5,8)]

def extension (m : Fin 64) : Graph :=
  fun u v => adj u v || (List.range 6).any (fun i =>
    m.val.testBit i && ((u,v) == extras[i]! || (v,u) == extras[i]!))

def permitted (m : Fin 64) : Bool :=
  let a := m.val % 8
  let b := m.val / 8
  b == 0 || ((b == 1 || b == 2 || b == 4) && (a == 0 || a == b))

-- The complete 64-subset truth table in terms of two three-bit masks.
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem extension_classification : ∀ m : Fin 64,
    burnsThree (extension m) = !permitted m := by decide

#print axioms single_edge_classification
#print axioms extension_classification
end SupergraphCritic
