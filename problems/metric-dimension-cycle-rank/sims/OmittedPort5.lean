import Std

/- Arithmetic core for the omitted fixed-contact argument.
   Heights and normalized distances are integer-valued (bipartite graph).
   This file does not model graph paths; the manuscript proves the
   exact distance formulas and contact/ancestry hypotheses. -/
namespace OmittedPort5

-- A common descending ceiling preserves equality, even if the two bases differ.
theorem lowerCeiling_eq (a b c d : Int) (hcd : d ≤ c)
    (he : min a c = min b c) : min a d = min b d := by
  omega

-- The min-port survives the shared alternative at a strictly internal point.
theorem minimum_port (a b m H j : Int) (ham : a = m) (hbm : m ≤ b)
    (hj : j < H)
    (he : min a (2*(H-j)+m) = min b (2*(H-j)+m)) : b = a := by
  omega

-- If all parent-level codes agree, all three raw ports agree.
theorem all_raw_ports (a b c H k : Int) (hk : k < H)
    (hab : min a (2*(H-k)+min a (min b c)) =
           min b (2*(H-k)+min a (min b c)))
    (hac : min a (2*(H-k)+min a (min b c)) =
           min c (2*(H-k)+min a (min b c))) : a = b ∧ b = c := by
  omega

-- The one-down normalized value at a deepest port forces the other port
-- to have depth L or L-1; in the latter case its height bound is exact.
theorem depth_dichotomy (L l s d : Int) (hl : l ≤ L)
    (ht : s-l ≤ d) (he : d-l = s-2*L+2) :
    l = L ∨ (l = L-1 ∧ d = s-l) := by
  omega

-- In the non-BFS deepest case a shallower port cannot beat the
-- one-down value of the deepest contacted port.
theorem shallow_lower_bound (L l s d : Int) (hl : l < L)
    (ht : s-l ≤ d) : s-2*L+2 ≤ d-l := by
  omega

-- Equal normalized codes for unequal heights, with a higher one-down
-- and a lower height-tight bound, force exactly one level of separation.
theorem unequal_collision (hx hy s dx dy : Int)
    (hxy : hy < hx) (hdx : dx = s-hx+2)
    (hdy : s-hy ≤ dy) (he : dx-hx = dy-hy) :
    hx = hy+1 ∧ dy = s-hy := by
  omega

-- Adjacent depth-D and depth-(D+1) ports: the graph edge implies the
-- distance difference is at most 1, bipartite parity forces odd difference.
-- Thus normalized code can only stay constant or decrease by 2.
theorem child_code (D d0 d1 k : Int)
    (hlo : d0-1 ≤ d1) (hhi : d1 ≤ d0+1)
    (hpar : d1-d0 = 2*k+1) :
    d1-(D+1) = d0-D ∨ d1-(D+1) = d0-D-2 := by
  omega

-- If the lower-depth port is the BFS port and all other raw codes
-- are its value or its value minus 2, the ordinary witness excludes
-- the decrease at the contacted cotree port.
theorem shared_base_port (p a b H j : Int) (hj : j < H)
    (ha : a = p ∨ a = p-2) (hb : b = p ∨ b = p-2)
    (he : min p (2*(H-j)+min p (min a b)) =
          min a (2*(H-j)+min p (min a b))) : a = p := by
  omega

-- A one-down path is characterized by height displacement and length.
-- The graph proof classifies its single decreasing edge.
theorem one_down_count (up down start finish : Int)
    (hnet : finish-start = up-down)
    (hlen : up+down = finish-start+2) : down = 1 := by
  omega

#print axioms lowerCeiling_eq
#print axioms minimum_port
#print axioms all_raw_ports
#print axioms depth_dichotomy
#print axioms shallow_lower_bound
#print axioms unequal_collision
#print axioms child_code
#print axioms shared_base_port
#print axioms one_down_count
end OmittedPort5
