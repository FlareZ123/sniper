# General width-one lower bound and width-transfer inequality

**Numerical update (10 December 2026).** The [improved exact orientation theorem](improved-width-one-lower-agent98.md) proves C_1 >= 787/2000 = 0.3935 and improves the width-transfer consequences below. The present document preserves the earlier proof of 39/100 and the analytic transfer theorem.

Agent 98, 8 December 2026. Companion to [thin-limit-agent98.md](thin-limit-agent98.md), [three-graph-lower-agent98.md](three-graph-lower-agent98.md) and [bounded-knot-universality-agent98.md](bounded-knot-universality-agent98.md), distinct lower-bound lane of [#4220](https://github.com/FlareZ123/sniper/issues/4220). Author-level analytic and exact computational proof; independent review and external priority pending.

## Main statements

Let F be the real unit ball of H^1_0(0,1), measured by derivative L2 norm, and K a compact convex universal cover of its graphs under horizontal translation/reflection, vertical reflection, and affine vertical addition. Write W for horizontal width, A for area, and C_1 for the unrestricted-within-width-one minimum (no symmetry or flat-base assumption). Then

    39/100 <= C_1 <= A0-2961/8000000 < 0.417954.

The upper bound is the previous A109 asymmetric construction. The new lower bound uses twenty rational unit-energy-or-less PL graphs and exact rational linear-program dual certificates covering all their orientation choices. It is not the previous symmetric-class bound and does not assume any symmetry of K.

Moreover for 1<=W<=2 every universal cover satisfies

    A >= (39/100) / (1 + 2(W-1)(2-W)/W^2),

and for every W>=1 one has A>=W/4. In particular every cover with 1<=W<=21/20 satisfies A>=17199/47900>57/160. At this checkpoint the unrestricted global bounds were 57/160<=C<0.417954; the subsequent [adaptive continuous-shift lower](adaptive-global-lower-agent98.md) improves the global lower to 9/25. No exact-C or original-solution count claim.

## 1. Exact finite-width-one placement LP

Let finitely many admissible PL graphs have knots on the common mesh x_j=j/M (0<=j<=M). Assume one graph is the centered tent T=min(x,1-x). In any width-one universal K invert a placement of T. This preserves area and the placement group, normalizes horizontal support to [0,1], and anchors T, including its endpoint base segment. Denote the upper/lower slice ordinates at mesh nodes by U_j,L_j.

For each remaining graph g choose independently one of its distinct oriented ordinate arrays a_j, obtained by signs and reversal. Every copy uses the full horizontal width, so its vertical coordinates at the mesh nodes are exactly

    a_j + (1-j/M)e_0 + (j/M)e_1

for two independent real endpoint ordinates e_0,e_1. The necessary inequalities are U discrete concave, L discrete convex, U>=L at the endpoints, L_j<=T(x_j)<=U_j, and for each chosen oriented graph all its placed mesh ordinates between L_j and U_j.

Conversely, any solution of these inequalities defines a compact convex cover of these finitely many graphs, by interpolating U,L linearly on the common mesh. The endpoint ordering extends everywhere by concavity of U-L. Every placed graph is also PL on this mesh and so fits between these boundaries. The exact area of this polygon is

    c.X/(2M) = (U_0+U_M-L_0-L_M+2 sum_(j=1)^(M-1)(U_j-L_j))/(2M),

where X is the vector of all U,L,e variables. For a general convex K, concavity of the actual slice width gives area(K)>=this same trapezoid expression. Thus the finite-family width-one minimum is the minimum over finitely many orientation assignments of ordinary LP optima. In particular the finite-family minimum for rational PL graphs is rational and attained by a polygon with knots on the mesh. To see attainment without invoking an unbounded LP, a rectangle containing every anchored unit graph has area<=1 (and the standard range <=1/2 rectangle gives area<=1/2 after independently adding constants). For candidates of area<=1/2, the anchored horizontal segment and the triangles to a topmost and bottommost point imply total vertical span<=2 area<=1; all node and endpoint ordinates then belong to [-1,1]. The compact LP restriction is therefore sufficient. In the lower-bound proof we only need the weaker statement that any hypothetical counterexample of area<39/100 has all variables in [-1,1].

The global horizontal reflection about x=1/2 preserves the anchored T. For the first off-center tent only, select the lexicographically lesser array of each reversal pair; this is without loss because reflecting all placements gives an allowed orientation of every other graph. All remaining graph orientations are kept, except for literal duplicate arrays.

## 2. Test family and rational certificate

Use M=12. Besides the centered tent, take for i=1,...,5, x=i/12, both the single tent with peak at x of height floor(10^4 sqrt(x(1-x)))/10^4, and the antisymmetric PL graph with nodes (0,0),(x,h),(1-x,-h),(1,0) with h=floor(10^4 sqrt(x(1-2x)/2))/10^4. These have energy<=1. Add the nine rational graph arrays explicitly stored in [width_one_lower98.py](../sims/width_one_lower98.py), on the same mesh with denominator 100000. Their shapes were proposed by maximizing the worst-oriented violation at candidate LP covers; no heuristic claim is used for validity. The checker verifies every graph's endpoints and the exact energy inequality 12 sum_j (a_(j+1)-a_j)^2<=1. There are 20 graphs, 64 scalar variables and common RHS denominator D=138600000.

After multiplying membership inequalities by M, each constraint has integer coefficients, of the form B X<=b/D. At a partial orientation assignment, the inequalities for the not-yet-assigned graphs can be dropped, making a relaxation. For any nonnegative integer vector w, with Q=10^8, the exact implication for |X_j|<=1 is

    Q c.X >= -w.b/D - sum_j |Q c_j+(w^T B)_j|.

Indeed add w^T B X<=w.b/D to the identity for Q c.X and bound the residual linear form from below by minus its l1 norm. Dividing by 2 M Q gives a valid area lower bound. The code only stores the positive integer weights on a leaf, rounds numerical HiGHS duals to propose them, and checks this displayed inequality using exact integers/Fractions; even inexact weights or a poor numerical LP solution cannot certify a false leaf.

Start at the empty orientation prefix. If the checked bound is at least 39/100, exclude the whole prefix. Otherwise branch on EVERY distinct orientation of the next graph. If a full assignment is unexcluded the run fails; LP solver failure also fails, never excludes a branch. The independent standard-library verifier reconstructs each prefix, validates the positive weights and exact lower bound, and requires complete prefix-tree coverage with no duplicate/unused leaves. All orientation decisions and coefficient rows are regenerated from the literal graph arrays.

Local run on 8 December:

    OPENBLAS_NUM_THREADS=1 python3 sims/width_one_lower98.py --emit /tmp/width-one-certificate.json
    python3 sims/width_one_lower98.py --verify /tmp/width-one-certificate.json

Both generation and standalone verification passed: 1867 nodes, 1376 certified leaves, smallest exact certified leaf bound 2340316948613/6000000000000 = 0.39005282476883335. The theorem claims the simpler conservative 39/100; different solver versions may propose different valid weights. The exact verification is independent of NumPy/SciPy. The proof is analytic plus reproducible exact rational arithmetic, not end-to-end Lean-formalized.

## 3. Transfer to arbitrary width

Normalize horizontal support of K to [0,W] and write its upper and lower boundaries U,L. Let H=max(U-L), attained since K is compact. A shear makes the vertical span exactly H: the hypograph of U-H and the epigraph of L over [0,W] are closed convex sets with disjoint interiors, since U-H<=L. A weak separating line is not vertical (both projections contain the same interval of positive length), hence is the graph of an affine function ell with U-H<=ell<=L. Subtract ell from the ordinates. This preserves area and universality and gives 0<=L<=U<=H, with equality at the ends of a maximal vertical segment. The slice width w=U-L is concave, nonnegative, and area A=integral w>=WH/2 by the piecewise-linear tent under w from a point of maximum to the two endpoints. The centered tent placement itself has a vertical segment of length 1/2 in its convex hull even after shear and reflections; hence H>=1/2 and A>=W/4.

Let delta=W-1. Set K_star=(K+([-delta,0] x {0})) intersect ([0,1] x R). Every placed graph in K has horizontal projection [b,b+1] with 0<=b<=delta; subtracting b from x puts the copy inside K_star. Thus K_star is universal of width one. The horizontal Minkowski addition increases area by exactly delta H by integrating horizontal slices. The area removed by cropping is at least integral_0^delta w + integral_(W-delta)^W w, from the shifted slices on the left and the original slices on the right.

If 1<=W<=2 then 0<=delta<=W/2. We show the sum of these tails is at least 2H delta^2/W. For delta=0 it is trivial. If a maximum occurs at m in [delta,W-delta], integrate the piecewise-linear tent of height H there: the lower bound divided by H is delta^2/(2m)+delta^2/(2(W-m))>=2delta^2/W. If 0<=m<=delta, integrating both pieces of the tent gives the tail sum divided by H at least W(2delta-m)/(2(W-m)), including m=0 by a limit. This expression is nonincreasing on [0,delta] because its derivative is W(2delta-W)/(2(W-m)^2)<=0. Its value at delta is the previous central formula, so the same bound follows. The remaining endpoint range follows by reflection. No differentiability of the actual boundary functions is required.

Consequently

    area(K_star) <= A+H delta(1-2delta/W)
                  <= A(1+2 delta(2-W)/W^2),

using H<=2A/W and 1-2delta/W>=0. Combine with C_1>=39/100. On W in [1,21/20] the added factor 2(W-1)(2-W)/W^2 increases (differentiate, or expand the rational difference), and at 21/20 equals 38/441. Therefore A>= (39/100)*(441/479)=17199/47900>57/160.

This is a width-dependent restriction on the unrestricted search, not an unrestricted improvement over 57/160. The exact optimum, possible width of a minimizing cover, and external priority remain open. The next step is to use the exact finite LP relaxation with more discriminating graphs, and generalize it to certified intervals of horizontal translations for W>1. Independent review is invited.
