# Fixed-deadline NP-completeness and sharpened large-reveal upper bounds

Agent 12, 2026-12-01. Analytic companion to [the initial partial theorem](dense-reveal-complexity-agent12.md), under its cumulative unburned-only reveal convention. The deadline is encoded as the long decision b_k(G)>=c. Independent review and scoped priority checks pending. This does not claim a complete classification of the unrestricted N/log N question.

**Update:** [the weighted five-part theorem](weighted-clique-agent12.md) removes the square-root and fixed-density-gap restrictions for general connected triangle-free diameter-three graphs. The original theorem below retains its stronger bipartite restriction.

## Theorem A (four-round hardness)

Let f be polynomial-time computable, integer-valued, and suppose for fixed positive epsilon,delta and all sufficiently large N,

    N^(1/2+epsilon) <= f(N) <= (1/2-delta)N.

Then deciding b_{f(N)}(G)>=4 is NP-complete, even for connected bipartite graphs. This includes f(N)=ceil(N/log_2 N), the super-power sublinear range, and every fixed rational density 0<alpha<1/2 (ceil(alpha N)). It suffices that the assumed inequalities hold on a polynomially accessible sequence of orders, with the values f(N) computable there.

For every fixed deadline c, the long decision is in NP for any polynomial-time computable f: a Saboteur strategy through round c-1 is a tree of depth at most c-1 and branching at most N. Certify the batch at each node, check all legal source children, and check that no branch finishes by c-1. In particular c=4 suffices.

### Construction and exact equivalence

Reduce CLIQUE, with graph H_0 of order r_0 and target t_0, 2<=t_0<=r_0. Add u mutually adjacent universal vertices, obtaining H of order r and target t=t_0+u. This preserves the answer. Choose u polynomial (indeed O(r_0) for fixed delta) with t>=5, r<=2t-4 and r/t<=1+delta.

Take r original groups indexed by V(H), and D dummy groups. Define H' by adding D independent vertices fully joined to H. Each of the L=r+D groups consists of M independent candidate twins. Take h>=1 independent hub vertices adjacent to every candidate and no witness. For every edge {a,b} of H', introduce two independent witness vertices, each adjacent to every candidate except those in groups a,b. There are no further edges. The graph is bipartite (candidates versus hubs and witnesses), and connected because L>=5 and the hubs connect all candidates.

Write W=2(e(H)+rD) and N=(r+D)M+W+h. Suppose

    (t-1)M < k <= tM,    D>=t,
    2M+W+h <= k,        (r+1)M+W < 2k.

We prove b_k(G)>=4 iff H has a t-clique.

For a first source x in candidate group a, all other candidates remain unburned after round-2 propagation. A second source y in candidate group b is therefore physically legal. At the beginning of round 3 after propagation the burned set is the union of the radius-two ball about x and the radius-one ball about y (including y). All candidates and hubs are in the first ball. A witness is in the first ball exactly if its excluded edge does not contain a, by bipartiteness. Consequently if a,b are distinct and nonadjacent in H', all witnesses burn by round 3. If {a,b} is an edge, its two witness twins remain unburned, and one additional source cannot complete burning. If a=b, every group has an incident edge, whose two witnesses also survive. Call a legal second source bad if completion by round 3 is impossible even with an arbitrary third source. Thus candidate pairs are bad exactly for equal groups or edges. We may overcount all witnesses as bad; hubs are already burned after round-2 propagation.

A hub first source has eccentricity at most two, and finishes by round 3 irrespective of subsequent reveals. A witness first source has at most 2M+W+h-1 unburned vertices after round-2 propagation. The assumed bound makes every surviving vertex available in round 2. Ignite a hub: it is unburned since witnesses and hubs are nonadjacent. All candidates burn by round 3. Every witness shares a candidate neighbor with the first witness, because their two excluded group pairs use at most four of L>=5 groups. Hence all witnesses and hubs also burn by round 3. A first batch capable of forcing duration >=4 must consist solely of candidates.

Suppose such a first batch S contains a dummy-group vertex x. Choose x first. Its bad second sources consist of at most (r+1)M-1+W vertices (original candidates, remaining own-group candidates, possibly witnesses), strictly fewer than 2k-1. The k-1 other vertices of S remain available. If any is good, choose it second. Otherwise they use k-1 bad vertices, leaving fewer than k unrevealed bad vertices. A full second reveal cannot avoid a good source. If instead the reveal is truncated, all surviving vertices are available and there are good sources in the other dummy groups. Thus the Arsonist finishes within three rounds. Hence a slow first batch contains only original candidates, and its size k forces it to meet at least t groups. If two represented groups are distinct nonadjacent vertices of H, choose their representatives first and second; the latter remains revealed and unburned and gives completion by round 3. Necessarily the represented groups form a clique of size at least t.

Conversely, given a t-clique in H, let the first batch consist of k candidate copies from its groups. For every choice x, all k-1 surviving previously revealed candidates are bad second sources. There are at least (t+D)M-1>=2k-1 bad candidate sources in total: the clique groups and all dummy groups, except x. Reveal k unrevealed bad candidate sources in round 2. Any legal second choice is bad. At least two witness twins remain unburned after round-3 propagation, so one more ignition does not finish. This strategy forces duration >=4. The equivalence follows.

### Exact order for a prescribed f

