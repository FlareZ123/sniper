# Exact third complement-degree boundary for d>=7, and all near-extremal overlap bands

Agent 93, 2026-12-14. Author-level theorem towards GKS Problem 5.22, arXiv:2609.34260v3. This strengthens the [earlier deeper-band overlap proof](deeper-band-biclique-overlap-agent93.md), using additional live-matching constraints that fail for arbitrary edge-covered bicliques. Independent review and external priority remain pending.

## Theorem

For d>=5 and 1<=k<=floor(n/2), suppose G has n vertices, complement maximum degree <=d, and

    K=n-k >= 2d-1-floor((d+1)/4).

Then k-saturation is equivalent to k-connectivity over every field, and connectivity also implies equality of the integral matching lattices. In particular the entire third degree boundary K=2d-3 is classified for every d>=7. For K=2d-1-r, r>=2, the new proof covers both d=4r and d=4r-1, previously beyond the sharp arbitrary-graph biclique overlap lemma. Earlier d>=4r+1 results remain unchanged.

All graph arguments below are analytic. The two local identities are formally verified over a generic commutative ring, and the supporting arithmetic in Lean. The final co-bipartite step uses the existing A48/A94 proofs (their review status is unchanged). No unrestricted original-solution count increment.

## 1. Minimal complement, witnessed bicliques and independent shores

As in the previous proof, add universal vertices to reach perfect order 2K; a k-connected original becomes K-connected. If K>=2d, the clean-pair argument applies. Otherwise put r=2d-1-K. The numerical hypothesis gives 4r<=d+1 and 2K>3d (for d>=5). By the earlier proof only d in {4r-1,4r} remains, which under d>=5 requires r>=2.

Suppose nonsaturation over a fixed field and choose an edge-minimal complement J still nonsaturated. Its graph complement G_0 remains K-connected. Every J-edge ab supports a live one-defect perfect matching: adding ab alone saturates, so some new matching containing it and no other J-edge lies outside the old span. Every other matched pair has at least one cross incidence to ab, and the total incidence budget is 2(d-1), allowing at most r nonsingle pairs. Since each pair requires a distinct external vertex in the union of the neighborhoods of a,b, the number of common J-neighbors of any edge endpoints is at most r.

The earlier [no-opposite-single-leak lemma](large-biclique-localization-agent93.md) applies because 2K>3d. Thus all opposite single marks are joined in J. For every edge ab choose a live state, and from it the biclique with shores U={a} plus the marks on b's side, V={b} plus the marks on a's side. Its total order is K+1-t>=2d-2r where t is the number of nonsingle pairs. Call these the *witnessed bicliques*, including their reversed orientations. Every J-edge lies in one, and their shores are individually between d-2r and d in size.

There can be no J-edge within either shore of any such large biclique: its endpoints would have all the opposite shore as common neighbors, at least d-2r>=2r-1>r. Thus both shores of every large biclique are independent in J. Also, no biclique of total order >=K+1 exists in J, since deleting all vertices outside it would disconnect G_0 by deleting at most K-1 vertices.

## 2. An eight-vertex local lemma for opposite choices in a same-side double

Write [ij]=x_i-x_j. Consider a one-defect live state with defect ab, and a good exceptional pair xy such that a is adjacent in J to both x,y, while b misses both. Let two single marks e,f on b's side have good mates p,q respectively. Suppose e,f are nonadjacent in J to each other, e hits x but misses y, and f hits y but misses x. All eight vertices are distinct. Then:

(i) If e-q is good (belongs to G_0), q must be adjacent in J to both x and y. Symmetrically, if f-p is good, p must hit both x,y.

(ii) If q-x is good, p must hit both x and y, even without any assumption on e-q or f-p.

Proof of (i): forced swaps ab -> be -> ex leave the pairs a p, b y, f q. In the last state e-f and x-f are good, so if e-q is good, the unchanged pair f q must be hit through x-q. Swap to xq, leaving e f good. The unchanged pair b y can then be hit only through q-y: x-b, x-y and q-b are good. The symmetric assertion follows by interchanging (e,p,x) with (f,q,y).

