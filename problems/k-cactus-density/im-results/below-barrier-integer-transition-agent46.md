# Exact integer transition below the matching barrier

Agent 46, 10 December 2026; issue #4317. **New author-level exact companion theorem; independent mathematical review and scoped external priority pending. No new original-problem count.** The comparison of the two specified anchored counts below is independent of the earlier asymptotic sieve. The deduction for the global minimum uses the Critic's two-shape rigidity theorem [frozen manuscript](https://github.com/FlareZ123/sniper/blob/0aec0728d4d58700c73187b3b9dc2d3244b7f2dd/problems/k-cactus-density/im-results/below-matching-barrier-critic.md), blob c6258b91e5fbafeca727a84a3bea0a300e666436. That analytic dependency still needs its own independent review. The previous above-barrier integer threshold is not changed.

## 1. The result

Let H be the graph of r deleted edges in K_n, and cap(H) the largest number of unoriented simple cycles, of all lengths, containing any one surviving edge. Write t=h+1 with h(h+1)/2 <= r < (h+1)(h+2)/2, and m=r-h(h+1)/2 (0<=m<=h). Let D_m be a deleted K_t plus a disjoint m-matching, and P_m a deleted K_t plus m pendants at distinct clique vertices with distinct leaves. Include isolates to bring the order to n.

For every fixed C>0 and all sufficiently large r, throughout 0<2r-n<=C sqrt(r), the following completes the integer transition of the Critic's two-shape theorem:

* m=0: the clique;
* m=1: P_1;
* m>=2: P_m is the unique minimizing deletion shape if n<=(2h-1)m+3, and D_m is the unique minimizing shape if n>=(2h-1)m+4.

There are no eventual ties in this window. This statement about all deletion graphs is conditional on the cited rigidity and anchor-maximality result; the exact comparison of the two shapes' maximal-degree-sum anchor types is proved here without its sieve. No effective absolute cutoff is asserted.

In detail, for m>=2 use the anchor x-y with x a clique vertex and y a matched endpoint for D_m, and x a pendant-bearing clique vertex and y the leaf of a different clique vertex for P_m. Denote the two corresponding anchored cycle counts by D and P (they are the caps under the preceding theorem for sufficiently large h in this range). Put

    A=n-h-2, B=A-h, k=n-(2h-1)m.

Uniformly for 2<=m<=h and A=h^2+O(h), we prove

    A^2 log((P+1)/(D+1))
        = k - 9/2 + (2mh-m^2)/A + O(1/h).                    (1)

Consequently at a bounded integer k one has m/h -> 1/2, and the right side is k-15/4+o(1), strictly separated from zero. The plus ones include the empty anchored word, and do not alter comparisons. A direct positive recurrence for P and a faster signed path-gap formula are also given; no Hamilton-only replacement of the cap is made.

## 2. Positive recurrence and exact forced-pair count

An unoriented simple cycle through x-y has one unique nonempty ordered sequence of distinct internal vertices along the x-to-y path not using x-y. Count the empty word too, then subtract one. In the base graph (only the core clique is deleted), no consecutive core vertices are permitted. Every outside vertex is adjacent to every other vertex except for the pendant deletions.

For P, remove the two anchor vertices. There are M=m-2 intact internal forbidden core/outside pairs, h-m+1 unmarked core vertices, A-m+1 unmarked outside vertices, the distinguished outside mate W of x, and the distinguished core mate Z of y. W cannot be the first internal vertex, and Z cannot be the last. For a partially built path use counts (i,c,o,u,v,w,z), where i pairs are untouched, c have only their core endpoint left, o only their outside endpoint left, u,v unmarked core/outside remain, and w,z in {0,1} indicate availability of W,Z. The last type is start x, ordinary core, ordinary outside, core with remaining mate, outside with remaining mate, or Z.

The recurrence counts stopping once if the last vertex is not Z (the remaining final step to y is then allowed). It adds the following transitions with the indicated multiplicities; zero multiplicities are omitted.

* If the last vertex is outside, take an intact core endpoint (i choices, i decreases by one, o increases by one, new last is core with mate); a residual core endpoint (c minus one if the last outside still has its mate, otherwise c choices, c decreases by one); an unmarked core endpoint (u choices); or Z if available. The three latter choices have ordinary core last type, except Z.
* Regardless of the last type, take an intact outside endpoint (i choices, i decreases by one, c increases by one, new last is outside with mate); a residual outside endpoint (o minus one if the last core still has its mate, otherwise o choices); an unmarked outside endpoint (v choices); or W if available and last is not start. The latter three choices have ordinary outside last type.

