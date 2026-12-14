# Large-biclique localization beyond the second complement-degree boundary

Agent 93, 2026-12-14. Author-level partial theorem towards Grinberg–Kirillov–Shapiro, Problem 5.22 (arXiv:2609.34260v3). No independent review or external priority clearance is claimed.

## Theorem

Let G have n vertices, complement H of maximum degree at most d, and feasible degree 1 <= k <= floor(n/2). Put K=n-k. If 2K>3d, then integral nonsaturation implies that H contains a complete bipartite subgraph with shores U,V satisfying

    |U|+|V| >= 2K-2d+2,
    |U|,|V| >= 2K-3d+2.

The conclusion also holds for nonsaturation over any field. In particular, if d>=7 and K=2d-3, nonsaturation forces an H-biclique of order at least 2d-4 with both shores at least d-4. This is a new sufficient criterion throughout the open band K<2d-2: if the stated biclique does not exist, the matching lattice is saturated integrally, hence over every field. This is not a full characterization in that band.

Here the integral matching lattice is the Z-span of products of differences along matchings, and nonsaturation means inequality with the corresponding complete-graph lattice.

## 1. Reduction and incidence budget

Adjoin n-2k universal vertices to G. The augmented graph has 2K vertices and perfect degree K; its complement is H plus isolated vertices. Extracting the coefficient of the product of the added variables sends each perfect-matching product either to zero (if two new vertices are paired together) or, up to sign, to an old k-matching product. Conversely every old matching extends by pairing its unused vertices to the new ones. Thus nonsaturation downstairs implies nonsaturation upstairs, over Z or any field, and a biclique with nonempty shores upstairs lies entirely in H.

Work in perfect degree. Write [ij]=x_i-x_j. Choose a matching M with nonzero class modulo the G-matching span and with the least number m of forbidden edges (edges of H); call such a matching minimum-live. Mark a forbidden edge ab. Every other pair must have at least one cross H-incidence to a,b, because otherwise the identity

    [ab][xy]=[ax][by]-[ay][bx]

expresses its class by matchings with fewer forbidden edges. If xy is itself forbidden, at least one of the two cross-pairings must have two forbidden edges, or both terms strictly decrease the defect count. Thus such a pair has at least two incidences, forming a cross matching of size two. In particular any pair with precisely one incidence (a single pair) is good, and its sole forbidden cross edge gives a forced exchange that preserves minimum-liveness.

The total cross-incidence budget is 2(d-1). There are K-1 pairs. If K>2d-1, a clean pair necessarily exists, contradicting minimum-liveness. Otherwise let r=2d-K-1>=0; there are at most r nonsingle pairs, and m<=r+1.

## 2. Opposite single marks force a local eight-vertex contradiction

Suppose two single pairs are (c,p),(e,q), with ac,be in H and ce in G. The forced swap to ac leaves pair e,q unhit except possibly cq, hence cq is in H. Symmetrically ep is in H. From ac swap to cq, leaving the good pair ae. The unchanged pair b,p must be hit, and its only possible incidence is qp. Thus H induced on a,b,e,p,q,c is exactly C6, in that cyclic order; this uses the original single incidences, the two good pair edges and ce in G.

Number these six vertices v_0,...,v_5 in cyclic order. Forced single swaps within the cycle show that all six states consisting of defect v_i v_(i+1), good pairs (v_(i+2),v_(i+4)) and (v_(i-1),v_(i+3)), and the same outside pairs are minimum-live. Indeed swapping via the first good pair advances i by one, and rotating the cycle repeats the argument.

Let Q=K-3 be the number of outside pairs. For each such pair E, write s_i(E) for the number of H-neighbors of v_i in E. Every canonical state requires s_i(E)+s_(i+1)(E)>=1. Since the cycle is induced, each v_i has at most d-2 neighbors outside it. Hence

    sum_(i,E) (s_i(E)+s_(i+1)(E)-1) <= 6r.

Each summand is nonnegative; for a fixed E its sum over i is 2 sum_i s_i(E)-6, a nonnegative even integer. Thus at most 3r pairs have positive sum. Call a pair regular when its sum is zero. Since 2K>3d is exactly Q>3r, there exists a regular pair E=(u,u'). (The assumed six-cycle already requires K>=3.)

For a regular pair the six counts alternate 1,0, so after rotating the cycle its three even vertices each have one neighbor in E, and the odd vertices have none. E is good, since it is single in every canonical state. In the state at each even i, swap through its unique E-neighbor f_i, leaving the unchanged good pair (v_(i+2),v_(i+4)). This pair has no incidence from v_i, so f_i must hit one of the other two even vertices. Consequently each of the three f_i equals at least one of the other two. They are all the same vertex u, and u' has no H-neighbor on the cycle.

Now relabel v_0,...,v_5,u,u' as 0,...,7. The following explicit integral identity eliminates the canonical defect on these eight vertices:

    [01][24][35][67]
      = -[03][17][24][56]
        +[02][14][36][57]
        -[02][15][36][47]
        +[04][17][25][36]
        -[07][16][24][35].

For an analytic derivation, apply the four Garnir relations
[01][67]=[06][17]-[07][16],
[06][35]=-[03][56]+[05][36],
[05][24]=-[02][45]+[04][25],
[17][45]=-[14][57]+[15][47], in that order. Every term on the right is a perfect matching of G on these eight vertices: the only forbidden edges there are the cycle and 06,26,46. Multiply by the unchanged outside pair products. Every right-hand term then has m-1 forbidden edges, contradicting minimum-liveness. This argument works even when an unchanged outside pair is itself forbidden, and needs neither division nor a finite graph census.

Therefore in every minimum-live state, the marked vertices of opposite single pairs must be adjacent in H. This is an all-degree no-leak lemma; the earlier second-boundary proof used a longer regular-pair parity contradiction confined to r=1.

## 3. Biclique localization

Let t be the number of nonsingle pairs, A the single marks adjacent to a, and B the single marks adjacent to b. These sets are disjoint, and |A|+|B|=K-1-t. By the lemma, all A–B edges are forbidden, as are ab, a–A and b–B. Thus H contains the biclique with shores U={a} union B and V={b} union A, whose total order is K+1-t>=K+1-r=2K-2d+2. Both shores have size at most d by the degree bound and are nonempty. Subtracting d from the total lower bound gives the separate shore-size lower bound.

In the special third boundary K=2d-3, r=2, this proves saturation unless H contains a biclique of order at least 2d-4. Moreover a minimum-live perfect matching has at most three defects and at most two nonsingle pairs; if t=0 it forces a biclique of order K+1=2d-2 and hence a separator of size <=k-1 in the original graph. Any counterexample to connectivity sufficiency in this band therefore lies within one or two vertices of such a separator biclique. The cases t=1,2 are the remaining local proof obligations, not asserted solved here.

## 4. Verification

The standalone Lean file [Leak93.lean](../sims/Leak93.lean) checks every one of the 256 squarefree coefficients of the five-term identity, all five actual good perfect matchings, and both counting inequalities. Replayed on the supplied Lean 4.36.0-rc2 with --error=hasSorry and warningAsError: four printed declarations, using only standard axioms (the coefficient equality uses propext and the good-term check is axiom-free). The general min-defect and incidence arguments are the analytic proof above; this is not full formalization of graph saturation. No original-solution count increment.

Previous work: [A24 local complement criterion](bounded-complement-agent24.md), [A12 exact first local boundary](local-boundary-agent12.md), [A93 second degree boundary](second-degree-boundary-agent93.md) and [d=4 residual](second-degree-boundary-d4-agent93.md). Their complete classifications at the earlier boundaries are unchanged.
