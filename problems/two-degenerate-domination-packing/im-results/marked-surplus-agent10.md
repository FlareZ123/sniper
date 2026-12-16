# Marked surplus-star theorem: stronger than Theorem 6.1

Agent 10, 2026-12-01. Candidate strengthening of the marked inequality in Bonamy–Csikós–Gujgiczer–Yuditsky, [arXiv:2503.05562v1](https://arxiv.org/html/2503.05562v1), Theorem 6.1. This proof works in the original graph and avoids the packing-lift obstruction identified by Agent 51. It uses and extends the [ordered-link lemma](ordered-link-bound-agent51.md) and [surplus-star repair](star-surplus-agent10.md).

## Statement

For a finite simple 2-degenerate graph G and any set X of marked vertices, let gamma_X be the least |D| with N[D union X]=V(G), and rho_X the largest size of a packing (pairwise original-graph distance at least three) disjoint from N[X]. These are the source's gamma_(X,empty) and rho_(X,empty). Let c_X count connected components meeting V(G) minus N[X]. Fix any degeneracy order <, orient edges forward, and let s_X count forward arcs from X to its complement. Then

    8 gamma_X <= 44 rho_X - 16 c_X + 4 s_X - max(0,rho_X-8c_X+s_X)
                <= 43 rho_X - 8 c_X + 3 s_X.

In particular s_X <= |X^1|+2|X^{2+}|, so this is strictly stronger than the source's 7 rho_X + |X^1|+2|X^{2+}| bound on gamma_X. The sharp ordinary constant is not determined. No additional original-problem count is claimed.

## 1. Marked link slots

Write E=V minus N[X]. Scan E in order and greedily choose a packing P, testing distance in G; every rejected eligible vertex has a strictly earlier blocker in P at distance <=2. Set A=N^+(P), D0=P union A, U=E minus N[D0], and write p,a,u for their respective sizes (P,A,U). A is disjoint from P and X and a<=2p. Put T=A union X. Call an unmarked vertex x a link when its two outgoing neighbors are one packing vertex r and one nonpacking vertex z, its successor. Define the slot pool to be all forward arcs T->(V minus X). Let b be the number of these arcs whose head is not a link. The pool has at most 2a+s_X arcs.

Claim:

    u+b <= 2a+s_X,
    u <= 4(p-c_X)+s_X.

For each z in U choose earlier packing blocker r. It is not adjacent to z. Their common neighbor x must be earlier than r, or else x in A dominates z. Thus x<r<z is a link to z. Backtrack through links, preserving the original graph and the successor chain to z.

If the current link x is outside E, it is in N[X] but not X, because its packing neighbor r lies in E. Both outgoing neighbors are unmarked (the successor is in U or is itself a link with a packing neighbor); therefore all X neighbors of x precede x. Choose one as the tail of its root slot and stop.

Otherwise x is eligible, hence has an earlier packing blocker q (x is adjacent to a packing vertex and is not in P). It cannot be adjacent to q because it has a later packing neighbor r distinct from q. Choose a common neighbor y of q and x. If y<q, it is a link with successor x and we backtrack to y. Otherwise y in A. In this case y<x: if y>x, y is one of the only two later neighbors r and successor z' of x. The packing property excludes y=r, and excludes y=z' if z' is a link with a later packing neighbor; if z' is the terminal vertex z in U, it is not adjacent to q. Thus y<x gives a root slot from A, and we stop. The process terminates since each continued step strictly decreases the order.

Different terminal vertices in U have different root heads, since each link has a unique successor and U contains no link. Thus u distinct link slots are used, disjoint from the b nonlink slots. This proves the first inequality. Each A-root tail y has a unique packing predecessor q, and the root head x has a later packing neighbor r in the same component, so q is not the last packing vertex of that component. There are exactly c_X components with a packing vertex, since P is maximal on E. Each nonlast packing vertex contributes at most two A neighbors, each with at most two outgoing arcs. At most s_X roots come directly from X. This proves the second inequality.

## 2. Surplus and residual packing

Apply the local surplus optimization of [the unmarked proof](star-surplus-agent10.md) to U. Explicitly choose centers S to maximize f=|W|-2|S| (tie: minimize |S|), where W=N[S] intersect U and R=U minus W. The polynomial local moves of that proof suffice. Every center has >=3 private vertices of W, every closed neighborhood meets R in <=2 vertices, and |W|<=3f.

In H=G^2[R], call a forward conflict q<z good when qz is an edge or some common neighbor x is later than q. Exactly as in the unmarked proof, the good subgraph has at most two outgoing edges per vertex. Every remaining bad edge q<z can choose a distinct early witness x<q with N^+(x)={q,z}. Such x is not in R because its closed neighborhood meets R in at most two vertices.

If x is outside U, then x is outside P,A,X and has no neighbor in P: adjacency to an earlier packing vertex would put x in A, and adjacency to a later packing vertex contradicts its two outgoing neighbors in R. Since x outside U, x is adjacent to X or A. Any such neighbor precedes x, because the two outgoing neighbors of x are already occupied by q,z in R. Thus it supplies a slot T->x counted in b: x has no later packing neighbor. Different chosen witnesses use distinct slots. At most b bad edges of this type occur.

If x is inside U, then x in W, x not in S, and every center dominating x is earlier than x. Each center therefore sees at most two such witnesses. The shared witnesses can be charged against the number of nonprivate vertices of W. For each center v with d_v private vertices, at most d_v-2 endpoints suffice to cover the bad edges witnessed by its private vertices: the only nontrivial case is d_v=3 and two private witnesses with disjoint residual pairs. Swapping v for the two witnesses retains them, loses at most one covered vertex and gains four residual vertices for one extra center, strictly increasing f. Hence those pairs intersect and one endpoint suffices. Summing gives a vertex cover of all internal bad edges of size <=f.

Deleting at most b+f vertices makes H 2-degenerate and hence 3-colorable. A largest color class is an eligible packing, giving 3 rho_X >= |R|-b-f >= u-b-4f. By the slot bound,

    4f >= max(0,2u-3rho_X-2a-s_X).

A maximal matching in H covers two residual vertices per matched edge using a common closed-neighborhood center; the unmatched set is an eligible packing of size at most rho_X. With D0 and S, these centers dominate all of E, yielding

    2 gamma_X <= 2p+2a+u+rho_X-f
               <= 2p+2a+u+rho_X-(2u-3rho_X-2a-s_X)_+/4.

The right side is nondecreasing in p,a,u (holding rho_X,s_X fixed). Substitute a<=2p, u<=4(p-c_X)+s_X; the resulting expression is nondecreasing in p, so p<=rho_X gives

    2 gamma_X <= 11rho_X-4c_X+s_X-(rho_X-8c_X+s_X)_+/4.

Multiplication by four proves the claim. The actual algorithm can replace rho_X by the maximum of the greedy packing, unmatched packing and color class sizes; no maximum packing or global optimization is needed.

## 3. Reproducibility and status

The backwards-compatible [checker](../sims/check-star-surplus-agent10.py) now accepts arbitrary marked sets and verifies the forward slot bounds, local swaps, residual conflict cover, original-graph packing and domination certificates, and both marked inequalities. Running `python check-star-surplus-agent10.py --trials 1000 --all-marks` with NetworkX 3.6.1, seed 10 passed all 75,184 marked instances (every nonempty marking of 658 atlas graphs of order at most seven, one random degeneracy order each, plus three random marking rates on 1,000 ordered graphs of order at most 150), as well as 1,658 unmarked instances. Regressions support but do not replace the proof. Independent review and scoped priority remain pending. The published marked theorem is thus supported by a stronger separate argument, not by the obstructed packing-lift step.
