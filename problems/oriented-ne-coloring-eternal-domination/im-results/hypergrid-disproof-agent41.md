# Toroidal hypergrids: the proposed exact bound is false in every dimension d >= 3

**Status:** complete negative answer candidate for the explicit equality conjecture following Theorem 26 of Bagan–Joffard–Kheddouci (2018), arXiv:1805.09623v1, Sec. 4 (printed pp. 30–31). It is a restricted strengthening of the negative answer to their general (k,2)-NE Conjecture 2; no additional verified-original count is claimed. Independent nonauthor review and final-journal-version/priority assessment pending.

Theorem 26 establishes the upper bound \(N/(d+1)\) on oriented all-guards-move eternal domination for Cartesian products of d cycles whose lengths are multiples of d+1; the authors explicitly conjecture that this bound is exact. The construction below gives an infinite family of strict counterexamples for **each** d >= 3, not just a counterexample to the more general NE-coloring conjecture.

## 1. Ranked-return lemma

Let D be a finite oriented graph. Let S induce a strongly connected subdigraph, and suppose every vertex outside S receives an arc from S. Suppose further that every outside vertex x has a rank h(x) in {1,...,r} and a designated parent p(x) such that x -> p(x) is an arc and h(p(x)) = h(x)-1, taking h=0 on S. If r is the largest rank, then
\[
\gamma_m^\infty(D)\le |S|+r.
\]

Proof: maintain one guard at every vertex of S and r distinct exterior guards, with cumulative counts c_i = number of exterior guards of rank at most i satisfying c_i >= i for i=1,...,r. Initially put the r exterior guards along a parent path from a rank-r vertex down through rank 1, which supplies the invariant. An already occupied attack can be answered by staying. Otherwise the attacked vertex u is exterior.

If u is the parent of an exterior guard, move just that guard to u: its rank decreases, and all cumulative lower bounds persist.

Otherwise designate at most one exterior guard at each rank, proceeding in descending order j=r,...,1. For j>=2 designate a guard at rank j when either c_(j-1)=j-1 or the parent of the already-designated rank-(j+1) guard is currently occupied at rank j. In the latter case the designated rank-j guard must be that occupant. When the former condition alone holds, such a guard exists because c_j>=j. If neither condition holds, designate none. At rank 1 designate exactly one guard (the forced occupant if a rank-2 mover has an occupied parent, otherwise any rank-1 guard, which exists). The designated guards all traverse their parent arcs. No two have the same destination, since destination ranks are distinct, and none collides with a stationary exterior guard by the forced-mover rule. None lands at u by the case assumption.

Exactly one exterior guard enters S at a vertex a. Before refilling the exterior vacancy, the new cumulative counts for i<r are
\[
c_i'=c_i-1+\mathbf1_{\{\text{rank }i+1\text{ designated}\}}\ge i,
\]
by the tight-prefix rule. Choose q in S having q -> u, and a simple directed path in S from a to q, which exists by strong connectivity. Shift every guard along this path forward one arc and send q's guard to u; the guard entering a fills the sole core vacancy. This includes the case a=q. All moves are simultaneous, each is legal, and all final positions are distinct. S is again occupied, r exterior guards remain, and the newly occupied u can only increase the cumulative counts c_i'. Hence the invariant survives every attack, proving the lemma. This argument allows the core itself to be very large; the return overhead is only the maximal exterior distance, rather than one extra guard per exterior vertex.

## 2. Analytic family

For fixed d>=3 put p=2d-1. Let
\[
G=C_L\square C_{n_2}\square\cdots\square C_{n_d},
\quad N=L\prod_{i=2}^d n_i,
\]
where L is a positive multiple of d+1 (at least 4) and all n_i are multiples of lcm(p,d+1). The cross-section T is the Cartesian product of the last d-1 cycles. Define
\[
Q=\{(x_2,\ldots,x_d): \sum_{j=2}^d(j-1)x_j\equiv0\pmod p\}.
\]
The syndrome is well-defined modulo p. Translation in coordinate 2 shows that its p fibers have equal size. The changes from the 2(d-1) possible cross-section steps are exactly the nonzero residues mod p, since they are ±1,...,±(d-1). Consequently every vertex outside Q has precisely one neighbor in Q, and Q is independent. In particular |Q|=|T|/p.

