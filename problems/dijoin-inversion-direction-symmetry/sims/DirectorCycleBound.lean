import Std

set_option warningAsError true

-- The endpoint constraints for every signed permutation vertex.
theorem endpointPair : ∀ (p p' q q' a x off : Bool),
    x = xor p p' → x = xor q q' → xor (xor p q) (a && x) = off →
    (if a then xor p' q = off ∧ xor p q' = off
     else xor p q = off ∧ xor p' q' = off) := by decide

-- The common cut parity disappears on an internal target adjacency.
theorem internalEdge : ∀ (p p' q s c c' e : Bool),
    xor p q = xor (c && s) e → xor p' q = xor (c' && s) e →
    xor p p' = (xor c c' && s) := by decide

-- The target wrap adds exactly the total parity.
theorem wrapEdge : ∀ (p p' q q' s c c' e : Bool),
    xor q q' = s → xor p q = xor (c && s) e →
    xor p' q' = xor (c' && s) e →
    xor p p' = xor (xor c c' && s) s := by decide

-- In a binary rank-one symmetric restriction h=l tensor l,
-- a nonsingular v exposes a singular codimension-one kernel.
theorem rankOneMask : ∀ (lv lx ly : Bool), lv && lv = true →
    lv && lx = false → ((lx && lx) = false ∧ (lx && ly) = false) := by decide

-- For an alternating cut every original adjacency carries one color transition.
theorem alternatingEdge : ∀ (c s : Bool), xor c (!c) && s = s := by decide

#print axioms endpointPair
#print axioms internalEdge
#print axioms wrapEdge
#print axioms rankOneMask
#print axioms alternatingEdge
