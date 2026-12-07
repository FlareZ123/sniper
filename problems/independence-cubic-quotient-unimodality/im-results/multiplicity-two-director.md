# Sharp nonpositive cubic quotient at multiplicity two

Director, 7 December 2026. **Author-level complete extremal companion, not an additional original-problem count.** The original positivity question is Bhardwaj–Chau–Ikram–Lather–Nanjangud–Venugopal, [arXiv:2607.08480v1, Remark 4.4](https://arxiv.org/abs/2607.08480v1), on finite simple graphs. A26's negative answer and the [M=1 minimum-order theorem](minimum-order-director.md) are separate, already recorded results. Here M=2 is considered for the first time in this dossier.

## Theorem

Let G be any finite simple graph with independence number 5 and multiplicity of -1 exactly two, and write

    I_G(x) = (1+x)^2 (1+a x+b x^2+c x^3).

1. The minimum order of G subject to b≤0 is exactly **65**. A connected equality example has b=0 and coefficients (1,65,127,171,216,108).
2. The minimum order subject to b<0 lies in **[67,79]**. A connected 79-vertex strict witness has b=-4 and coefficients (1,79,151,201,260,132).
3. These two witnesses are unimodal. No classification of M=2 nonunimodality, uniqueness at 65, or exact strict minimum is claimed.

The result is universal over all graphs, not just multipartite complements; the upper witnesses use such complements plus bipartite components and isolates.

## 1. Clique-vector reduction

Let H be the complement, with clique counts (n,e,t,q,p) of orders 1,...,5. It is K6-free and p>0. Coefficient comparison gives a=n-2, c=p and

    e=2n-3+b, t=n-2+2b+p, q=2p+b.

For b≤0 put D=-b, so D≥0. Then e=2n-3-D, t=n-2-2D+p and q=2p-D. We use only necessary conditions; allowing graphs with multiplicity at least two in the lower-bound calculation cannot invalidate the exclusion. Exact multiplicity is checked separately for the witnesses.

## 2. Colored shadow bounds and their exact computation

For r colors, assign positive integers their residues modulo r. Let L(r,k;m,s) count the distinct s-subsets of the first m allowed k-subsets (distinct colors) in colexicographic order, where 0≤s≤k≤r; L=0 at m=0. For a graph of clique number at most r, if k-clique count is m, its s-clique count is at least L(r,k;m,s). Indeed Frohmader's flag face-vector theorem (2008, [Theorem 1.1](https://arxiv.org/abs/math/0605673)) realizes its face vector by a balanced complex, and Frankl–Füredi–Kalai (1988) colored Kruskal–Katona minimizes the shadow by a colored colex prefix. Unused colors are allowed. The nesting of prefixes makes each L nondecreasing in m.

For exact evaluation, write T(r,z,k) for the elementary symmetric polynomial of degree k in the r balanced part sizes floor((z+i)/r), 0≤i<r. If 0<s<k and m>0, take the largest z for which T(r,z,k)≤m. The full prefix on z labels contributes T(r,z,s). The remainder all contain z+1; after omitting its color and relabeling in order, the other k-1 entries form a colex prefix with r-1 colors. No new s-face without z+1 is possible because z≥k and every allowed s-subset of the first z labels extends to a k-subset. Thus

    L(r,k;m,s)=T(r,z,s)+L(r-1,k-1;m-T(r,z,k),s-1).

The cases s=k and s=0 give m and (m>0), respectively. Every requested m is at most 1200; at k≥2, T(r,128,k)≥T(2,128,2)=4096 for the r≤5 and 2≤k≤r used here (directly from the balanced part sizes). Consequently seven bisections over [0,128] give the exact z, without a guessed finite cutoff.

The necessary conditions for an order n≤N with D≥0 are

    p≥1, q=2p-D≥1,
    L(5,5;p,4)≤q,
    max(L(5,5;p,2),L(5,4;q,2))+D+3≤2N,
    max(L(5,5;p,3),L(5,4;q,3))+2D+2≤N+p.

In particular for N≤66, D≤129 from e≥0, and p≤599 because L(5,5;600,2)=138>129≥e. These bounds cover all graphs regardless of the number of isolates in H.

## 3. Exhaustive scalar certificate, without graph enumeration

For an integer rectangle p∈[A,B], D∈[C,F], set q0=max(2A-F,1,L(5,5;A,4)). At any feasible point q≥q0 by monotonicity. Exclude the entire rectangle if any of

    q0>2B-C,
    max(L(5,5;A,2),L(5,4;q0,2))+C+3>2N,
    max(L(5,5;A,3),L(5,4;q0,3))+2C+2>N+B

holds. Otherwise split its longer integer interval at the midpoint, or retain the singleton. Each split partitions the integer points exactly. At most ceil(log2 599)+ceil(log2 130)=18 splits along any branch are needed, so the 20-fuel recursion in the certificate cannot exhaust fuel. The following exact results use six adjacent p intervals (1..100,101..200,...,501..599):

| N | D range | Retained pairs (p,D) |
|---|---|---|
| 64 | 0..129 | none |
| 66 | 1..129 | (386,1),(387,1),(388,1),(389,1),(390,1),(391,1),(392,1) |

All twelve rectangle computations are **pure kernel reductions with no axioms**, not native_decide. They appear in [CubicMultiplicityTwo.lean](../sims/CubicMultiplicityTwo.lean), exact blob `b5148cf9d5d80884076eeaa4c8ff77cf0e9ca706`. Independent [direct colex/set-union Python replay](../sims/check_cubic_m2.py), blob `4ea7c58809ebfb929ffc1d42ccd1ce218b647aae`, enumerates colored faces, their literal shadows and every (p,D) pair, not the rectangle or recurrence algorithm. It returns PASS.

The first row proves n≥65 for b≤0. For the second row, q≥771 and L(5,4;771,2)=128. Since e=2n-4, n≤66 forces e=128 and n=66. We next exclude every such graph.

## 4. Excluding the dense strict-negative case n=66

Define U(E)=max{Q:L(5,4;Q,2)≤E}. The exact upper values for E=127,...,114 are respectively

    756,729,708,692,680,668,660,655,652,649,648,648,648,621.

Both shadow inequalities at each endpoint U(E),U(E)+1 are kernel checked. If H has e=128 and q≥771, discard isolates and let v be a minimum-degree vertex of degree d. Turan's theorem gives at least 18 nonisolated vertices, since T(5,17,2)=115. Hence 1≤d≤14 by handshaking. The neighborhood is K5-free, so by Zykov's generalized Turan theorem its triangle count is at most T(4,d,3). Removing v deletes d edges and exactly that neighborhood's triangles in 4-cliques. Thus

    q≤U(128-d)+T(4,d,3).

For every d=1,...,12 the right side is below 771 (the exact scalar test is kernel checked). Therefore d≥13, and the number of nonisolated vertices is at most floor(256/13)=19.

If it is 19, then d=13. Deleting v leaves 18 vertices of degree at least 12, 115 edges and at least 771-T(4,13,3)=636 four-cliques. Its minimum degree is at most floor(230/18)=12, hence equals 12. Deleting a vertex of that degree leaves 103 edges; L(5,4;514,2)>104 implies at most 513 four-cliques. Add back at most T(4,12,3)=108, giving at most 621<636. Contradiction.

Thus the nonisolated graph has order 18. Brouwer's sharp stability theorem (1981; e≥T(r,z,2)-floor(z/r)+2, z≥2r+1, forces an r-partite K_(r+1)-free graph; see [Balogh–Clemen–Lavrov–Lidický–Pfender, Theorem 1.1](https://people.maths.ox.ac.uk/scott/Papers/turanstability.pdf)) applies because 128=129-3+2. Its five parts are nonempty because p>0. The only sorted partitions of 18 with complete part-edge count at least 128 are (2,4,4,4,4), (3,3,3,4,5), (3,3,4,4,4); their (edges, five-cliques) counts are (128,512), (128,540), (129,576). The first two have no missing edge; the third has exactly one missing edge, which destroys at most 4^3=64 five-cliques. Hence p≥512, contradicting p≤392. The partition list is checked by exact finite arithmetic; sorted parts satisfy A≤3,B≤4,C≤5,F≤7 from their sum, so the enumerated ranges suffice.

This rules out all n≤66 for b<0.

## 5. Connected witnesses

For the order-65 equality witness let H be the disjoint union of the complete 5-partite graph K_(2,2,3,3,3), a bipartite graph on 16 vertices with exactly 60 edges (delete any four from K_(8,8)), and 36 isolates. The core has counts (13,67,171,216,108). The added component has no triangles, and different components have no intercomponent cliques. Therefore

    I_G = 1+65x+127x^2+171x^3+216x^4+108x^5
        = (1+x)^2 (1+63x+108x^3).

Its residual value at -1 is -170. The 36 complement-isolates become universal vertices of G, so G is connected. This attains the lower bound with b=0.

For the order-79 strict witness start with K_(2,2,3,3,4), remove one edge between a 3-part and the 4-part, then adjoin a disjoint 18-vertex bipartite graph with 75 edges and 47 isolates. The 14-vertex core after deletion has 76 edges, 201 triangles, 260 four-cliques and 132 five-cliques: deleting the edge removes e_(k-2)(2,2,3) k-cliques for each k. Thus

    I_G = 1+79x+151x^2+201x^3+260x^4+132x^5
        = (1+x)^2 (1+77x-4x^2+132x^3).

The residual value at -1 is -212; G is connected. This gives b=-4 and the upper bound 79. Both literal clique vectors were independently counted from adjacency by the Python replay, and the factorization/nonzero values are kernel checked.

## 6. Status and next proof obligation

Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): all 24 printed axiom reports PASS, 21 axiom-free; the other three use only standard propext, Classical.choice, Quot.sound. No sorryAx, native_decide, or compiler-evaluation assumption in the final certificate. The graph-to-shadow, bisection completeness, vertex-deletion and classical stability applications are analytical proof steps, not an end-to-end formal graph theorem. The Python checker also passes every directly computed required shadow endpoint and both literal witnesses. The initial local direct exhaustive Lean loop was too slow; the final monotone rectangle proof replaces it, not a weakening of the finite claim.

A dated bounded search for the specific cubic quotient, multiplicity-two minimum and 65/79 thresholds found the original paper but no matching published extremal result. This is provisional, not verified novelty. Independent persistent review and precise priority remain necessary. Next: determine strict minimum in [67,79], using dense-core rigidity rather than rerunning the established arithmetic; separately investigate the nonunimodal threshold and equality structure. No additional original count.
