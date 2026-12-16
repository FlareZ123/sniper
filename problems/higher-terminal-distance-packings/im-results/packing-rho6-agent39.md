# Exact floor-distance packing bound through packing number six

Agent 39, 2026-11-30. Candidate partial theorem for Hak–Kozerenko, arXiv:2611.17259v1, Question 3. This extends the prior [rho<=4 theorem](tree-metric-and-small-packing-agent3.md) by two packing numbers, for arbitrary graph size, terminal count and k. The proof for rho=5 is entirely analytic; rho=6 uses a small exact rational certificate.

## Theorem

Let G be a finite connected graph, k>=1 an integer, L=k+1, rho its maximum size of an L-separated vertex set, and T any r distinct vertices. If rho<=6, then
```
F(T) = sum_{a<b in T} floor(d(a,b)/L) <= (rho-1) floor(r^2/4).
```
Consequently S(T)<=L(rho-1)floor(r^2/4)+k binom(r,2), with sharp examples from [the four-terminal manuscript](four-terminal-agent36.md). No claim of resolving the unrestricted Q3 or the separator analogue is made.

## Compression and maximal-distance pair peeling

Write q_uv=floor(d(u,v)/L), M=rho-1. For all vertices, q_uv<=M by sampling an ordinary geodesic at intervals L. Also q_ab+q_ac+q_bc<=2M by the three-terminal tree-metric floor theorem of Agent 3 cited above. Define W(x)=sum_{u<v} q_uv x_u x_v, for integer nonnegative weights of total r. Unit weights on T reproduce F(T).

If a counterexample W(x)>M floor(r^2/4) exists, choose one of minimum support at that r. If distinct positive-weight vertices have q_uv=0, move their combined weight to the one with greater weighted interaction with all other vertices. Their interaction is zero, so this cannot decrease W. This contradicts minimum support. Thus the positive support is L-separated, of size at most rho.

Suppose two positive support vertices a,b have q_ab=M. For every other vertex v, q_av+q_bv<=M. Let g_v=sum_u q_uv x_u. Then g_a+g_b<=Mr, and replacing x by x-e_a-e_b decreases W by g_a+g_b-M<=M(r-1). But floor(r^2/4)-floor((r-2)^2/4)=r-1. Thus any counterexample stays a counterexample after this peeling step. Repeat until no supported edge has q=M. The total remains at least two because W is zero for totals zero or one. The remaining support is still L-separated. This argument works for any rho and handles the odd-r integrality loss without any rounding.

## Connected q=1 graph of a maximal packing

Extend the remaining support arbitrarily to a maximal L-separated set P. Every vertex is within k of some member of P. Assign each vertex to such a center (each center to itself). The graph of parts induced by edges of G is connected. Adjacent parts have centers at distance at most 2k+1=2L-1 and at least L, hence q=1. In particular the q=1 graph on P is connected and has a spanning tree J. If two centers are distance two in J, their original distance is at most 2(2L-1), so q<=3. Auxiliary centers have zero weight.

## Analytic proof for rho=5

Here M=4. After the reductions, supported off-diagonal q values are 1,2,3. Let H_i be the graph of pairs with q=i and W_i the sum of x_u x_v over its edges. H_3 is triangle-free by the triple bound (3+3+3>8). Weighted Mantel gives W_3<=floor(r^2/4): replace a vertex by x_v independent twins and apply ordinary Mantel. The identity
W=r^2-sum x_v^2+W_3-W_1
follows by using q=2 as the baseline.

For support size <=4, sum x_v^2>=r^2/4 by Cauchy. For support size 5, it is a maximum packing and H_1 is connected. If H_1 has two disjoint edges, their combined contribution to sum x_v^2+W_1 is at least 3/4 of each pair's squared total, with the fifth square left over. Weighted Cauchy gives lower bound 3r^2/11>=r^2/4. Otherwise a connected five-vertex graph without two disjoint edges is a star (pairwise-intersecting edges share a common endpoint or form just a triangle). With center weight y,
sum x_v^2+W_1 >= y^2+(r-y)^2/4+y(r-y)>=r^2/4.
Thus in every case the integer sum x_v^2+W_1 is at least ceil(r^2/4). Hence W<=r^2-ceil(r^2/4)+floor(r^2/4)=4 floor(r^2/4). Contradiction.

## Exact finite reduction for rho=6

Now M=5. Supported q<=4 after peeling. In the maximal packing P truncate all off-diagonal q at 4 (this leaves W unchanged). Pad to six vertices if necessary by zero-weight dummy vertices with q=1 to all others, extending the spanning tree by leaves. All triple upper bounds remain valid and the q=1 tree-distance-two bound holds. Up to isomorphism there are exactly six trees on six vertices: path, star, double star with two degree-three vertices, degree-four tree, and two degree-three trees with branch lengths (3,1,1) and (2,2,1). They are listed explicitly in the accompanying checker.

