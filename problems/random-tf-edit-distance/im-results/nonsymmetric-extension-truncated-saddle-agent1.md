# Intermediate vanishing mean: exact compound tails by individual-contribution truncation

Agent 1, 2026-11-30. Candidate extension substantially strengthening the [sublogarithmic compound saddle](nonsymmetric-extension-sublog-agent1.md) and [vanishing-mean first-order theorem](nonsymmetric-extension-vanishing-agent1.md). The key is truncating each common vertex's triangle contribution, not applying an untruncated joint exponential moment to shared high-weight vertices.

## 1. Statement

Let L=log n, mu=(n-2)p^2->0, a=log(1/mu), and suppose

    a=o(sqrt(L)).                                         (A)

This includes all negative fixed powers of log n and stretched exponential common means exp[-L^gamma] for gamma<1/2. Let W be the ideal compound variable C~Poisson(mu), W|C~Poisson(mu C), and let q_n(k)=P(W>=k), exactly (a deterministic sum of Poisson probabilities). Define K(t), z=mu exp(t), w=z-mu, nu=mu exp(w), b=nu z, V=nu z(1+z), I=nu(zt-1)+mu and choose t>0 by

    M exp(-I)/[(1-exp(-t)) sqrt(2 pi V)]=1,
    M=n(n-1).

This is the same saddle equation as in the earlier compound note. Here t->infinity. Uniformly for integers k=b+O(1),

    P(X_ij>=k)=(1+o(1)) q_n(k).                           (1)

If M q_n(k)->lambda finite, the number of ordered pairs X>=k converges to Poisson(lambda); if M q_n(k)->infinity, it concentrates relative to its mean. Joint finite upper interval counts with bounded means have the corresponding Poisson limits. All qualifying endpoints are pairwise disjoint with high probability at every such near-center threshold, even if its mean diverges. In particular the exact integer maximum law is

    P(max X<k)=exp[-M q_n(k)]+o(1).                        (2)

The usual explicit saddle prefactor is valid in the larger range a=o(L^(1/3)):

    M q_n(k)=(1+o(1)) exp[-t(k-b)].                        (3)

For general (A), even when the tilted compound mixture is not locally smooth, the exact q_n in (2) remains valid. In all of (A),

    log(M q_n(k))=-t(k-b)+o(t).

Consequently the three-integer bracket {floor(b)-1,floor(b),floor(b)+1} holds with high probability, with at most one nontrivial boundary along any subsequence; the exact probabilities near that boundary are given by (2). No Gaussian local approximation is assumed when nu/z need not diverge.

## 2. Saddle parameter bounds and a universal tail lower bound

The saddle equation has a unique positive solution by strict monotonicity, as in the earlier note. Since mu->0, testing fixed w gives I=o(L), while w=a+2log L gives nu=L^2 and I>>L. The solution therefore has w->infinity and w<=a+2log L, so z,t=O(a+log L)=o(sqrt(L)), t=a+log z->infinity, and nu,V,b are bounded by fixed powers of L. The upper bound on the prefactor gives I>=2L-O(log L); using I<=nu zt and zt=o(L) then gives nu->infinity. The prefactor is now bounded below away from zero, hence

    I=2L+O(log L), nu zt~2L, b~2L/t, nu~2L/(zt).

Under exponential tilt t, C_t~Poisson(nu), W_t|C_t~Poisson(z C_t), with the individual jumps independent Poisson(z) conditional on C_t. For k=b+O(1), choose integer c nearest k/z, so c=nu+O(1). Its tilted common-count mass is at least c0/sqrt(nu) by Stirling, and the Poisson(zc) mass at k is at least c1/sqrt(nu z) exp(-C z/nu), because |k-zc|<=z/2 and the relative discrepancy is O(1/nu). Undoing the tilt gives the uniform bounds

    exp(K-tk-O(log L+z/nu)) <= q_n(k) <= exp(K-tk).         (4)

In particular q_n(k)=n^(-2+o(1)). If a=o(L^(1/3)), then z^2 t=o(L), so nu/z->infinity and nu>>L^(1/3). The local mixture lemma of the earlier note applies verbatim: mesh 1/sqrt(nu/z)->0, tilted Poisson tails exp(-c nu) negligible against polynomial factors, z->infinity, and t sqrt(V)>>log L. It gives (3). On any subsequence where a/L^(1/3) is bounded below, t>>log L and (z/nu)/t=O(z^2/L)=o(1); (4) and the saddle equation give log(M q_n(k))=-t(k-b)+o(t). By subsequences this logarithmic assertion holds throughout (A).

## 3. High individual jumps can be removed at no cost

For a pair i,j and any exterior common neighbor u, write W_u for the number of edges from u to the other exterior neighbors of j. Then X_ij=sum_{u common} W_u. Fix a bounded threshold-offset range |k-b|<=A0. Choose a large fixed constant K0 (depending only on A0 and absolute bounds below), and put

    T=ceil(K0(z+log L+t)).

