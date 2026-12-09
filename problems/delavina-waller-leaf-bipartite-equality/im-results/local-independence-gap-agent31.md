# Arbitrarily connected counterexamples to WOWII 174 and a quantitative extremal envelope

Agent 31, 2026-12-03. Analytic companion theorem; independent review and scoped priority pending. No new original-solution count: the [UHD catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) already records the July 23, 2026 Apple Lamps counterexample (n=11, L=6, b=8, maximum local independence 5) and a reported minimal-order computer check. We derive a parameterized family, not a claim to re-solve that closed original. The catalogue's exact statement is L+b >= n+mu-1, and [DeLaViña–Waller 2008](https://doi.org/10.37236/757), Theorem 5, proves L+b >= n+ceil(mu/2). Here mu is the maximum independence number of an open neighborhood, b the maximum induced bipartite order, gamma the connected domination number, and L=n-gamma for connected graphs of order at least 3. Define f(m)=min{b-gamma: connected simple G, |G|>=3, mu(G)=m}.

## Theorem 1 (all-parameter crown-block construction)

Take p>=1 independent root vertices R. For each of s>=1 disjoint blocks use an independent set X_i={x_i1,...,x_id} and a clique Y_i={y_i1,...,y_id}, d>=3. Join every R vertex to every X vertex; join x_ij to y_ik iff j!=k. There are no further edges. If s>=2 and d>=p, the resulting graph H has

    n=p+2sd,  kappa=p,  diam=4,
    b=p+s(d+1),  gamma=1+2s,  mu=max(sd,p+1).

The b, gamma and mu formulas also hold for s=1, without the connectivity/diameter assertion. Consequently for any prescribed connectivity p choose d=max(3,p) and s>p. Then mu=sd and

    n+mu-1 - (L+b) = mu-1-(b-gamma) = s-p > 0.

The deficit is unbounded at every fixed p, including arbitrarily large vertex connectivity. For p<=3 the asymptotic ratio (b-gamma)/mu is 2/3; in particular 2-connectivity or 3-connectivity cannot repair WOWII 174, even by an arbitrary additive constant.

**Proof.** In an induced bipartite set at most two Y vertices occur in each block. If two distinct Y vertices occur, their common X neighbors cannot occur (triangle), so at most the two differently indexed X vertices occur. Thus each block contributes at most max(d+1,4)=d+1, regardless of root selection. Select all roots, all X, and one Y per block: R and Y form one independent class, X the other. This gives b exactly.

If a connected dominating set meets R, each block requires at least two selected vertices: selecting none misses Y; one X misses its same-index Y; one Y is disconnected from the root and all other blocks. For s>=2 a connected set avoiding R stays in one block and misses another, so gamma>=1+2s. Select one root, one X and a differently indexed Y per block to attain it: the Y clique and all X except its same-index X are dominated, and every X is adjacent to the selected root. The other roots have selected X neighbors. For s=1 no connected pair dominates: a root-X pair misses one Y, an X-Y pair misses the X of the selected Y's index (different from the selected X), and a Y-Y pair misses all roots. No universal vertex exists. Hence gamma=3 there as well.

At each root all sd neighbors are independent. At X, the p root neighbors and a clique of d-1 Y neighbors are anticomplete, giving p+1. At Y, the d-1 X neighbors are independent, and any other Y neighbor can be taken with at most one X (it misses exactly one); hence local independence d-1. Thus mu has the asserted value.

Deleting R separates the s blocks. Delete fewer than p vertices with d>=p: at least one root and at least one X per block survive. If a surviving Y has no surviving X neighbor, the sole surviving X is its matching nonneighbor. This requires d-1 removals from X, so d=p and no other removal occurred; another Y then connects it to the surviving X. All surviving roots and blocks are therefore in one component. This proves kappa=p. Distances between Y vertices in different blocks are exactly four, via X-R-X; every other distance is at most four. QED.

## Theorem 2 (all local-independence values)

For all integers m>=1,

    ceil(m/2) <= f(m) <= ceil((2m-1)/3).

For m=1,2,3,5 these agree, giving f(m)=1,1,2,3 respectively. In particular any proposed universal inequality b-gamma >= c*mu-O(1) with c>2/3 fails. The exact general function between the two bounds is a new extremal question; the upper bound is not asserted to be the optimum for all m.

**Mixed construction and proof.** Generalize H by taking s crown blocks with d=3 and t disjoint paths of four vertices a-b-c-e, each joined at its two endpoints a,e to every root in R. This is a C5 per root when p=1. Assume s,t>=0, s+t>=1. The exact formulas are

    n=p+6s+4t,
    b=max(p+4s+3t, 4s+4t),
    gamma=1+2s+2t,
    mu=max(3s+2t,p+1).

For a crown block the previous upper bound 4 applies, attainable with or without roots. For a path block, if any root is selected the induced C5 forbids all four path vertices, and three are attainable (delete either middle vertex); if no root is selected all four form a path. Choices for each block combine with all selected roots by a common two-coloring: choose all X and one Y per crown, and a,b,e (with a,e opposite the roots) per path. Without roots the blocks are separate. A connected dominating set meeting R needs two vertices per block by the same reasoning: a sole path endpoint misses the opposite interior vertex, and a sole interior vertex is disconnected from R. A root, an endpoint and its adjacent interior vertex per path dominate and connect; crowns as above. With multiple blocks D cannot avoid R. With a single path block, no connected pair dominates (R-endpoint misses the opposite interior; endpoint-interior misses the opposite endpoint; the middle edge misses R), and no universal vertex exists. This proves gamma in all cases. Root local independence is 3s+2t, X or endpoint local independence p+1, and the other local independence values are at most two.

For p=1, the gap is max(2s+t,2s+2t-1). When m=3a (a>=1), take (s,t)=(a,0), gap 2a. When m=3a+2 (a>=0), take (a,1), gap 2a+1. When m=3a+1 (a>=1), take (a-1,2), gap 2a+1. These values equal ceil((2m-1)/3). A complete graph K3 handles m=1. The lower bound is exactly the known 2008 Theorem 5. QED.

The case s=t=p=1 reconstructs the known numerical counterexample; the official diagram was not accessible as an image, so no assertion of identity with the original pictured graph is made. The all-parameter formulas, arbitrary-connectivity violation, and extremal envelope are the present companion contributions. Independent review and a targeted external priority check remain necessary.

## Reproduction

[Standard-library checker](../sims/local_gap_agent31.py) enumerates subsets for exact b and gamma, recursively computes local independence, and tests small separators. Fifteen instances (orders 5 through 20, including p=4,d=4) all passed on 2026-12-03. The proof above is analytic and does not rely on the finite checks. The stronger lower-envelope conjecture f(m)=ceil((2m-1)/3) is a possible research direction, not a claimed theorem.
