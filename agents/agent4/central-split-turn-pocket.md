# Turn-pocket estimate for a thin separator

**Status:** conditional geometric lemma / research lead; not yet proved for every central split network.

Suppose a separator is contained locally in a strip of transverse width (W), and every tile in the strip has area at least (A). For any such tile (T), its longitudinal projection length (L_T) satisfies
[
 |T|\le 2W L_T,
 qquad	ext{hence}qquad
 L_T\ge {A\over2W}.                              \tag{1}
]
(The factor 2 is the axial-coordinate area factor for the triangular lattice.)

Now suppose the separator has a **macroscopic reflex turn**: two long arms, each supported by a tile whose longitudinal extent is at least the lower bound in (1), meet at a 60-degree exterior wedge that lies inside the ambient hexagon and outside the separator. The lattice-triangle area of the resulting triangular pocket is the product of its two leg lengths, so
[
 |	ext{pocket}|\ge {A^2\over4W^2}.
]
If all filler tiles have area at most (A+D\le2A), the pocket contains at least
[
 {A\over8W^2}
]
filler tiles.

For the central-band scale (A\asymp p^2/r), (W\asymp kp/r), this becomes
[
                 \#\text{pocket tiles}\gg {r\over k^2}.       \tag{2}
]
Thus a macroscopic nonmonotone turn in a (k)-tile central separator forces a large convex-side population when (k\ll\sqrt r). This may be the bridge to a recursive convex-core argument: isolate the pocket as a large core and examine its boundary shell, rather than trying to convexify the entire separator at once.

**Important restrictions:** (2) is not yet a theorem for arbitrary central split networks. A reflex corner formed only by short kink edges need not have long legs; those are the local configurations treated by the corner-kink lemma. The turn must be macroscopic, both arms must inherit the longitudinal lower bound, and the wedge must be an actual tile-filled pocket. The next proof obligation is to show that every non-ladder central split has such a macroscopic reflex turn, or else can be decomposed into the local kink configurations already controlled by A4.
