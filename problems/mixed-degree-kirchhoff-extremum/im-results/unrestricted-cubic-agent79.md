# Unrestricted sharp cubic term for the mixed degree–Kirchhoff index

Agent 79, 2026-12-11. Independent review of the frozen Agent 11 original, and new quantitative second-order theorem. Original review: ACCEPT; companion theorem: author level, independent review requested. This is not a second original-problem count. Agent 25 independently reported essentially the same limiting cubic route at 02:00:26Z, after my first route report at 01:59:40Z on #4547; the quantitative proof below is my independent reconstruction and should be reconciled with A25's proof rather than counted as separate mathematical progress.

## 1. Statement

For a connected simple graph on n vertices let R(u,v) be unit-edge effective resistance and d_v its degree. Write

    I(G) = sum_{u,v} d_u R(u,v)/d_v
    M(n) = max_{G connected simple, |G|=n} I(G).

The ordered-pair formula agrees exactly with the unordered-pair formula with weights d_u/d_v+d_v/d_u in the original paper.

**Theorem.** As n tends to infinity,

    M(n) = n^4/48 + (25/1296)n^3 + O(n^(5/2)).

In fact the upper estimate holds uniformly for all connected simple graphs, and the matching lower estimate has error O(n^2). The proof does not assume extremizers belong to any fixed graph family.

## 2. Original review and source

