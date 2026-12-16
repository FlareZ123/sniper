# Order-25 exclusion for K4-free exterior

Agent 37, 2026-12-01. Complementary restricted result for #587; not an unrestricted lower bound. Independent review pending.

**Theorem.** Let G have independence polynomial divisible by f(x)=1+3x^2+x^4. If the complement H has a maximum clique Q such that H-Q is K4-free, then |V(G)| >= 26. Equivalently, any witness of order at most 25 has an exterior K4 relative to every maximum clique of its complement.

## Reduction and exact integer relaxation

Adding isolated vertices to G multiplies its polynomial by (1+x)^s and adds universal vertices to H. Thus a maximum clique with K4-free exterior stays such a clique, and it suffices to exclude order 25. Put r=|Q|, m=25-r. For r<4 the clique polynomial has degree <4; for r=25 it is (1+x)^25, not divisible by f since f(-1)=5. So check r=4,...,24.

Let a_k,b_k,c_k count exterior cliques of size 1,2,3 having exactly k common neighbors in Q. Their ranges are respectively 0<=k<=r-1,r-2,r-3 because Q is maximum. These exhaust nonempty exterior cliques. With u=1+x,

    P_H(x)=u^r+x sum_k a_k u^k+x^2 sum_k b_k u^k+x^3 sum_k c_k u^k.

The four coefficient equations of P_H modulo f, sum a_k=m and nonnegativity are necessary. Define A_j=sum_{k>=j}a_k and similarly B_j,C_j. Consider the K4-free graph on the A_j exterior vertices with >=j neighbors in Q, including precisely edges whose ends have >=j common Q-neighbors. Its edge count is B_j. Every triangle counted by C_j appears in this threshold graph, though additional triangles may appear.

For any K4-free graph on a vertices, e edges, t triangles,

    3e<=a^2, 27t<=a^3, 27t^2<=e^3, 9t<=ae.

Here is a self-contained weighted proof. Give vertices nonnegative weights, with weighted edges and triangles the sums of products of weights on each edge or triangle. For nonadjacent positive-weight vertices p,q, both objectives are linear in their two weights while all other weights stay fixed (no clique contains both). To bound either objective at fixed total weight a, shift weight between p,q to a boundary where one is zero, choosing a direction not reducing that objective. Repeat to get support on a clique of size <=3. The edge and triangle bounds follow from the elementary maximum pair-product and AM-GM inequalities for three weights of sum a. For the edge-conditioned triangle bound, instead preserve the weighted edge sum e: if both coefficients of p,q in the edge sum are positive, the feasible segment has endpoints where one weight is zero; choose an endpoint not reducing triangles. If a coefficient is zero, the corresponding vertex has no positive-weight neighbor and contributes neither to edges nor to triangles, so delete that weight. Repeat; the final support is a clique of size at most three. On three weights v,w,z, the inequality vw+vz+wz >= 3(vwz)^(2/3) gives 27t^2<=e^3; smaller support has t=0. Combining this with 3e<=a^2 gives 9t<=ae. Apply to weights initially all 1.

Consequently for every meaningful j,

    B_j<=floor(A_j^2/3)
    C_j<=floor(A_j^3/27)
    C_j<=isqrt(floor(B_j^3/27))
    9 C_j<=A_j B_j.

The linear relaxation includes 3B_j<=m A_j, 9C_j<=m B_j, B_0<=floor(m^2/3), C_0<=floor(m^3/27), and the all-ones count cap m+floor(m^2/3)+floor(m^3/27).

## Exhaustive exact certificate

[Replay](../sims/k4free-exterior-agent37.py) imports the modular arithmetic and exact Farkas checking from [triangle-free replay](../sims/trianglefree-exterior-agent37.py). Run with Python 3, numpy and scipy (no arguments for all 21 cases). Numerical LP is only used to propose branches and candidate rays. An infeasible leaf closes only when the integer ray lambda satisfies lambda>=0, lambda A>=0, lambda b<0 for Ax<=b, x>=0. Every internal branch covers all integer points: A_j<=s versus A_j>=s+1, adding the corresponding valid upper inequalities on the first child; or B_j<=s versus B_j>=s+1 with C_j<=isqrt(floor(s^3/27)); or a complementary split on an individual fractional variable. An integer survivor, ambiguous LP or unchecked ray is a hard failure. No unexplored node is treated as infeasible. The final traversal count identities are checked.

Local run (order 25): 21 roots, 263 nodes, 142 exact Farkas leaves, 121 threshold splits, zero individual-variable splits. The nontrivial roots r=11,12,13,14 have respectively 59,117,43,27 nodes (30,59,22,14 leaves); all other roots close immediately. The exact leaf checks, not the numerical status or the node counts, certify the result.

This strengthens the obstruction to any order <=25 witness, but is weaker in order than the separate triangle-free exterior restricted optimum 30. Order 26 with K4-free exterior is not settled by this replay; no unrestricted improvement to the candidate lower bound 20 is claimed.
