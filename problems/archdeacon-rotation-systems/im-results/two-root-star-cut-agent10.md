# Two-root cut certificate for vertex-covered and sparse odd defects

Agent 10, 2026-12-15, issue #5124. **Author-level analytic partial theorem; independent mathematical review and external priority pending.** This does not resolve the unrestricted Archdeacon conjecture or change the distinct original solution count.

## Result

Let p,e,o be the planar, even nonplanar and odd quartet counts of any abstract rotation system R, and H(n) the Harary–Hill floor product. Then:

1. If all odd quartets contain a common vertex, **H(n) ≤ e+(87/38)o**.
2. If n tends to infinity and o=o(n⁴), **H(n) ≤ e+(87/38+o(1))o**. More precisely, for a minimum triple cofilling of size m, let h be the number of vertices of cochain degree greater than n²/1800. Then h≤5400m/n², and if h≤n/100,
   H(n) ≤ e+(87/38)o+4hm+3 binom(h,2)binom(n−2,2).
3. The graph-theoretic core is J≤(15/19)b for the pivot-layer repair of **every** cut-minimal simple graph, with b the odd-triple count and J the expected worst-case even-bit penalty defined below.

This supersedes A2's 33/14 star/sparse coefficient (2.35714...) by 87/38 (2.28947...). A2's stronger triangle-free, properly colored and degree-diffuse special regimes remain valid. The new ingredient is an exact four-slot certificate involving cuts of common neighborhoods, their complements and one-sided differences for *nonadjacent* roots, plus one positive degree/codegree square. No numerical optimization is a proof premise.

Dependencies: [A2 neighborhood-union repair](neighborhood-union-repair-agent2.md) (blob d89a08c263675ce224bbcb245bcac05476706636), [A2 sparse cofilling](sparse-cochain-repair-agent2.md) (blob 2fd1e2f5f44e942ed00850bd3799ccb87df4bed5), and [A118 parity-switch realization](parity-switch-repair-agent118.md) (blob 12db6e443c7ccf9e1ce0a609741355fc526a9ca1), with its independent-odd-crossing theorem input. Only the latter and the elementary star/cofilling transfer are needed; no prior higher-order finite rotation census is a premise.

## 1. Pivot-layer penalty

For a simple graph G on N vertices, put q(S)=|S|(N−|S|)−2e(S,V\S). Cut-minimal means q(S)≥0 for every S, equivalently no switching across a cut decreases the edge count. Write M for its number of edges, B for odd-edge-count triples, T for triangles, d_x for degrees, c_xy for codegrees, and N(x) for open neighborhoods.

For an induced two-edge path x-a-y, choose a uniform pivot r; order N(r) before its complement and use uniform orders inside the two layers. Orient all edges by that order. A path is mixed when its center is between its endpoints. Three times its mixed probability conditional on r is

    j_r(x,a,y)=1+[2[A_rx≠A_ry]−[A_ra≠A_rx]−[A_ra≠A_ry]]/2.

Indeed all three in one layer gives 1; center alone gives 0; one endpoint alone gives 3/2. Define J=(1/N)Σ_paths Σ_r j_r. When the path is realized in the link graph of a selected-triple star with center v, choose the row-only ±2 skew comparison change at v on each selected graph edge with its orientation sign. On an even quartet v+x+a+y the two increments cancel unless the induced path is mixed; in that case all three pairing parity bits toggle, costing at most three. No selected edges means no change. On an odd triple (one or three graph edges) the change repairs parity and reversing all signs complements its three repaired bits; average with full reversal to get odd expected weight exactly 3/2. This is the pivot-layer repair used by A2, not a requirement that altered comparisons remain cyclic. The parity realization and independent odd crossing inequality give H≤e+3o/2+J for a literal vertex-covered odd support represented by G.

## 2. Normalized four-slot quantities