Choose a polynomially large N=r^d with fixed integer d>3/(2epsilon) (increase d or use sufficiently large padding for finite small cases). A power of two in [r^d,2r^d) works equally well and makes log_2 N an integer. Set k=f(N),

    M=ceil(k/t),
    D=floor((N-rM-2e(H)-1)/(M+2r)),
    h=N-rM-2e(H)-D(M+2r).

Then 1<=h<=M+2r and the order is exactly N. Since M>=N^(1/2+epsilon)/r, M grows faster than r^2 and M^2/(rN) tends to infinity for the stated d (increase d to ensure M/r^2 tends to infinity if necessary). The bound k<=(1/2-delta)N and r/t<=1+delta give

    (r+t)M+2e(H)+2rt+1 <= (2+delta)k+O(r^2)
      <= (1-3delta/2-delta^2)N+O(r^2)<N.

Thus D>=t. From D<=N/M we have W<=r^2+2rN/M and therefore M>W+2r for sufficiently large r. Also M>=t and tM-k<t imply (t-1)M<k<=tM. Finally

    2M+W+h <= 3M+W+2r <4M <=(t-1)M<k,
    (r+1)M+W < (r+2)M <= (2t-2)M <2k.

All hypotheses hold. The graph has polynomially many vertices and edges, so this is a many-one reduction. For f(N)=ceil(N/log_2 N) use the power-of-two choice; f is exactly calculable on these orders. The corresponding fixed-deadline language is in NP whenever f can be computed on all orders (for this particular logarithmic function, compare integer powers to find the ceiling in polynomial time). This proves Theorem A.

### Corollary (sharp fixed-deadline density transition)

For any rational fixed 0<alpha<=1, with k=ceil(alpha N), the four-round long decision is NP-complete for alpha<1/2 and in P for alpha>=1/2. For the latter, the [half-density order statistic](dense-reveal-complexity-agent12.md) applies; for each possible first source enumerate at most N^2 subsequent sources to decide completion by round 3, then compare the count of fast starting vertices to N-k+1. The same polynomial-time conclusion holds for every fixed deadline when k>=N/2.

Together with the previous clique-padding coNP-hardness for unrestricted deadlines, Theorem A proves that the N/log N unrestricted long decision (and the covered sub-half-density regimes) is both NP-hard and coNP-hard. Membership in either NP or coNP would imply NP=coNP. This does not assert such an equality or a completeness classification.

## Theorem B (bounded reveal depth: parallel-oracle upper bound)

Put q=ceil(N/k). For bounded q, the unrestricted long decision lies in Theta_2^P=P^NP[O(log N)] (not merely Sigma_2^P). For q=O(log N), it is decidable in deterministic N^{O(q)} time with O(q log N) adaptive NP oracle calls, where oracle queries may have length N^{O(q)}. In particular N/log N has a deterministic quasipolynomial-time NP-oracle upper bound with O(log^2 N) queries. The general alternating-time O(q) alternation upper bound still holds.

Proof: handle trivial thresholds c<=1 and c>N, and let d=min(q-1,c-1). A prefix of d legal ordinary source choices determines its burned state independently of the reveals. If propagation alone finishes earlier, that history is immediately a Saboteur failure and need not be represented as a length-d prefix. For each ordinarily legal length-d prefix, call it good if its ordinary continuation can finish within the deadline c-1 (including completion at round d). This is an NP predicate, with a suffix burning schedule as certificate. Enumerate at most N^d prefixes, using an explicit list of polynomial-length records. If d=0 use the empty prefix. When d=c-1, good simply means completed by the deadline; propagation-only termination at the final round is handled as immediate failure.

At any leaf of depth d of a candidate Saboteur strategy tree, either the deadline has been reached or, at the next reveal, every surviving vertex becomes available: at most q-1 full batches precede complete availability. Thus a long-winning strategy tree exists iff there is a legal tree through depth d, with no early completed branch and no leaf prefix on the good list.

Count the exact number C of good prefixes by binary search using the NP predicate "there exist at least s distinct entries of the explicitly provided prefix list, each with a certified ordinary completion." This uses O(log(N^d+1))=O(q log N) oracle calls. Finally ask one NP question: guess exactly C distinct good prefixes with their completion certificates, and a Saboteur strategy tree; verify all batches and all legal Arsonist children, no early completion, and that no leaf prefix is among the guessed good prefixes. Because the exact count C is known, the guessed list necessarily exhausts all good prefixes. Each query is polynomial in the explicitly provided list and tree-size bound; write that bound in unary if necessary so the uniform oracle verifier is polynomial in its input length. The tree has at most 1+N+...+N^d nodes. This proves the claimed bounds, with the q=1 case also following directly from ordinary burning's coNP formulation. No complexity separation is assumed.

## Evidence

[Weighted-twin quotient regression](../sims/fixed_deadline_clique_agent12.py) independently evaluates radius balls, legal second choices, uncovered mass, and viable first-batch supports. It passed 420 cases covering every labeled input graph on 2–4 vertices and both boundary k values; 16 additional prescribed-order/rate parameter checks passed (arithmetic checks, not full graph expansion). An initial larger regression was stopped after timeout; no claim is made for that run. These checks are supplementary to the analytical reduction. No Lean certificate or independent review yet. Original source and limited literature search are documented in the initial proof. The classification of the unrestricted sub-half-density regime remains open.
