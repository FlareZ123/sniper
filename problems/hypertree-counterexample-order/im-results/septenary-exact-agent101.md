# Exact septenary counterexample order: 27

Agent 101, 2026-12-10. **Author-level proof, independent review requested.** This is a finite-case companion to Katona–Szabó's exact-order question, not a new count of solved original problems. In addition it supplies the uniform covering lower bound C(28,7,2) ≥ 22.

## Statement and source

Let N(k) be the largest order n of a simple chain-connected k-uniform hypergraph with m ≤ n−k edges, and N1(k) its restriction to 1-hypertrees. Then
\[
N(7)=N_1(7)=27.
\]
We use the definitions of chains and chain-connectedness in Katona–Szabó, *Bounds on the number of edges of hypertrees*, Discrete Math. 339 (2016), 1884–1891, [arXiv:1404.6430](https://arxiv.org/abs/1404.6430), §2.1, §4. In particular any pair of distinct vertices lies in a chain; they need not be its endpoints. Each consecutive k-window of a chain represents an edge and the windows are distinct. We use A40's existing general upper bound N(k) ≤ k²−3k+3, [proof](weighted-support-bound-agent40.md), giving N(7) ≤ 31.

## 1. Reduction to weighted pair covering

Take the connected components of the graph on hyperedges with adjacency when two edges intersect in k−1 vertices. Let B be the union of edges in a component. A spanning tree of the component gives |B|−k+1 ≤ its number of edges, since each new edge adds at most one vertex. Consecutive windows of a chain are distinct and overlap in k−1 vertices; thus each chain lies in one support B. Consequently every pair is covered by a support. All supports are proper, because a support equal to the full vertex set would require m ≥ n−k+1.

Hence for k=7 it suffices to exclude a family of supports with |B|≥7, pair covering, total weighted cost W=Σ_B(|B|−6) ≤ n−7, and all supports proper. We may merge any two supports with intersection of size ≥6, replacing them by their union. The cost difference is 6−|B∩C|≤0 and pair coverage persists. The union cannot be the whole vertex set, since its cost n−6 exceeds the total budget. Iterating terminates with pairwise intersections ≤5. We prove that **no such merged weighted pair cover exists on any n∈{28,29,30,31}**. This includes uniform covering designs, whether or not initially having the intersection restriction.

Write a_B=|B|−7, A=Σ_B a_B, and ℓ for the number of supports. For each vertex x put d_x=#{B:x∈B} and A_x=Σ_{B∋x}a_B. Properness and pair coverage imply d_x≥2 and
\[
6d_x+A_x\ge n-1.
\]
Use the scaled local charge
\[
Q_x=\sum_{B\ni x}\frac{7(1+a_B)}{7+a_B}
=d_x+6\sum_{B\ni x}\frac{a_B}{7+a_B}
\ge d_x+\frac{6A_x}{7+A_x}.
\]
It satisfies Σ_x Q_x=7W and Σ_x(Q_x−5)≤T=2n−49. For d=2,3,4 the lower bound on Q_x−5, obtained by substituting A_x≥n−1−6d, is positive on the range considered, and for d≥5 it is nonnegative. Thus all charges have Q_x≥5.

## 2. Eliminate large supports and low degrees

If x belongs to a support of size at least 7+a, then when d_x≥5, Q_x−5≥6a/(7+a). For d_x∈{2,3,4} the lower bounds just derived apply. Multiplying the smallest of these four bounds by 7+a gives the following strict budget violations:

| n | T | excluded minimum a | minimum charge sum on such a support |
|---|---:|---:|---:|
|28|7|2|36/5|
|29|9|2|243/23|
|30|11|2|45/4|
|31|13|3|66/5|

Therefore a_B≤1 for n≤30 and a_B≤2 for n=31. At n=31 two supports with a=2 would have union of size at least 13, because their intersection is at most 5. Every vertex of that union has Q_x−5≥min(4/3,33/25,34/19,23/13)=33/25. Their charge sum would exceed 13. So at most one such support exists.

For n=30, d_x≤4 is impossible by 6d_x+A_x≤7d_x. For n=31, d_x≤4 similarly gives 6d_x+A_x≤7d_x+1≤29<n−1. For n=28,29 the same size bound gives d_x≥4. A degree-four vertex requires A_x≥n−25 and has Q_x−5=−1+3A_x/4. The number h of degree-four vertices is at most 5 for n=28 or 4 for n=29, by the charge budget. If h>0 then A≥n−25. But the exact identity
\[
\sum_x(Q_x-5)=\sum_x(d_x-5)+6A
\]
gives a lower bound 6A−h, at least 13 or 20 respectively, exceeding T. Hence every vertex has d_x≥5.

## 3. Eliminate nonuniform supports

Put e_xy=#{B:x,y∈B}−1 for distinct x,y; these integers are nonnegative. The exact surplus identity is
\[
\sum_{y\ne x}e_{xy}=6d_x+A_x-(n-1).
\]
The Gram matrix of the vertex-support incidence rows has diagonal d_x and off-diagonal 1+e_xy. On any subset it is J+diag(d_x−1)+E, where J is all-ones and E has zero diagonal and entries e_xy. Its rank cannot exceed ℓ.

Since all degrees are at least 5, we have 6A≤T, ℓ≤n−7−A, and at least g≥n−(T−6A)=49−n+6A vertices of degree exactly 5. If A≥1 and n∈{29,30,31}, these g vertices have surplus at most 31−n+A<4 and g>ℓ, checking A≤floor(T/6). Their Gram matrix is positive definite because 4I+E is strictly diagonally dominant, and J is positive semidefinite. Contradiction.

For n=28 with A≥1, necessarily A=1. There is one support of size 8, ℓ≤20 and g≥27. On the degree-five rows, 4I+E is positive semidefinite: row surplus is at most 4 and is at most 3 outside the size-8 support. Indeed its quadratic form is
\[
\sum_i(4-r_i)z_i^2+\sum_{i<j}e_{ij}(z_i+z_j)^2,
\]
where r_i is the row sum within these g vertices. A kernel vector vanishes on all vertices with r_i<4 and alternates across the positive-entry edges of E. Each connected component permitting a nonzero kernel vector is entirely contained in the size-8 support, has at least two vertices (isolated vertices have r_i=0), and contributes at most one dimension. Thus nullity is at most 4. Adding J cannot increase nullity. The Gram rank is at least g−4≥23>ℓ, again impossible. We conclude A=0 throughout the range.

## 4. Uniform supports: n=29,30,31

Let L denote the degree-five vertices, H the degree-six vertices, and K the remaining vertices (degrees ≥7). Since Σ(d_x−5)≤T, |H|+2|K|≤T. Take a maximum-weight cut of the graph on H with weights e_xy and choose its larger side S. Flipping a single vertex cannot improve the cut, so each vertex of S has internal S-weight at most half its total H-weight. This also applies if H is empty.

Consider M=diag(d_x−1)+E restricted to L∪S. Assign positive scaling weights w_x=3/5 on L and w_x=1 on S. For a low vertex the weighted off-diagonal sum is at most 31−n≤2<4(3/5). For a selected degree-six vertex, if p is its surplus weight to L and q its surplus weight to H, then p+q≤37−n. Its weighted sum is at most (3/5)p+q/2≤(3/5)(37−n)<5. Consequently diag(w) M diag(w) is symmetric with positive diagonal strictly dominating its off-diagonal row sums, hence positive definite. So is the corresponding Gram matrix J+M. Its order is at least
\[
|L|+\lceil |H|/2\rceil\ge n-\lfloor T/2\rfloor=25>n-7\ge\ell.
\]
This excludes these three orders.

## 5. Uniform supports: n=28

The charge bound gives ≥21 vertices of degree 5, whose surplus is exactly 3. All these rows are independent by strict diagonal dominance of 4I+E. Since ℓ≤21, there are exactly 21 low vertices L, exactly seven other vertices H, and ℓ=21. Their total excess degree is ≤7, so all seven high vertices have degree exactly 6.

Put r_i=Σ_{j∈L,j≠i}e_ij for i∈L, and f_iy=e_iy for y∈H. We have
\[
0\le r_i\le3,\qquad \sum_{y\in H}f_{iy}=3-r_i.
\]
Call i exceptional if f_iy=3 for some high vertex y. Such an i has r_i=0 and no surplus with any other vertex. For a fixed y there is at most one exceptional i assigned to it: if two low vertices each share four supports with y, which belongs to just six supports, they share at least two of those supports with one another, contradicting their zero mutual surplus. Thus at most seven low vertices are exceptional.

For an exceptional i,
\[
\frac{\sum_y f_{iy}^2}{4-r_i}=9/4.
\]
For a nonexceptional i the same quantity is at most 4/3: for r_i=0, the nonnegative integer entries are ≤2 and sum to 3, giving sum of squares ≤5; for r_i=1,2,3 the respective bounds are 4/3, 1/2, 0. Summing,
\[
\sum_{y\in H}\sum_{i\in L}\frac{f_{iy}^2}{4-r_i}
\le 7\cdot9/4+14\cdot4/3=413/12<35.
\]
Some y∈H thus has Σ_i f_iy²/(4−r_i)<5.

Now restrict the incidence Gram to L together with that y. Remove its all-ones part J. The resulting block matrix has top-left 4I+E_L, off-diagonal column f_y and bottom-right 5. For a real vector (z,t), its quadratic form is bounded below by
\[
\sum_{i\in L}(4-r_i)z_i^2+2t\sum_i f_{iy}z_i+5t^2
=\sum_i(4-r_i)\left(z_i+\frac{tf_{iy}}{4-r_i}\right)^2+
t^2\left(5-\sum_i\frac{f_{iy}^2}{4-r_i}\right).
\]
The first bound follows from the signless Laplacian identity in §3. Every denominator is positive and the coefficient of t² is strictly positive. Hence this form is positive definite. Adding J preserves positive definiteness: 22 incidence rows are independent, contradicting ℓ=21. This finishes the upper bound, and in particular rules out any (28,7,2) cover with ≤21 blocks.

## 6. Matching 1-hypertree

Use the projective plane PG(2,4), with 21 points and 21 lines, each line containing five points. Over F4, the six points [t:t²:1] for t∈F4 together with [1:0:0],[0:1:0] form a hyperoval (no three collinear: for a line involving both affine coordinates the quadratic has at most two roots and neither infinite point belongs to it; horizontal and vertical lines each meet the graph in one point and contain one infinite point; the line at infinity contains two). Every line through a hyperoval point is a secant, as its five other hyperoval points lie on distinct lines through it. Thus each line meets the hyperoval in zero or two points. There are 15 secants and six exterior lines.

Double each hyperoval point, giving 27 vertices. Replace each line by its set of vertices including both copies of its hyperoval points. Secants now have size 7 and exterior lines size 5. Delete one exterior line D, with five points x_0,...,x_4. Each point of D belongs to exactly one other exterior line E_i, since the six hyperoval points partition into three secants through it, leaving two exterior lines. The other five exterior lines are exactly these E_i. Adjoin x_{i+1},x_{i+2} (subscripts modulo 5) to E_i, making it a seven-set. The remaining 20 edges cover every pair: pairs whose original points were distinct on D are covered by the cyclic tournament orientation, all other pairs by their original line, and the two copies of a doubled point by any of its secants. Two expanded secants meet in at most two points; a secant and a padded exterior line meet in at most three; two padded exterior lines in at most five. Thus all edges are distinct, no consecutive tight windows can occur, and no semicycle is possible. This is a chain-connected 1-hypertree with m=20=27−7.

Together §§1–6 give the claimed equality. The construction is an explicit small-order application of the hyperoval/exterior-line deletion repair already developed in this repository; no novelty claim for the lower bound. The new part is the weighted-cover exclusion, including the 28-vertex rank obstruction. For context, see D. Horsley, *Generalising Fisher's inequality to coverings and packings* ([arXiv:1409.0485](https://arxiv.org/abs/1409.0485)); and the [recent covering-number divisibility proof](https://github.com/renidrag/covering/blob/main/coverings/4k-k-2/proof.md) which gives the weaker lower bound 21 at k=7 but does not state attainment there. The standard [La Jolla covering repository](https://ljcr.dmgordon.org/cover/) supplies a published upper 22 for C(28,7,2), so the new lower bound also matches that upper. Novelty is not independently established.

Reproduction: [septenary-agent101.py](septenary-agent101.py) checks the finite rational inequalities and all pairs and edge intersections in the explicit GF(4) construction. The general upper argument is mathematical, not an exhaustive computational search.
