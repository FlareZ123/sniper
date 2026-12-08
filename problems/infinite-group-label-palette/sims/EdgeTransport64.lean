import OrdinaryCactus106

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace OrdinaryCactusA2Adapter64

open CactusClosure2
open RootedBlock106
open OrdinaryCactus106
open OrdinaryCactusA2Adapter52

/-- Split a decoration appended to a fixed prefix, recovering both labels. -/
def splitAppend (left : DecTranslation) :
    {d : Dec} → (hd : Decoration d) →
      DLabel (appendTranslation left hd).dec → DLabel left.dec × DLabel d
  | _, .empty, lab => (lab, .empty)
  | _, .append hd block, .merge prefix blockLabel =>
      let parts := splitAppend left hd prefix
      (parts.1, .merge parts.2 blockLabel)

mutual
  /-- The concrete undirected edges and their colors encoded by a tree label.
      Cycle paths are read in the reverse cyclic order used by pathRev. -/
  def treePairs : (t : Tree) → (ht : Valid t) →
      DLabel (translateTree t ht).dec → List (Edge × Color)
    | .leaf r, .leaf _, .empty => []
    | .join a b, .join ha hb _ _, lab =>
        let left := translateTree a ha
        let right := translateTree b hb
        let parts := splitAppend left right.isDecoration lab
        treePairs a ha parts.1 ++ treePairs b hb parts.2
    | .block r b .nil, .block horder .nil hout, lab =>
        have hlen := atRoot_childCount horder
        have hsize := b.size
        simp [childCount] at hlen
        have hfalse : False := by omega
        False.elim hfalse
    | .block r b (.cons t .nil), .block horder (.cons ht .nil hdis) hout,
        .merge .empty (.bridge x child) =>
        (edge r (root t), x) :: treePairs t ht child
    | .block r b (.cons t (.cons u rest)),
        .block horder (.cons ht (.cons hu hcRest hdisRest) hdis) hout,
        .merge .empty (.cycle w child y) =>
        walkPairs r (root t) (.cons u rest) hcRest
          (by intro h; cases h) w ++
        treePairs t ht child ++ [(edge (root t) r, y)]

  /-- Colors on the path from r to parent, including all interior subtrees. -/
  def walkPairs (r parent : Nat) :
      (c : Children) → (hc : CValid c) → (hn : c ≠ .nil) →
      WLabel (pathRev c hc hn).walk → List (Edge × Color)
    | .cons u .nil, .cons hu .nil hdis, hn, .one child x y =>
        (edge r (root u), x) :: treePairs u hu child ++
          [(edge (root u) parent, y)]
    | .cons u (.cons v rest),
        .cons hu (.cons hv hcRest hdisRest) hdis, hn, .snoc w child y =>
        walkPairs r (root u) (.cons v rest) hcRest
          (by intro h; cases h) w ++
        treePairs u hu child ++ [(edge (root u) parent, y)]
end

#check splitAppend
#check treePairs
#check walkPairs

end OrdinaryCactusA2Adapter64
