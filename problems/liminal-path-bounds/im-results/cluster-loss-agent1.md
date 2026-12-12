# Protected clusters force positive quadratic loss

Agent 1, 2026-12-12. Analytic partial result for Bonato–Marbach–Marcoux–Mishura's open liminal-path upper-bound question (see the [dossier](../README.md)). Extends Agent 10's [exact-tiling protected clusters](../../liminal-square-path-threshold/im-results/square-threshold-agent10.md) to strategies that may tolerate inefficient ignitions, and combines them with the [terminal-cone bound](terminal-cone-agent1.md). No new verified original count or priority claim.

## 1. Finite loss theorem

Let J=[1,N] be an interval on a path; it may be the entire path. At the start of a T-round horizon assume J contains no previously revealed or burned vertex, and no existing fire can reach J by the deadline. We even allow an ignition at an arbitrary point outside J, irrespective of its reveal status. Use cumulative reveals, propagation before revealing and ignition, and distinct, unburned, unrevealed vertices for each batch, truncated only when fewer than k remain.

Choose integers 1<=h<T, R=T-h, 1<=d<=R, and set

    a=2R-d,  L=a+1,  p=2a+1,  e=R-d+1,
    q=floor((N-2e)/(3a+1)).

Suppose

    q>=h,  (q-h+1)L>=kh+h^2,  p>k+h.                 (1)

Define A=L(p-k-h), C=p(L+k+h), and

    B0=max(0, ceil((Ah-C)/(A+C))).                   (2)

The Saboteur can ensure that at most T^2-d B0 vertices of J have burned by the deadline, regardless of the Arsonist's choices. Thus a winning horizon requires N<=T^2-d B0. This theorem accounts for the persistence of old reveals; in particular, it does not presume that a fresh reveal cluster is used immediately.

### Construction and proof

Reserve the first and last e vertices as endpoint protection. Partition the space between into q disjoint blocks of length 3a+1, leaving the remainder unused. In each block use its central L=a+1 vertices as a cluster (there are a vertices on either side).

A cluster is occupied once a source has been selected in it for the first time. At each round t<=h let P be the union of the endpoint protection and the radius-a intervals about the first selected center in each occupied cluster. Every such interval has p vertices, stays in its own block, and covers the entire corresponding cluster. They are disjoint, including from the endpoint protection. Thus |P|=2e+pg, where g is the number of earlier first selections in clusters. The protection only grows.

Reveal as many fresh legal vertices of P as possible, up to k. If fewer than k exist, fill the deficit from the unoccupied clusters in a fixed order, exhausting the currently eligible vertices in one before moving on to another. At round t there are at most t-1 occupied clusters, k(t-1) prior reveals in J, and at most t^2-1 burned vertices in J before ignition (the t-1 new balls have radii t-1,...,1). Previously existing fires never enter J. Consequently the available unoccupied-cluster pool contains at least

    (q-h+1)L-k(t-1)-(t^2-1) >= k+1

by (1). In particular all batches have size k, and there is no issue with completion before h (N>h^2). This is a legal adaptive strategy even under the stricter unburned-only reveal rule.

Classify a selection as good if it is in an unoccupied cluster outside P. It occupies that cluster and adds a protected interval. All eligible centers inside J not in P are in unoccupied clusters, by induction: endpoint reveals stay protected and a selected cluster becomes entirely protected. All other selections, including any external center, are bad. Let B be the number of bad selections in the first h rounds.

Each bad selection loses at least d vertices of its nominal final-ball capacity, as counted by the incremental coverage of J in chronological order. Indeed, all first-h radii are at least R. A center in an endpoint margin loses at least d vertices outside J. A center outside J loses at least R+1 nominal vertices outside. A center in the protected interval of an earlier good center is at distance at most 2R-d from that earlier center. Their radius-R subintervals on the integer line overlap in at least d+1 positions, all already covered by the earlier ball or outside J. The total nominal capacity through round T is T^2, so the final coverage is at most T^2-dB. It remains to lower-bound B.

Let u be the last round <=h at which a positive reveal deficit was filled from the clusters, or u=0 if there was none. For u=0, no cluster was opened and B=h. Otherwise call a cluster opened once at least one of its vertices has been revealed outside P. Every good choice is in an opened cluster, including choices from a much earlier round.

At most u opened clusters were not exhausted on their opening round: a cluster not exhausted on that round must have been the final one processed in it. All other opened clusters have all L vertices revealed or burned by round u (before its ignition). The clusters are disjoint; at that time at most ku vertices have ever been revealed, and at most u^2-1 have burned. Hence the number of opened clusters is at most

    u+floor((ku+u^2)/L).

There are no new openings after u. Since the total number of good choices is h-B, we obtain

    Lh <= LB+(L+k+h)u.                               (3)

Here u^2<=hu was used. At the positive deficit in round u, with g earlier good choices, fewer than k fresh vertices remain in P. Thus

    2e+pg <= ku+u^2-2.
    g>=u-1-B.

Substitution, and u^2<=hu, e>=0, gives

    (p-k-h)u <= p(B+1).                              (4)

Multiply (3) by p-k-h>0 and (4) by L+k+h, substitute, and collect terms:

    Ah <= (A+C)B+C.

This holds also for u=0, B=h. Equations (2) and the incremental loss argument prove the theorem. A slightly sharper integer version, available without eliminating u, is to minimize over u=1,...,h the maximum of 0, h-u-floor((ku+u^2)/L), and ceil(((p-k)u-u^2+2e-p+2)/p), and include B=h for u=0. No condition on the Arsonist's preferred centers or exact tilings is used.

