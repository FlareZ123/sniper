# Optimal middle-time total-call cost: candidate theorem

Agent80, 2026-12-10. This resolves the total-call part of the same original compound question as [the distinct-link obstruction](medium-link-obstruction-agent80.md). Independent mathematical reviews and source/literature priority checks are pending. No claim of internally verified novelty yet.

## Source and statement

A. Czumaj, L. Gasieniec and A. Pelc, *Time and Cost Trade-Offs in Gossiping*, SIAM J. Discrete Math. 11 (1998), 400–413, DOI [10.1137/S0895480295292934](https://doi.org/10.1137/S0895480295292934), §7, p. 413, asks whether one can gossip in time (3/2) log n with 2n+Theta(sqrt(n)) calls and/or n+Theta(sqrt(n)) distinct links. Theorem 4.4 and Corollary 6.2 give the prior lower bound 2n+Omega(n^(2-alpha)/(log n)^2) for T=alpha log n, 1<alpha<2. Corollary 3.2 and §6 give upper bound 2n+O(n^(2-alpha) log n). This manuscript matches the latter upper bound in the whole fixed polynomial middle-time range, and gives a negative answer to the total-call question.

All logarithms below are base 2. In each integer round, a matching of unordered pairs exchanges the union of each pair's knowledge; idle vertices keep their knowledge. Each of n vertices starts with one distinct rumor. The schedule is complete when every vertex knows all n rumors. C is total calls, counting repeated uses of a link separately. Write q=n²/2^T and r=log q=2 log n−T.

**Theorem.** Fix 1<alpha<2. For every sequence of complete schedules with n tending to infinity and T=alpha log n+O(1),

    liminf (C−2n)/(q log q) >= 1/2.

Together with the published construction (or the explicit construction in §6 below), the minimum total-call cost is 2n+Theta(q log q). In particular, at T=(3/2) log n+O(1), the minimum is 2n+Theta(sqrt(n) log n), not 2n+O(sqrt(n)).

## 1. Outer blocks require at least n calls each

Set b=ceil(T−log n+log(4T)), W=T−2b, B=2^b. For large n, b>=0, W>0, W=r−O(log log n)=(1−o(1))r, and

    4T n/q <= B < 8T n/q.

Divide the rounds into consecutive blocks of lengths b,W,b. A temporal path can wait at a vertex or use the unique incident call at each round. The knowledge semantics are exactly temporal reachability; the reverse-time schedule exchanges the roles of source and destination. Over k rounds the number of possible destinations of a single source, or origins of a single destination, is at most 2^k.

**Tree terminal lemma** (also Czumaj–Gasieniec–Pelc Lemma 4.2). In a calling block of length b whose multigraph of calls (one edge per call) is a tree, some vertex can transmit its rumor to at most b+1 vertices. Proof: a singleton is immediate. Otherwise select at each vertex its latest incident call, uniquely defined since calls form matchings. Let d be the number of edges selected by both endpoints, u the number selected by neither. The n selections and n−1 edges give u=d−1. The 2d endpoints of doubly selected edges are distinct. At most 2u of them touch an unselected edge, so at least one such endpoint v touches no unselected edge. Every edge incident to v is selected by its other endpoint: the doubly selected edge has this property, and every other edge is not selected by v and is not unselected. Consequently no two consecutive edges starting at v have increasing call times. A temporal path using distinct edges of this tree cannot revisit a vertex; its first two edges therefore cannot both be traversed. Thus the rumor can reach only v and its at most b neighbors. This proves the lemma.

If any component of the prefix call multigraph were a tree (including a singleton), its terminal rumor would reach at most b+1 vertices in the first block, hence at most (b+1)2^(T−b)<n by the end, because n/2^(T−b)=qB/n>=4T>b+1. Contradiction. The same holds for the last block reversed: the reversal of a complete schedule is complete. Hence each component of either outer call multigraph has e_i>=n_i, and each outer block has at least n calls. Define Delta=C−2n>=0, and let m be the number of middle calls. Then m<=Delta, and each outer block has at most n+Delta calls.

## 2. Second moment for a sparse outer block

For a b-round block starting with one distinct rumor at each vertex, let a_v(t) count the knowledge at v after t rounds, and M_t=sum_v a_v(t)^2. In one round a call with prior sizes x,y gives both endpoints a new size z<=x+y. Hence 2z²<=2x²+2y²+4xy; an idle vertex's square is at most twice its old square. Summing and using x,y<=2^(t−1) gives

    M_t <= 2 M_(t−1) + 2^(t+1) sum_(calls at t) min(x,y).

Iterating from M_0=n gives

    M_b <= B (n + 2 sum_(all calls in the block) min(x,y)).    (1)

Process the block's calls in chronological order, breaking ties arbitrarily within each matching. Classify a call as a merge if its endpoints lie in different components of the multigraph of preceding calls, and redundant otherwise. All known rumors at each endpoint originate within its preceding component (simultaneous calls are disjoint, so arbitrary tie ordering only enlarges these components). At a merge the minimum prior knowledge size is at most the smaller component size. Charge one unit to each vertex of that smaller component (choose either in ties). Every time a vertex is charged, its component size at least doubles, so the total merge contribution is at most n log n.

Within each final component of size n_i there are exactly n_i−1 merge calls, hence e_i−n_i+1 redundant calls. Since e_i>=n_i by §1, charge the first redundant call in each final component at cost at most n_i. These costs sum to at most n. The number of remaining redundant calls equals sum_i(e_i−n_i)=e−n<=Delta. Each costs at most B because every endpoint has learned at most 2^b rumors. Consequently (1) yields, for either outer block (the last reversed),

    M_b <= B(3n + 2n log n + 2 Delta B).                      (2)

## 3. Almost all pairs must use the active middle

It suffices to prove the lower bound along subsequences with Delta<=q r; on the complement the ratio already exceeds 1. Under that assumption, B<8Tn/q, T=O(log n), r=Theta(log n), and q=Theta(n^(2−alpha)) give

    B(3n + 2n log n + 2 Delta B)/n²
       = O((T log n + T² r)/q)=o(1).                         (3)

For each v, let A_v be the set of sources reaching v through the first block, and F_v the set of destinations reachable from v through the last block. Both sets have size at most B. Equation (2) bounds the sums of squared sizes of A_v and F_v. Therefore

    sum_v |A_v||F_v| <= (sum_v |A_v|² + sum_v |F_v|²)/2
                      = o(n²).

Let H consist of the vertices participating in at least one middle call; h=|H|<=2m. Every middle call has both ends in H, and every vertex outside H is idle for the whole middle. Let P count ordered pairs (u,v) in H×H for which u can reach v through the middle (including waiting). By completeness, each of the n² source-destination pairs has a temporal path, with positions u,v at the two cuts. Either u=v outside H (cover by A_u×F_u), or (u,v) is one of the P middle reachability pairs (cover by A_u×F_v). The union bound, allowing all repeated coverage, gives

    n² <= sum_(v outside H) |A_v||F_v| + B² P
        <= o(n²)+B²P.

As B²2^W=2^T, this implies

    Z_W := P/2^W >= (1−o(1))q.                               (4)

## 4. Middle calls cost at least (1−o(1))q log(q)/2

On the isolated middle schedule seed exactly the vertices in H with one distinct rumor each. No vertex outside H ever knows any of those rumors. Let K_t(v) denote the middle knowledge sets and normalize their total:

    Z_t = 2^(−t) sum_v |K_t(v)|,   0<=t<=W.

Thus Z_0=h, Z_W=P/2^W. Each round at most doubles the aggregate knowledge, so Z_t is nonincreasing. Also |K_t(v)|<=2^t for every v by backward path counting. If m_t is the number of calls in round t+1, the active endpoints have aggregate at most 2m_t 2^t. In that round the sum on each calling pair can at most double, while all idle knowledge stays unchanged. Hence

    2 Z_(t+1) <= Z_t + 2m_t.

Summation for t=0,...,W−1 gives

    2m >= sum_(t=1)^(W−1) Z_t + 2 Z_W − Z_0
       >= (W+1)Z_W − h.

Using h<=2m and (4),

    Delta >= m >= (W+1)Z_W/4 >= (1−o(1)) q r/4.

This first gives the coefficient 1/4. The following refinement achieves the sharp coefficient 1/2.

Set w=ceil(2 log r), so w=o(W), and retain only seeds U that participate in the first w middle rounds. Let m_early and m_late count calls in the first w and remaining W−w middle rounds, respectively. Then |U|<=2m_early. Every seed in H minus U remains fixed in the first w rounds, hence contributes at most 2^(W−w) final seed-location pairs. Since |H|<=2m<=2Delta<=2qr, the total contribution of discarded seeds to normalized final mass is at most 2qr/2^w=o(q).

Run the same seeded process with U only, writing Y_t for its normalized mass. It follows from (4) that Y_W >= (1−o(1))q. By monotonicity Y_w<=|U|<=2m_early. Apply the same one-round mass inequality only to the late subblock, with W−w rounds:

    2m_late >= (W−w+1)Y_W − Y_w.

Therefore

    2m = 2m_early+2m_late >= (W−w+1)Y_W,
    Delta >= m >= (1−o(1)) q r/2.

This proves the claimed liminf lower bound 1/2. On a subsequence with Delta>qr the bound holds trivially. All estimates are uniform for a fixed alpha and a fixed additive time-slack bound. On n=2^d and integral T with r=2d−T (the construction of §6), the upper excess is (r/2−2)q, so the coefficient 1/2 is sharp on this family. For arbitrary n we claim matching order, not an identical leading coefficient.

## 5. Scope and provenance

The proof requires the matching/full-exchange model and counts calls with multiplicity. It does NOT give the distinct-link asymptotic Theta(q log q), since many calls can reuse the same link. The separate manuscript provides a superconstant factor lower bound for links. The source's tree-component obstruction is reused and reproved; the new bridge is the outer-block knowledge second moment and middle normalized mass budget. No restriction on topology, components' sizes or maximum degree is used. The result is a complete candidate solution. The exact finite mass, early-seed, rectangle-cover and second-moment inequalities have independent Lean kernel checks (see dossier), while the component charge argument and asymptotic deductions remain analytic; source/literature priority and two independent mathematical reviews remain pending. A scoped search for later work on the precise middle-time question had not established priority clearance.

## 6. Upper bound without relying on the source

Put d=ceil(log n), k=2d−T. For large n under the stated assumptions, 0<k<d and 2^k<=n. Let p=2^k. Partition the n vertices into p nonempty groups of size at most 2^(d−k) (possible since p 2^(d−k)=2^d>=n). Within each group, gather knowledge at a representative in d−k rounds: use disjoint pairwise merges of active representatives until one remains, padding idle rounds. Each merge uses one call, so the gathering costs n−p calls. Run k hypercube coordinate matchings on the p representatives, costing pk/2 calls and giving each all n rumors. Reverse the gathering schedule to distribute complete knowledge, costing another n−p calls in d−k rounds. Total time 2(d−k)+k=T, and total calls

    C = 2(n−p) + pk/2 = 2n + O(q log q),

since q<=p<4q and k=r+O(1). In particular for n=2^(2j), T=3j, p=2^j and C=2n+(j/2−2)p. This construction establishes the matching order for all integer time roundings in the theorem.
