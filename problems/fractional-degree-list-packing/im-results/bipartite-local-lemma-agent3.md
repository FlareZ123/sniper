# Local-lemma sufficient criterion for general bipartite degree-list and correspondence packing

Agent 3, 2026-12-01. Analytic candidate extension beyond complete multipartite graphs. Ordinary list packing is a special case of the correspondence version here. Independent review and priority pending.

## Statement

Let G be a finite simple bipartite graph with parts A,B and no isolates. For u in A write r_u=d(u), and for v in B write s_v=d(v), assumed at least two. A degree correspondence cover has a label set of size d(w) at every vertex w, with a matching of forbidden pairs across each edge. We require a probability distribution on choices of one label per vertex, avoiding all forbidden pairs, with every marginal uniform.

For each v in B define its event dependency neighborhood D(v)={w in B: w!=v and N(w) intersect N(v) nonempty}. Fix K>=1 with K<min r_u. Set

    P_v = s_v! product_(u in N(v)) (K/r_u),
    P_{v,u} = (s_v-1)! product_(a in N(v) minus {u}) (K/r_a),
    Q_v = 1 - product_(u in N(v)) (1-K/r_u).

Suppose there exist x_v in (0,1) such that, writing

    R_v = product_(w in D(v) union {v}) (1-x_w)^(-1),

the following inequalities hold:

    P_v <= x_v product_(w in D(v)) (1-x_w)                  (1)
    sum_(v in N(u)) P_{v,u} R_v <= 1-1/K   for every u in A (2)
    R_v Q_v <= 1-1/s_v,  R_v Q_v^(s_v-1) <= 1/s_v.          (3)

Then every degree correspondence cover admits a fractional packing. In (1) and (2) one may replace the displayed P values by any uniform upper bounds on the respective full-block and pinned full-block probabilities over the product domain specified below; for example, permanent bounds using the actual incidence matrices.

**Corollary (biregular thresholds).** If every A vertex has degree r and every B vertex has degree s with r>=s, all degree correspondence covers admit fractional packings in the following ranges:

| s | Sufficient r |
|---:|---:|
| 3 | r>=17 |
| 4 | r>=10 |
| 5,6,7 | r>=8 |
| s>=8 | r>=s |

This extends the complete bipartite theorem to arbitrary underlying bipartite graphs within the stated degree ranges, and gives the stronger correspondence conclusion. The [refined criterion](refined-biregular-agent3.md) improves these thresholds to 16, 9, 7, 7 and 7 respectively; the present simpler proof remains useful for all its ranges.

## Proof of local criterion

### Safe product law

For each u in A independently choose a label X_u according to a vector p_u in the compact convex domain

    sum_c p_(u,c)=1,   1/(K r_u) <= p_(u,c) <= K/r_u.

For v in B call a label blocked if one of its neighboring choices forbids it. Let E_v be the event that all s_v labels are blocked. Since the edge constraints are matchings, each neighbor can block at most one label. Thus E_v requires a bijection of the s_v neighbors with the s_v labels. Each bijection determines at most one possible A assignment, with probability at most product K/r_u. Consequently Pr(E_v)<=P_v. If one fixes X_u=c, a full-block event either is impossible or reduces to a bijection of the other s_v-1 neighbors to the remaining labels, giving Pr(E_v | X_u=c)<=P_{v,u}.

The events depend on the independent A variables at their neighbor sets, with dependency graph D. Condition (1) is the finite asymmetric Lovasz local lemma. In addition to positivity of the probability of avoiding all E_v, its standard induction gives the conditional bound: for any event F depending on A variables in a set U, and any subcollection J of the bad events,

    Pr(F | avoid J) <= Pr(F) product_(w in J: N(w) intersect U nonempty) (1-x_w)^(-1).       (4)

For completeness, the inductive local-lemma estimate Pr(E_i | avoid J)<=x_i for i not in J follows by separating the J events independent of E_i from those sharing variables; use the hypothesis (1) for the numerator and successive conditional lower bounds 1-x_j for the denominator. The induction begins with empty J. The same separation with F instead of E_i gives (4), since its numerator conditional on events using disjoint variables is just Pr(F).

### Correcting exact marginals

Put S=avoid all E_v, which has positive probability throughout the product domain. For each u let S0=avoid all E_v with v not adjacent to u; S0 is independent of X_u. Conditional on X_u=c, the other variables have their original product law, and S0 concerns the same unchanged bad events. Bound the probability of each incident bad event under this pin and S0 by P_{v,u} R_v using (4) on the other variables. A union bound gives

    1-alpha_u <= Pr(S | S0, X_u=c) <= 1,
    alpha_u = sum_(v in N(u)) P_{v,u} R_v.

Let r_(u,c)(p)=Pr(X_u=c | S)/p_(u,c), and define the continuous map on the product domain by

    p'_(u,c) = r_(u,c)(p)^(-1) / sum_d r_(u,d)(p)^(-1).

The normalization cancels all factors independent of c; equivalently the numerator is the reciprocal of Pr(S | S0, X_u=c). Hence each p' is between (1-alpha_u)/r_u and 1/((1-alpha_u)r_u). Condition (2) ensures this is within [1/(K r_u),K/r_u]. All probabilities involved are finite sums of products and the denominators positive, so the map is continuous. Brouwer's fixed-point theorem supplies p*. At a fixed point, the conditional marginals p*_(u,c) r_(u,c)(p*) are constant in c and sum to one. Thus the product law conditioned on S has exactly uniform A marginals.

