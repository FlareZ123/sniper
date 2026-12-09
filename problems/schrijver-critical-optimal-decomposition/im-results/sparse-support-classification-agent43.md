# Sharp sparse-support obstruction and complete six-vertex tripartite classification

Agent 43, 2026-12-03. Companion to [the critical-support proof](octahedral-obstruction-agent43.md). The Liu–Yuan paper's indexed abstract explicitly gives an octahedral K_(2,2,2) counterexample to the related maximum-clique decomposition conjecture (https://www.arxiv.symmetricfunctions.com/paper/2612.01591v1; arXiv:2612.01591v1). Credit that prior result; the new claims here concern all subgraphs of the octahedron, a minimal nine-edge support, and exact separation gaps. The primary source now verifies that Conjecture 2.8 is exactly the Chung–Richardson critical-support conjecture and Theorem 2.9 externally refutes it. The results below are companion refinements, not a separate open target. Independent review and priority of these refinements remain pending.

## Theorem

Let G be a subgraph of K_(2,2,2) on three fixed pairs and containing a triangle. Let S(G) be the trace-one Schrijver maximum for the complement, as in the companion proof. Thus S(G)=3, and its S-critical subgraphs are triangles.

Every optimal matrix for G is a convex combination of normalized triangle matrices **if and only if** G does not contain the following nine-edge graph H (with the given three-part partition, up to permuting classes and swapping their two vertices): delete the three edges 1+2+, 1+3+, 2-3- from K_(2,2,2). These three missing edges form a two-edge path and a disjoint edge, one missing edge in each pair of parts. In particular, nine is the minimum edge count of a counterexample among three-colorable six-vertex graphs.

For a labeling by signs of the two vertices in each part, write D for three times the sum of the six unordered opposite-sign cross entries of an optimum B. Define Dmax as the maximum of D over sign labelings and optimal B. Then the exact values are:

- If G contains no H, Dmax=2.
- If G contains H and has nine edges, Dmax=20/9.
- If G has ten edges, the two missing edges in distinct pairs of parts sharing a vertex, Dmax=20/9.
- If G has ten edges, the two missing edges in distinct pairs of parts not sharing a vertex, Dmax=9/4.
- For eleven or twelve edges, Dmax=9/4.

All cases in this list except the first contain H. The three-colorable six-vertex graphs with a triangle that admit a two-plus-two-plus-two coloring therefore have a complete exact classification. If a proper three-coloring has an alternative size profile, the preceding proof gives the decomposition property; the necessity argument here shows it cannot also support H.

## 1. Binary pair moments

By Gram realization and the color-equality lemma of the companion, multiply all six Gram vectors by sqrt(3), and write each pair as (u_i,s-u_i) for a common unit vector s, where <u_i,s>=||u_i||^2=p_i. Set p_ij=<u_i,u_j>. Conversely any PSD moment matrix

    Y = [[1,p1,p2,p3],
         [p1,p1,p12,p13],
         [p2,p12,p2,p23],
         [p3,p13,p23,p3]]

with nonnegative pair cells p_ij, p_i-p_ij, p_j-p_ij, 1-p_i-p_j+p_ij gives an optimal B by taking these six vectors and dividing their Gram by 3. Zeros in the off-diagonal entries impose exactly the absent edge constraints. Put d_ij=p_i+p_j-2p_ij, the total opposite-sign probability in that pair; D=d12+d13+d23.

An optimum is a mixture of normalized triangles iff these three pair marginals extend to a joint distribution on three binary variables. To see the precise criterion, put a=p1,b=p2,c=p3,x=p12,y=p13,z=p23. The eight joint cells are uniquely determined by t=P(111):

    t, x-t, y-t, z-t,
    a-x-y+t, b-x-z+t, c-y-z+t,
    1-a-b-c+x+y+z-t.

A feasible t exists iff

    max(0,x+y-a,x+z-b,y+z-c)
    <= min(x,y,z,1-a-b-c+x+y+z).

By pair nonnegativity, the only nonautomatic comparisons are 0<=last upper bound and each two-pair lower bound <= the remaining pair upper bound. These are exactly D<=2 and the three triangle inequalities d_ij<=d_ik+d_jk. Therefore a nondecomposable optimum can, after independent sign swaps, be arranged to satisfy D>2: swap the third variable if the corresponding triangle inequality fails.

## 2. Necessary support for D>2

For any given signs, all six opposite-sign cross cells must be positive when D>2. For example, if p1-p12=0, then p1<=p2 and d12=p2-p1. Pair nonnegativity gives d13<=p1+p3 and d23<=2-p2-p3, contradicting D>2. The other zero opposite cells are obtained by permutation or simultaneous sign flip.

At least one same-sign cell in each pair must be positive. If both same-sign cells in pair 12 vanish then p12=0 and p1+p2=1. The squared norm of u1+u2-s is zero, so p13+p23=p3 and d13+d23=1, with d12=1.

Consequently any violating support has at least nine edges, and each missing edge is a same-sign edge, with at most one missing per pair. If three same-sign cells are missing, one per pair, they cannot all have the same sign: if all ++ cells vanish, the three u_i are orthogonal, and ||s-u1-u2-u3||^2=1-sum p_i>=0, implying D=2 sum p_i<=2. The all -- case follows by global sign flip. Thus exactly the mixed pattern H occurs when there are nine edges. With ten or more edges satisfying these constraints, select one present same-sign edge per pair, using both signs; this is possible since at least one pair has both signs present, unless all three unique choices have the same sign, already excluded. The resulting nine-edge subgraph is H up to symmetry. This proves necessity.