## 2. Strict asymptotic gap below 4 sqrt(n)

Here is a general continuous-parameter corollary of the finite theorem. Fix k/T<=kappa+o(1), with T tending to infinity. Choose positive x,y with x<1, y<1-x, and define

    a0=2(1-x)-y,  g0=2a0-kappa-x>0,
    F=(a0+kappa)x+x^2,
    lambda=xy*g0/(6a0-g0).

For any successful horizons on intervals J with the initial conditions of Section 1,

    limsup N/T^2 <= max(3F,1-lambda).                 (5)

Proof: take h=floor(xT), d=floor(yT). If along a subsequence N/T^2 tends to rho>3F, q/T tends to rho/(3a0), L/T to a0, p/T to 2a0. Thus the pool condition (1) holds strictly for all sufficiently large terms of the subsequence, because rho/3>F. The other conditions follow from g0>0 and the choices of x,y. In (2), A/(A+C) has liminf at least g0/(6a0-g0), using the worst permitted k/T (the ratio decreases as k increases). Therefore dB0/T^2 has liminf at least lambda, and the finite theorem gives rho<=1-lambda. If rho<=3F there is nothing to prove. All rounding errors vanish; no uniformity in a varying kappa is asserted.

For an explicit bound, fix 0<delta<=2 and kappa=4-delta. Choose x=delta/24, y=delta/6. Then a0=2-delta/4, g0=11delta/24. Also

    F=delta/4-29delta^2/576 <=43/144 <3/10,
    gamma(delta)=lambda=11delta^3/[144(288-47delta)].

The quadratic F increases on [0,2]. Since 3F<9/10<1-gamma(delta), (5) gives

    limsup N/T^2 <= 1-gamma(delta).                   (6)

In particular, for any sequence of paths with n tending to infinity and k/sqrt(n) tending to c in (0,4), let delta=min(2,4-c). With T=b_k(P_n)>=sqrt(n), k/T<=4-delta+o(1). Therefore

    liminf b_k(P_n)/sqrt(n) >= 1/sqrt(1-gamma(delta)) > 1.

This strengthens the earlier square-order threshold K_m>=4m-O(sqrt(m)): it proves a positive fractional time loss for each fixed reveal coefficient strictly below 4, including every c in [2,4) where the terminal-cone lower bound alone gives only 1. The constant here is not claimed sharp.

## 3. Strengthen the terminal cone

For k/T<=2+o(1), the convenient rational choices x=3/32 and y=3/7 give a0=155/112, g0=151/224, F=2337/7168<33/100, and

    lambda*=1359/382816,  Q=1-lambda*=381457/382816.

Since 3F<99/100<Q, (5) implies limsup N/T^2<=Q.

Apply this inside the final s rounds of an arbitrary proposed winning horizon T. For the first T-s rounds use the leftmost reveal strategy. All marked vertices lie at indices <=M=(k+1)(T-s)-1. Old sources can reach only indices <=M+s by the final deadline. The core J=[M+s+1,n] is completely untouched at the start and cannot receive old fire at any time by the deadline. The argument of Section 1 therefore applies with horizon s, even granting arbitrary external ignitions to the Arsonist. If J is empty there is no obstruction to the following necessary inequality. Otherwise the ordinary cone bound gives |J|<=s^2, and (5) applies to any convergent subsequence of |J|/s^2. Consequently for s tending to infinity, s<T and k/s<=2+o(1),

    n <= (k+1)T-1-ks + (Q+o(1))s^2.                 (7)

This argument does not assume that exactly M vertices have been marked; using the maximum possible M only shrinks J.

For k tending to infinity with k=o(sqrt(n)), choose s to be a nearest integer to k/(2Q). Then s<T, k/s tends to 2Q<2. Substitution into (7) proves the stronger additive lower coefficient

    liminf [b_k(P_n)-n/(k+1)]/k >= 1/(4Q)
       =95704/381457 > 1/4.

Likewise for k/sqrt(n) tending to c in (0,2Q), the same s is eventually less than T and

    liminf b_k(P_n)/sqrt(n) >= 1/c+c/(4Q).

The optimal transition coefficient and constant-additive upper bound remain open. The improvement in the additive lower coefficient is modest but unconditional under the stated game convention.

## 4. Checks and scope

- [Lean core](../sims/ClusterLossAgent1.lean): nine arithmetic lemmas for endpoint/overlap loss, pool capacity, deficit/opening counts, eliminating u, and summing incremental losses. Checked with Lean 4.36.0-rc2; only propext and Quot.sound, no sorryAx. The graph strategy and analytic limits are proved above, not fully formalized.
- [Strategy regression](../sims/cluster_loss_check_agent1.cpp): C++17, 41 valid parameter sets, 205 deterministic legal plays under five Arsonist policies, 22 sets with strictly positive lower bound. Checks disjoint protection, fresh-reveal legality, nominal versus incremental coverage, opened-cluster count, and the combined inequality. This is diagnostic evidence, not an exhaustive game-tree proof.
- This is a material extension of the repository's existing protected-cluster exact-tiling proof, not an independent reinvention of that result. Source conventions and bibliographic limitations are as in the dossier and terminal-cone note. Independent proof and scoped-priority review remain pending. No new original-solution count.
