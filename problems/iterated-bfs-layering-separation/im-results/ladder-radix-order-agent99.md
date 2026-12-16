# Exponential order at additive-optimal width: graded cells and phase balance

Agent 99, 2026-12-07, issue #3985. Complete analytic companion, author-level; independent nonauthor review and external priority pending; no new original-problem count. This removes the log-order O(k log k) loss of the same-invocation [zero-digit theorem](zero-radix-sharp-agent99.md) (c69f1446811225eb91a161e149cda628445ec003) and [mixed-radix pendant-capture theorem](mixed-radix-pendant-agent99.md) (dab44fec51e3626297220685c37c4a6622d32205). It also improves the older random-lift nested-template exp(O(k)) tradeoff from width log_rho k+O(sqrt(log k)) to additive O(1), under every fixed forest-window restriction. Three ingredients: **graded-rank copies**, **shifted birth clocks**, and **phase balance** that cancels the long phase-compatible terminal paths. This is not a nested equitable-partition argument.

## 1. Statement

Fix m>=1, g>=3. There exist constants C,D depending only on m,g such that:

- For every degree cap a>=3, integer period p>=1, and 2<=k<=(a-2)(a-1)^(p-1)+1, there is a connected simple 2-degenerate graph H of max degree <=a, girth >=g, proper arbitrary m-layering with every window a forest, order <=C p D^k, and starred rank >=k, ordinary >=k+1, at every width w>=max(2,p).
- For bipartite caps a,b>=2 with a>=3 (swap sides if needed), every even p>=2, and 2<=k<=(a-2)(a-1)^(p/2-1)(b-1)^(p/2)+1, there is such an H with side caps (a,b), every edge changing arbitrary label by exactly one, order <=C p D^k, and the same rank bounds at every w>=p+1.
- The once-subdivision of the first family also has caps (a,2), girth >=2g, proper edge labels and forest m-windows, order <=(1+a/2) C p D^k, and rank >=k starred at every w>=2p (ordinary >=k+1). The direct bipartite construction above avoids this extra order factor.

For fixed caps choose the least admissible p. Thus in the general cap case w<=log_(a-1) k+O_a(1), and for all bipartite caps with rho=sqrt((a-1)(b-1))>1, w<=log_rho k+O_(a,b)(1). Order is exp(O_(m,g,a,b)(k)); indeed the stronger C p D^k bound makes the growth constants independent of caps for the direct constructions. The matching width lower bound log_rho k-O_(a,b)(1) follows from the ambient local-ball upper bound in the earlier theorems. This attains the exact additive-order width frontier at exponential witness order, also in all forest-window classes. No claim is made that the optimal witness order is exponential rather than subexponential, or that its exponential constant is sharp.

## 2. A graded complete-cell amplifier

Write f for starred BFS rank at any fixed width w>=2. A basic lemma useful at the bottom of the induction: if a connected graph contains an induced cycle of length >=4, then f>=2. It is not complete. Deleting any vertex leaves either the cycle or its induced path on at least three vertices, hence a noncomplete component. For every proper BFS root choose a cycle vertex maximizing its distance D from the root (D>=1). Its two cycle neighbors have distances D-1 or D, and are nonadjacent. These three vertices give an induced noncomplete path in a w-window starting at D-1. Thus every move has a noncomplete child. This proves f>=2 without using heredity of f, and without bipartiteness. It applies also to subdivided graphs.

We inductively construct H_j with f(H_j)>=j, for 2<=j<=k, using the same period p and degree caps throughout. Each contains the original base cycle as an induced subgraph. To build H_(r+1), use the same complete-cell macro skeleton of the preceding two theorems, but replace the equal-rank cores by the graded list

    H_r, H_r, H_(r-1), H_(r-2), ..., H_2.

There are N=r cells for r>=3. For r=2 use three H_2 cells instead of two, so the fresh macro graph always contains a cycle for the zero-neighbor orientation. Each cell has N sockets, a private old core, and its own pruned equal-depth tree to its own port set; tree depths and port counts may differ between cells. One intercell connector joins each pair of cells through their dedicated sockets. All paths and private cycles are exactly as in the two earlier constructions. No equality of the port counts between cells is used by exterior-root capture; only equal entry length within each individual cell (or the one-unit side offset in the bipartite case) matters. The body of a cell still has a unique entrance socket.

Assign each intercell path interior wholly to one endpoint cell, making a partition of the graph. Intact cells are those containing no deleted vertices. Any two intact cells remain connected by their direct connector. After any d<=r-1 arbitrary deletions, at least one intact cell remains; all intact cells lie in a common component C_d. If d<=r-2, the original rank list has at least d+2 cells of rank >=r-d, namely the two H_r copies and H_(r-1),...,H_(r-d). Since at most d cells are damaged, at least two of these high-rank cells are intact. The same holds for the r=2 special list.

