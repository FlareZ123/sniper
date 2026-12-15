import Std

namespace ForestReversePrefixes100

-- Exact numerator after substituting X^1089 = 2.
-- These are polynomial identities in every commutative ring; no division
-- by a potentially nonunit is used.
theorem three_prefix_cross {R : Type} [Lean.Grind.CommRing R]
    (C d U V W : R) :
    (C*d-1)*(U-1)*(V-1)*(W-1)
      - (C-1)*(U-d)*(V-d)*(W-d)
    = (d-1) * (C*U*V*W - U*V - U*W - V*W
        + (1+(1-C)*d)*(U+V+W)
        - (1+(1-C)*(d+d^2))) := by
  grind

theorem four_prefix_cross {R : Type} [Lean.Grind.CommRing R]
    (C d U V W Y : R) :
    (C*d-1)*(U-1)*(V-1)*(W-1)*(Y-1)
      - (C-1)*(U-d)*(V-d)*(W-d)*(Y-d)
    = (d-1) * (
        C*(U*V*W*Y)
        - (U*V*W + U*V*Y + U*W*Y + V*W*Y)
        + (1+(1-C)*d)*(U*V + U*W + U*Y + V*W + V*Y + W*Y)
        - (1+(1-C)*(d+d^2))*(U+V+W+Y)
        + (1+(1-C)*(d+d^2+d^3))) := by
  grind

theorem five_prefix_cross {R : Type} [Lean.Grind.CommRing R]
    (C d U V W Y Z : R) :
    (C*d-1)*(U-1)*(V-1)*(W-1)*(Y-1)*(Z-1)
      - (C-1)*(U-d)*(V-d)*(W-d)*(Y-d)*(Z-d)
    = (d-1) * (
        C*(U*V*W*Y*Z)
        - (U*V*W*Y + U*V*W*Z + U*V*Y*Z + U*W*Y*Z + V*W*Y*Z)
        + (1+(1-C)*d)*(U*V*W + U*V*Y + U*V*Z + U*W*Y + U*W*Z + U*Y*Z + V*W*Y + V*W*Z + V*Y*Z + W*Y*Z)
        - (1+(1-C)*(d+d^2))*(U*V + U*W + U*Y + U*Z + V*W + V*Y + V*Z + W*Y + W*Z + Y*Z)
        + (1+(1-C)*(d+d^2+d^3))*(U+V+W+Y+Z)
        - (1+(1-C)*(d+d^2+d^3+d^4))) := by
  grind

end ForestReversePrefixes100

#print axioms ForestReversePrefixes100.three_prefix_cross
#print axioms ForestReversePrefixes100.four_prefix_cross
#print axioms ForestReversePrefixes100.five_prefix_cross