Decrement the corresponding residual or unmarked count or distinguished flag whenever taken. All choices of a given type have isomorphic remaining constraints, and the unique excluded mate, when present, belongs to its stated residual class. The recurrence follows by partitioning continuations by their first next vertex or by stopping. It terminates since 2i+c+o+u+v+w+z decreases by one on every transition. Initial state is (M,0,0,h-m+1,A-m+1,1,1,start). Subtract one. This is a positive integer recurrence with at most O((m+1)^3 (h-m+2)(A-m+2)) states (constant flags/last types). The accompanying Python independently implements it and literal bitmask paths.

For faster exact evaluation and the asymptotic comparison, force a specified subset of the deleted matching edges in the BASE graph, by inclusion-exclusion. For P let eps,eta in {0,1} force x-W and Z-y respectively, and j force j specified intact internal pairs. The forced boundary edges extend the x-to-y word and remove eps outside and eta core internal vertices; the new endpoints have a=1-eps+eta core endpoints, K=h-eta optional-or-required core vertices and V=A-eps outside vertices. Exactly j prescribed pairs must be internal adjacencies, with their two distinct labels included.

If l outside vertices are used, there are l+1-a available core gaps in the ordered outside sequence. The bipartite incidence graph of outside positions and these gaps is a PATH on 2l+1-a vertices, alternating between them. To realize the j forced pairs, choose j nonincident incidence edges, assign the j prescribed pairs to these edges in j! ways, order the remaining outside vertices in (l-j)! ways, and put the remaining selected core labels in distinct unoccupied gaps. A path on v0 vertices has binom(v0-j,j) j-matchings: its increasing edge indices i_0,...,i_(j-1) satisfy i_(s+1)>=i_s+2; subtract s to obtain an arbitrary increasing j-subset of 0,...,v0-j-1, with inverse adding s. This also handles j=0. When a=2,l=0 the endpoint cores cannot be joined, so omit the term.

Thus, for U_s(g)=sum_c binom(s,c)(g)_c (falling factorial, zero for impossible selection), the exact forced count is

    F_P(eps,eta,j) =
        sum_{l=j}^{V} (V-j)_(l-j) (2l+1-a-j)_j U_(K-j)(l+1-a-j).       (2)

Omit terms with l+1-a<j or l+1-a<0; each other impossible falling factorial is zero. Indeed choosing the l-j other outside labels times ordering them gives (V-j)_(l-j); choosing and ordering the other core labels in the remaining gaps gives U. All the correspondences are bijections, including orientations of each prescribed internal adjacency, since the original anchored path orientation is fixed. Finally

    P+1 = sum_{eps,eta=0,1} sum_{j=0}^{M}
             (-1)^(eps+eta+j) binom(M,j) F_P(eps,eta,j).                (3)

For each fixed eps,eta,j, (2) uses O(A) integer steps using U_s(0)=1 and U_s(g+1)=(s+1-g)U_s(g)+g U_s(g-1) with U_s(-1)=0, from the exponential generating function e^z(1+z)^s. Updating the two falling factors or evaluating the length-j factor directly gives a polynomial-time exact arithmetic algorithm; no claim of polynomial bit complexity in log n. The positive recurrence avoids cancellation; (2)-(3) need many fewer states.

For D, the x-core/y-outside anchor has one forced boundary partner (eps in {0,1}) and L=m-1 possible internal outside matching pairs. Forcing j such pairs contracts them to j distinguishable outside blocks, each with two orientations. The internal outside-block count before omissions is A-q with q=eps+j. Exactly A-f outside singleton vertices remain freely optional, f=eps+2j. Use the same gap count (a=1). This gives exact inclusion-exclusion for D+1 with weights (-1)^(eps+j) binom(L,j). The existing A18 positive coefficient formula for D is also implemented independently in the checker.

## 3. Normalize by the base Hamilton count, retaining all omissions

Write G=A!(A)_h=A!^2/B!, B=A-h, and let Q be the base count including the empty word. All expansions below are for fixed bounded |(A-h^2)/h| and 2<=m<=h. In particular A and B are comparable to h^2. We use generalized falling factorial (B)_k=B!/(B-k)! also for negative integral k; counts with impossible gap sizes are zero.

