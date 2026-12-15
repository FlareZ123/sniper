import Std

namespace RectangleOptima6

-- All declarations below are rational arithmetic fragments of the real
-- geometric argument. The covering/separation and width lemmas remain in prose.

theorem sqNonneg (x : Rat) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Rat.mul_nonneg hx hx
  · have hn : 0 ≤ -x := by grind
    have hp := Rat.mul_nonneg hn hn
    grind

theorem sqStrictMono (a b : Rat) (ha : 0 ≤ a) (hab : a < b) : a*a < b*b := by
  have h1 : 0 < b-a := by grind
  have h2 : 0 < b+a := by grind
  have hp := Rat.mul_pos h1 h2
  grind

theorem sqMono (a b : Rat) (ha : 0 ≤ a) (hab : a ≤ b) : a*a ≤ b*b := by
  by_cases he : a=b
  · grind
  · exact Rat.le_of_lt (sqStrictMono a b ha (by grind))

theorem midpointForced (L a : Rat) (hL : 0 < L) (ha : 0 ≤ a) (_hal : a ≤ L)
    (h1 : a*a ≤ (L/2)*(L/2)) (h2 : (L-a)*(L-a) ≤ (L/2)*(L/2)) : a = L/2 := by
  by_cases he : a = L/2
  · exact he
  · by_cases ht : a < L/2
    · have h := sqStrictMono (L/2) (L-a) (by grind) (by grind)
      grind
    · have h := sqStrictMono (L/2) a (by grind) (by grind)
      grind

theorem midpointPairForced (L H a b : Rat) (hL : 0 < L)
    (ha : 0 ≤ a) (hal : a ≤ L) (hb : 0 ≤ b) (hbl : b ≤ L)
    (h1 : H*H+a*a ≤ H*H+(L/2)*(L/2))
    (h2 : H*H+b*b ≤ H*H+(L/2)*(L/2))
    (h3 : H*H+(L-a)*(L-a) ≤ H*H+(L/2)*(L/2))
    (h4 : H*H+(L-b)*(L-b) ≤ H*H+(L/2)*(L/2)) : a=L/2 ∧ b=L/2 := by
  exact ⟨midpointForced L a hL ha hal (by grind) (by grind),
    midpointForced L b hL hb hbl (by grind) (by grind)⟩

theorem diagonalDominates (L H : Rat) (hL : 0 < L) :
    H*H+(L/2)*(L/2) < H*H+L*L := by
  have h := sqStrictMono (L/2) L (by grind) (by grind)
  grind

theorem horizontalSuboptimal (L H : Rat) (hH : 0 < H) (hLH : H < L) :
    H*H+(L/2)*(L/2) < L*L+(H/2)*(H/2) := by
  have h := sqStrictMono H L (by grind) hLH
  grind

-- The exact cleared-denominator Cauchy bound for the average of
-- the two perpendicular-to-cut widths.
theorem cutWidthBound (L H d : Rat) :
    H*H*(L+d)*(L+d) ≤ (L*L+H*H)*(H*H+d*d) := by
  have h := sqNonneg (H*H-L*d)
  grind

theorem cutWidthEquality (L H d : Rat) (hd : L*d=H*H) :
    H*H*(L+d)*(L+d) = (L*L+H*H)*(H*H+d*d) := by
  grind

theorem adjacentWidthBound (L H : Rat) :
    4*L*L*H*H ≤ (L*L+H*H)*(L*L+H*H) := by
  have h := sqNonneg (L*L-H*H)
  grind

theorem adjacentMonotone (L H a b : Rat) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hal : a ≤ L) (hbh : b ≤ H) :
    a*a*b*b*(L*L+H*H) ≤ L*L*H*H*(a*a+b*b) := by
  have h1 := sqMono a L ha hal
  have h2 := sqMono b H hb hbh
  have ha2 := sqNonneg a
  have hb2 := sqNonneg b
  have hl2 := sqNonneg L
  have hh2 := sqNonneg H
  have h3 := Rat.mul_nonneg (show 0 ≤ H*H-b*b by grind) hl2
  have h4 := Rat.mul_nonneg h3 ha2
  have h5 := Rat.mul_nonneg (show 0 ≤ L*L-a*a by grind) hh2
  have h6 := Rat.mul_nonneg h5 hb2
  grind

-- The optimal-width cut parameter d satisfies 0<d<=L and both
-- attainable upper bounds exceed the midpoint width when L<2H.
theorem optimalTiltRange (L H d : Rat) (hh : 0 < H) (hhl : H ≤ L)
    (hd : L*d=H*H) : 0 < d ∧ d ≤ L := by
  have hl : 0 < L := by grind
  have hh2 := Rat.mul_pos hh hh
  have hs := sqMono H L (by grind) hhl
  constructor
  · by_cases hp : 0 < d
    · exact hp
    · have hn : 0 ≤ -d := by grind
      have h := Rat.mul_nonneg (show 0 ≤ L by grind) hn
      grind
  · by_cases hp : d ≤ L
    · exact hp
    · have h := Rat.mul_pos hl (show 0 < d-L by grind)
      grind

theorem incompatible (L H : Rat) (hh : 0 < H) (_hhl : H ≤ L) (h : L < 2*H) :
    L/2 < H ∧ (L/2)*(L/2) < (L*L+H*H)/4 := by
  have hh2 := Rat.mul_pos hh hh
  grind

end RectangleOptima6

#print axioms RectangleOptima6.midpointPairForced
#print axioms RectangleOptima6.horizontalSuboptimal
#print axioms RectangleOptima6.cutWidthBound
#print axioms RectangleOptima6.cutWidthEquality
#print axioms RectangleOptima6.adjacentWidthBound
#print axioms RectangleOptima6.adjacentMonotone
#print axioms RectangleOptima6.optimalTiltRange
#print axioms RectangleOptima6.incompatible