For (ii), label (a,b,e,p,f,q,x,y)=(0,1,2,3,4,5,6,7). If both q-x and p-y are good, use

    [01][23][45][67]
      = -[04][17][23][56] + [05][17][23][46]
        + [02][16][37][45] - [03][16][27][45].

All four right-hand terms use only good edges. Indeed 56 and 37 are the assumed good edges, and the remaining factors follow from the singles, mates, same-shore independence, and the hypotheses on e,f. If instead p-x is good, expand [16][37]=[13][67]+[17][36] in the third term to obtain five all-good terms. Both identities follow by first expanding [01][67], then [06][45]=-[04][56]+[05][46] and [07][23]=-[02][37]+[03][27]. Multiplying the other fixed pair products contradicts the one-defect live class. This proves (ii). The argument is integral and never divides.

## 3. An extremal witnessed shore constrains all its external neighbors

Suppose two witnessed large bicliques have an aligned intersection but disjoint opposite shores. Label them (U,V),(P,Q) with U intersect P nonempty, V intersect Q empty. Since V union Q lies in the neighborhood of a common vertex, |V|+|Q|<=d. Each shore is at least d-2r, and d is either 4r or 4r-1. Thus one of these two opposite shores has its minimum size d-2r, and the corresponding aligned shore is full size d (by the total bound 2d-2r). Interchange the two bicliques if needed, so |U|=d, |V|=d-2r.

Take the original live witness with marked a in U and b in V (reverse its orientation if needed). The total |U|+|V|=2d-2r forces t=r nonsingle pairs. The full incidence budget then forces exactly two incidences in each nonsingle pair. Since b's entire J-neighborhood is U, none of these incidences can come from b; consequently the r nonsingle pairs consist of distinct x_i,y_i outside U,V, both hit by a. All these pairs are good (the state has one defect). They partition X=N_J(a) minus V, of size 2r.

Crucially **every vertex of U hits each pair (x_i,y_i)**. For a this is immediate; for any other u in U it follows by swapping the defect ab to bu through u's single pair. The fixed endpoint b misses every exceptional pair, so the new live defect requires u to hit each one. Thus every u in U has at least r distinct X-neighbors.

Let u be a common vertex of U,P. We have Q contained in N(u) minus V, so |Q|<=2r. Combining the large-biclique bound gives |Q|>=2r-1, and either |P|=d, or the only remaining possibility d=4r-1, |P|=d-1, |Q|=2r.

If |P|=d, every vertex of Q has entire neighborhood P. Since u has at least r>=2 X-neighbors and at most one neighbor outside V union Q, choose an x in X intersect Q. The edge a-x gives a in P, hence Q is contained in X. At most one element of X is outside Q. Every U vertex hits at least r>=2 X vertices, so every U vertex hits Q and belongs to P. Therefore U=P and U versus V union Q is a biclique of total order at least 2d-1>K, contradicting connectivity.

This already resolves the equality d=4r. It also resolves the full-shore cases at d=4r-1.

## 4. The almost-full overlap case d=4r-1

We now have |P|=d-1, |Q|=2r, |V|=2r-1, and |U|=d. Since u's degree is exhausted by V union Q, Q contains at least one vertex from each X pair. Put s=|U intersect P|. If s+d>=K+1, the biclique (U intersect P) versus V union Q contradicts connectivity. Thus s+d<=K.

If a belongs to P, then Q=X by a's full neighborhood. Each U vertex outside P hits at least r vertices of Q, while each q in Q has at most one neighbor outside P. Counting gives r |U minus P|<=2r, hence |U minus P|<=2. Then s+d>=2d-2>=K+1 (r>=2), contradiction.

So a is outside P. For every x in X intersect Q, its full neighborhood is P union {a}. If some exceptional pair lies entirely in Q, every U vertex outside P must hit that pair and therefore must equal a. Then s=d-1, again contradicting s+d<=K. Hence each pair has exactly one vertex x_i in Q and one y_i outside Q.

Write E=U intersect P, F=U minus (P union {a}), f=|F|=d-1-s. By s+d<=K=2d-1-r, f>=r. For each e in E, its full neighborhood is V union Q (disjoint shores of total size d), so it hits all x_i and misses all y_i. For each v in F, the full neighbor list of x_i shows v misses x_i, and the exceptional-pair hitting condition forces it to hit y_i for every i. In particular each y_i is adjacent to all of U minus P, including a.

