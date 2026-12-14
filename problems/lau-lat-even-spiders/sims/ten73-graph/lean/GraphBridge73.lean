import Aggregate
import GraphModel73
namespace SpiderGraph73
open SpiderTen35
/-- Exact source-side two-weight classification on the actual spider graph. -/
theorem source_graph_exact_two10 (k : Nat) (hk : 3 ≤ k) :
    (∃ h rs, GraphTwo k h rs) ↔ k ≤ 69 := by
  exact (source_graph_two_iff_literal k (by omega)).trans (exact_two10 k hk)

/-- Independently stated closed proposition: no assumed bipartition weights. -/
example : ∀ k : Nat, 3 ≤ k →
    ((∃ h rs, GraphTwo k h rs) ↔ k ≤ 69) := source_graph_exact_two10

#print axioms force_row_parity
#print axioms source_graph_two_iff_literal
#print axioms source_graph_exact_two10
end SpiderGraph73
