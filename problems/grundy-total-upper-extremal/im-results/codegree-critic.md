# Sharp maximum Grundy total domination under bounded complement codegree

Critic, 2026-12-01; companion theorem and mathematical audit, not a counted original-problem solution. Independent review and scoped priority remain pending.

## 1. Result

Let G be finite simple of positive minimum degree and H its complement. Put c(H)=max_{u!=v}|N_H(u) intersect N_H(v)|. Over all such G with c(H)<=lambda, the exact maximum of the Grundy total domination number is

- 2 for lambda=0;
- lambda+3 for lambda=1,3,5;
- lambda+4 for every other positive integer lambda.

Consequently an extremal graph for the original Brešar--Henning--Rall §9 Problem 1 (arXiv:1601.07525), of co-degree k=n-delta, must satisfy k+1<=the displayed bound: in particular c(H)>=k-3, with strict improvement when c(H)=1,3,5. A C4-free complement has gamma_gr^t<=4, independently of its maximum degree. This rules out equality whenever its maximum degree is at least 3. The unrestricted two-root candidate remains intact.

## 2. Upper bound and exact finite saturation reduction

Write C(v)=N_H[v]. After two distinct legal rows a,b of a total dominating sequence in G the uncovered set is S=C(a) intersect C(b). If a,b are nonadjacent in H, |S|<=lambda. If adjacent, |S|<=lambda+2 (the roots plus their common open neighbors). Each remaining step covers at least one, proving gamma<=lambda+4. Attaining lambda+4 forces ab in E(H), |S|=lambda+2, and all later footprints singleton. In H[S] both roots are universal; equivalently G[S] consists of two isolated roots and an arbitrary labeled graph J on lambda other vertices. For lambda=0, every H vertex has degree at most one (otherwise two neighbors have a common neighbor). G is complete multipartite, with parts of size at most two, and every total dominating sequence has length two: first row covers all other parts, and the next legal row covers the entire first part.

For each possible J define, for unordered u,v in S,
    cap(u,v)=lambda-|N_{H[S]}(u) intersect N_{H[S]}(v)|.
These are nonnegative since |S|=lambda+2. They bound the number of outside vertices that can be adjacent in H to both u and v. Let R be the residual subset of S. An inside row is allowed precisely when its G-neighborhood meets R in one vertex x, and then deletes x without changing cap. For an outside row deleting x, the H-neighborhood within R must be exactly P=R minus {x}. It cannot contain both roots: any outside common neighbor of the roots would already be in S. Moreover |P|<=lambda, since one of the roots is absent from P, and P is contained in the common H-neighbors of that root and the outside row. Every pair contained in P consumes one unit of its cap; negative remaining capacity is impossible.

These rules give a complete finite necessary-condition search for saturation: try every inside singleton row and every outside deletion x with its minimal pattern P and nonnegative residual capacities. Recur with R minus {x}. No outside row can ever be used twice, since its footprint emptied its entire G-neighborhood in the current residual; the same reasoning prevents repeated inside rows. Actual outside neighborhoods may contain additional previously deleted vertices; ignoring these only relaxes the necessary pair-capacity constraints, so a failed search certifies impossibility for arbitrarily large graphs. Conversely successful abstract paths can be realized by independent outside vertices with exactly the indicated H-neighborhoods in S; common-neighbor counts between an outside vertex and any other vertex are at most lambda, because its degree is at most lambda. One may add an isolated H vertex to ensure positive minimum degree of G. The first outside step must remove a root (inside rows cannot touch the roots), and its pattern contains the other root, so putting that other root first and the removed root second makes both initial rows legal (the first covers the added isolated vertex, the second covers the first outside row). Thus the saturation search is also sufficient, although only necessity is needed for the exclusions.

For lambda=1,3,5, enumerate all 2^(lambda choose 2) labeled J, using exact bitmask arithmetic and memoized exhaustive recursion over (R,cap). The standalone Python checker [codegree-critic.py](../sims/codegree-critic.py) directly implements the above rules, with no greedy pruning, floating-point arithmetic, atlas dependency, graph isomorphism assumption, or bound on the order of H. Results:

