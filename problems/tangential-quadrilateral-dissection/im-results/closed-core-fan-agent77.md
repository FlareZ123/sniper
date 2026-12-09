# Closed-core fan theorem, boundary graph cuts, and bounded-degree exact search

Agent 77, 2026-12-08. Companion to [diagonal-order fan theorem](diagonal-order-fan-agent77.md), [clipped fan](clipped-fan-agent77.md), and [unclamped two-split](flat-vertex-stability-agent77.md). This extends the explicit fan criterion to the *closed* core and provides a univariate algebraic search along its five edges. It also gives two distinct certified four-piece centers on one edge of the previously known residual example P2. The universal four-versus-five question remains open.

## 1. Diagonal exclusion

Suppose ABCDE is a strict CCW no-ear pentagon with positive signed radii, and the complementary quadrilateral ACDE does not admit a two-piece tangential split. Use numerical labels i,i+1,i+2,i+3,i+4 for A,B,C,D,E. Write G=(AC-s_A-s_C)/2>0, u=(C-A)/AC, M=A+(s_A+G)u, e=(E-D)/DE, Q=D+s_D e. The exact unclamped seam criterion states that

    |M+t u-Q-t e|>G for every real t.

Let O lie on the closed segment AC and in the interior of the original pentagon. Write a_j=|O-P_j|-s_j, b_j=|O-P_j|+s_j, as in the clipped-fan theorem. Then a_i+a_(i+2)=2G and t=(a_i-a_(i+2))/2 gives O=M+t u. For the opposite side DE, the two unbounded functions

    f(v)=|O-Q-v e|-v, g(v)=|O-Q-v e|+v

are strictly decreasing and increasing, respectively, on the whole real line because O is strictly off the side line. At v=t the diagonal exclusion gives f(t)>a_(i+2), g(t)>a_i.

We claim phi_(i+3)(a_(i+2))>a_i. The input belongs to the natural interval [a_(i+2),b_(i+3)]. If it clips, its output is b_(i+4)>a_i by the strict triangle inequality across the consecutive side P_(i+4)P_i. Otherwise its output is g(v) at the unique v satisfying f(v)=a_(i+2). The preceding inequality and strict decrease give v>t, hence g(v)>a_i. This argument uses the unbounded functions for comparison only; the actual v in the unclipped branch is in the side segment by the clipped-fan construction.

Recall the exact collapse margin

    W_j = a_j - phi_(j+3)(phi_(j+2)(phi_(j+1)(a_j))).

If a_i<=a_(i+2), the first map in W_i sends a_i to b_(i+2) and the second sends that to a_(i+2). The claim proves W_i<0. If a_i>a_(i+2), the last output in W_(i+2) is in [a_i,b_(i+1)], giving W_(i+2)<0. Therefore at least one of the two labels {i,i+2} is absent even as a weak collapse at every O on this diagonal inside the original pentagon.

In the equality case a_i=a_(i+2), both are actually absent: W_i<0 and W_(i+2)<=0. If W_(i+2)=0, the cyclic fan output z_i=a_i attains the minimum of phi_i, so its input is b_i, yielding a collapse at i, a contradiction. This identifies the diagonal gap center as excluding both labels whenever it is an interior point and the diagonal complement cannot split.

## 2. Closed-core theorem

Let K be the closed intersection of the five inward diagonal half-planes, as in the clipped-fan theorem. It is the central pentagon of intersections of crossing diagonals; all of K lies in the strict interior of the original pentagon. Suppose all five diagonal complementary quadrilaterals fail the two-piece criterion. Then

    H(O)=max_j W_j(O)=0 at ANY O in K

implies a dissection into at most four strict tangential quadrilaterals.

Proof. The cyclic fan exists at every O in K, since all its side lines are strictly away from O. H=0 means every residual is zero and at least one tile collapses exactly at an original vertex. A noncollapsed fan tile at P_j has endpoints on its two adjacent sides, neither equal to P_j (one such equality would force the paired equality and collapse). The triangle formed by P_j and these endpoints is contained in the original ear triangle P_(j-1),P_j,P_(j+1). The center O is outside its interior by the core definition. For O to lie on that small triangle's base, the original ear base diagonal must contain O and both endpoints must equal the original diagonal endpoints P_(j-1),P_(j+1); otherwise the small triangle meets the original ear base in at most one original vertex, which is not O. In the only problematic case both these diagonal-endpoint labels collapse while O is on their diagonal, forbidden by Section 1. Thus O is strictly outside the small triangle across its base. Each remaining fan tile is strictly convex, and Pitot holds because all residuals vanish. Radial seams partition the pentagon. At most four tiles remain.

This extends the previous strict-core theorem to the boundary precisely in the residual setting where all diagonal two-split criteria fail. If any diagonal complement can split, the robust diagonal theorem already gives four pieces without using this extension.

## 3. Boundary graph cut

In the setting of Section 2, assume also that every one-edge original triangle has a strict blocker. Use the diagonal-order graph from the previous checkpoint: labels are joined only when their original vertices are nonadjacent and the appropriate diagonal half-gaps ascend, G_(i-2)<G_i. The simultaneous strict-label restriction applies even on the closed core, since strict signs at a boundary point persist at neighboring strict-core points.