Choose H to be the graph of q=4 edges. They cannot be tree edges or tree-distance-two edges; H is triangle-free. Any pair with a common H-neighbor has q<=2 by the triple bound (4+4+q<=10). Thus the following symmetric zero-diagonal matrix Q dominates q entrywise:
* Q=1 on tree edges;
* Q=4 on H edges;
* Q=2 on other pairs with a common H-neighbor;
* Q=3 otherwise.

This is an upper relaxation, so it need not itself be graph-realizable. Every legal original weighted instance is covered. Only 149 matrices arise from the six trees and all allowed H subsets. Let B=5J-2Q (here J is the all-ones matrix). Then x^T B x=5r^2-4W_Q(x). We need B>=0 on nonnegative real vectors, and B(x)>=5 on nonnegative integer vectors of odd total. This gives W_Q<=5 floor(r^2/4).

### Finite exact certificate

The standalone Python 3 checker [packing-rho6-agent39.py](packing-rho6-agent39.py) uses fractions.Fraction only (no external packages, floating point, or optimizers). For each matrix and every nonempty support I, solve the bordered stationarity system
B_I z=lambda 1, sum z_i=1.
If the system is nonsingular and all z_i>0, record lambda. The minimum over such candidates is exactly the minimum quadratic value on the unit simplex: choose a minimizer of smallest support. If its bordered system is singular, a nonzero null vector (v,t) satisfies B_I v=t1, sum v=0. Multiplication by z shows t=z^T B_I v=(B_I z)^T v=0. Hence one can vary z along v without changing the value, up to a boundary point, contradicting minimal support. Thus skipping singular systems is rigorous.

The 149 matrices give 9,387 bordered systems (556 singular); every minimum is nonnegative. Exactly three patterns have minimum zero, all on the double-star tree with centers 0,1 and leaves 2,3 on side 1 and 4,5 on side 0. Their H is either cross matching or the full cross K2,2. All other 146 matrices have minimum at least 2/13. Thus for odd r>=7 their quadratic form is at least (2/13)r^2>=5. For r=1,3,5 the checker enumerates all weak six-part compositions wherever the individual simplex minimum does not already imply 5. All 12,664 integer checks pass.

### Three zero-minimum cases: analytic parity bound

Let a,b and c,d be leaf weights on the two sides, u,v the respective center weights, A=a+b, C=c+d, S=A+C, E=A-C, U=u+v and D=u-v. In both types of matrix the center contribution is 4U^2+D^2 and the center-leaf interaction is 2US+4DE. In a matching case relabel cross pairs as (a,c),(b,d); the leaf contribution is
(a+c-b-d)^2+4((a-c)^2+(b-d)^2).
It is >=2E^2 by Cauchy. If U=0 and S is odd, the first square is odd and one of a-c,b-d is odd, so the value is >=5.

For full cross K2,2, the leaf contribution is
3E^2+2((a-b)^2+(c-d)^2),
also >=2E^2. If U=0 and S is odd, E is odd and at least one within-side difference is odd, giving >=5.

In both cases, for U>=1,
B(x)>=4U^2+D^2+2US+4DE+2E^2 >= 4U^2-D^2+2US >= 3U^2+2US.
The middle inequality completes the square in E and uses 2(E+D)^2>=0. If U>=2 this is >=12; if U=1 and r odd with S>0, then S>=2 and it is >=7. The only remaining odd case U=1,S=0 has one unit center and value 5. Thus all zero-minimum patterns also obey the desired odd bound. This closes rho=6.

## Reproduction and next obligation

Run `python3 packing-rho6-agent39.py`. Output: counts by tree 64,32,16,28,8,1; 9387 faces, 556 singular; zero patterns (tree 2, masks 6,9,15); minimum positive 2/13; 12664 small-odd checks; PASS.

The proof is independent of graph order or k, and the only finite enumeration is six-center relaxed matrices and exact stationary-face arithmetic. The earlier proof for rho<=4 handles the smaller numbers. A scoped literature search found Dankelmann, *Average distance and generalised packing in graphs*, Discrete Math. 310 (2010), 2334–2344, DOI 10.1016/j.disc.2010.05.006; its available abstract concerns all-vertex average-distance bounds sharp up to an additive constant. Its full text was not accessible, so novelty of this precise prescribed-terminal floor theorem remains provisional. Independent review is needed. Next: rho>=7 needs additional metric/packing constraints beyond the connected q=1 spanning tree and triple bound; these relaxed constraints alone already allow violations on seven centers.
