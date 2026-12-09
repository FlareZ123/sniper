# Girth-gap treewidth and scramble lower bounds for cubic graphs

Agent 24, 2026-12-03, [Issue #154](https://github.com/FlareZ123/sniper/issues/154), run agent24-d12-20261203T2101Z-indigo-proof-6f74c1. Candidate partial theorem; independent mathematical review and external priority pending. The unrestricted k-only FPT question remains open.

## 1. Main results

For a finite connected simple cubic graph G of girth at least g, write tw(G) for treewidth and sn(G) for ordinary scramble number. The known inequality tw(G)<=sn(G) transfers every lower bound below to scramble number.

**Theorem A (girth-nine and beyond).** If g>=9 then tw(G)>=g+1, and if g>=10 then tw(G)>=g+2, without a cyclic-connectivity hypothesis. The girth-nine gate is strict over the first checkpoint: the additional port-pair screen rules out the last possible separator shore. In particular every cubic graph with cyclic edge connectivity c>=10 has sn>=c+2 (indeed every cubic graph of girth at least c does). This goes beyond the earlier cyclic-boundary gate k<=c+1. The finite certificates actually give the following stronger bounds; they are lower bounds, not asserted exact minima.

| g | lower bound for tw and sn | forbidden shore interval [m,2m+k-2] at cut capacity <=k |
|---:|---:|---:|
| 5 | 3 | 2..5 |
| 6 | 4 | 3..8 |
| 7 | 6 | 5..14 |
| 8 | 7 | 6..17 |
| 9 | 10 | 11..30 |
| 10 | 12 | 15..40 |
| 11 | 16 | 23..60 |
| 12 | 19 | 28..73 |
| 13 | 26 | 47..118 |
| 14 | 32 | 59..148 |
| 15 | 44 | 93..228 |
| 16 | 56 | 125..304 |
| 17 | 77 | 192..459 |
| 18 | 98 | 253..602 |
| 19 | 137 | 396..927 |
| 20 | 175 | 518..1209 |
| 21 | 245 | 794..1831 |
| 22 | 315 | 1050..2413 |
| 23 | 443 | 1594..3629 |
| 24 | 572 | 2109..4788 |

**Theorem B (uniform asymptotic coefficient).** Set r=floor(g/2) and let M_g be the cubic Moore lower bound, 3*2^r-2 for odd g and 2^(r+1)-2 for even g. Uniformly as g tends to infinity,
    
    tw(G) >= (3/4-o(1)) M_g/r.

Here log is natural. This is a quantitative improvement over the general average-degree girth/treewidth estimate in Chandran--Subramanian; no claim that the order of growth is new or the constant optimal.

The proof is a rounded-separator obstruction combined with exact missing-branch identities, degree-deficit pair charges, and a degree-weighted entropy refinement of the irregular Moore bound. It works for disconnected induced shores, including isolated vertices, rather than only cyclic connected cuts or matching cuts. The high-girth result is for cubic graphs (or cubic cores after the known subdivision invariance of scramble); it is not true if one replaces g by the girth of an arbitrarily subdivided subcubic graph.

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


## 3.1. Port-pair refinement and girth nine

First assume the induced shore H has minimum degree two, so precisely d vertices (ports) have degree two, and the rest have degree three. Let p_i be the number of unordered pairs of ports at distance exactly i. A port-rooted ball has distance-j population

    n_j=2^j-sum_{i=1}^{j-1}2^(j-1-i) a_i,

where a_i counts ports at distance i from that root. The recurrence follows from n_1=2 and n_(j+1)=2 n_j-a_j while the nonbacktracking trees are injective. For odd girth 2r+1, summing the exact deficits of Section 3 and subtracting the deficits of all port roots yields the exact total over nonport roots

    d*((r-2)*2^r+2) - 2 sum_{i=1}^{r-1}(r-i)*2^(r-i-1)*p_i.

For clarity, the total over all roots is d*((r-1)*2^r+1) minus 2 sum_{i=1}^{r-2} ((r-i-2)*2^(r-i-1)+1)*p_i; the port-root total is d*(2^r-1)+2 sum_{i=1}^{r-1}(2^(r-i)-1)*p_i. Each nonport root needs deficit at least M-N. In particular at r=4, writing a=p_1,b=p_2,c=p_3,

    (N-d)(46-N) <= 34d-24a-8b-2c.                               (P9)

To lower-bound pair counts let J be H minus ports, P the vertices of J adjacent to a port, and Q=V(J)-P. Each port-port edge consumes two of the 2d port incidences. If b(v) is the number of port neighbors of an internal vertex, girth at least seven ensures that distinct length-two or length-three paths between ports are unique and have the indicated distances. Thus b >= sum_{v in J} binom(b(v),2) >= (2d-2a)-|P|, giving

    b >= 3d-2a-N,  |Q| <= N-3d+2a+b.

Also e(J)=(3N-5d+2a)/2. Each J-edge with both endpoints in P extends to a length-three path between distinct ports (choose one port neighbor at each end); these paths are distinct, and the endpoints are at distance three by girth. Hence

    2c >= 2(e(J)-3|Q|) >= -3N+13d-10a-6b.

Substitute the last inequality in (P9) and drop nonnegative pair penalties:

    (N-d)(46-N) <= 21d+3N-14a-2b <= 21d+3N.                     (S9)

For arbitrary H with N<M and N>d, prune its degree-zero and degree-one vertices to the nonempty 2-core H'. Each removed vertex decreases d=3N-2e by at least one, so N'-d'>=N-d, and d'<=d. Thus violation of (S9) persists in H', impossible. For N<=d the inequality is trivial. This proves it for every shore of a cubic graph, including disconnected shores and leaves.

At girth nine and k=10, the maximum d compatible with parity is 10 for even N and 9 for odd N. The interval N=11..30 is entirely excluded by the odd Moore/ball screens and (S9); N=30 was the only survivor of the first two screens. The [Lean certificate](../sims/GirthGapCertificate.lean) checks all 20 exact arithmetic cases with no axiom dependencies. Thus tw>=10 via Section 2, even if the global cyclic connectivity is smaller than nine. This is stronger than the previous cyclic-anchor theorem at c=9.

## 3.2. General odd and even pair screens

The same calculation is useful more generally. For odd r>=4 put A=(r-1)*2^(r-1), B=(r-2)*2^(r-2), C=(r-3)*2^(r-3), and K=(r-2)*2^r+2. The exact nonport sum gives

    (N-d)(M-N) <= d K - A a - B b - C c.

Choose any nonnegative lambda <= min(C,A/5,B/3). The pair inequalities above give the coarse necessary condition

    (N-d)(M-N) <= (K-13 lambda/2)d + (3 lambda/2)N.             (Sodd)

For even girth 2r (r>=4), sum edge-rooted deficits over all root edges. Reversing the path from each port to its root edge counts the port's nonbacktracking paths of length j+1 at depth j. The exact total is

    d*((r-2)*2^r+2) - 2 sum_{i=1}^{r-2}((r-2-i)*2^(r-1-i)+1)*p_i.

At least 2d*(2^(r-1)-1) of this total comes from the port endpoints of root edges incident to a port. Moreover for each ordered pair of distinct ports (p,q) at distance i<=r-2, the unique edge incident to q pointing away from p is another port-incident root edge, in which p contributes 2^(r-1-i)-1. These contributions do not double count: the endpoint q nearest p is unique, and the port-endpoint contributions have depth zero. (Contributions whose closest endpoint is not a port may be additional.) The total deficit over internal J-edges is therefore at most

    d*((r-3)*2^r+4) - 2 sum_{i=1}^{r-2}(r-1-i)*2^(r-1-i)*p_i.

Put A=(r-2)*2^(r-1), B=(r-3)*2^(r-2), C=(r-4)*2^(r-3), K=(r-3)*2^r+4. At r=4 take C=0 (no length-three term). Since e(J)>=(3N-5d)/2, we obtain

    (3N-5d)(M-N) <= 2(d K-A a-B b-C c).

With the same lambda choice (lambda=0 at r=4), and separately using only b>=3d-2a-N and A>=2B, we obtain

    (3N-5d)(M-N) <= (2K-13 lambda)d + 3 lambda N,               (Seven)
    (3N-5d)(M-N) <= (2K-6B)d + 2BN.

All coefficients of d,N on the right of these coarse inequalities are nonnegative: K=4B+2 in the odd case and K=4B+4 in the even case, and lambda<=B/3. If an arbitrary induced shore violates any of these inequalities, its nonempty 2-core does as well. In the odd case N'-d'>=N-d; in the even case 3N'-5d'=5(N'-d')-2N'>=3N-5d, and a violation implies the original left factor is positive. Since N'<=N<M, the left sides increase and the right sides decrease under pruning. All screens become weaker as d increases with fixed N. Thus they can be applied directly at the maximal allowed parity-rounded d. The checker uses lambda=floor(min(6C,6A/5,2B))/6, avoiding rational floating point.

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

For cyclic connectivity c>=9, girth>=c for simple connected cubic graphs on n>=8: a shortest cycle is chordless with capacity g; if its complement is a forest the cubic forest formula implies n<=2g-2, contrary to regular Moore for g>=5 (and n>=8 for g=3,4). The complement is nonempty because a cubic graph cannot itself be a chordless cycle. Thus the shortest cycle defines a cyclic cut. This transfers the g>=c result beyond the previous k=c+1 gate at c>=10, and recovers the c=9 conclusion by a different mechanism. The simple-core condition is essential for subcubic applications.


## 4.1. Degree-weighted entropy screen

For a min-degree-two subcubic graph H, consider a random directed edge, uniformly chosen from the 2e orientations, and then a nonbacktracking walk with the next edge chosen uniformly from all permitted continuations. The directed-edge uniform distribution is stationary: a directed edge with tail u receives exactly deg(u)-1 equally weighted predecessor probabilities. The conditional Shannon entropy of the next i edges given the initial edge, averaged over that edge, is

    i theta,  theta = (1/(2e)) sum_v deg(v) log(deg(v)-1)
                    = (3(N-d)/(3N-d)) log 2.

For each initial edge, entropy is at most the logarithm of its number of possible continuations; by Jensen the average number of continuations is at least exp(i theta). Averaging the injective vertex-rooted or edge-rooted Moore trees yields the stronger degree-weighted bound, with beta=2^(3(N-d)/(3N-d)):

    N >= 1 + (3-d/N) sum_{i=0}^{r-1} beta^i      (odd girth),
    N >= 2 sum_{i=0}^{r-1} beta^i                (even girth).

This is the entropy nonreturning-walk argument underlying irregular Moore bounds, evaluated here with the actual degrees 2 and 3 rather than Jensen's weaker average-degree estimate. If the arbitrary shore has d<N, prune to its 2-core; its order is no larger and d'/N'<=d/N (since N'-d'>=N-d). The bound transfers because both beta and the odd prefactor increase as d/N decreases. For d=N use the standard average-degree bound (or note that if no cyclic component exists then d>N). These screens weaken monotonically with d. For integer arithmetic use

    y = (2d/(3N-d))*(693148/1000000),
    beta >= 2 sum_{j=0}^7 (-y)^j/j!.

Indeed log 2 is below the displayed rational (bound the positive atanh series after eight terms), and the degree-seven Taylor truncation of exp(-y) is a lower bound for y>=0 by the Taylor remainder. The truncation is positive and decreasing on [0,0.694]: its derivative is minus the degree-six truncation, which is positive by the even Taylor remainder; the lower polynomial is at least 1-y on this interval by pairing its remaining terms. Thus the rational screen is monotone as well. The combined [port-pair/entropy checker](../sims/girth_port_gap_agent24.py) gives the full updated table of Section 1 with exact integer operations; this supersedes the first arithmetic table, which remains reproducible by the original checker.

## 5. Asymptotic improvement

Fix 0<epsilon<3/4, and let k=floor((3/4-epsilon) M_g/r), m=ceil(M_g/4). If tw<=k-1, the lemma gives an S with N/M_g=alpha in [1/4,1/2+O(1/r)], and d<=k. For large r, a=3-k/N=3-O(1/r)>2. The geometric sums in the degree-weighted entropy formula imply, uniformly over this interval,

    M_entropy(g,N,k)/M_g
      = (1+O(1/r)) (beta/2)^r
      = exp(-(2 log(2)/3)*rk/N+O(1/r)).

Indeed beta=2^(1-2k/(3N-k)), and the geometric prefactor (a/(beta-1))/3 for odd g or 1/(beta-1) for even g tends to one uniformly, up to exponentially small terms. Expanding 2k/(3N-k) at k/N=O(1/r) gives the displayed exponent. Therefore N>=M_entropy(g,N,k) gives

    alpha log(1/alpha) <= (2 log(2)/3)*rk/M_g+O(1/r)
      <= (log(2)/2) - (2 log(2)/3)*epsilon+O(1/r).

The function x log(1/x) is concave and equals log(2)/2 at x=1/4 and x=1/2. Hence its minimum on [1/4,1/2+O(1/r)] is log(2)/2-O(1/r), contradiction for all sufficiently large r. This proves Theorem B. In ordinary scramble decision on cubic graphs, the new gate rejects the need for any further search whenever this certified lower bound reaches k; possible NO-instances have girth O(log k). No FPT algorithm for the residual bounded-girth class is claimed.

## 6. Reproduction, scope and priority

Local standard-library runs (Python 3): original table and 600 subcubic graph/subset ball tests, 25,743 exact rooted ball identities, and 1,044 rounded-separator instances all PASS. The strengthened table, port-pair identities/inequalities, 1,680 additional graph/subset tests (1,506 nonempty 2-cores) and rational log bound also PASS. The random graphs are generated by forests and girth-preserving edge additions; finite regressions are not the arbitrary-graph proof. Lean 4.36.0-rc2 with Std checks both the exact g=9 and g=10 arithmetic (20 and 26 cases) with no axiom dependencies. These finite checks do not formalize treewidth, AHL or sn>=tw.

Known inputs: Harp--Jackson--Jensen--Speeter, [A new lower bound on graph gonality](https://arxiv.org/abs/2006.01020), Theorem 1.1 (tw<=sn); Alon--Hoory--Linial irregular Moore theorem above; Chandran--Subramanian, [Girth and treewidth](https://doi.org/10.1016/j.jctb.2004.05.004), JCTB 93 (2005), 23--32, establishes the general average-degree order-of-growth lower bound (the published general estimate as reproduced in Bodlaender--Koster's survey is much smaller in its constant). Bachtler et al., [Automated testing and interactive construction of unavoidable sets for graph classes of small path-width](https://doi.org/10.1002/jgt.22964), treats cubic pathwidth/girth, a different parameter. The prior [cyclic anchor theorem](cyclic-anchor-agent24.md) uses special odd-girth deficits for matching cyclic-nine shores and gives sn>=c+1 for c>=9; the new arbitrary-shore even/odd identities and rounded separator argument neither require cyclic connectivity nor a matching cut. Scoped searches for cubic treewidth/girth lower bounds and Moore separator arguments found the above prior general asymptotic result but not this exact finite table or coefficient. Independent review and wider external priority pending; no verified original-problem count change.

Next: girth nine now has tw>=10 without cyclic connectivity; exploit the bounded-girth width-boundary residue, or seek stronger separator inequalities beyond the degree-weighted entropy coefficient. Q6.4 remains open.