Prove by downward induction on d from r-1 to zero that f(C_d)>=r+1-d for every such deletion set. For d=r-1 an intact cell has an induced base cycle, so the lemma above gives f>=2. Suppose d<r-1. A single deletion in C_d leaves the component containing the new intact cells, which by the induction hypothesis has rank >=r-d; it is a component of C_d minus the deleted vertex because the new intact cells are a subset of the previous intact ones. For a proper BFS root in C_d, one of the at least two intact high-rank bodies omits that root. Its socket is reachable. The earlier capture proof gives a literal child equal to its entire core (uniform unrestricted cap), or equal to its entire core with pendant leaves (mixed bipartite cap), of rank >=r-d. In the subdivided uniform version the exact capture proof at w>=2p applies with the same cell ownership. Every move therefore has maximum child rank >=r-d, yielding f(C_d)>=r+1-d. At d=0 this proves f(H_(r+1))>=r+1. The proof uses only actual recursive children and the proved pendant-extension comparison; no assumption of general induced-subgraph monotonicity.

The critical order improvement is that we pay for two copies of H_r and only one copy of each smaller H_j, rather than r+1 copies of H_r.

## 3. Shifted clocks preserve the entire radix history

A possible obstruction to graded copies is that their ages appear to be from different global rounds. This is resolved exactly by shifting the birth clocks, not by deleting past schedule obligations.

Let H_j have completed local round j-2; H_2 is the birth-zero cycle. To build H_(r+1), whose new round is t=r-1, copy a core H_j and add r-j to every birth timestamp in that copy, including all its stored historical vertices. Keep phase, same-birth zero-neighbor and positive-age-child maps unchanged apart from relabeling vertex identities. All past age differences are unchanged. The shifted core ends at time

    (j-2)+(r-j)=r-2=t-1.

Its local next-round port set is exactly its global time-t port set after the shift. Every scheduled positive-age event since a copied vertex's shifted birth and through t-1 is present: subtracting the shift gives precisely the events already realized in H_j. The first new terminal neighbor at time t realizes the next event when selected. The new macro/path vertices have birth t, so no earlier event is owed for them. The copy's largest age on its next round is at most j-1<=r-1<=R. Thus the exact zero/mixed-radix age-walk lemma applies separately inside each core, providing its current port set of radius <=p-1. No vertex needs a child in another core. Every phase/degree bound is unchanged, and the next amplification may shift the entire resulting graph again. This establishes the full historical invariant by induction.

## 4. Constant-span forest labels

The preceding basic constructions shifted old arbitrary labels upward by m at each amplification, forcing a path length that grew with the rank. This is unnecessary for forest windows. Let M be the least even integer >=m; use the fixed label interval [0,M] throughout.

Take the base even cycle with length n>=max(4,g,2M), a multiple of 2p in the unrestricted case and p in the mixed case (p even). Label cyclically by the walk 0,1,...,M,...,1,0 followed by zero-one excursions, of total length n, identifying the two endpoint zeros. Every edge changes label by one and every cycle m-window is proper and acyclic. Choose initial phase p-1 and advance phases around the cycle; in the mixed case labels are even on A and odd on B.

Keep every inherited label unchanged. Let E be the least multiple of p >=max(4,g,2M). E is O_(m,g)(p), independent of round. All fresh macro vertices have label zero. Every fresh path runs between two zero-labeled macro vertices or from an old port of label d in [0,M] to X of label zero. Use the label walk

    d, d+1, ..., M, M-1, ..., 0

of length 2M-d, then pad to the required path length (at least E). In the unrestricted case use zeros for padding. In the mixed case use zero-one excursions: all endpoint parities match their path lengths by the phase-parity construction, so the remaining length is even. This gives absolute edge label differences <=1 (exactly one in mixed case) and each fresh path spans the whole interval [0,M], including private cycles.

Any new cycle not wholly in an inherited core must traverse a whole fresh path, because every new path interior has degree two at birth. Such a path has length >=g and sees both 0 and M, so the cycle cannot lie in an m-consecutive-layer window. Old cycles are handled inductively. All labels lie in [0,M], both endpoints occur, and every window is a forest. Degeneracy is still at most two by deleting all fresh interiors, then isolated macro vertices, then recursively the old cores. The phases and port metadata do not depend on these arbitrary labels, so the rank argument is unchanged. For the subdivision version double labels and assign midpoint or one above a flat pair; this makes every edge proper and preserves forest windows as before.

## 5. Phase balance cancels the path-length overhead

We claim that for every birth cohort of size n_tau in every H_j, each phase occurs at most 7 n_tau/p times. This is trivial for p=1. The base cycle is exactly balanced since its length is divisible by p.