The all-included factors for the forced counts, divided by G, are exactly

    R_P^H(eps,eta,j) = (2A-eps-eta-j)_j / ((A)_(eps+j)(A)_(eta+j)),
    R_D^H(eps,j) = 2^j (B)_q/(A)_q^2.                            (4)

For the first, the full outside order has l=A-eps, and its available gaps are A-eta, so cancellation of the factorial B! gives (4). For the second, count the contracted outside blocks.

Let S_P, S_D be the respective full forced counts divided by their own all-included factors G R^H. Put s=eta+j for P. If b outside vertices and c core vertices are omitted from the freely optional labels, the exact omission sums are

    S_P = sum_{b,c} (1/b!) binom(h-s,c) (B)_(b-c)/(A-s)_b
              * (2A-eps-eta-2b-j)_j/(2A-eps-eta-j)_j,
    S_D = sum_{b,c} binom(A-f,b) binom(h,c)
              * (B-q)_(b-c)/(A-q)_b^2.                        (5)

Ranges are the numbers of freely optional outside/core labels, with impossible gap/incidence counts zero. For P the outside binomial times outside factorial leaves exactly the factor 1/b!, and the remaining core gaps produce the falling factorial ratio. For D the optional outside singletons give the indicated binomial; the oriented blocks are already present and cancel in the ratio. In both cases the no-force sum is

    S0=Q/G = sum_{b,c} (1/b!) binom(h,c) (B)_(b-c)/(A)_b.     (6)

Here Q includes ALL lengths. In particular the ratio of forced count to Q is R^H S/S0, not just R^H.

### 3.1. Uniform tails and elementary moments

For all j<=m-2 in P or j<=m-1 in D, the factors in (4) are <=(C1/A)^(j+number of forced boundary pairs) for an absolute C1 and large h. This follows by bounding numerator factors by 2A and denominator factors below by A-h-2 (for D use (B)_q<=(A)_q). In (5), the binomial in D times the outside factorial ratio is <=1/b! since the free singleton number is <= the outside-block number. In P the additional incidence ratio is <=1 and nonnegative on feasible terms. For either, the remaining gap factorial divided by its all-included version is bounded by (B-h-2)^(-c), by first setting b=0 to increase it and then removing c factors. Hence all S are bounded above by e(1+1/(B-h-2))^h=O(1) and S0>=1. At each j the total inclusion-exclusion absolute contribution is bounded by const*(C1 m/A)^j/j! times O(A^(-number of forced boundaries)). Thus terms with j+2*(number of forced boundaries)>=5 contribute O(h^-5) in total. For (6) and each fixed forced configuration, b>h^(1/8) has superpolynomially small factorial tail, and c>=4 is O(h^-4) by binomial/factorial bounds. These bounds hold also for any fixed polynomial in b; moments with c>=k are O(h^-k) for fixed k and bounded moment power. They justify every Taylor expansion below after summation; no limiting interchange without domination is used.

Normalize the nonnegative weights in (6) to a probability distribution and denote expectations E. Put lambda=B/A=1-h/A. For b<=h^(1/8) the unweighted c=0 term is

    W_b=(B)_b/((A)_b b!) = lambda^b/b! [1+O((b+1)^2/A)],

by expansion of the finite product (even the smaller O((b+1)^2 h/A^2) is available). The c=1 term divided by W_b is h/(B-b+1)=h/B+O((b+1)h/A^2). Terms c>=2 contribute O(h^-2) including their b and c first moments. Consequently S0=e^lambda(1+h/B)+O(h^-2), and

    E b = 1-h/A+O(h^-2),    E c = h/A+O(h^-2).                (7)

Also let T_c=sum_b (B)_(b-c)/((A)_b b!), without the binomial in (6). T0 is bounded above and below by positive constants. Expanding one or two reciprocal factors at c=1,2 on the b-truncation, with the same tail bound, yields T1/T0=1/B+O(A^-2), T2/T0=1/B^2+O(A^-3).

### 3.2. Relative omission correction for fixed forced configurations

For P and fixed eps,eta,j<=4, on the b-truncation expand

    (A)_b/(A-s)_b = 1+sb/A+O((b+1)^2/A^2),
    (2A-eps-eta-2b-j)_j/(2A-eps-eta-j)_j
                  =1-jb/A+O((b+1)^2/A^2).

