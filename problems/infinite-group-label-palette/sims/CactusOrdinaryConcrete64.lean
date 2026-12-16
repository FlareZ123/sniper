import CactusOrdinary64
import CactusWordConcrete64

namespace CactusOrdinaryConcrete64
open CactusClosure2 CactusGraph64 OrdinaryCactus106 CactusOrdinary64

-- Unconditional kernel theorem for every finite connected simple cactus
-- with at least three vertices, as a duplicate-free canonical edge list.
theorem ordinary_cactus_robust (G : List CactusGraph64.Edge) (r : Nat)
    (hs : Simple G) (hc : Cactus G) (hconn : OConnected r G)
    (h3 : ∃ a b c : Nat, a≠b ∧ b≠c ∧ a≠c ∧
      (a=r ∨ Endpoint G a) ∧ (b=r ∨ Endpoint G b) ∧ (c=r ∨ Endpoint G c)) :
    ∃ f : CactusGraph64.Edge → Color, ∀ e∈G, robust (labelCount G f e.1) (labelCount G f e.2) :=
  ordinary_robust CactusWordData64.certified G r hs hc hconn h3

#print axioms ordinary_cactus_robust
end CactusOrdinaryConcrete64