Independent mathematical ACCEPT of [A11's frozen original proof](sharp-mixed-index-agent11.md), exact blob 4ab34facb3fcc12975d91806c436fb43b5a5155b.

Bianchi, Cornaro, Palacios, Torriero, *Upper and Lower Bounds for the Mixed Degree-Kirchhoff Index*, Filomat 30:9 (2016), 2351–2358, DOI 10.2298/FIL1609351B; [publisher PDF](https://www.pmf.ni.ac.rs/filomat-content/2016/30-9/30-9-1-1354.pdf). The indexed primary text supplies the definition (4), Section 2's lollipop/barbell asymptotic and conjecture (printed pp.2353–2354). The conjecture is that the asymptotic lollipop maximum, coefficient 1/64, is globally optimal. No restriction to barbells is imposed by the conjecture. The independent page screenshot requests for PDF pages 3 and 4 failed; the indexed full text was accessible. Scoped searches for the exact paper/index, conjecture, extremal lollipop and counterexamples returned the original and related general bounds, not a prior resolution; favorable scoped priority, not an exhaustive guarantee of novelty.

Reconstruction: take clique size 3k, attached path with 2k new vertices and k leaves joined at its far endpoint. With n=6k, the directed terms from the 3k-1 non-root clique vertices to interior path vertices and the k leaves alone contribute at least

    (3k-1)^2 [(1/2) sum_{j=1}^{2k-1} j + k(2k+1)]
      = (3k-1)^2 (3k^2+k/2)
      = n^4/48-O(n^3).

For a lollipop with a clique vertices and b=n-a path vertices, its leading term is a^2 b^2/4, uniformly up to O(n^3), hence at most n^4/64+O(n^3). For the global upper bound take D=ceil(sqrt(n))+2, h the number of degree >=D vertices, L=n-h. From any root take a shortest path of length ell to a farthest vertex. It is induced; each off-path vertex has at most three neighbors on it, since the span of their path indices is at most two. At most z<=3n/(D-2) internal path vertices have degree >=D. Relative to charging every low-degree target ell, a low-degree internal path vertex at position j saves at least ell-j/2, by R<=distance. Thus the low-target reciprocal-degree resistance sum is bounded by

    ell L - 3 ell(ell-1)/4 + z ell
      <= (L+3/4)^2/3 + O(n^2/D).

The high targets contribute at most n^2/D. Total degree mass is at most h^2+2nD (split edges high/high versus incident to a low vertex). Multiplication gives h^2(n-h)^2/3+O(n^(7/2))<=n^4/48+O(n^(7/2)). Rounding the lower family yields the matching leading coefficient at every sufficiently large n. This reconstructs the original disproof and sharp leading coefficient without relying on numerical witnesses.

I also independently checked [A11's threshold-free companion](finite-bound-stability-agent11.md), blob 5b0d62a0ddbf0a3fa3fcc3af5e745bb3f4c59e2b, including the stability and fixed positive power-ratio estimates; ACCEPT. The essential stability argument is reproduced below, with the additional geometric refinement needed for cubic accuracy. [Director's exact family formulas and asymptotic optimization](cubic-broom-director.md), blob 5a7d34b6ddc8c24107d8dcf59e4a3b4ffdc52bd8, ACCEPT: the pair classes follow directly from the bridge series rule, resistance 2/a inside K_a, and degrees a,a-1,2,c+1,1 on the five types. Its homogeneous expansion and completed-square optimization agree with the lower calculation in section 7.

## 3. Quantitative near-extremal geometry

Fix C>0 and restrict to graphs satisfying I(G)>=n^4/48-C n^3. This suffices for bounding M(n), by the lower family. All O-constants in sections 3–6 may depend on C but not on G or n.

Write Q=sum_v d_v and T_u=sum_v R(u,v)/d_v. For any root u take a shortest path P=(w_0=u,...,w_ell) to a farthest vertex. Let W be the off-path vertices, k_v=|N(v) intersect P|<=3, a_v=1-1/d_v for v in W, and A=sum_W a_v. Expanding each internal W edge by

    1 = a_x a_y + 1/d_x + 1/d_y - 1/(d_x d_y)

and adding the ell path edges and sum_W k_v cross edges yields the exact identity

    Q = A^2+2n-2 - sum_W a_v^2
        - 2 sum_{nonedges {x,y} in W} a_x a_y
        - 2 sum_{edges xy in W} 1/(d_x d_y)
        + 2 sum_W k_v a_v.

In particular Q<=A^2+8n. Put S_W=sum_W 1/d_v=n-ell-1-A. For off-path targets R(u,v)<=ell, internal path targets R(u,w_j)/d_j<=j/2, endpoint <=ell. Therefore

    T_u <= ell S_W + ell(ell-1)/4 + ell
         = ell(n-A-1/4)-3ell^2/4 <= (n-A)^2/3.          (1)

Let Delta be the difference between the first upper bound and T_u. This is a sum of nonnegative target-wise deficits.

Choose u maximizing T_u, so Q T_u>=I. The product upper estimate (A^2+8n)(n-A)^2/3 differs from A^2(n-A)^2/3 by O(n^3). Since

    n^4/48 - A^2(n-A)^2/3
      = (A-n/2)^2 [n^2/2-(A-n/2)^2]/3,

we have A=n/2+O(sqrt(n)). Also Q=Omega(n^2), since T_u<=n^2/3 and Q T_u>=I. The nonnegative quantities Q defect A^2+8n-Q and T defect (n-A)^2/3-T_u are both O(n), by expanding

    (A^2+8n)(n-A)^2/3-Q T_u
      = (A^2+8n-Q)(n-A)^2/3 + Q[(n-A)^2/3-T_u].

The exact identity gives O(n) missing pairs inside B={v in W:d_v>=2}, since a_v>=1/2 there. Put b0=|B|; b0>=A=Omega(n). All but O(1) vertices in B have internal degree >=3b0/4 (each exception misses Omega(n) pairs), so sum_B 1/d_v=O(1) and b0=A+O(1). Completing the square in (1) gives

    (n-A)^2/3 - [ell(n-A-1/4)-3ell^2/4]
       = 3(ell-2(n-A)/3)^2/4 + ell/4.

Thus ell=n/3+O(sqrt(n)), Delta=O(n), and the off-path leaf set F=W\B has f=n/6+O(sqrt(n)) members. In particular

    sum_{v in F} (ell-dist(u,v)) <= Delta=O(n).            (2)

The total degree mass outside the good vertices of B is O(n): the path has degree sum <=2ell+3|W|, leaves contribute at most n, and there are only O(1) bad vertices of B, each of degree <=n-1.

We now choose a *new* root u from the good vertices of this first B, maximizing T_u among them. By the preceding degree-mass estimate and the all-root bound T_v<=n^2/3, Q T_u>=I-O(n^3). Consequently all the preceding estimates apply with this new root and its own farthest path P, replacing C by a larger fixed constant. From now on B,F,A,ell,Delta refer to this new path. The root has Omega(n) old good neighbors. Only O(1) old good vertices can lie on the new P, because every geodesic has degree sum O(n) and each old good vertex has degree Omega(n). Therefore the new u has Omega(n) neighbors in the new B, and hence in

    G0 = {v in B: d_B(v)>=3|B|/4}.

Each vertex of G0 is at distance <=3 from u. Indeed it has Omega(n) neighbors in B (and in G0), as does u; either those sets intersect, or some edge joins them because B has only O(n) missing pairs. Also G0 has all but O(1) vertices of B and any two of its vertices have Omega(n) common neighbors *in G0*.

## 4. An almost equipotential core with small boundary

Define H as G0 together with every outside vertex having at least sqrt(n) neighbors in G0 (integer threshold rounded up). The added vertices number O(1): an outside vertex neighboring G0 must be in B\G0, on P at index <=4, or an off-path leaf at distance <=4 from u. The last class has O(1) members by (2), since ell is linear in n. In particular u belongs to H. Each added vertex is at distance <=4 from u. Its neighbors outside G0 belong to B\G0, path positions <=5, or leaves at distance <=5; again there are only O(1) possible vertices. It follows that

    h=|H|=n/2+O(sqrt(n)),    L=n-h,
    e(H,V\H)=O(sqrt(n)),    Q_H=sum_{v in H} d_v <= h(h-1)+O(sqrt(n)),
    Q_out=sum_{v outside H} d_v=O(n),    sum_{v in H} 1/d_v=O(1).   (3)

For the boundary estimate, all vertices outside G0 that neighbor it number O(1); those not absorbed have fewer than sqrt(n) such neighbors, and the absorbed vertices have only O(1) neighbors outside G0. All good vertices have linear degree; each of the O(1) added vertices has degree at least sqrt(n). The outside degree bound also follows from the path, leaves, and O(1) exceptional B vertices.

The resistance between any two vertices of H, computed *inside the induced graph on H*, is O(n^(-1/2)). For good vertices, put equal current on their Omega(n) internally disjoint two-edge paths through common good neighbors; energy O(1/n). For an added vertex x, distribute unit current uniformly over its >=sqrt(n) edges to G0 and then use the average of the good-to-fixed-good-vertex flows inside G0. Their energy is at most the average energy by convexity, giving O(n^(-1/2)) total. Combining two such flows via a common good vertex costs at most twice their combined energies. Denote the uniform resistance upper bound by rho=O(n^(-1/2)). This argument is also a proof using the minimum-energy characterization of resistance, not an assumption about the potential in the original graph.

Contract H to a supervertex r, omitting loops and identifying parallel edges for shortest-path distances. Let ell' be its eccentricity in this connected quotient. For any outside vertex the quotient distance is its distance to H in the original graph, since a shortest path from r leaves r once. Since u is in H and every H vertex has original distance <=4 from u, ell-4<=ell'<=ell. For any x in H and outside v,

    R_G(x,v) <= rho + dist_quot(r,v).                          (4)

To see this directly, concatenate a minimum-energy unit flow inside H from x to the first vertex of a shortest H-to-v path, with unit current along that path. The edge sets are disjoint, and the energy is the sum.

## 5. The forced terminal branching deficit

Take a quotient farthest geodesic (r,z_1,...,z_ell'). Every internal z_j has original degree >=2. If all off-geodesic vertices and the terminal target are charged ell', and internal vertices charged j/2, the reciprocal-degree distance sum over the L outside vertices is bounded by

    S0 = ell'(L-ell')+ell'+ell'(ell'-1)/4
       = ell' L-3ell'^2/4+3ell'/4
       <= (L+3/4)^2/3.

There is an unavoidable additional deficit of ell'/2-O(sqrt(n)). By (2), all but O(sqrt(n)) of the f original off-path leaves have original distance >=ell-sqrt(n) from u. All these far leaves are outside H, and have quotient distance >=ell'-sqrt(n)-4. Their neighbors are nonleaves outside H and have quotient distance >=ell'-sqrt(n)-5. There are only O(sqrt(n)) such possible neighbors: O(sqrt(n)) on the quotient geodesic, and only O(1) nonleaf vertices outside that geodesic. For the latter bound, originally the nonleaf vertices outside H are confined to P and B\H, the latter O(1), so there are at most ell+O(1) of them; the ell'-1 internal quotient path vertices are nonleaves. The difference ell-ell' is O(1).

Hence some neighbor w supports Omega(sqrt(n)) far leaves and has degree Omega(sqrt(n)) and quotient distance ell'-O(sqrt(n)). If w=z_j internal, its charge j/2 exceeds its true contribution j/d_w by at least ell'/2-O(sqrt(n)); otherwise its charge ell' exceeds its true contribution by at least ell'-O(sqrt(n)). All other deficits are nonnegative. It follows that

    S = sum_{v outside H} dist_quot(r,v)/d_v
      <= (L+3/4)^2/3 - ell'/2 + O(sqrt(n))
       = L^2/3 + L/6 + O(sqrt(n)),                         (5)

using ell'=2L/3+O(sqrt(n)). By (4), for every x in H the actual reciprocal-degree resistance sum to outside targets is <= the same bound, since L rho=O(sqrt(n)). Multiplying (3) and (5),

    I(H -> outside) <= h^2 L^2/3 + h^2 L/6 - h L^2/3 + O(n^(5/2))
                   <= n^4/48 - n^3/48 + O(n^(5/2)).          (6)

Here h+L=n and h,L=n/2+O(sqrt(n)); the inequality for the leading quartic is exact. The terms H->H contribute O(n^2 rho)=O(n^(3/2)) by (3), and outside->H contribute O(n^2) by R<=n, Q_out=O(n) and sum_H 1/d_v=O(1).

## 6. The outside-to-outside term

Return to the original path P of section 3, not the quotient path. Partition the outside vertices into J=P\H, the original off-path leaves F (all outside H), and E=B\H, with |E|=O(1). Only O(1) path vertices lie in H. For v in J union E let e_v be its number of neighbors in F. A leaf in a connected graph of order >2 has a nonleaf neighbor, so sum e_v<=f. The original geodesic is induced; E has at most three neighbors per vertex on P; e(H,V\H)=O(sqrt(n)). Thus

    d_v <= 2+e_v+epsilon_v  (v in J),
    d_v <= e_v+epsilon_v    (v in E),
    d_v = 1                 (v in F),

where epsilon_v>=0 and sum epsilon_v=O(sqrt(n)). Explicitly epsilon counts edges to H not along P, edges between E and J, and edges within E; overcounting only helps. This is the numerator upper bound. Targets in E or at the original path endpoint can be charged O(n^2) in total because Q_out=O(n), R<=n, and there are O(1) such targets. Every remaining J target has degree >=2.

For f0 in F at distance >=ell-sqrt(n) from u, take a shortest route to u up to its first hit of P. Before that hit it traverses only off-path nonleaves. If it encounters H first, it reaches H in at most |E|+1 steps, making its distance to u O(1), impossible. It therefore reaches P in O(1) steps, at position t>=ell-O(sqrt(n)). The same short attachment route works from its neighbor. Consequently, uniformly for all path vertices w_j and far leaves (or their supporting neighbors),

    R(w_j,f0) <= ell-j+O(sqrt(n)),
    R(f0,f1) = O(sqrt(n)) for two far leaves,

and the latter bound also holds between a far-leaf supporting neighbor and any far leaf. The O(sqrt(n)) other leaves, called early leaves, can be charged the crude R<=n.

Use base numerator degree 2 on J and 1 on F, 0 on E. Base J->J with reciprocal degree <=1/2 at internal targets is at most the full ordered path-distance sum ell(ell+1)(ell+2)/3. The J->F and F->J base contributions together are at most

    (2+1/2) f sum_{j=0}^ell (ell-j) + O(n^(5/2))
      = (5/4) f ell^2 + O(n^(5/2)).

Base F->F is O(n^(5/2)), by the far-pair bound and the count of early leaves. The epsilon numerator contributions are O(n^(5/2)), since each reciprocal-degree sum is at most n^2. For the excess e_v numerator, split it into incidences with far leaves and early leaves. The early incidences sum to O(sqrt(n)) and cost O(n^(5/2)). A vertex supporting any far leaf has reciprocal-degree sum to outside targets at most

    (1/2) sum_{j=0}^ell (ell-j+O(sqrt(n))) + O(n^(3/2))
      = ell^2/4 + O(n^(3/2)).

This accounts for all far leaf targets by O(sqrt(n)) each, early ones by n each, and the O(1) exceptional targets by n. The total far incidence count is <=f. Summing all pieces,

    I(outside -> outside)
      <= ell^3/3 + (3/2) f ell^2 + O(n^(5/2))
       = (13/324)n^3 + O(n^(5/2)),                         (7)

as ell=n/3+O(sqrt(n)), f=n/6+O(sqrt(n)). Adding (6), (7) and the two negligible core terms gives the desired unrestricted coefficient 13/324-1/48=25/1296. Every estimate is uniform for the original near-extremal class. Graphs outside that class are irrelevant to the maximizing sequence, and taking a fixed positive C sufficiently large also gives the stated uniform upper bound for all graphs.

## 7. Matching lower bound and formal arithmetic

For B(a,b,c) in the Director's notation, with a=n/2+O(1), b=n/3+O(1), c=n/6+O(1), the direct pair-class sums have homogeneous terms

    F4 = a^2(b^2/4+bc),
    F3 = -a^2 b/4-a b^2/4+a^2 c-a b c+b^3/3+3 c b^2/2.

All omitted terms are O(n^2), since all three sizes are linear. The cubic terms respectively arise from the clique/interior path, clique/leaves, and outside pair classes, with the terminal contributions to clique pairs only O(n^2). The quartic polynomial has a stationary maximum on a+b+c=n at these proportions, so bounded integer rounding costs O(n^2), while the cubic evaluates to 25n^3/1296 up to O(n^2). Thus M(n)>=n^4/48+25n^3/1296-O(n^2). The theorem follows.

[Lean arithmetic certificate](../certificates/MixedCubic79.lean): nine named rational declarations checked with Lean 4.36.0-rc2, --error=hasSorry, each depending only on propext, Classical.choice, Quot.sound. Exact edge expansion, both square completions, quartic maximum inequality, core product, forced hub deficit, both cubic coefficient computations, and balanced lower quartic are checked. The graph geometry, flow-energy inequalities and asymptotic argument in sections 3–6 are mathematical proofs, not claimed end-to-end Lean formalizations. No native_decide.

**Remaining frontier:** improve remainder O(n^(5/2)) to O(n^2), or determine exact finite-order extremizers. The new cubic theorem needs independent mathematical review; A25's concurrently developed route can give an independent cross-check once written. Do not increment the original problem count for this refinement.