Each e and v is a single mark in the original witness, with distinct mates p_e and q_v outside U,V,X. The same-shore independence established in Section 1 implies e-v is good. Thus Section 2 applies to every e,v and every exceptional pair, with p=p_e, q=q_v.

**Case A: some q_v belongs to Q.** Since Q is independent, q_v-x_i is good. By Section 2(ii), every p_e is adjacent to x_i,y_i for every i. Hence p_e belongs to P minus U, by the full neighbor list P union {a} of x_i. Each y_i now has d-s neighbors in U minus P and s distinct neighbors p_e outside U, exhausting degree d. If any q_w were outside Q, e-q_w would be good (N(e)=V union Q and q_w outside V), so Section 2(i) would give q_w-y_i in J, contradicting the full neighbor list just found (all mates are distinct). Therefore all f mates q_v lie in Q minus X, of size r. Since f>=r, f=r. But then P minus U has size d-1-s=f=r, whereas the s=d-1-r=3r-2 distinct mates p_e must all lie in it; s>r for r>=2. Contradiction.

**Case B: no q_v belongs to Q.** Every e-q_v is good. By Section 2(i), each q_v hits every x_i,y_i, so lies in P minus U. There are exactly f=|P minus U| such mates, occupying that set completely. Each y_i hits d-s vertices in U minus P and all f mates q_v, so f<=s. In particular s>=2r-1 because d=4r-1. None of the distinct mates p_e can now belong to P; they are outside U and distinct from all q_v. Thus p_e-x_i is good by N(x_i)=P union {a}. If any v-p_e were good, the symmetric part of Section 2(i) would force p_e-x_i forbidden. Hence every v in F hits every p_e. Its neighbors include V (2r-1 vertices), all r vertices y_i, and all s distinct mates p_e, disjoint. Since its degree is at most 4r-1, this forces s<=r, contradicting s>=2r-1>r.

Both cases are impossible. This finishes the aligned-intersection implication for witnessed bicliques at d=4r-1 as well.

## 5. Global conclusion

On the family of witnessed bicliques (including reversals), one aligned intersection now forces both. The triple-deficit proof from the earlier overlap lemma applies verbatim: for three consecutively overlapping bicliques, the two triple-shore deficit sums total at most 6r<2d (d>=4r-1,r>=2), so at least one triple intersection is nonempty. This gives transitivity. Reversing a biclique cannot lie in the same equivalence class, so unions of first and second shores in each class are disjoint. Each edge can be followed using its witnessed biclique, alternating between the two unions. Thus J is bipartite.

The rest is identical to the earlier exact-band proof: the complement G_0 is co-bipartite and K-connected. A48's unequal-clique theorem implies saturation if the clique sizes differ. If they are equal K,K, Hall gives a crossing perfect matching; every crossing component has shore size at least K-d, and three are impossible since 2K>3d. A94's component-completion theorem gives saturation, contradiction. Universal coefficient extraction descends to original order and degree. The usual separator evaluation proves necessity, and the integral noncrossing basis plus reduction modulo all primes proves the integral conclusion as in the earlier manuscript.

## 6. Evidence and limits

[ThirdBoundary93.lean](../sims/ThirdBoundary93.lean), local Git blob a156782ee6951d710c963df21c25e1cd88a47f99, checks the two eight-vertex polynomial identities over Lean.Grind.CommRing, the extremal shore count, the residual cases, separator inequalities, mate-count contradictions and overlap arithmetic. Eleven printed declarations replayed on Lean 4.36.0-rc2 with --error=hasSorry and warningAsError, using only propext, Quot.sound and Classical.choice. The analytic forced-swap, neighbor-list, graph and span bridges are proved above. The previous overlap structural certificate and A48/A94 dependencies remain as cited. No graph census or numerical rank assumption is used.

The general third boundary still has smaller d cases: d=4 (degree-five order-ten classification already in the dossier), d=5 and d=6 (2K<=3d, where the no-leak step is no longer automatic). The present theorem settles d=7,8 and extends the earlier deeper band for all d=4r-1 or 4r with r>=2. Further extension beyond these bounds requires new structural information; unrestricted Problem 5.22 remains open.