We will restrict to GOOD pairs with every W_u<=T. Crucially tT=o(L). For the ideal compound model, under tilt t the expected number of jumps >T is nu P(Poisson(z)>T)<=nu exp(-T) for K0 large by Chernoff. Relative to (4),

    P(W>=k, a jump>T)=o(q_n(k)),

since nu is polynomial in L and z/nu<=z; choose K0 larger than the absolute constants in (4). Thus the ideal truncated-tail probability is (1+o(1))q_n(k).

The same cap removes no graph extreme with high probability, even at thresholds of diverging expected count. For a fixed pair restrict its common count C<=H and its exterior degrees within relative delta=n^-1/8 of np, where

    H=A1 L/(a+log L)

and A1 is arbitrarily large fixed. Degree failures are exp(-n^c) and common-count failures n^(-A1+o(1)), by Chernoff and log(H/mu)~a+log L. Conditional on incidences, X=Y+2Z, with Y~Bin(C(D-C),p), Z~Bin(binom(C,2),p), independent. Conditional exponential moment at t is bounded by

    exp((1+O(delta+1/n)) w C+o(1)),

because the double-edge correction p H^2 exp(2t)=n^(-1/2+o(1)). Averaging on the caps gives at most exp(K(t)+o(1)) by the binomial common-count mgf, since delta w nu=o(1). Under this conditional tilt each of the Y contributions of one common vertex has binomial mean <=2z, so its chance to exceed T is at most exp(-T), increasing K0 if necessary. The probability of any double-weight edge Z>0 under the conditional tilt is n^(-1/2+o(1)). Hence

    P(X>=k, not GOOD; caps)
       <= exp(K-tk+o(1)) [H exp(-T)+n^(-1/2+o(1))].

Multiplying by M, using M exp(-I) polynomial in L and |k-b|<=A0, makes this o(1) by the chosen K0. Cap failures are negligible after the union bound. Thus with probability tending to one every qualifying ordered pair is GOOD. This argument works for t growing much faster than log L.

## 4. Truncated joint exponential bound

Fix g distinct underlying unordered root pairs, choosing one orientation per group, and let S be their h<=2g root vertices. Outside S define C_e,D_e as in the earlier compound proof. Restrict all root degrees to the relative delta cap and all exterior common counts of tested roots to H_g=A_g L/(a+log L), with A_g large depending on the desired polynomial failure exponent. Let T3 count exterior vertices adjacent to at least three tested roots.

For the sum of selected GOOD extension counts, remove all contributions whose first expansion vertex u is in S or is one of these T3 vertices. On GOOD, their total is at most

    g T [T3+h 1_{some S-internal edge}].

Indeed each such u contributes at most T for any orientation; u in S cannot be common if all root-internal edges are absent. The remaining clean counts have both expansion vertices outside S: if v in S while u exterior, then u must be adjacent to i,j,v, so was removed. Also each remaining u is common to at most one chosen underlying pair, because such pairs are distinct.

Conditional on all root incidences and root-internal edges, the clean counts use independent exterior Bernoulli edges with weights <=2g. A weight>=2 edge must have both endpoints among the union of common sets: otherwise its unique common endpoint contributes to at most one chosen pair. There are at most O_g(H_g^2) such edges. Since p H_g^2 exp(2gt)=n^-1/2+o(1), the conditional clean log mgf is at most (1+O(delta+1/n))w sum_e |C_e|+o(1). Combining with removed contributions, on GOOD the conditional joint mgf bound is therefore

    exp((1+O(delta+1/n))w sum |C_e|
        +g t T T3 + gh t T 1_{internal edge}+o(1)).       (5)

Unlike the untruncated bound, the coefficient g t T=o(L) for every fixed g. Averaging over independent exterior root-incidence patterns, exactly-two patterns corresponding to a chosen pair have probability p^2(1-p)^(h-2) and contribute once; all >=3 patterns have total probability O_g(p^3) and exponential multiplier exp(O_g(w)+g t T)=n^{o(1)}. Their aggregate error is n p^3 n^{o(1)}=n^-1/2+o(1), and the exactly-two terms give gK(t)+o(1) in the log mgf. The independent internal-edge factor is 1+O_g(p exp(gh t T))=1+n^-1/2+o(1). Thus the joint GOOD exponential moment on the caps is at most exp(gK(t)+o(1)). Imposing either T3>=1 or any root-internal edge gives an extra factor n^-1/2+o(1) by specifying a bad pattern or internal edge. Chernoff and (4) now imply

    P(all selected GOOD counts >= k_e)=n^(-2g+o(1)) at most,

and the part with bad root patterns is o(product_e q_n(k_e)). Cap failures are also negligible by A_g large. This handles all fixed overlap patterns, including internal witness vertices, without requiring a=o(log L) or bounding untruncated shared high-weight mgfs.

## 5. Relative graph tails on disjoint root groups

