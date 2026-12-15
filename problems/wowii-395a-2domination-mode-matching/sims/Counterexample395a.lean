import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace WOWII395a

def coreEdges : List (Nat × Nat) :=
  [(0,3),(3,1),(0,4),(4,2),(5,6),(6,7),(7,8),(8,5),
   (1,5),(1,7),(2,6),(2,8)]

def edges : List (Nat × Nat) := coreEdges ++ (List.range 6).map (fun i => (0,9+i))

def adjacent (u v : Nat) : Bool :=
  edges.any (fun (a,b) => (a == u && b == v) || (a == v && b == u))

def degree (v : Nat) : Nat := ((List.range 15).filter (adjacent v)).length

def member (s v : Nat) : Bool := s.testBit v

def coreCount (s : Nat) : Nat := ((List.range 9).filter (member s)).length

def coreDominates (s : Nat) : Bool := (List.range 9).all fun v =>
  v == 0 || member s v || decide (2 ≤ ((List.range 9).filter (fun u => adjacent v u && member s u)).length)

-- Root exemption makes the same lower certificate reusable for every number of
-- leaves and every hub-amplified copy, provided its only external edge is at root 0.
theorem core_lower_list : (List.range 512).all
    (fun s => !coreDominates s || decide (5 ≤ coreCount s)) = true := by decide

theorem core_lower (s : Nat) (hs : s < 512) (hd : coreDominates s = true) :
    5 ≤ coreCount s := by
  have h := List.all_eq_true.mp core_lower_list s (List.mem_range.mpr hs)
  simpa [hd] using h

-- Selected core vertices {0,1,2,5,6}.
theorem core_upper : coreDominates 103 = true ∧ coreCount 103 = 5 := by decide

theorem degree_certificate : (List.range 15).map degree =
    [8,3,3,2,2,3,3,3,3,1,1,1,1,1,1] := by decide

theorem degree_two_neighborhood :
    (List.range 15).filter (fun v => (List.range 15).any (fun u => degree u == 2 && adjacent u v)) = [0,1,2] := by decide

theorem neighborhood_independent :
    ([0,1,2] : List Nat).all (fun u => ([0,1,2] : List Nat).all (fun v => !adjacent u v)) = true := by decide

-- Matching size four: four pairwise vertex-disjoint edges on nine vertices.
def matching : List (Nat × Nat) := [(3,1),(4,2),(5,6),(7,8)]
theorem matching_certificate : matching.length = 4 ∧
    matching.all (fun (u,v) => adjacent u v) = true ∧
    (matching.flatMap (fun (u,v) => [u,v])).Nodup := by decide

#print axioms core_lower
#print axioms core_upper
#print axioms degree_certificate
#print axioms degree_two_neighborhood
#print axioms neighborhood_independent
#print axioms matching_certificate

end WOWII395a
