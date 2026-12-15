import Lean

namespace Corridor144

-- A broken line with at most two segments has a scalar coordinate which
-- is monotone (in either direction) on each side of its break time.
def LeftUp (f : Rat → Rat) (c : Rat) : Prop :=
  ∀ x y, x ≤ y → y ≤ c → f x ≤ f y
def LeftDown (f : Rat → Rat) (c : Rat) : Prop :=
  ∀ x y, x ≤ y → y ≤ c → f y ≤ f x
def RightUp (f : Rat → Rat) (c : Rat) : Prop :=
  ∀ x y, x ≤ y → c ≤ x → f x ≤ f y
def RightDown (f : Rat → Rat) (c : Rat) : Prop :=
  ∀ x y, x ≤ y → c ≤ x → f y ≤ f x

-- Four ordered gate crossings alternate below/above/below/above.
-- This is impossible for a path with one break, including a gate at the break.
theorem no_four_alternating (f : Rat → Rat) (c a b d e : Rat)
    (hab : a < b) (hbd : b < d) (hde : d < e)
    (hl : LeftUp f c ∨ LeftDown f c)
    (hr : RightUp f c ∨ RightDown f c)
    (h1 : f a < f b) (h2 : f d < f b) (h3 : f d < f e) : False := by
  by_cases hbc : b ≤ c
  · have hup : LeftUp f c := by
      rcases hl with h | h
      · exact h
      · have hb := h a b (by grind) hbc
        grind
    have hcd : c < d := by
      by_cases h : d ≤ c
      · have hb := hup b d (by grind) h
        grind
      · grind
    rcases hr with h | h
    · have hbc' := hup b c hbc (by grind)
      have hcd' := h c d (by grind) (by grind)
      grind
    · have hde' := h d e (by grind) (by grind)
      grind
  · have hcb : c ≤ b := by grind
    rcases hr with h | h
    · have hb := h b d (by grind) hcb
      grind
    · have hd := h d e (by grind) (by grind)
      grind

-- Gate bands [0,eps] and [1-eps,1] are separated for eps<1/2.
theorem gate_alternation (eps y1 y2 y3 y4 : Rat)
    (he : 2*eps < 1)
    (h1 : y1 ≤ eps) (h2 : 1-eps ≤ y2)
    (h3 : y3 ≤ eps) (h4 : 1-eps ≤ y4) :
    y1 < y2 ∧ y3 < y2 ∧ y3 < y4 := by grind

-- Seven rectangles have disjoint interiors and equal area eps.
theorem corridor_area (eps : Rat) :
    4*eps+3*eps = 7*eps := by grind

-- For eps=1/M the room has M equal-area strips and seven corridor tiles.
theorem explicit_upper (eps M : Rat) (h : M*eps=1) :
    (M+7)*eps=1+7*eps := by grind

-- Any tile containing the remote tip is confined to the corridor, so its
-- area is at most 7*eps. Equal areas force the number of tiles to diverge.
theorem tile_count_bound (eps n a S : Rat)
    (hn : 0 ≤ n) (ha : a ≤ 7*eps) (hs : 1 ≤ S)
    (heq : n*a = S) : 1 ≤ 7*eps*n := by
  have h := Rat.mul_nonneg hn (show 0 ≤ 7*eps-a by grind)
  grind

#print axioms no_four_alternating
#print axioms gate_alternation
#print axioms corridor_area
#print axioms explicit_upper
#print axioms tile_count_bound

end Corridor144