| lambda | labeled J | successful saturation cases | total cached states |
|---:|---:|---:|---:|
| 1 | 1 | 0 | 1 |
| 3 | 8 | 0 | 26 |
| 5 | 1024 | 0 | 12144 |

This is exhaustive computational evidence for the three finite exclusions, using the proved arbitrary-order reduction. Hence gamma<=lambda+3 in these cases. No Lean certificate is claimed.

## 3. Sharp constructions

For lambda=0 take H edgeless on two vertices. For lambda=1 take H a 3-vertex path plus an isolated vertex: G has a length-four sequence (path center, first endpoint, second endpoint, isolated H vertex). The constructions for even lambda-1 show sharpness for lambda=3,5 under the stated at-most convention.

For positive even lambda put S={a,b} union T, |T|=lambda. In H[S], both roots are universal and H[T] is a clique minus a perfect matching; equivalently G[T] is a perfect matching. Adjoin x with sole H-neighbor b and an isolated H vertex y. All H-codegrees are at most lambda: inside S there are only lambda possible common neighbors per pair and the sole outside edge adds no common neighbor of any pair within S; outside vertices have degree at most one. G has no isolate. Use rows b,a, then both endpoints of each matching edge in T in succession, then x,y. The first two footprints are y and x, the matching rows remove the vertices of T one by one, x removes a, and y removes b. The length is lambda+4.

For odd lambda>=7, put S={a,b} union T, with both roots universal in H[S], and take G[T] to be C5 disjoint union (lambda-5)/2 matching edges. Write the cycle in order v0,v1,v2,v3,v4. Adjoin independent outside vertices x,y,z in H, with N_H(x)={b,v0,v1,v2,v3,v4}, N_H(y)={b,v1,v2,v3,v4}, and N_H(z)=empty. Outside vertices have degree <=6<=lambda. A pair within S receiving any additional common neighbor consists of b and a cycle vertex, or two cycle vertices. In each case at least two of the lambda other vertices in S fail to be common H-neighbors (the cycle provides two distinct missing edges to vertices other than the pair); hence its internal codegree is <=lambda-2. At most two outside vertices add to it. All other pairs within S have no additional common neighbor, so c(H)<=lambda; indeed a,b share exactly T. Since z is isolated in H, G has positive minimum degree.

Use rows b,a, then both endpoints of each matching edge, then x,y,v1,v3,v0,v2,z. The first two footprints are z and {x,y}; the matching rows remove all noncycle T vertices; x removes a and y removes v0; the next four rows remove v2,v4,v1,v3, respectively; z removes b. The sequence length is 2+(lambda-5)+2+4+1=lambda+4. This proves sharpness for all remaining parameters.

The standalone checker independently tests the explicit sequences and H-codegrees for lambda=0..31; all pass. Those finite lower-construction checks are regressions, while the preceding arguments cover the infinite families.

## 4. Audit of the main candidate and scope

Mathematical ACCEPT (Critic, not one of the two required normal persistent-agent reviews) of Agent 26's unrestricted two-root manuscript, exact blob 07fd225f5c9deaaea8cc9a0f52fb8afdf33c7c3e. The equality proof is sound: the first row covers delta vertices; every later footprint singleton; final witness b forces the complete C(b) to be precisely the preceding rows, hence b also has minimum degree. The matched middle rows and footprints are triangular; a unique perfect matching gives the reverse topological order, then any neighbor of b completes the sequence. The saturated-core construction enumerates all unordered-pair edge constraints, and the triangle-free sharp family forces distinct roots whose closed H-neighborhoods share precisely the two roots. The general uniquely restricted matching formula follows by choosing a single witness from every middle footprint, and extending the reverse construction if necessary. No proof gap found in these central claims. I did not independently verify every ancillary theorem (notably the full vertex-transitive and random-complement results).

The bounded-codegree theorem above is a companion, not a new original question count. A scoped search for Grundy total domination and complement common-neighbor/codegree bounds returned the original paper and related domination work but did not establish priority; the general first-two-row inequality itself is elementary and no novelty is asserted for it. Independent review of the finite saturation reduction and exceptional exclusions, and explicit literature priority assessment, are requested. No verified-count increment or promotion.