For p>=2 consider the new cohort in one amplification. All its vertices are either macro vertices (including all X,Z and sockets/tree vertices), or the interiors of fresh paths. Let P be the number of these paths, I their total interior count and V the macro count. Each has length >=p and at least p-1>=p/2 interior vertices, so pP<=2I. Every macro vertex is incident to at least one fresh path and each path has at most two macro endpoints (a loop may count just one); hence V<=2P. The phase sequence on each interior advances or decreases by one modulo p, even for an unused terminal seam. In a path with L-1 interior vertices a fixed phase therefore occurs at most (L-1)/p+1 times. Summing gives at most I/p+P interior vertices of any phase. Even counting all macro vertices in that same phase yields

    phase count <= I/p+P+V <= I/p+3P <= 7I/p <= 7(I+V)/p.

Thus every newly created cohort is balanced. A shifted copy preserves the bound within each cohort. If different shifted cores have vertices of the same birth timestamp, summing their inequalities preserves the bound for the union. Induction proves the claim globally.

Now the crucial one-phase-per-age observation: the positive ages allowed at phase j lie in the half-open interval [W_j,W_(j+1)), where W_(j+1)=B_j W_j (the highest interval may be truncated). These intervals are disjoint for phases with any positive digit, including mixed radix with some B_j=1 (those intervals are empty). Thus in any fixed cohort, whose vertices all have the same age on the next round, at most **one phase** can be selected. Summing the cohort bounds gives

    |ports(H_j)| <= 7 |V(H_j)|/p.

There is no probabilistic selection or independence assumption; this deterministic balance bound holds even at the last admissible round, for arbitrary caps and all histories. It is what prevents the length-O(p) phase paths from costing a factor p per old vertex.

## 6. Exponential recurrence

Put n_j=|V(H_j)| and S_r=sum_{j=2}^r n_j. The old copies in H_(r+1) contain 2n_r+sum_{j=2}^{r-1}n_j <=2S_r vertices (at r=2 use 3n_2<=3S_r). Each copy's port set is of size <=7 n_j/p by Section 5. A pruned binary tree with q leaves at common depth h=ceil(log2 q) can be taken with O(q) macro vertices and edges, independent of h: choose the first q leaves and their prefixes; at remaining depth s there are ceil(q/2^s) prefixes, so the sum over s=0,...,h is <=2q+h+1=O(q). This works also for q=1. All socket paths and pairwise connectors use O(N^2)=O(r^2) paths; tree edges, root links and four terminal/private-cycle paths per port use O(sum ports+N) paths. Every new path has length O_(m,g)(p) by Section 4 and the terminal formulas. Macro vertices are also bounded by twice the path count. Thus for an absolute A depending only on m,g,

    n_(r+1) <= A S_r + A p r^2.

The apparent p factor on ports canceled against the 7/p density, and there is no r factor on the old total. Consequently

    S_(r+1) <= (A+1) S_r + A p r^2,   S_2=O_(m,g)(p).

Choose D>max(A+1,4). Iterating, or using r^2<=4^r and a geometric envelope, gives S_r<=C p D^r for C depending only on m,g: the sum of r^2 D^(-r) is bounded. In particular n_k<=C p D^k. This is exponential order even when p grows with k as log_rho k+O(1). Subdividing adds at most a n_k/2 new vertices. The ordinary rank lower follows by the standard one-unit gap. This proves all statements in Section 1.

## 7. Consequences and evidence

This construction is deterministic, uses no degree-diameter conjecture, random lift, nonbacktracking operator estimate, or global induced-rank heredity. It strengthens the older nested sparse-port templates in width and forest coverage while retaining their exponential-order scale. It also supplies exponential-order witnesses for all static-norm transfer obstructions of the preceding papers. The previous factorial-order basic proofs remain useful as independent simpler amplifiers and for their explicit component-capture formulas. The exact finite-width maxima (particularly sharp fixed-width growth in both caps), and lower/minimal order at the sharp width, remain genuine open frontiers.

[Lean LadderRadix99.lean](../sims/LadderRadix99.lean) frozen b81710b18565e5f8a7c037e4c9681175eaa86028, Lean 4.36.0-rc2: nine kernel reports PASS, only propext, Quot.sound, Classical.choice or no axioms; no sorryAx. Includes the explicit two-survivor theorem for an arbitrary list of damaged indices, mixed age interval disjointness, residue-gap/path-count arithmetic, phase-balance inequality, square geometric bound and general recursive geometric envelope. [Python diagnostic](../sims/ladder_radix_agent99.py) frozen 34533b185bac89026421a112e5c3ddbe12c84026, NetworkX 3.6.1, seed 9902: PASS 32,647 graded damage states, 5,870 age walks, 2,020 retained history events, 42 balanced cohorts, 1,924 ports, 14 actual amplifications, 87,522 vertices, 51 constant-span forest windows, 79 literal BFS captures, two mixed-port cells. Cases include p=1,3,4,8,11,12, cap-two side and both caps >2, shifted lower-rank copies, arbitrary and proper labels. Full graph theorem analytic; diagnostics are not proof premises. Independent review and primary-paper priority comparison remain pending; no original-count change.