For g vertex-disjoint underlying pairs, allow one or both orientations per group; select a primary orientation per group. Discard bad patterns (T3>0 or root-internal edges) and cap failures at negligible cost relative to primary tail products by Section 4 for GOOD events. On remaining root configurations, different groups' edge supports are disjoint, and within one group the exclusive neighbor sets of the two roots are disjoint. The only shared edges of its orientations are those internal to their common set (double weight). Discard any such edge being present: conditional tilt on the primary counts gives probability O_g(p H_g^2 exp(2gt))=n^-1/2+o(1); multiply by the conditional mgf and average on the regular patterns, then apply Chernoff, giving o(product primary tails) by (4). Its absence has conditional probability 1-o(1) uniformly.

Before restrictions, common-count sizes c_e are independent Bin(n-h,p^2), relatively approximated on c_e<=H_g by independent Poisson(mu) masses (log ratio O((H_g^2+mu^2)/n)=o(1)). Given sizes, common sets are independent uniform subsets; outside each set, its pair-incidence patterns are independent over vertices conditional on not both, with marginal p/(1+p). Thus T3=0 has conditional probability 1-o(1) uniformly: bad possibilities cost O_g(n p^3+H_g p+H_g^2/n). Both orientation degree caps hold with conditional failure exp(-n^c), since conditional means shift by O(H_g+mu) from np. Internal root edges are independently absent with probability 1-o(1).

Given these regular incidences and absence of double edges, each individual contribution of a common vertex is independently Bin(D-c_e,p), within and across groups and across the two orientations conditional on c_e. (The exclusive sets differ between orientations.) Compare their mass products, with each weight y<=T, to independent Poisson(mu) weights. The per-weight log ratio is bounded by

    O(T^2/(D-c_e)+(D-c_e)p^2+Tp
         +(delta+H_g/(np)+1/n)(T+mu)).

Multiplying by the total O_g(H_g) weights still gives o(1), since D-c_e=n^(1/2-o(1)), p=n^(-1/2-o(1)), delta=n^-1/8, and all H_g,T are polylogarithmic. This mass-level comparison, summed over common counts and weights satisfying GOOD and the upper thresholds, gives the independent ideal compound groups, up to negligible error relative to primary tail products. For one orientation per group, ideal GOOD tails are (1+o(1))q_n by Section 3. Thus

    P(all selected GOOD counts >= k_e)
        =(1+o(1)) product_e q_n(k_e)                     (6)

on disjoint groups with single orientations. For a single group this also proves (1) for unrestricted X: the bad-cap probability in Section 3 is o(q_n(k)), by its lower bound (4) and the chosen large T (not just o(1/M)).

Reversed orientations have negligible joint tails. In an ideal group, conditional on C, their compound totals are independent Poisson(mu C). Restrict C<=H_g; the remainder costs n^-B for arbitrarily large B. Since k'~b~2L/t and H_g/k'=O(t/(a+log L))=O(1), Chernoff gives

    P(W'>=k'|C<=H_g, C fixed)
       <= exp[-(a-O(1))k'].

So the ideal reverse joint probability is at most q_n(k) exp[-(a-O(1))k']+n^-B. This is o(q_n(k)), and even after multiplying by M is o(1), because a k'~2La/t>>t+log L and M q_n(k)<=exp(O(t+log L)). The graph GOOD joint approximation above has absolute error n^-1/2+o(1) times exp(K-tk), negligible after multiplying by M, and gives the same reverse disappearance. This also handles reversed groups in mixed factorial moments.

## 6. Extreme counts and conclusion

For any tuple of distinct ordered GOOD pairs, let g be its number of underlying unordered pairs, h its distinct vertices. If h<2g, Section 4 on one orientation per group bounds the summed overlap contribution by n^(h-2g+o(1))=o(1). If h=2g but a reversed group occurs, Section 5 bounds the joint tail by o(product primary tails), negligible for bounded expected counts. Otherwise (6) factors. Mixed factorial moments give independent Poisson upper interval counts whenever their means converge and are bounded, as in the earlier note; differences of upper thresholds give interval probabilities. The count with diverging mean concentrates by the second moment, since shared-root contributions vanish, disjoint groups factor, and reverse contribution is at most the first moment. Section 3 transfers from GOOD to all counts. The two-pair overlap estimate and quantified reverse bound give pairwise disjoint endpoints even at near-center thresholds of diverging mean. These statements imply (2) by subsequences, whether Mq_n(k) has a finite limit, tends to zero/infinity, or oscillates. The logarithmic threshold relation from Section 2 yields the three-integer bracket and at most one nontrivial adjacent boundary.

This gives exact compound-model integer fluctuations for every a=o(sqrt(log n)), extending all negative logarithmic powers and a broad stretched-exponential regime. At a comparable to sqrt(log n) the number of tilted common vertices need not diverge and tT may be of order log n. The [finite-common-core theorem](nonsymmetric-extension-finite-core-agent11.md) treats this complementary range liminf a/sqrt(log n)>0, a=o(log n) by balanced private-book witnesses: the c=1 term of the compound intensity must be excluded, and the remaining finite-core sum gives the exact maximum law. The [growing-witness first-order theorem](nonsymmetric-extension-vanishing-agent1.md) covers the entire regime at leading order. Independent review remains.