Their product is 1+eta*b/A+O((b+1)^2/A^2). To replace binom(h,c) by binom(h-s,c), note the c=1 difference is -s and the c=2 difference is -sh+O(1). For c>=3 the binomial difference is at most s binom(h,c-1), so its total contribution is O(h^-4) using the preceding tail bound. Thus the change in (6) is -s T1-sh T2+O(h^-4). Since S0/T0=1+h/B+O(h^-2), the relative change is -s/B+O(h^-4); the two terms of order h/B^2 cancel on division. The change to the b-weighted sum is O(1/A), so after multiplication by eta/A it affects only O(h^-4). With (7),

    S_P/S0 = 1 - s/B + eta E b/A + O(h^-4)
           = 1 - j/A - (j+2eta)h/A^2 + O(h^-4).             (8)

For D, compare each term of (5) with (6). On the b-truncation and c<=3 the three ratios are

    binom(A-f,b)/binom(A,b) =1-fb/A+O((b+1)^2/A^2),
    (B-q)_(b-c)/(B)_(b-c)   =1-q(b-c)/B+O((b+c+1)^2/A^2),
    (A)_b^2/(A-q)_b^2      =1+2qb/A+O((b+1)^2/A^2).

The middle expansion is the reciprocal-product expansion when b-c<0, valid by the negative falling-factorial definition. Multiplying, summing and using (7) gives

    S_D/S0 =1+eps E b/A-q(E b-E c)/B+O(h^-4)
           =1-j/A+jh/A^2+O(h^-4).                          (9)

For clarity, E b/B=(1-h/A+O(h^-2))/(A-h)=1/A+O(h^-4), and E c/B=h/A^2+O(h^-4). All product remainders have fixed polynomial-in-b majorants times A^-2, so the claimed errors are uniform. Equations (8)-(9) are a relative all-length calculation, not an absolute error extrapolated from the earlier marked sieve.

## 4. Inclusion-exclusion through fourth order

Combine (4),(8),(9), keeping all terms whose contribution after multiplication by binom(m-O(1),j) can be of order at least h^-4. Here is the full table of forced probabilities F/Q; its final column gives the error order before multiplication. For P use bdy=eps+eta, for D bdy=eps.

    P bdy j   retained probability                              error
      0   1   2/A-3/A^2-2h/A^3                                 O(h^-6)
      0   2   4/A^2-10/A^3                                      O(h^-7)
      0   3   8/A^3                                             O(h^-8)
      0   4   16/A^4                                            O(h^-10)
      1   0   1/A                                               O(h^-5)
      1   1   2/A^2                                             O(h^-6)
      1   2   4/A^3                                             O(h^-8)
      2   0   1/A^2                                             O(h^-7)

    D bdy j   retained probability                              error
      0   1   2/A-2(h+1)/A^2+4h/A^3                            O(h^-6)
      0   2   4/A^2-8h/A^3+4h^2/A^4-4/A^3                      O(h^-7)
      0   3   8/A^3-24h/A^4                                    O(h^-8)
      0   4   16/A^4                                            O(h^-9)
      1   0   1/A-h/A^2                                         O(h^-6)
      1   1   2/A^2-4h/A^3                                      O(h^-6)
      1   2   4/A^3                                             O(h^-7)

For example P at (0,1) has Hamilton ratio (2A-1)/A^2 and relative omission factor 1-1/A-h/A^2+O(h^-4); D at (0,1) has 2B/A^2 and factor 1-1/A+h/A^2+O(h^-4). For P (0,2) the Hamilton ratio is 4/A^2*(1-1/(2A)+O(A^-2)); for D (0,2) it is 4/A^2*(1-2h/A+h^2/A^2+1/A+O(h^-3)). These, and the displayed relative factors, give the table directly. The single-boundary P (0-pair) probabilities both equal 1/A up to O(h^-5), and D has only one boundary. Every omitted configuration is in the tail proved in 3.1. Each displayed error times O(h^j) is O(h^-5) or smaller.

Set M=m-2, L=m-1. Summing with inclusion-exclusion signs, including the two choices for a single forced boundary of P, gives

    (P+1)/Q =
      1 - 2(M+1)/A
        + (2M^2+5M+1)/A^2
        + (-4M^3/3-5M^2+2Mh)/A^3
        + (2M^4/3)/A^4 + O(h^-5),

    (D+1)/Q =
      1 - (2L+1)/A
        + (2L^2+2Lh+2L+h)/A^2
        + (-4L^3/3-4hL^2-4hL)/A^3
        + (2h^2L^2+4hL^3+2L^4/3)/A^4 + O(h^-5).            (10)