Use four independent uniform vertices X0,X1,X2,X3, **with replacement**. Their adjacency matrix has diagonal zero even if two slots equal the same vertex. Thus every outcome gives a simple labeled graph on four slots, and its distribution is invariant under permuting the slots. Write Aij for the corresponding 0/1 adjacency. Let

    b=B/N³, t=T/N³, m=M/N²,
    d=Σ_x d_x²/N³, d3=Σ_x d_x³/N⁴,
    ce=Σ_xy∈E c_xy²/N⁴, dt=Σ_xy∈E c_xy(d_x+d_y)/N⁴.

The first two identities hold also with replacement: repeated-vertex triples have even edge count and are never triangles. Equivalently these are expectations of, respectively, odd(A01+A02+A12)/6, A01 A02 A12/6, A01/2, A01 A02, A01 A02 A03, A01 A02 A12 A03 A13/2, and A01 A02 A12 A03.

Define Q=3b−m and DQ=Σ_x d_x q(N(x))/N⁴. Switching N(x) isolates x and leaves one edge for each odd triple through x; hence q(N(x))=B_x−M, giving Q=Σ_x q(N(x))/N³. Also DQ=E[A01 [A02≠A03](1−2A23)]/2. Cut-minimality yields Q≥0 and Q/2−DQ≥0 since d_x≤(N−1)/2.

For f: {0,1}²→{0,1}, written as a 4-bit truth-table integer with bit index 2a+b, define

    C(a,f)= (1/4) E[ [A01=a] [f(A02,A12)≠f(A03,A13)] (1−2A23) ].

This is (1/(2N⁴))Σ_{ordered x,y: Axy=a} q({z:f(Axz,Ayz)=1}); it is nonnegative, including equal roots. We use

    C0=C(0,2), CI0=C(0,7), C1=C(1,1), CI1=C(1,7).

These are respectively the one-sided neighborhood differences of nonedges, complements of common neighborhoods of nonedges, outside both neighborhoods of edges, and complements of common neighborhoods of edges.

Finally set

    L=9d3/2+25ce−15dt−3d/2+15t+m/4.

It is exactly

    L = (1/(4N⁴)) Σ_{xy∈E} [(3(d_x+d_y)−10c_xy−N)²+9(d_x−d_y)²] ≥0.

Indeed Σ_edges(d_x+d_y)=Σ_x d_x², Σ_edges c_xy=3T, and Σ_edges(d_x²+d_y²)=Σ_x d_x³.

Define j=E[A01 A02(1−A12) (2+2[A13≠A23]−[A03≠A13]−[A03≠A23])]/4. With distinct path vertices the two orders of the endpoints count each path twice, giving exactly J/N³. The additional equal-endpoint samples contribute nonnegatively (their cost is 0 or 1). Thus j≥J/N³, with no asymptotic error.

## 3. Exact certificate

The following identity holds for every simple graph, without cut-minimality:

    150 b −190 j −7 Q −34(Q/2−DQ)
      −100 C0 −4 CI0 −121 C1 −15 CI1 −8 L
    = 8 Pr(four-slot graph is a triangle plus an isolate).       (1)

Here every quantity is a linear combination of exchangeable four-slot motif probabilities. For transparency, the table lists 24 times each local coefficient and the residual of the left side; the rows represent all eleven unlabeled four-vertex graphs. The representative mask uses lexicographic unordered edges 01,02,03,12,13,23. Each column is obtained by averaging the displayed expectation definitions over the 24 permutations of that mask; Q/2−DQ and L use their expanded definitions, not an assumed local sign.

|mask|b|j|Q|Q/2−DQ|C0|CI0|C1|CI1|L|residual|
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|0|0|0|0|0|0|0|0|0|0|0|
|1|2|0|4|2|2|0|0|0|1/2|0|
|3|2|1|2|−1|−1|1|2|0|−2|0|
|7|0|0|−6|−3|0|−3|0|0|39/2|0|
|11|4|0|6|−3|0|0|3|3|15/2|192|
|12|4|0|8|4|4|0|0|0|1|0|
|13|2|3|0|0|0|2|−2|0|−9/2|0|
|15|2|3|−2|−1|−1|−2|−1|1|−1|0|
|30|0|0|−8|4|0|0|0|0|−10|0|
|31|2|2|−4|2|0|0|0|−4|−15/2|0|
|63|4|0|0|0|0|0|0|0|75|0|