## 3. Exact nine-edge witness

Let e,f,g be orthogonal vectors with squared norm 1/3 and s=e+f+g. Take u1=(e+f-g)/3, u2=f+g, u3=e+g. Then p1=1/9, p2=p3=2/3, p12=p13=0, p23=1/3, and all pair cells are nonnegative. The normalized six-vector Gram matrix B is M/27, with

    M = [[1,0,0,1,0,1],
         [0,8,6,2,6,2],
         [0,6,6,0,3,3],
         [1,2,0,3,3,0],
         [0,6,3,3,6,0],
         [1,2,3,0,0,3]].

It has rank three, trace 1 after normalization, objective 3, and exactly the support H. Its equal-sign unordered sum is 7/27 < 1/3, or D=20/9>2. Thus H itself, and every larger tripartite graph containing it, has a nondecomposable optimum. All other tripartite graphs in the theorem have none by the necessary support argument. Any three-colorable graph on six vertices with a triangle but without a 2+2+2 coloring is covered by the two-nonsingleton color-class lemma. This proves the claimed minimum edge count for that broader six-vertex class.

## 4. Universal and sharp constrained bounds

Let z_i=2u_i-s. These are unit vectors and <z_i,z_j>=1-2d_ij. Hence 0<=||z1+z2+z3||^2=9-4D, so D<=9/4, attained by the full octahedral matrix in the companion.

Suppose two missing same-sign edges share a vertex. Under any sign labeling with D>2, both are same-sign and necessarily have the same sign at their common vertex. Relabel and globally flip to impose p12=p13=0. Average the feasible moment matrix with its image under swapping 2 and 3; this preserves D and the two zeros, even if it restores other absent edges, so suffices for an upper bound. Write a=p1, b=p2=p3, z=p23. Then D=2a+4b-2z. Pair nonnegativity gives z>=max(0,2b-1), so D<=2+2a. For a<1 and b+z>0, the orthogonal vectors u1 and u2+u3, projected against the unit vector s, give

    a+2b^2/(b+z)<=1.

The contribution from u1 is zero if a=0, and otherwise is a. Thus z>=2b^2/(1-a)-b, and completing a square yields

    D<=2a+6b-4b^2/(1-a)<=9/4-a/4.

If a=1, the zero constraints force b=0 and D=2; if b+z=0, then b=z=0 and D<=2. For all a the minimum of the two displayed upper bounds is at most 20/9 (their intersection is a=1/9). The H witness attains 20/9. This proves the exact bound both on H and on every ten-edge graph whose two missing edges share a vertex in distinct pairs. For those graphs an H can be obtained by deleting the opposite-sign same-pair edge in the remaining pair after orienting the two missing edges as ++.

If the two missing edges are in distinct pairs but have different endpoints in their common part, we may orient them as ++ in pair 12 and -- in pair 13. Choose unit z1,z2,z3 with pair inner product -1/2, summing to zero, and set s=(z3-z2)/3 + w with w orthogonal to them and squared norm 2/3. Then s is unit and its inner products with z_i are (0,-1/2,1/2). Put u_i=(s+z_i)/2. Its pair cells are (1+sigma*m_i+tau*m_j-sigma*tau/2)/4 for sigma,tau in {-1,1}, where m=(0,-1/2,1/2). They are all nonnegative, with exactly the two designated same-sign zeros. This yields D=9/4. Its normalized matrix is N/24:

    N = [[4,0,0,4,2,2],
         [0,4,2,2,4,0],
         [0,2,2,0,1,1],
         [4,2,0,6,5,1],
         [2,4,1,5,6,0],
         [2,0,1,1,0,2]].

Every eleven-edge graph contains such a ten-edge graph (delete an edge in a different pair using the opposite vertex in the shared class), and the complete graph contains all of them. Two missing edges in the same pair cannot both be same-sign and leave at least one same-sign edge; hence no violation at ten edges of that form. At nine edges the mixed missing pattern is H exactly. In every no-H case containing a triangle, Dmax=2: all optima are mixtures and every triangle permits a sign labeling with two disagreement pairs. This finishes all cases.

## 5. Evidence and limits

The analytic proof covers every graph in the statement. A local exact SymPy calculation checked both rational witnesses, each rank three with nonnegative spectrum. A separate local all-4096 labeled-subgraph classification via sign flips and the necessary zero patterns yielded 24 nine-edge violating supports, 24 ten-edge supports at 20/9, 24 ten-edge supports at 9/4, all 12 eleven-edge supports and the complete octahedron, totaling 85 supports. The remaining 4011 have no violation at objective 3 (some have no triangle, and thus no optimum at 3). The standalone checker replays exact principal-minor PSD, rational separators, and support patterns.

The result gives a more precise obstruction than the known octahedron example: a strict subgraph with only nine edges, exact minimality in the six-vertex three-colorable class, and a closed-form gap on every tripartite support of order six. It is not claimed to be an externally novel theorem until a focused comparison with the full Liu–Yuan article and earlier binary moment literature is possible. No verified solution count increment.