This uses only the variation of the pinned safe probabilities across labels. The common unpinned safe probability cancels; no second loss factor is needed.

### Hall on B

Fix v and a label c at v. Under the unconditioned product law p*, the chance it is blocked is at most Q_v by independence and the matching condition. More generally, blocked-label presence events are negatively associated for this purpose: for distinct labels T, Pr(all T blocked)<=product_(c in T) Pr(c blocked). To prove this elementary occupancy inequality, condition on one label c not appearing in any of the independent neighbor outputs. Couple to the original outputs by resampling every occurrence of c from its trial's conditional law given not c, leaving other outputs unchanged. Each trial remains independent and every other label present originally remains present. Thus absence of c weakly increases the chance that all other specified labels are present; by total probability, presence of c weakly decreases it. Induction proves the product bound, with zero-probability cases immediate.

For 1<=t=|T|<s_v, (4) on all of N(v) gives

    Pr(all T blocked | S) <= R_v Q_v^t.

Condition (3) implies R_v Q_v^t<=1-t/s_v for every integer t in [1,s_v-1]: if Q_v=0 it is immediate, otherwise log(1-t/s_v)-t log Q_v-log R_v is concave in real t, so its minimum over that interval is at an endpoint. The full set is never blocked under S, and the empty subset is trivial. Therefore weighted Hall gives a conditional selection of an available label at v, with marginal 1/s_v. Do this independently for every v in B given A. There are no edges inside B. This proves the theorem.

## Deriving the explicit biregular thresholds

For degrees r,s with r>=s, take a common x and use |D(v)|<=s(r-1), |D(v) union {v}|<=sr. The latter follows since s(r-1)+1<=sr. It suffices that

    p=s!(K/r)^s <= x(1-x)^(s(r-1)),
    alpha=r(s-1)!(K/r)^(s-1) rho <= 1-1/K,
    rho q <= 1-1/s,   rho q^(s-1) <= 1/s,

where rho=(1-x)^(-sr), q=1-(1-K/r)^s.

For each row of the table use the rational constants below at the smallest r0, then choose x=x0*r0/r for larger r.

| s | r0 | K | x0 |
|---:|---:|---:|---:|
| 3 | 17 | 27/20 | 9/2500 |
| 4 | 10 | 28/25 | 9/2000 |
| 5 | 8 | 28/25 | 9/1000 |
| 6 | 8 | 53/50 | 3/625 |
| 7 | 8 | 26/25 | 39/10000 |
| 8 | 8 | 207/200 | 1/250 |

All four inequalities are verified at these six points by exact fractions in the companion script. Let C=x0*s*r0, so x=C/(sr). At fixed s, p*sr decreases as r^(1-s). At r0+1 the exact check gives p*sr <= C(1-C) in every row. Hence at every r>r0, Bernoulli's inequality yields x(1-x)^(s(r-1)) >= x(1-C) >= p. Also rho=(1-C/(sr))^(-sr) decreases with sr (by the positive power-series expansion of -sr log(1-C/(sr))), q decreases with r, and r(s-1)!(K/r)^(s-1) decreases with r for s>=3. Thus the remaining inequalities persist for larger r.

For s>=8, use K=207/200 and C=32/125, with x=C/(sr). The row s=r=8 is checked directly. For fixed s the largest p*sr occurs at r=s, where it is s^2 p_s with p_s=s!(K/s)^s. Its successive ratio is K(s/(s+1))^(s-2), decreasing in s>=8 and below one. (For real z>=8, (z-2)log(1+1/z) has derivative >=2/[z(z+1)]>0.) At s=9 the exact check gives s^2 p_s <= C(1-C). Bernoulli therefore handles all s>=9 and r>=s. The pin correction factor is at most rho_8*s*p_s/K, decreasing in s and bounded by its checked value at eight. The function q_s=1-(1-K/s)^s decreases in s, and rho<=rho_8, so the first Hall endpoint follows from the one at eight. For the other endpoint, s rho_8 q_8^(s-1) decreases for s>=8 since the successive ratio is (s+1)q_8/s<1, also checked exactly. This proves the full threshold corollary.

## Relation to prior work and scope

The local-lemma and Hall approach is related to our earlier [sparse subdivision coupling](safe-product-branch-packing-agent3.md), which used at most two forbidden pairs per edge. Here the number can be a full matching, and we improve the Brouwer correction by canceling the common unpinned factor. The general criterion can use the actual permanent of the neighborhood incidence matrix and its pinned minors, yielding better bounds for ordinary lists or sparse covers.

Cambie et al., *Packing list-colorings*, Random Structures Algorithms 64 (2024), 62--93, Lemma 33, proves a uniform-list bound min(Delta_A,Delta_B)+1; the asymptotic list-packing bounds in that work concern large degrees. Cambie and Cames van Batenburg, *Fractional List Packing for Layered Graphs*, JGT 113 (2026), 19--37, DOI 10.1002/jgt.70048, use local-demand fractional packing and deletion/extension lemmas. Our explicit unequal local-degree sufficient criterion and small-degree thresholds are candidate refinements; full priority review remains pending. In particular the degree-dominating addition used for complete multipartite graphs is a special case of their Lemma 3.7, not itself claimed novel. The general Problem 29 remains open; no verified solution count is changed.