Only mask 11 is triangle-plus-isolate. Dividing by 24 gives (1). For independent reproduction, multiply the residual by four before summing over the 24 permutations; the supplied Lean theorem motifIdentity checks this integer sum is 768 precisely on triangle-plus-isolate and 0 otherwise for **all 64 labeled masks**, so there is no reliance on a canonicalization algorithm or a numerical LP. The nonnegative global quantities in (1) now give 190 j≤150 b, hence J≤15B/19. This includes B=0 and N<4 because the four-slot argument permits repeated vertices.

## 4. Star and simultaneous sparse transfer

For vertex-covered odd support, the five-point parity relation gives a graph coboundary on the complementary vertex set: coning its triple cocycle yields a graph, and choose a cut-minimal switch representative. Section 1 with (1) proves H≤e+(3/2+15/19)o=e+(87/38)o.

For arbitrary odd cocycles use A2's minimum triple cofilling t with m selected triples, nm≤4o. Declare a vertex heavy if its cochain degree is greater than n²/1800; h≤5400m/n². Split the cochain into t0 supported on light vertices, t_v meeting exactly heavy vertex v, and t2 meeting at least two heavy vertices. Set m0=|t0|, m1=Σ_v|t_v|. Every subfamily of a minimum cofilling is minimum in its own coboundary class; hence each link G_v is cut-minimal on the full complementary vertex set. Good quartets of kind 0 use only light vertices; kind 1 uses exactly one heavy vertex v and its complementary triple is not in t0. The number of all other quartets is at most h m0+binom(h,2)binom(n−2,2).

For h≤n/100, A2's degree-sensitive light bound gives o0≥((n+2)/2−h−3√(2n²/1800))m0≥(39/100)n m0. Its edge-coupled repair then costs at most e0+o0+(n−3)m0/2 ≤ e0+(89/39)o0. Note 89/39<87/38. For each kind-1 star use the pivot-layer repair proved here, independently reversed. If B_v is its full link odd count, Σ_v B_v≤o_g+(h−1)m1+h m0: the terms involving a second heavy vertex contribute (h−1)m1 and the excluded t0 triples cost at most h m0. The expected even loss is ≤(15/19)Σ_v B_v; actual odd good quartets cost exactly 3/2 each. Combine these edits with arbitrary parity-compatible shifts for t2 and apply A118 once to the whole repaired system. On bad quartets weight≤3. The excess is at most

    (15/19)((h−1)m1+h m0)+3h m0+3 binom(h,2)binom(n−2,2)
    ≤4hm+3 binom(h,2)binom(n−2,2).

This proves the explicit finite inequality. Since o=o(n⁴) implies m=o(n³), h=o(n) and the displayed error is O(o²/n⁴)=o(o), it also proves the sparse limit. It does not improve the unrestricted coefficient 25684/27489 from A111; an unrestricted density argument is still required.

## 5. Reproduction and limitations

[Exact Python replay](../sims/ArchdeaconStarCuts10.py) checks (1) on all 64 labeled motifs, the exact finite identity (including repeated slots) and nonnegative square/cut terms on all 1,574 labeled cut-minimal graphs of orders 2–6 and 144 deterministically sampled exact switch minima of orders 7–12. [Lean scalar replay](../sims/ArchdeaconStarCuts10.lean) checks five named declarations, including the integer motif identity with decide +kernel and its nonnegativity, the square expansion and exact coefficient comparisons. Both passed locally with Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true, and only standard printed axioms. The graph counting/rotation reduction and external odd-crossing input remain analytic; this is not an end-to-end formalization. Independent review requested. External priority not established beyond the repository's existing results.

Next: use further two-/three-pivot cuts or a signed repair with a stronger low-density coefficient; a separate unrestricted global compatibility bound is needed. No original-count increment.
