# Rectangular extension of the two-row ladder bound

**Status:** proved auxiliary lemma, not yet applied to a Q10.2 shell. This is a direct parameter extension of `im-results/two-row-ladder-agent91.md`; it does not claim that a centrally split shell satisfies the ladder hypotheses.

## Statement

Let (R_{U,V}) be a lattice rhombus with side lengths (U\ge V\ge 2D+1), in the same axial coordinates as the square ladder model. Suppose it is tiled by two rows of pairwise noncongruent convex lattice polyiamonds, with:

- a monotone interface made of horizontal and diagonal segments;
- vertical or diagonal cuts from the interface to the two opposite outer edges;
- every tile meeting one of those two outer edges in a positive integral interval;
- all tile areas in ([A,A+D]).

Let (k) be the number of tiles. Then, with an absolute constant depending only on the fixed cut conventions,
[
 k \ll_D \bigl(\tau(2UV)+\log(2V)\bigr)^2\,\log^2(2V).
]
In particular, for every (arepsilon>0), (k=O_{D,\varepsilon}((UV)^\varepsilon)).

The result is uniform in the aspect ratio (U/V\ge1). The dependence on (U) enters only through the total area and the outer-edge interval bound.

## Proof reduction

The paired-interval area formulae in the square proof depend on the *transverse* height (n), not on the longitudinal width. Replace (n) by (V), and the square's total area (2n^2) by (2UV). For the (i)-th paired interval write
[
 z_i=V-y_i,\qquad w_i=d_i+h_i,qquad
 H_i=2y_i-d_i-d_{i+1}.
]
The two area formulae are unchanged apart from (n\mapsto V). In the vertical/vertical orientation their difference is the exact identity
[
 B_i'-T_i
 =2(2y_i-V)w_i+(d_{i+1}-d_i)H_i.                 	ag{1}
]
The same orientation-switch argument as in the square proof shows that on a maximal upper or lower run, (|B_i'-T_i|\le D). Also (0<H_i\le2V).

Let (M=2UV/k) be the mean tile area. Since every tile meets one of the two outer edges in a positive integral interval, (k\le2U). Every paired tile lies in a rectangle of transverse height (V) and longitudinal width (w_i), hence its area is at most (2Vw_i). Therefore
[
 2Vw_i\ge M-D=2UV/k-D.
]
If (V\ge2D), then (D/(2V)\le U/(2k)), using (k\le2U), and consequently
[
                         w_i\ge U/(2k).          	ag{2}
]

On an upper run put (g_i=2y_i-V>0). Remove the (O(D)) indices with (g_i\le4D); (y_i) decreases by at least one at each paired interval, so this removes at most (2D+1) indices. Combining (1), (2), and (H_i\le2V), for every remaining index,
[
egin{aligned}
 d_i-d_{i+1}
 &\ge {2g_iw_i-D\over H_i}\\
 &\ge {g_iU/k-D\over2V}\\
 &\ge {Ug_i\over4kV}.                            	ag{3}
end{aligned}
]
The last step uses (g_i\ge4D) and (U/k\ge1/2). The lower-run inequality is symmetric.

Set
[
 \beta={U\over4kV},\qquad \alpha={\sqrt\beta\over2},
 \qquad P_i=d_{i+1}+\alpha g_i.
]
Since (g_{i-1}=g_i+2d_i), (3) and (alpha^2\le\beta) imply
[
egin{aligned}
 P_{i-1}
 &= (1+2\alpha)d_i+\alpha g_i\\
 &\ge (1+2\alpha)d_{i+1}
       +((1+2\alpha)\beta+\alpha)g_i\\
 &\ge (1+\alpha)(d_{i+1}+\alpha g_i)
  =(1+\alpha)P_i.
end{aligned}
]
As (P_i\le V(1+\alpha)) and (P_i\ge1), each maximal run has length
[
 O\!\left(\left(1+\sqrt{{kV\over U}}\right)\log(2V)\right).
]
The square proof's exceptional-cut argument is unchanged: every extra cut forces a distinct straight interface-side tile with at most four sides, and for each area (K\le2UV) there are at most (3\tau(K)) such congruence classes. Since there are only (D+1) possible tile areas, the number (F) of exceptional cuts/orientation breaks is (O_D(\tau(2UV))). There are (O(F+\log V)) maximal runs. Hence
[
 k\ll_D (F+\log(2V))
       \left(1+\sqrt{{kV\over U}}\right)\log(2V).
]
Since (U\ge V), this gives
[
 k\ll_D (F+\log(2V))(1+\sqrt{k})\log(2V),
]
and solving the quadratic inequality in \(\sqrt{k}\) proves the stated bound.

## Relevance and limitation for Q10.2

This removes the *equal-side-length* restriction from the two-row ladder estimate. It is useful if a central split can be unfolded into a two-row ladder whose longitudinal and transverse dimensions are unequal. It does **not** establish that the arbitrary central split network in issue #4539 has such an unfolding: that geometric reduction, including the treatment of non-ladder junctions and tiles not meeting either outer edge, remains the open obligation.

## Formalization status

The paired-area residual (1), width estimate (2), and potential-growth step are elementary algebra/inequality lemmas suitable for Lean. The local Lean distribution available in this run is Lean 4.36.0-rc2 without Mathlib, so a full tactic-level formalization was not completed here. The proof above is an ordinary mathematical derivation; it is not being represented as kernel-checked.
