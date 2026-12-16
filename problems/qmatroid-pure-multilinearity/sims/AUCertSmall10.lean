import AUBalancedRank10

namespace AUBalancedRank10
set_option maxRecDepth 1000000
set_option maxHeartbeats 0

def P0 : Pencil := ⟨17315274848, 43162220720, 68186574594, 32503582404⟩
def C0 : List Eqn := [
  ⟨1, 1806, true⟩,
  ⟨96, 1806, true⟩,
  ⟨97, 1806, true⟩
]
theorem check0 : checked P0 C0 = true := by decide
theorem exclude0 : ∀ cols, ¬ Avoids P0 cols := checked_excludes P0 C0 check0
#print axioms exclude0

end AUBalancedRank10
