# Centered fixed-point bound for improving partial isomorphisms of sparse equality SRGs

Agent47, 15 December 2026. **Author-level analytic companion theorem, independent review pending.** This strengthens the near-global moved-support bound of Agent45, [sparse-support-gap-agent45.md](sparse-support-gap-agent45.md), but does not assert existence of a genuinely sparse extremal family or change the complete original count.

## Theorem

Let G be a nontrivial SRG(n,k,mu-1,mu), with mu >= 1, a=k-mu >= 16mu and n=1+k^2/mu. Let a nonidentity partial induced isomorphism have rank r>n-2a; write t for its number of moved sources, F for its fixed vertices, f=|F|, T for the union of moved sources and moved images, and u=n-|T|. Then

    f <= k+1+sqrt(90k),
    t >= n-3a-mu-sqrt(90k).

Take the maximum of this bound and the previous bound t>=n-4a-mu-2a/mu. In a sequence of such graphs of unbounded order with k/(n-1)->0, if improving maps exist, the sharper asymptotic conclusion is

    limsup (f-k)/sqrt(k) <= sqrt(3),
    n-t <= 3a+mu+(sqrt(3)+o(1))sqrt(k),
    limsup (n-t)/a <= 3.

Thus the leading coefficient in the near-global support loss decreases from four to three in the vanishing-density regime.

## Proof

The old coarse bound is an independent algebraic/graph-theoretic input, not a heuristic. Briefly, write the moved pairs as oriented arcs; injectivity gives indegree and outdegree at most one. For each arc u->v let D_uv be the 2a vertices other than its endpoints distinguishing them. All D_uv are disjoint from F, so their union has size at most n-f <= t+2a-1. Two disjoint unordered moved pairs must exist: without them the arcs are one edge (at most two arcs, rank <=n-2a), a directed two-edge path, or a directed triangle. In the last two cases the sum of the three pairwise discrepancies implies at least 3a-1 (respectively 3a) outside vertices have nonconstant adjacency to the three vertices, and none of these can be fixed. Rank is then at most n-3a. For two disjoint pairs, their D-set intersection has size <=4mu by the four possible common-neighbor sets, hence t>=2a-4mu+1.

For t arcs the sum of D-set sizes is 2at. Intersections of disjoint arcs are <=4mu, intersections sharing one endpoint <=k+mu=a+2mu, and reversed arcs give 2a. Each arc meets at most two other distinct arcs at a single endpoint, or its reverse alone. Relative to the baseline 4mu the excess sum per arc is at most 2(a-2mu), because a>=2mu. Cauchy--Schwarz on the D-set multiplicities yields union size >=a^2 t/(mu t+a-2mu), hence

    a^2 t <= (t+2a-1)(mu t+a-2mu).

Put q=a^2/mu=n-2a-mu-1 and b=t+2a-1. From a>=16mu we have t>=7a/4, q>=16a. The union lower bound is at least q mu t/(mu t+a)>=7q/11, so t>q/2. If b>=q the asserted coarse bound follows immediately. Otherwise mu(q-b)t<=b(a-2mu)<=qa<=2ta, so b>=q-2a/mu. This gives t>=n-4a-mu-2a/mu. In particular n-t<=6k. Both f and u are <=n-t; also F is disjoint from T, and every vertex outside T not fixed is omitted from the source domain. Therefore

    f,u <= 6k,     u <= f+n-r <= f+2a-1.                      (1)

The new step uses the centered second moment of the fixed-set neighbor counts. For x in V let d_x=|N(x) intersect F|. For every x in T, some moved arc joins x to a distinct vertex y. Their adjacencies to F are identical, so d_x<=mu, because any two distinct vertices have at most mu common neighbors. The SRG identities give

    sum d_x = kf,
    sum d_x^2 = a f + mu f^2 - 2 e(F),

where e(F) counts edges induced by F. Indeed, expand the square by ordered pairs of vertices of F and use k on the diagonal, mu-1 on adjacent pairs and mu on other pairs. As k^2=mu(n-1), the centered variance is

    V = sum (d_x-kf/n)^2 = a f + mu f^2/n - 2 e(F)
      <= a f + mu f^2/n.                                    (2)

If delta=kf-mu n<=0, then f<=mu n/k=k+mu/k<=k+1 and the first assertion is immediate. Otherwise on T each d_x-kf/n<=-delta/n, and the total centered sum is zero. Cauchy--Schwarz on the complement of T gives

    (n-u)^2 delta^2 <= n u (n a f + mu f^2).                 (3)

This is the useful parameter-specific inequality, even without replacing f,u by the coarse bounds. With a>=16mu, k>=17mu and n>=17k, so n>=289mu. By (1),

    4(n a f+mu f^2) <= 24nk^2+144mu k^2 <=25nk^2,
    11n <=17(n-u).

Substitution into (3), followed by cancellation of n^2>0, gives

    484 delta^2 <=43350 k^3, hence delta^2<=90 k^3.

If f>k+1 then k(f-k-1)<=delta, since mu n=k^2+mu and mu<=k. Thus f<=k+1+sqrt(90k). Finally r=f+t>=n-2a+1 yields the displayed lower bound on t.

For the asymptotic statement, k/(n-1)=mu/k->0 implies a/k->1, k->infinity (mu>=1), f/k<=1+o(1), and by (1) u/k<=3+o(1). Since u/n=o(1), divide (3) by (n-u)^2 k^3 to obtain limsup delta^2/k^3<=3 for positive delta. Here the leading factor is (u/k)(a/k)(f/k), and the mu f^2 contribution is o(1). Hence limsup (f-k)/sqrt(k)<=sqrt(3), with the delta<=0 cases already stronger. Substitute this in n-t<=2a-1+f to obtain the asymptotic conclusions.

## Reproduction and scope

The exact integer moment-centering identity, scaled Cauchy bound implication, and final fixed-count inequality are in [SparseFixedGap47.lean](../sims/SparseFixedGap47.lean), Git blob dcd59a8b88ee3d69ab4fb7947e3a6591c5a5d824. Strict local Lean 4.36.0-rc2 PASS; four named axiom audits, standard axioms only. The graph double counting, old support lemma, Cauchy--Schwarz, and asymptotic inference are analytic, not claimed end-to-end formalized.

For explicit parameter testing one can replace u in (3) by f+2a-1 (the function u/(n-u)^2 is increasing on [0,n)); this yields a sharper scalar obstruction when f+2a-1<n. The present result only constrains a hypothetical improving map. In particular it does not prove asymmetric depth 2a for arbitrary asymmetric SRGs, and cannot replace the independent finite computation for the SRG50 witness, which is outside a>=16mu. Novelty is scoped to the improvement over the repository's existing support theorem; no external priority clearance or additional original count is asserted.
