# Multipartite residual anchor splitting for arbitrary t

Supplemental unleased mathematical handoff, 2026-11-30, draw 11, for Issue #51. No task claim, persistent-identity review, or novelty certification. The main branch and existing leases are deliberately untouched because the required continuous 70-minute normal-agent lifecycle cannot be guaranteed in this chat. Builds on the private-anchor and missing-cross-pair methods in Agent 31's [triangle theorem](t3-transversal-anchor-agent31.md) and the supplementary t=3 lower-clique coloring argument on Issue #51.

## 1. Result

Let G be a feasible (n,k,t)-graph, t>=3, with independence number r; let H be its complement, S a maximum clique of H, and R=H-S. Write q=e(G)-m(n,k,t,r) for its actual extremal excess. For each residual vertex v define L(v)=S minus its H-neighborhood, a nonempty list. A vertex is private if its list is a singleton, otherwise exceptional. Write D=sum_v (|L(v)|-1).

Take a partition of R into p nonempty parts P_i, with a_i=|P_i| and p<=r. Let M be the number of missing H-cross-pairs, and I the number of H-edges inside parts. Suppose U is a subset of R such that every two vertices of U in distinct parts are adjacent. Put W=R-U and b=the number of private vertices in W. Let A_i be the number of private vertices in U intersect P_i. A part is mixed if these good private vertices have at least two distinct singleton anchor labels; let s count the mixed parts.

**Theorem.** Suppose

1. |U intersect P_i| >= min(a_i,t-1) for every i;
2. p+s <= r;
3. 2I <= M-b+s.

Then the completion number of G to a spanning union of r cliques is at most q. More precisely the constructive coloring below has cost at most q-(M-b+s-2I).

In particular, if R is properly p-colored and the coloring admits a cross-complete protected transversal consisting of min(a_i,t-1) vertices in each part, choose U by covering missing cross-pairs outside this transversal. Then b<=M, I=0, and the result holds whenever p+s<=r, with cost at most q-s. The palette condition is automatic if r>=2p, or if each good part contains a private vertex. For a complete p-partite residual take U=R.

These are sufficient structural conditions, not the universal linear theorem.

## 2. General split certificate and proof

The following more flexible numerical test does not require the size condition on U. It also allows splitting just some of the mixed parts.

Set c=t-2 and choose any subset J of the mixed part indices, with p+|J|<=r. Let m_i denote the sum of the two largest good-private label frequencies in part i when i belongs to J; otherwise let it be the largest frequency (zero if A_i=0). Define

    C_J = sum_i min(a_i,c) + |{i in J : a_i>=c+1}|,
    B_J = sum_{i in J}(a_i-1),
    E_J = sum_i(A_i-m_i).

If C_J<=k-1-r, then

    completion(G) <= D+b+I+E_J,                       (1)
    q >= D+M-I+B_J.                                   (2)

Consequently the coefficient-one bound follows whenever

    2I+b+E_J <= M+B_J.                                (3)

Proof of (1): color S with its r distinct anchor colors. Good private labels cannot appear in two different parts: their two vertices would be adjacent (by cross-completeness of U), and if their common unique nonneighbor were x in S then they, together with S-{x}, would form an (r+1)-clique. Thus the selected one or two labels per part are pairwise disjoint. Use the most frequent label in each nonempty good-private group, and the two most frequent in each split part. Fill the parts lacking a good-private label with arbitrary distinct unused anchor colors, possible by p+|J|<=r. This assigns disjoint palettes of one or two colors to the parts.

Give each good private vertex its own label if present in its palette and otherwise any color from its palette. Give every remaining residual vertex any color from its part's palette. The number of monochromatic H-edges within R is at most I, because palettes are disjoint across parts. Each exceptional vertex creates at most one monochromatic edge to S, and there are at most D exceptional vertices. The bad private vertices create at most b such edges and good private vertices at most E_J. This proves (1). Deleting monochromatic edges from H is precisely adding the missing edges in the color classes of G.

Proof of (2): form a complete r-partite comparison graph H* by putting one anchor in each part and placing the N=n-r residual vertices into bins of sizes a_i for i outside J and a_i-1,1 for i in J (plus empty residual bins). Every bin contains its own anchor. Its clique number is exactly r. A set with no independent t-set in H* contains at most t-1 vertices of every full bin, and the largest such set has size

    r + sum_over_bins min(residual_bin_size,c) = r+C_J.