Take the core S to be all longitudinal columns above Q together with the whole slice at x_1=0. Thus
\[
|S|=\frac{N}{p}+\left(1-\frac1p\right)\frac NL.
\]
Orient every code-column longitudinal cycle consistently forward, and all coordinate cycles in the slice x_1=0 consistently forward. They induce a strongly connected core: each code column meets the strongly connected slice. At nonzero longitudinal positions orient every cross-section edge from Q to a noncode vertex away from Q, giving every exterior vertex its unique in-neighbor from a code column. Orient the longitudinal cycle of every noncode column towards position zero in both directions. Each exterior vertex at position t has rank h=min(t,L-t), and a designated parent in its column one step closer to zero; for even L the maximum-rank vertex has two choices and we choose either. All these prescribed arcs are compatible. Orient any unspecified edges arbitrarily.

The ranked-return lemma with r=floor(L/2) therefore gives
\[
\boxed{\quad\vec\gamma_m^\infty(G)
\le \frac{N}{2d-1}+\frac{2d-2}{2d-1}\frac NL+\lfloor L/2\rfloor.\quad}
\]
Taking all d sides equal to L, through multiples of lcm(2d-1,d+1), the right-hand density tends to 1/(2d-1), strictly below 1/(d+1) when d>=3. Thus there are infinitely many strict counterexamples in every such dimension. These examples satisfy the exact length divisibility hypothesis of Theorem 26, so the claimed sharpness cannot be repaired merely by requiring that hypothesis.

For d=3 all sides 20, N=8000, |S|=1920 and r=10, so at most 1930 guards suffice, versus the conjectured 2000. The ordinary degree bound N/(2d+1) remains a lower bound. We make no assertion of the exact minimum for any of these hypergrids or about d=2.

## 3. Smaller explicit 12 x 20 x 20 counterexample

The full cross-section slice can be replaced by a connected cycle through the code vertices using only two connector vertices per code vertex. For T=C20 square C20 use u=(1,2), v=(2,-1) in coordinates (x_2,x_3). The 80 code points are i u+j v with 0<=i<20 and 0<=j<4 (all coordinates modulo 20). Start with the four 20-cycles of step u. For j=0,1,2 remove the u-edge with index i=2j from rows j and j+1 and add the two v-edges joining corresponding endpoints. Each switch merges two disjoint cycles, hence yields a Hamiltonian cycle through all code points at the end. Expand a +u edge into +e_3,+e_2,+e_3 and a +v edge into +e_2,-e_3,+e_2; reverse the expansion for negative steps. Each of the two internal vertices has a unique code neighbor, respectively the two endpoints. The four signed directions use four distinct cardinal neighbors of an endpoint, so expansions share no internal vertices. This gives a 240-cycle through all 80 code vertices plus 160 connectors. Orient it cyclically at longitudinal position zero.

Use all 80 longitudinal cycles as before. The core has 80*12+160=1120 vertices. At each position orient the unique code-to-exterior edge outward. At slice zero, the induced subgraph of the 320 noncode points admits a breadth-first forest rooted at the 160 connectors: its distances 0,1,2 occur with counts 160,154,6, respectively, as checked by the small exact certificate. Orient the chosen parent edges towards the connectors. Along all noncode longitudinal columns orient toward position zero, as before. For an exterior vertex (t,q), the rank is min(t,12-t)+dist(q,connectors), at most 8, and a parent arc decreases rank by one. The lemma gives **1128 guards on 4800 vertices, strictly below 1200**. The linked exact certificate checks every orientation constraint, rank descent, and forward/reverse core connectivity. No search heuristic or floating-point claim is used; the finite calculation is only for the smaller example, whereas the general disproof in Section 2 is completely analytic.

## Source and limitations

G. Bagan, A. Joffard, H. Kheddouci, *Eternal dominating sets on digraphs and orientations of graphs*, arXiv:1805.09623v1 (2018), Theorem 26 and equality conjecture in Sec. 4. https://arxiv.org/abs/1805.09623 . Joffard's 2020 thesis also discusses these grid bounds. The 2021 journal version DOI 10.1016/j.dam.2020.10.024 was inaccessible during the discovery session. This is not a claim about a different version or priority over all subsequent literature. The example concerns Cartesian toroidal products, not the strong product conjecture or ordinary planar grids. The dimensional restriction d>=3 is essential to this particular comparison.

Exact smaller-example replay: [certify-hypergrid-agent41.py](../sims/certify-hypergrid-agent41.py).
