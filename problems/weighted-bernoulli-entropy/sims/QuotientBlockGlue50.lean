import Lean

namespace QuotientBlockGlue50

theorem glue_chain_identity (base fs fc fsc fcc cp cpp lc : Int) :
  base - lc*cpp + (fs + 2*fsc*cp + fcc*cp^2 + fc*cpp) =
  base + fs + 2*fsc*cp + fcc*cp^2 + (fc-lc)*cpp := by
  grind only

theorem projection_compose (u v : Int) :
  (1-u)*(1-v) + (u+v-u*v) = 1 := by
  grind only

theorem balanced_support (m rest : Nat) : 2*m <= 2*m+rest := by omega

theorem quarter_margin : (4 : Nat) - 3 = 1 := by decide

#print axioms glue_chain_identity
#print axioms projection_compose
#print axioms balanced_support
#print axioms quarter_margin
end QuotientBlockGlue50