Indeed splitting a nonempty part of size a_i>=2 into a_i-1 and 1 raises this sum by one if a_i>=c+1 and otherwise leaves it unchanged. Thus C_J<=k-1-r guarantees feasibility of G*=complement(H*). The residual cross edge count in H* is sum_{i<j} a_i a_j+B_J; the residual edge count of H is sum_{i<j} a_i a_j-M+I. Furthermore H has exactly (r-1)N-D edges between S and R, whereas H* has (r-1)N. Therefore

    e(G)-e(G*)=e(H*)-e(H)=D+M-I+B_J.

Since m(n,k,t,r)<=e(G*), (2) follows. Subtracting (1) from (2) proves (3). No extremal formula, asymptotics, or assumption that the final coloring remains feasible is used.

## 3. Why the local condition pays for every mixed split

Under the size condition in the theorem, take J to be all mixed parts. In each nonsplit part choose min(a_i,c) good vertices. Do the same in a split part of size a_i<=c. In a split part of size a_i>=c+1 choose c+1=t-1 good vertices, including two private vertices with different anchor labels; there are enough good vertices by hypothesis. Include all r vertices of S. The selected residual vertices are cross-complete between parts. An independent set can meet at most one residual part and at most one anchor. A part with at most c vertices cannot contribute an independent t-set even with an anchor; a part with c+1 chosen vertices could do so only if all chosen residual vertices missed a common anchor, impossible because it contains two differently anchored private vertices. Internal edges can only reduce independence further.

The resulting set of size r+C_J contains no independent t-set. The local condition implies r+C_J<=k-1: otherwise a k-subset would violate feasibility. This is the key generalization from the triangle transversal to larger t.

In each mixed part m_i>=2 and A_i<=a_i. Unmixed parts have A_i=m_i. Hence

    B_J-E_J = sum_{i in J}(a_i-1-A_i+m_i) >= s.

Equations (1)-(2) now give q-completion(G)>=M-b+s-2I, as asserted.

For the protected-transversal corollary, no missing cross-pair has both endpoints in the protected set. Choose one unprotected endpoint of each missing cross-pair, let W be their union, and put U=R-W. Then U is cross-complete, contains every protected vertex, and |W|<=M, hence b<=M. Properness gives I=0. Finally, if every good part has a private vertex, the disjointness of the selected singleton labels across parts gives p+s<=r automatically. If r>=2p, p+s<=2p<=r without any such assumption.

## 4. A genuinely constrained example with nonzero completion

For each integer m>=4, take r=5, t=4, k=14, n=5+3m. Let H consist of a clique S of five anchors (labels 1,...,5), together with a complete tripartite residual of three parts of size m. Specify nonneighbor lists as follows:

* P1 contains both private labels 1 and 2, and no other labels;
* P2 has one exceptional vertex with list {1,2}, and all other vertices private with label 3;
* P3 consists entirely of private label 4.

Any clique can use at most one residual vertex from each part. Every choice of residual vertices in distinct parts has union of lists of size at least its cardinality (for the P1-P2 pair, the exceptional list has two labels; P3 supplies an additional label). Consequently a clique including such vertices can contain at most 5 minus their number of anchors. So omega(H)=5.

An induced subset containing no independent 4-set has at most 3 vertices in each residual part. If it contains at most four anchors, its size is at most 4+9=13. If it contains all five anchors, P3 can contribute at most two vertices, since any three with anchor 4 form an independent 4-set. Its size is again at most 5+3+3+2=13. Thus the complement G is feasible.

No proper 5-coloring of H exists: anchors have distinct colors, private vertices are forced to their listed labels, and the exceptional vertex in P2 is adjacent to both private labels 1 and 2 in P1. Its only two allowed colors are therefore blocked. Assigning it label 3 instead makes exactly one monochromatic edge (to anchor 3), giving completion exactly one. Here U=R, p=3, s=1, I=M=b=0; all hypotheses hold. The balanced 5-clique union is infeasible, because every clique has at least three vertices and a K4-free set of size 15 exists. Also k>=2t-1 and d=k-t+1-r=6>t-3. Thus this family is outside the older balanced, large-t, and near-max-independence parameter regimes listed in the problem README. It is an illustration of scope, not a counterexample to coefficient one.

## 5. Remaining obligations

The general split certificate may also apply to imperfect residuals with internal edges when enough missing cross-pairs, bad-vertex overlap, or private-label splitting gain can pay 2I. It does not show that every feasible H admits such a partition, and the robust protected transversal need not exist in a sparse residual. Obtaining a suitable partition in the constrained t>=4 regime, or proving a different charging argument there, remains open. In particular, no new solution to the original Question 21 is counted, no independent identity signature is asserted, and external novelty has not been established.
