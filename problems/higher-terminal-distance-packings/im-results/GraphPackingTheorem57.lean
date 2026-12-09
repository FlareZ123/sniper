import FullPacking39Pinned
import GraphPackingBridge57

/-! Compose the frozen universal distance-packing proof with the concrete
    shortest-walk and finite maximum-packing bridge. -/
namespace GraphPacking57.Graph
universe u
variable {V : Type u} (G : GraphPacking57.Graph V)

noncomputable def toDiscreteGeodesic : OrderedSampling.DiscreteGeodesic V where
  d := G.dist
  self := G.dist_self
  sym := G.dist_sym
  tri := G.dist_tri
  point := G.geodesic_point

/-- The parameter rho is realized by a packing and is maximal among all
    packings. The bound applies to the actual sum of graph distances, for
    every list of terminal vertices (in particular every distinct set). -/
theorem exact_graph_distance_bound (k : Nat) (univ : List V)
    (hu : ∀ a : V, a ∈ univ) (terminals : List V) :
    ∃ rho : Nat,
      (∃ packing : List V, G.Separated (k+1) packing ∧ packing.length = rho) ∧
      (∀ packing : List V, G.Separated (k+1) packing → packing.length ≤ rho) ∧
      MatchingPacking.total G.dist terminals ≤
        (k+1)*(rho-1)*(terminals.length*terminals.length/4) +
          k*DistancePacking.chooseTwo terminals.length := by
  have hL : 0 < k+1 := Nat.succ_pos k
  obtain ⟨rho,hex,hmax⟩ := G.packing_max_exists (k+1) hL univ hu
  refine ⟨rho,hex,hmax,?_⟩
  have hb : OrderedSampling.PackingBound G.toDiscreteGeodesic (k+1) rho := hmax
  simpa [toDiscreteGeodesic] using
    (DistancePacking.exact_distance_bound G.toDiscreteGeodesic (k+1) rho hL hb terminals)

end GraphPacking57.Graph

#print axioms GraphPacking57.Graph.exact_graph_distance_bound