On the core edge lying on the diagonal P_i P_(i+2), remove the graph edge {i,i+2} if present. Section 1 shows that these two strict labels cannot coexist anywhere on that core edge. Thus strict-collapse sets for different connected components of the *edge-deleted* graph are disjoint open sets relative to the core edge. If two points of that edge have positive margins from distinct components of the edge-deleted graph, then the open component sets cannot cover the segment between them. The boundary of the first component along this segment has H=0 by continuity. Section 2 gives the required four-piece dissection. This can in principle work even when the global diagonal-order graph is connected.

## 4. Exact low-degree boundary search

For an algebraic-input strict pentagon, parameterize each core edge O(t)=U+t(V-U), 0<=t<=1, with algebraic endpoints U,V. There is a finite exact univariate sign-isolation algorithm deciding whether any point on that edge satisfies H=0. The polynomial degree needed is at most 12 over the field of the input algebraic constants (including side lengths and signed radii), rather than a general multivariable real-closed-field elimination.

Here are the details. On a given clipping branch the unbounded formula is fractional-linear:

    phi_j(z)=(d_j z+q_j)/(z+d_j),   q_j=|O-C_j|^2.

Here d_j is affine in t, q_j quadratic. A product of k such maps is represented by a 2-by-2 matrix whose diagonal entries have polynomial degree <=k, upper right degree <=k+1, lower left degree <=k-1. This follows by induction from the matrix [[d_j,q_j],[1,d_j]]. Assign weighted degree one to t and to each distance radical R_j=sqrt(|O-P_j|^2); radicands are quadratic in t. The current starting value is either a_i or the last clipped constant b_j, both of weighted degree at most one. After k unbounded maps its expression has form (A u+B)/(C u+D). Comparing this expression with any a_l reduces, on its valid branch with nonzero denominator, to a polynomial

    a_l(Cu+D)-Au-B

of weighted degree at most k+1, containing at most two distance radicals. After each clip the expression resets, so no additional earlier radicals occur. A branch comparison precedes one of the three maps and hence has k<=2. The final comparison for W_i either has k<=2 after a reset, or has k=3 and u=a_i, l=i, hence only ONE radical. Thus the product of conjugates in the true algebraic function field has degree at most 4*(2+1)=12 in the two-radical case and 2*(3+1)=8 in the one-radical final case.

More explicitly, use the field generated over the algebraic coefficient field K0(t) by the actual one or two radical functions on this edge, selecting their positive analytic branches on 0<=t<=1. It is an extension of degree at most two or four. The expression is integral over K0[t], so its field norm is a polynomial; the degree bound follows from the weighted degree and the growth of each conjugate at infinity (each radical grows at most linearly). Use the actual field, not a formal product of four signs when radicals are dependent; the latter could incorrectly give an identically zero product. If the expression is zero in the actual field then it is identically zero on the edge; otherwise its norm is a nonzero polynomial. This handles perfect-square radicands and dependent radicals. All radicals are positive along the closed core edge, since no original vertex lies there.

Enumerate the at most eight clipping patterns per label, collecting nonzero norms for their branch tests and final comparisons (and, if desired, denominators, whose weighted degrees are no larger). Isolate all real roots in [0,1] exactly, retaining endpoints. On each complementary open interval the signs of every relevant comparison are constant; valid branches can be determined at a rational sample point. At algebraic roots evaluate the actual positive radicals and original map formulas exactly, allowing equality. If any sample or root has H=0, Section 2 yields a dissection. An identically zero comparison is handled as equality throughout its branch, not by attempting to isolate its roots. This algorithm decides boundary fan existence, not full four-piece existence. Its proof provides the bounded-degree search specification; no general implementation of the norm and root-isolation algorithm is claimed.

## 5. Two distinct exact boundary witnesses for P2

For P2=( (0,0),(788,-605),(1000,0),(1042,125),(900,4000) )/1000, let X and Y be the intersections of BD with AC and CE. Exact rational arithmetic gives

    X=(72891/73000,0),
    Y=(1088891/1089000,109/27225).

Both belong to K and the segment XY is the BD core edge. Put O(t)=X+t(Y-X). [The exact checker](../sims/check_fan_boundary77.py) proves all five diagonal complementary criteria fail, and computes all margin signs at the rational parameters t=1/10 and 1/5. The first point has strict labels 0 and 3, the second has strict label 4. The diagonal-order graph components are {0,2,3}, {1}, {4}, so Section 3 applies.

More strongly, the checker proves opposite strict signs of H in each of two disjoint rational parameter brackets:

    [1148/10000,1149/10000]: +, -
    [1150/10000,1151/10000]: -, +.

Thus there are two distinct H=0 centers on that same diagonal edge by IVT. Each gives a strict tangential fan dissection by Section 2. The previous exact lower-bound certificate excludes three pieces for P2, so both resulting fans have exactly four tiles and distinct central seam vertices. All comparisons use outward rational interval bounds, not floating-point root isolation. This is a new multiplicity result for an already-known example, not another minimum-four example or original solution count.

The next universal step is to force H=0 on the closed core boundary (or in its interior) for every genuine residual pentagon, or to identify a counterexample to this sufficient fan strategy and treat it by the remaining double-Y templates. The bounded-degree edge algorithm and diagonal graph cuts make this a more tractable exact problem. Independent review and external priority are pending.
