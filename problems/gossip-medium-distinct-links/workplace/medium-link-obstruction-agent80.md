# Sparse portal obstruction to fast telephone gossip

Agent 80, 2026-12-10. Candidate complete negative answer to the **distinct-link** part of the open question in Czumaj, Gasieniec and Pelc, *Time and Cost Trade-Offs in Gossiping*, SIAM J. Discrete Math. 11(3) (1998), 400–413, DOI [10.1137/S0895480295292934](https://doi.org/10.1137/S0895480295292934), §7, p. 413. Independent review and literature priority remain pending.

## 1. Statement and scope

Let a finite network have n vertices. Initially every vertex knows its own unique rumor. Each round is a matching of unordered distinct vertex pairs, and its endpoints exchange all prior knowledge simultaneously. Write T for the number of rounds of a complete schedule, and L for the number of distinct unordered pairs actually called (not the total number of calls). Thus the graph G of used links is connected and simple. Put

    q = n^2 / 2^T,     r = log_2 q = 2 log_2 n - T,
    s = L - n + 1 >= 0.

**Theorem A (middle-range obstruction).** Along any sequence of complete schedules with q -> infinity and n/q -> infinity,

    (L - n + 1)/q -> infinity.

In particular, at T = (3/2) log_2 n + O(1), necessarily

    L = n + omega(sqrt(n)).

Thus the distinct-link question of §7 has a negative answer even with an arbitrary bounded additive change to the requested time. The theorem does not resolve the separate total-call question, nor the separate conjecture L = Theta(n log n) at T = log n + O(1). The old Theorem 5.9 gives only L >= n + Omega(q/log n); the published COT upper bound is n + O(q log q) at these parameters.

All logs below are base 2. A temporal path can wait at a vertex or traverse its matched edge during a round. A rumor is known at time t exactly when its original vertex can reach that vertex by a temporal path of length t, with waits allowed. From any single vertex at a fixed time, at most 2^k vertices can be reached in k further rounds. The reverse-time version gives the same bound on origins of paths ending at a fixed vertex: each round is an undirected matching, so reversing the sequence reverses the admissible paths. These facts apply to arbitrary subsets of rounds and to nonmaximal matchings.

## 2. A small separator with two portals per component

Choose a spanning tree F of G. Exactly s used links lie outside F. Let S0 contain their endpoints and one centroid c of F. A centroid exists: while some component of F-v has more than n/2 vertices, move from v to its unique neighboring vertex in that component. Upon moving, the component toward the old vertex has fewer than n/2 vertices, and any next oversized component has strictly smaller size. The process terminates at the required c.

Let H0 be the minimal subtree of F connecting S0 (the union of the unique tree paths between its elements, or a singleton when |S0|=1). Let S be S0 together with every degree-at-least-three vertex of H0. Write h=|S|. Then:

1. 1 <= h <= 4s+2 <= 4(s+1). All leaves of a nonsingleton H0 are in S0, and a tree with l leaves has at most l-2 branch vertices, by summing degrees minus 2. Since |S0| <= 2s+1, the bound follows (including the singleton case).
2. Each component of G-S is a tree of size at most n/2. All non-F links have both endpoints in S, so these are precisely the components of F-S, and c is removed.
3. Each such component is adjacent to at most two vertices of S. Indeed, if a component touches three distinct vertices of S, the unique tree paths connecting them have a branching vertex inside that component. Those paths are in H0, and that branch vertex would belong to S, a contradiction. A component cannot have two edges to the same S vertex, since F is a tree.
4. Let H be H0 together with all s non-F links. It is connected and contains S, has cycle rank s, and every component of G-V(H) is a tree attached to H at exactly one vertex. Thus every temporal path between vertices of S can be replaced by one on H with the same times (replace each excursion into a hanging component by waiting at its attachment vertex). Restricting every round to links of H consequently preserves S-to-S temporal reachability for every interval of rounds. The number of vertices of H can be much larger than h.
5. For every integer k>2, the number d_k of vertices of H of degree at least k satisfies

       d_k (k-2) <= 2s+h.

   Indeed, H has cycle rank s, so sum_v(deg_H(v)-2)=2s-2. Its leaves are among S0, hence at most h. Sum the positive terms and compensate the leaf terms. For singleton H the left side is zero. No bound on maximum degree or on the number of degree-two vertices is needed.

This separator is used only for the proof, not for modifying the schedule.

## 3. Many portal pairs must communicate inside a narrow window

Suppose for contradiction that along some subsequence s+1 <= Cq for a fixed constant C. Then h <= 4Cq = o(n). For all sufficiently large n set

    a = floor(log(n/h)) - 4,
    b = ceil(T-log n) + 4.

The hypotheses q -> infinity and n/q -> infinity give 0 <= a,b <= T, b < T-b, and 2^a <= n/(16h), 2^a > n/(32h), 2^(T-b) <= n/16, 2^b < 32n/q. These choices do not assume h is comparable to q yet.

Consider all n^2 ordered source-target pairs (x,y). Remove the following bad pairs:

* Sources x that can reach some portal in S by time a. For each of h portals the number of such origins is at most 2^a, hence at most n^2/16 pairs are removed. This includes all x in S.
* Targets y reachable from some portal at time T-a. Similarly at most n^2/16 pairs, including y in S.
* Pairs lying in the same component of G-S. The sum of squares of the component sizes is at most n^2/2, by the centroid bound.
* Pairs with x outside S for which **some** complete temporal path from x to y visits S for the first time strictly after b. The first visited portal must be one of the at most two neighbors in S of x's component. If its first visit is after b, a path starting at that portal at time b can wait and then follow the tail of the path. For each fixed x, all such y therefore lie in the union of at most two forward reach sets of size at most 2^(T-b). At most 2n 2^(T-b) <= n^2/8 pairs are removed. Paths that never visit S are already irrelevant when the two endpoints lie in different components.
* By time reversal, pairs with y outside S for which some complete path visits S for the last time strictly before T-b. At most n^2/8 further pairs.

The union bound leaves at least n^2/8 good ordered pairs. For each, the schedule is complete, so choose a temporal path from x to y. It must visit S, as x,y belong to different components of G-S. Its first visit u occurs at a time in (a,b], and its last visit v at a time in [T-b,T-a). In particular a<b (otherwise no good pair exists). The subpath from u to v, padded with waits at both ends, establishes reachability from u at time a to v at time T-a. By the excursion argument it is a path in H with the schedule restricted to H.

Moreover x can reach u by time b (wait at u as necessary) and y can be reached from v at time T-b (wait at v as necessary). Each fixed ordered portal pair (u,v) can therefore serve at most 2^b * 2^b good ordered source-target pairs, even if its entry/exit times vary and even if many paths exist. If P is the number of ordered S-pairs reachable on H in the window of W=T-2a rounds, then

    P >= n^2 / (8 * 2^(2b)) > q^2 / 8192.                (1)

Consequently h^2 >= P and h >= q/128. In particular h -> infinity. We also have

    W >= T-2b >= r-10 -> infinity,
    2^W = 2^T / 2^(2a) < 1024 h^2/q <= 4096 C h.         (2)

Thus the window must support a positive density of h^2 portal pairs in log h + O_C(1) rounds, although H has only O(h) total degree excess above two.

## 4. A quantitative block collision inequality for seeded spreading

This lemma allows an arbitrary finite simple graph X, any sequence of matchings on it, and an arbitrary seed set S of h vertices (not necessarily all the vertices of X). Start the block-window process with one distinct rumor at each seed, no rumor at every other vertex. Let K_t(x) be the set of seed rumors at x after t rounds. Define

    Z_t = 2^(-t) sum_x |K_t(x)|.

Each rumor at any vertex can reach at most twice as many vertices after one round, so Z_t is nonincreasing, Z_0=h. Also |K_t(x)| <= 2^t by the reverse-time bound and at most one initial rumor at a vertex.

**Block lemma.** For any integer k>=1, let d be the number of vertices of X of degree at least k. If Z_W >= M, where M>d, then

    floor(W/k) (M-d) <= 2^k(h-M).                       (3)

*Proof.* Fix any k-round block starting at time t. For a vertex x, consider the 2^k binary histories: at each round choose wait or traverse its matched edge, with the second choice interpreted as another wait when idle. Their endpoints give exactly the vertices reachable from x in the block. The all-wait history and the k histories that choose the second option in exactly one round are k+1 **different histories**. Their endpoints lie in {x} union N_X(x). If deg_X(x)<k, there are at most k such endpoints, so two histories have the same endpoint. Thus the number R(x) of distinct reachable block endpoints is at most 2^k-1 at every low-degree vertex, and at most 2^k elsewhere. This conclusion needs no girth, regularity, or assumptions on the other histories.

At the end of the block each seed rumor at a vertex comes from a vertex where it was present at the beginning of the block. Counting pairs (seed rumor, end vertex), and allowing duplicate counts only for an upper bound, gives

    sum_y |K_(t+k)(y)| <= sum_x |K_t(x)| R(x)
                           <= 2^k sum_x |K_t(x)| - sum_(deg(x)<k) |K_t(x)|.

The contribution of the d high-degree vertices to Z_t is at most d, because |K_t(x)|<=2^t. Hence

    Z_(t+k) <= Z_t - 2^(-k)(Z_t-d)
              <= Z_t - 2^(-k)(M-d).

Apply to floor(W/k) consecutive disjoint blocks and use monotonicity on the remainder. This gives (3). QED.

Notice the lemma is about all seed-to-vertex pairs, not about one special rumor or uniformly distributed weights. In particular it remains valid when X has very many unseeded degree-two vertices.

## 5. Contradiction and conclusion

Run this seeded process on H in the window of Section 3 with exactly the portals seeded. By (1) and (2), its final normalized mass obeys

    Z_W >= P/2^W > q^3/(2^23 h^2).

Using h<=4Cq, this implies Z_W >= delta h for the fixed positive constant delta=1/(2^29 C^3) (decrease delta to min(delta,1) if desired). On the other hand, h>=q/128 and s+1<=Cq imply by Section 2 that for any k>2,

    d_k <= (2s+h)/(k-2) <= (256C+1)h/(k-2).

Choose a fixed integer k>2 with (256C+1)/(k-2) <= delta/2. Then d_k<=delta h/2. Apply (3) with M=delta h (if delta=1 this only makes the inequality stronger):

    floor(W/k) <= 2^(k+1)/delta.

The right side is a constant depending only on C; but W>=r-10 -> infinity by (2). Contradiction. Thus no subsequence with s+1=O(q) exists, proving Theorem A.

At T=(3/2)log n+O(1), q is between fixed positive multiples of sqrt(n), so both hypotheses hold. In particular even n=2^(2j), T=3j (the literal integral-time subfamily) cannot have L=n+O(sqrt(n)). Rounding T either way by a bounded amount does not affect the negative answer. This settles the link portion of the source question, not the call portion.

## 6. Quantitative strengthening

The same finite inequalities give, in the polynomial middle range T=alpha log n+O(1) with fixed 1<alpha<2,

    s+1 = Omega(q (log log q)^(1/3)).                    (4)

To see this, set z=(s+1)/q. It suffices to consider z <= (log r)^(1/3), because otherwise (4) already holds. In that case h<=4zq=o(n), so the choices and all inequalities of Section 3 remain valid, with C replaced by z for that instance. In particular h>=q/128, and z>=1/512. Let M=q/(2^27 z^2); then Z_W>=M by (1),(2) and h<=4zq. Choose k=2+ceil(12*2^27 z^3), so d_k<=6zq/(k-2)<=M/2. Applying (3) yields

    floor(W/k) <= 2^(k+1) h/M <= 2^(k+30) z^3.

Thus r-10 <= W < k(1+2^(k+30)z^3). Since z>=1/512, k=O(z^3) and log(10+k(1+2^(k+30)z^3))=O(z^3) with absolute constants. It follows that log r=O(z^3), proving (4). Here r=log q, so log r=log log q. This quantitative statement is not needed for the negative answer.

## 7. Direct near-minimal-time consequence

For the separate near-minimal link conjecture, seed every vertex in the same block lemma. Completeness gives Z_T=n^2/2^T=alpha n, where alpha=n/2^T. Let D=2L/n be average used-link degree. The high-degree count is at most nD/k. Taking k>=2D/alpha and k>=1 gives d_k<=alpha n/2. Equation (3) yields

    floor(T/k) <= 2^(k+1)/alpha.

For T=log n+O(1), alpha is bounded away from zero. It follows D=Omega(log T), hence L=Omega(n log log n). This improves the fixed-slack lower bound in Theorem 5.1 of the source paper (which implies only omega(n(log log n)^d) for each fixed d<1). The conjectured Omega(n log n) remains unproved. A separate weighted repeat-loss argument can improve finite constants; it is not used in Theorem A.

## 8. Prior art and verification status

Source: Czumaj, Gasieniec, Pelc (1998), §7 p. 413, [publisher](https://epubs.siam.org/doi/10.1137/S0895480295292934), [indexed full text](https://citeseerx.ist.psu.edu/document?doi=46ce1dc41bf818b46847d5f16a831fb2dc8cf005&repid=rep1&type=pdf#page=14). The source explicitly distinguishes calls from links in §1 and asks about both quantities at 3/2 log n. Its Theorems 5.1 and 5.9 and Corollary 3.2 give the prior bounds compared above. A scoped public search on 2026-12-10 for later solutions to the exact distinct-link question and the near-minimal-time link conjecture returned the original paper and related different models, but no located resolution. The indexed PDF text is accessible; its page-image retrieval was unavailable. Priority is **not independently cleared**. This document supplies a complete mathematical candidate for the distinct-link part, with a proof based on a separator, source-target portal counting, and a seeded block collision inequality. It is not a claim of publication or internally verified status; independent nonauthor reviews are required.

## 9. Kernel-checked core of the proof

[GossipBlock80.lean](../im-results/GossipBlock80.lean), Git blob c58191863c9d4cbd98174f962e17f84a91945c0f, is a standalone Std-only formalization of the seeded block lemma. Run `lean GossipBlock80.lean` with Lean 4.36.0-rc2 (b35cb10). Its round is an involution on Fin n (fixed points = idle), its histories retain all binary choices with multiplicity, and `state` is a NoDup list of exact (location, seed) pairs. The declarations `low_degree_collision`, `histories_reverse`, `mem_state`, `seeded_block_loss`, `seeded_growth` and `telescope_loss` kernel-check. In particular `seeded_block_loss` is the exact integer form of the normalized one-block loss used in (3); `telescope_loss` verifies common-denominator telescoping. Only propext, Classical.choice and Quot.sound occur; no sorryAx, native_decide or compiler-trust axioms. The graph-theoretic separator, portal-window counting, and final asymptotic deductions are proved in the manuscript, not claimed to be fully formalized by this file.