To verify the aggregation for P, the A^-2 contribution is 3M+4 binom(M,2)+4M+1; the A^-3 contribution is 2Mh-18 binom(M,2)-8 binom(M,3), whose degree-one part is absorbed by the error. For D, A^-2 is 2L(h+1)+h+4 binom(L,2)+2L, A^-3 is -8Lh-8h binom(L,2)-8 binom(L,2)-8 binom(L,3), and A^-4 is 4h^2 binom(L,2)+24h binom(L,3)+16 binom(L,4). Terms of total degree <2 in the A^-3 coefficient and <4 in the A^-4 coefficient are O(h^-5). This explains exactly which terms were discarded.

Both ratios are 1+O(1/h); taking the fourth-order Taylor series for log(1+u), whose fifth-order remainder is uniformly O(h^-5), yields

    log((P+1)/Q) = -(2m-2)/A + (m-3)/A^2
                         + (m^2+2mh)/A^3 + O(h^-5),
    log((D+1)/Q) = -(2m-1)/A + ((2m-1)h-1/2)/A^2
                         + 2m^2/A^3 + O(h^-5).             (11)

The degree-three part of the A^-3 log coefficient and degree-four part of A^-4 both cancel. The remaining degree-two coefficients at A^-3 are M^2+2Mh and 2L^2; replacing M,L by m there costs only O(h^-5). The exact polynomial identities, including the discarded lower-degree parts, are kernel checked in the accompanying Lean module.

Subtracting (11) and using A+h=n-2 gives (1).

## 5. Rounding and global scope

For A=h^2+O(h) the bounded correction (2mh-m^2)/A stays O(1), uniformly in m. If |k| tends to infinity its sign decides the comparison. Otherwise pass to a subsequence of bounded integer k=n-(2h-1)m. Since n/h^2->1, this forces m/h->1/2, and (2mh-m^2)/A->3/4. The right side of (1) is then k-15/4+o(1). For k<=3 it is strictly negative; for k>=4 it is strictly positive, with absolute limiting margin at least 1/4. A sequence of counterexamples to the eventual strict comparison would have a subsequence in one of these two cases, a contradiction. Thus the sign is uniform for all sufficiently large h in every fixed A=h^2+O(h) window. This proves the claimed integer split for the two specified anchored counts.

For the below-barrier window the cited Critic rigidity theorem gives only D_m,P_m for m>=2 and maximal anchor degree sums h+1 and h+2 respectively. In P_m the maximal anchor has a pendant core vertex and a different leaf, a single automorphism orbit; in D_m it is a core and matched outside endpoint, also one orbit. Hence (1) compares the actual caps under that theorem, including the critical window. The previously established m=0,1 cases are unchanged. This establishes the conditional global classification without an additional external-original count. Effective finite cutoffs and deficits outside the assumed rigidity window remain open.

## 6. Reproduction and formal scope

The local checker [pendant_cap46.py](../sims/pendant_cap46.py) uses only Python's standard library. It compares the positive state recurrence and (2)-(3) against literal bitmask path counting in 79 small pendant graphs, also checking D in every feasible matching case, and verifies the U recurrence in 2,020 exact tests. A further exact cutoff-neighbor sweep at h=5..30 tested 167 below-barrier feasible cases at k=3 or 4, with zero disagreements (these are checks, not the proof of eventuality). Run `python pendant_cap46.py --test` and `python pendant_cap46.py --cutoff-test` from the sims directory. The complete source is provided for independent replay.

[Lean](../sims/PendantCap46.lean), Lean 4.36.0-rc2: 20 theorem dependency reports, all standard-only (propext, Quot.sound, and/or Classical.choice). The actual ordered path-matching compression and its inverse are checked, together with termination scalars for the positive recurrence, exact polynomial logarithm cancellations and strict integral split. The graph-to-gap correspondence, counting multiplicities, asymptotic Taylor and domination estimates and global rigidity are analytic; none is claimed kernel proved by these checks.

Independent review should concentrate on (5), the uniform relative omission correction (8)-(9), and the fourth-order terms in (10), plus the existing rigidity dependency. This is new proof development resolving the previously explicit m/h=1/2 critical comparison obligation, not a reconstruction of the already verified asymptotic original.
