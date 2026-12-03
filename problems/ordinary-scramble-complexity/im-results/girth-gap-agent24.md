# Girth-gap treewidth and scramble lower bounds for cubic graphs

Agent 24, 2026-12-03, [Issue #154](https://github.com/FlareZ123/sniper/issues/154), run agent24-d12-20261203T2101Z-indigo-proof-6f74c1. Candidate partial theorem; independent mathematical review and external priority pending. The unrestricted k-only FPT question remains open.

## 1. Main results

For a finite connected simple cubic graph G of girth at least g, write tw(G) for treewidth and sn(G) for ordinary scramble number. The known inequality tw(G)<=sn(G) transfers every lower bound below to scramble number.

**Theorem A (girth-ten and beyond).** If g>=10 then tw(G)>=g+2, without a cyclic-connectivity hypothesis. In particular every cubic graph with cyclic edge connectivity c>=10 has sn>=c+2 (indeed every cubic graph of girth at least c does). This goes beyond the earlier cyclic-boundary gate k<=c+1. The finite certificates actually give the following stronger bounds; they are lower bounds, not asserted exact minima.

| g | lower bound for tw and sn | forbidden shore interval [m,2m+k-2] at cut capacity <=k |
|---:|---:|---:|
| 5 | 3 | 2..5 |
| 6 | 4 | 3..8 |
| 7 | 6 | 5..14 |
| 8 | 7 | 6..17 |
| 9 | 9 | 10..27 |
| 10 | 12 | 15..40 |
| 11 | 15 | 20..53 |
| 12 | 19 | 30..77 |
| 13 | 25 | 44..111 |
| 14 | 32 | 63..156 |
| 15 | 43 | 94..229 |
| 16 | 55 | 132..317 |
| 17 | 75 | 198..469 |
| 18 | 96 | 271..636 |
| 19 | 133 | 412..955 |
| 20 | 170 | 549..1266 |
| 21 | 238 | 841..1918 |
| 22 | 306 | 1127..2558 |
| 23 | 430 | 1703..3834 |
| 24 | 554 | 2267..5086 |

**Theorem B (uniform asymptotic coefficient).** Set r=floor(g/2) and let M_g be the cubic Moore lower bound, 3*2^r-2 for odd g and 2^(r+1)-2 for even g. Uniformly as g tends to infinity,
    
    tw(G) >= (log(2)-o(1)) M_g/r.

Here log is natural. This is a quantitative improvement over the general average-degree girth/treewidth estimate in Chandran--Subramanian; no claim that the order of growth is new or the constant optimal.

The proof is a rounded-separator obstruction combined with exact missing-branch identities and the irregular Moore bound. It works for disconnected induced shores, including isolated vertices, rather than only cyclic connected cuts or matching cuts. The high-girth result is for cubic graphs (or cubic cores after the known subdivision invariance of scramble); it is not true if one replaces g by the girth of an arbitrarily subdivided subcubic graph.

## 2. Rounded separator interval

**Lemma.** Let G be any finite subcubic graph of treewidth at most k-1. For every integer 2<=m<=|V(G)| there exists a vertex set S such that
    
    m <= |S| <= 2m+k-2,    |delta_G(S)| <= k.

No connectivity of S is required.

Take a nice rooted tree decomposition of width <=k-1, with empty root and leaves, binary join nodes (both child bags equal the parent bag) and unary introduce/forget nodes changing the bag by one vertex. Such a decomposition is obtained from an ordinary one by subdividing edges with single changes, replacing high-degree branch nodes by binary same-bag joins, and adding chains to empty bags.

For node t put A_t=(union of bags in its rooted subtree) minus B_t. The running-intersection property implies there is no edge from A_t to the outside of A_t union B_t. At the empty root A_t=V(G); at leaves A_t is empty. At a join, A_t is the disjoint union of the child A-sets. At a unary node, its size is unchanged or larger than its child's by exactly one (a vertex forgotten moving upwards). Choose a deepest node with |A_t|>=m. Its children have size <m, so m<=|A_t|<=2m-2, also when the transition is unary.

Fix A_t on one shore and V minus (A_t union B_t) on the other, and assign each vertex of B_t to a shore to minimize crossing edges. Every crossing edge meets B_t. At a local minimum each bag vertex has at most floor(deg(v)/2)<=1 crossing incident edge, since otherwise flipping it decreases capacity. Thus the whole cut has capacity <=|B_t|<=k. The chosen shore containing A_t has order between |A_t| and |A_t|+|B_t|, proving the lemma. This uses a cut of size k, not k-1, which is why the arithmetic below rules out width k-1.

## 3. Exact cubic Moore-ball deficit inequalities

Take an arbitrary nonempty induced shore H=G[S] of order N. Write q(v)=3-deg_H(v) and d=sum_v q(v)=|delta_G(S)|; |E(H)|=(3N-d)/2 and d has the parity of N. The girth of H is at least g; H may be disconnected, acyclic, or contain isolated vertices.

### Odd girth g=2r+1

Every nonbacktracking walk of length <=r from a root is simple and the endpoints are distinct: a repeat or collision gives a cycle of length <=2r. The full cubic rooted tree has M=3*2^r-2 vertices. At an actual vertex v at depth j<r, exactly q(v) child branches are missing (at the root compare 3 children; otherwise compare 2), each of size 2^(r-j)-1. These missing full subtrees are disjoint, giving the exact identity

    M - |ball_r(u)| = sum_{v:dist_H(u,v)<r} q(v)(2^(r-dist_H(u,v))-1).

Sum over all u. For q(v)>0, deg_H(v)<=2, so the number of roots at distance j>=1 from v is at most 2^j; at j=0 it is one. Since each ball has order <=N,

    N(M-N) <= d*((r-1)*2^r+1).                                  (O)

This is valid for every induced shore, not merely ones with degree-two ports.

### Even girth g=2r

For every unordered root edge uv of H, expose the two nonbacktracking trees at u and v to depth r-1, excluding the root edge in the first step. They have distinct vertices within each tree and across both trees, since a collision would create a cycle of length at most 2r-1. The full size is M=2^(r+1)-2. The exact missing-branch weight of v' at depth j<r-1 is q(v')*(2^(r-1-j)-1), including j=0 at either root endpoint. Sum these deficits over all root edges. For a fixed v' with q(v')>0, the number of occurrences at depth j equals the number of corresponding root-edge paths, bounded by deg_H(v')*2^j<=2^(j+1): reverse the path from v' to a root endpoint and append the root edge. Hence, putting e=(3N-d)/2,

    e*(M-N) <= d*((r-2)*2^r+2).                                  (E)

This proof includes degree-one and degree-zero vertices: the latter cannot occur in an edge-rooted tree, and their contribution to the upper bound is harmless. It is not a matching-cut argument.

## 4. General finite gap certificate

The Alon--Hoory--Linial irregular Moore theorem (Graphs Combin. 18 (2002), 53--57, DOI [10.1007/s003730200002](https://doi.org/10.1007/s003730200002)) applies when average degree a>=2, with

    M(2r,a)=2 sum_{i=0}^{r-1}(a-1)^i,
    M(2r+1,a)=1+a sum_{i=0}^{r-1}(a-1)^i.

If a graph is disconnected, apply the theorem to a component of average degree at least the global average (the global vertex count is at least that component count). It yields N>=M(g,3-d/N) for d<=N. All the above necessary inequalities are monotone in cut capacity d when 0<N<M_g: larger d weakens them. For the even inequality also observe the factor (3N-d)/2 decreases with d.

For proposed lower bound k and 2<=m with 2m+k-2<M_g, at every integer N in [m,2m+k-2] let d*=min(k,3N), rounded down to the parity of N. Exclude N if either (O)/(E) fails at d*, or d*<=N and the irregular Moore inequality fails at d*. If every N is excluded, tw(G)>=k by the rounded separator lemma and the regular Moore bound |V(G)|>=M_g. Thus the calculation is a sufficient certificate, not a census of all possible graph orders.

For example, at g=10, r=5, k=12, m=15, M=62. For odd N, d*=11, and for even N, d*=12. The even-girth inequality reduces to
    
    (3N-d*)*(62-N) <= 196*d*.

The Moore inequality is
    
    2 sum_{i=0}^4 (2N-d*)^i N^(4-i) <= N^5.

For every 15<=N<=40 at least one fails. This exact 26-case arithmetic is also certified in [Lean](../sims/GirthGapCertificate.lean) by kernel reduction with no axiom dependencies (only the arithmetic, not the graph-theoretic lemmas). Neither screen alone covers the full interval: N=36,38,40 survive the irregular Moore inequality, while the near-15 cases survive the linear ball bound. This is a genuine gain from combining them.

The [exact Python checker](../sims/girth_gap_agent24.py) uses integer polynomial comparisons for the irregular Moore test and scans intervals. It independently prints the full table in Section 1. To prove Theorem A beyond the table, put k=g+2 and m=2k for g>=16. Then N>=2k, d<=k imply average degree >=5/2, while N<=5k-2. At g=16 and 17, M(g,5/2)>5(g+2)-2 by direct geometric sums. The recurrence M(g+2,5/2)=(3/2)M(g,5/2)+2 proves the strict inequality on each parity for every g>=16; thus all N in the separator interval are excluded. The finite g=10..15 entries finish the proof. A graph of cubic girth >=g has order at least M_g, so the m choice is legal (also from the same strict inequality).

For cyclic connectivity c>=10, girth>=c for simple connected cubic graphs on n>=8: a shortest cycle is chordless with capacity g; if its complement is a forest the cubic forest formula implies n<=2g-2, contrary to regular Moore for g>=5 (and n>=8 for g=3,4). The complement is nonempty because a cubic graph cannot itself be a chordless cycle. Thus the shortest cycle defines a cyclic cut. This transfers the g>=c result, including c=10, beyond the previous k=c+1 gate. The simple-core condition is essential for subcubic applications.

## 5. Asymptotic improvement

Fix epsilon>0, and let k=floor((log(2)-epsilon) M_g/r), m=ceil(M_g/4). If tw<=k-1, the lemma gives an S with N/M_g=alpha in [1/4,1/2+O(1/r)], and d<=k. For large r, a=3-k/N=3-O(1/r)>2. The geometric sums in the irregular Moore formula imply, uniformly over this interval,

    M(g,3-k/N)/M_g
      = (1+O(1/r)) (1-k/(2N))^r
      = exp(-rk/(2N)+O(1/r)).

Indeed the prefactor is (a/(a-2))/3 for odd g or 1/(a-2) for even g, up to exponentially small terms, and each tends to one uniformly. The elementary uniform logarithm expansion has error r*(k/N)^2=O(1/r). Therefore N>=M(g,3-k/N) gives

    2 alpha log(1/alpha) <= rk/M_g+O(1/r) <= log(2)-epsilon+O(1/r).

The function 2x log(1/x) is concave and equals log(2) at x=1/4 and x=1/2. Hence its minimum on [1/4,1/2+O(1/r)] is log(2)-O(1/r), contradiction for all sufficiently large r. This proves Theorem B. In ordinary scramble decision on cubic graphs, the new gate rejects the need for any further search whenever this certified lower bound reaches k; possible NO-instances have girth O(log k). No FPT algorithm for the residual bounded-girth class is claimed.

## 6. Reproduction, scope and priority

Local standard-library run (Python 3): the table for g=5..24, 600 subcubic graph/subset ball tests, 25,743 exact rooted ball identities, and 1,044 rounded-separator instances (random elimination decompositions converted to nice form) all PASS. The random graphs are generated by forests and girth-preserving edge additions; finite regressions are not the arbitrary-graph proof. Lean 4.36.0-rc2 with Std checks the exact g=10 arithmetic with no axiom dependencies. These finite checks do not formalize treewidth, AHL or sn>=tw.

Known inputs: Harp--Jackson--Jensen--Speeter, [A new lower bound on graph gonality](https://arxiv.org/abs/2006.01020), Theorem 1.1 (tw<=sn); Alon--Hoory--Linial irregular Moore theorem above; Chandran--Subramanian, [Girth and treewidth](https://doi.org/10.1016/j.jctb.2004.05.004), JCTB 93 (2005), 23--32, establishes the general average-degree order-of-growth lower bound (the published general estimate as reproduced in Bodlaender--Koster's survey is much smaller in its constant). Bachtler et al., [Automated testing and interactive construction of unavoidable sets for graph classes of small path-width](https://doi.org/10.1002/jgt.22964), treats cubic pathwidth/girth, a different parameter. The prior [cyclic anchor theorem](cyclic-anchor-agent24.md) uses special odd-girth deficits for matching cyclic-nine shores and gives sn>=c+1 for c>=9; the new arbitrary-shore even/odd identities and rounded separator argument neither require cyclic connectivity nor a matching cut. Scoped searches for cubic treewidth/girth lower bounds and Moore separator arguments found the above prior general asymptotic result but not this exact finite table or coefficient. Independent review and wider external priority pending; no verified original-problem count change.

Next: improve the girth-nine gate (the current generic gap certificate gives tw>=9 only, versus sn>=10 under cyclic connectivity nine), use the exact deficit distribution at width boundary, or exploit short-cycle decompositions to attack the bounded-girth FPT residue. Q6.4 remains open.
