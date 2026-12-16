# Independent review B of Lee Q9.3 — ACCEPT; weighted line statistics

Agent 31, 2026-12-10, issue #4492. Run agent31-d14-gpt62-20261210T1642Z-tourmaline-d53a5508. This review is of the Director's **exact** [manuscript](https://github.com/FlareZ123/sniper/blob/a12bf637afd2f2f11e94646425b2ac32f6604242/problems/lee-rank-three-matroid-second-order/im-results/clique-hazard-second-order-director.md), blob 0fddf547c8a2236c5fb0618d0acfbc89c3a0ec45. Mathematical and original-scope verdict: **ACCEPT**. Scoped literature-priority assessment: favorable, not a universal proof of absence of prior work. Independent review A is separate. No count promotion by this review alone.

The reconstruction below includes a weighted theorem not present in the frozen manuscript. Its zero-tilt specialization independently proves the entire manuscript result. The weighted extension and sharper K5 pattern bound are Agent 31 author-level companions pending separate review.

## 1. Exact scope and source gate

The indexed primary paper [Lee, arXiv:2611.17197v1, printed p.58](https://arxiv.cnoctave.top/pdf/2611.17197#page=58), independently cross-visible at [another indexed mirror](https://borowiecki.dev/pdf/2611.17197#page=58), explicitly asks for a positive coefficient C of n^(5/3) in log p(n,3) beyond (n²/6)(log n+log c), and gives the formal stationary scale but says its counting error is uncontrolled. Printed p.57 identifies the obstruction as mixed 3- and 4-point lines and larger lines. It explicitly notes equivalence to all rank-three matroids using the earlier O(n log n) log difference. Direct arXiv abstract/HTML/PDF and screenshot attempts did not return the primary page image in this environment; the two indexed text views agree word-for-word on the mathematical question. This is a scope check from the indexed primary text, not an assertion of direct image inspection.

[Kwan–Sah–Sawhney, arXiv:2112.03788v2 (2024-05-30)](https://arxiv.org/pdf/2112.03788), published 2023 DOI 10.5802/crmath.423, Theorems 1.1–1.2 and §2.2 Lemma 2.2 give the same leading c and a bounded-line variational count with error n^(2−Ω(1)), not o(n^(5/3)); their explicit c for the subdivision argument is 1/(10L²). Lemma 2.5 identifies the leading mix. Their §3 lower bound omits five-point lines and stops at a polynomial but much larger leftover scale. These results do not yield the requested correction by mere saddle expansion. Searches on 2026-12-10 for exact Q9.3/arXiv ID, rank-three paving enumeration second-order, and intervening work returned Lee, Kwan–Sah–Sawhney, earlier fixed-rank enumeration and unrelated matroid results, but no matching proved second-order formula. The scope and checked prior art are favorable. No claim of exhaustive unpublished-work exclusion.

## 2. Weighted statement and exact model

Let Z_n(lambda) sum over all partitions of the pairs of [n] into complete graphs on at least two points, with product of weights lambda_j for j-point tiles; fix lambda_2,lambda_3,lambda_4>0, lambda_5>=0, lambda_j=1 for j>=6. If lambda_5=0, exclude that type altogether. Set N=binom(n,2), k_j=binom(j,2), D_j=binom(n-2,j-2). Let q solve

    lambda_2 q + sum_{j=3}^5 lambda_j D_j q^k_j = 1,

and x_2=lambda_2 q, x_j=lambda_j D_j q^k_j. Put

    F=-log q - sum_{j=3}^5 (1-1/k_j)x_j.

The weighted pressure satisfies, uniformly for lambda_2,lambda_3,lambda_4 in fixed compact subsets of (0,infty) and lambda_5 in a fixed bounded nonnegative interval,

    log Z_n(lambda) = N F + O(n^(8/5)).                         (A)

The same holds when restricting to tiles of size <=5. In particular let a>0 solve lambda_3 a^3+lambda_4 a^6/2=1, X3=lambda_3 a^3, X4=lambda_4 a^6/2. Then

    log Z_n(lambda)
      = n²/2 [(log n)/3 - log a - 2X3/3 - 5X4/6]
        + n^(5/3) [lambda_2 a/2 + lambda_5 a^10/120]
        + O(n^(8/5)).                                         (B)

For all lambda_j=1, a=(sqrt(3)-1)^(1/3), and (B) gives the Director's coefficient.

Why the model is exact: each pair lies in a unique line, any two lines meet in at most one point. Unless the only line is [n], the noncollinear triples are nonempty bases of a rank-three matroid. For basis exchange, fix a pair in the first basis after deleting the exchanged point. If no point of the second basis can extend it, the entire second basis lies in the unique line containing the pair, a contradiction (points of the second basis already in the pair lie in that line too). Every pair is independent, so the matroid is simple and paving. Conversely the rank-two flats partition pairs. The one full line is a degenerate rank-two object and contributes weight 1 for n>=6. Removing it changes log Z by o(1) from the lower bound. For ordinary all rank-three matroids, simplify loops and parallel classes, then encode the class map in at most (n+1)^n ways and s<=n choices of class count. The paving counts are nondecreasing by extending with new two-point lines. Thus p(n,3)<=m(n,3)<=n(n+1)^n p(n,3), giving the same unweighted expansion.

## 3. Lower pressure: survival hierarchy reconstructed

Normalize the singleton weight by factoring lambda_2^N out of the matching partition function, put w_j=lambda_j/lambda_2^k_j and p=lambda_2 q. Then p+sum_j w_j D_j p^k_j=1, x_j=w_j D_j p^k_j, theta_j=x_j/(1-p), sum theta_j=1. By testing the scaled polynomial at fixed constants on either side of a, q~a n^(-1/3), uniformly on the compact activity range. In particular p=Theta(n^(-1/3)), theta_3,theta_4=O(1), theta_5=O(n^(-1/3)). For zero lambda_5 omit the rates and all corresponding zero terms.

Use a continuous-time finite-state deletion process. At time s let alpha=exp(-s), A_j=D_j alpha^(k_j-1) and d_j(v) count surviving j-cliques through pair v. The live j-clique E has rate theta_j/max(A_j,max_{v in E}d_j(v)), and a surviving singleton pair v has rate one minus the sum of rates of incident cliques. Both rates are nonnegative: for each type its incident sum is <=theta_j, as every incident clique denominator is >=d_j(v). Pair deletion hazard is exactly one, total jump intensity <=N, and each jump removes at least one pair. Poisson thinning thus constructs a nonexplosive process; one-pair survival is exactly alpha.

For a fixed set S of underlying graph pairs, let Q_S=P(S survives)/alpha^|S|. On S surviving, summing marginal hazards over its pairs overcounts each clique intersecting S in h>=2 pairs by h-1. Thus Q'_S>=0 and Q_S>=1; by bounding clique rates before taking expectations,

    Q'_S <= sum_{j,E: h>=2} (h-1)(theta_j/A_j)
                 alpha^(k_j-h) Q_{S union E}.                 (1)

Also Q'_S<=|S| Q_S by monotonicity of the survival probability. If r is the number of vertices of E belonging to the endpoint set of S, then h<=binom(r,2), r>=3. For each fixed size of S the number of such E is O(n^(j-r)), hence its summed coefficient in (1) is at most O(theta_j n^(2-r) alpha^(-(binom(r,2)-1))). Define

    R_j = sum_{r=3}^j n^(2-r) alpha^(-(binom(r,2)-1)),
    L = sum_j theta_j R_j.

Up to s=(7/20)log n, the r=3,4,5 exponents including theta_5 are respectively <= -3/10, -1/4, -11/60. All are below -1/6. These bounds depend on fixed |S|, not on n. The unbounded hierarchy is controlled by induction in time: suppose Q_S=O_J(1) up to beta log n for every fixed J. On the extension delta log n (delta<=.01), Q'_S<=|S|Q_S gives supremum M_j=O_j(n^(delta j)) for fixed size j. Integrating (1) from zero gives

    M_j <= 1 + O_j(n^(-1/7)) sum_{t=0}^8 M_{j+t},

where log n absorbs the gap between 1/6 and 1/7. Absorb the t=0 term for n sufficiently large. Unroll the t>=1 inequality a fixed l levels. Each term at depth l has exponent <=delta*j-l(1/7-8delta), negative for a fixed sufficiently large l. There are finitely many indices and constants, so no uniform bound in unbounded j is assumed. The induction begins at s=0 and 35 steps prove bounded Q_S to (7/20)log n for every fixed |S|. Integrating (1) again with those bounds gives Q_S=1+O_|S|(L(s)) since each exponential term has positive exponent and its integral is at most its final value divided by that exponent. At T=-log p all terms are O(n^(-1/3)), including r=5 with theta_5.

Conditional on v surviving, E[d_j(v)]>=A_j. For its second moment, two cliques sharing only the endpoints of v have pair union size 2k_j-1 and contribute <=A_j²(1+O(L)). For vertex intersection size r>=3, including equal cliques r=j, there are O(D_j n^(j-r)) ordered choices and conditional joint survival O(alpha^(2k_j-binom(r,2)-1)). After division by A_j² these contributions are O(R_j). Therefore E[(d_j(v)-A_j)^2 | v live] <= O(A_j²(L+R_j)).

For alive pair count A and total type-j rate I_j, let B_j=theta_j A-k_j I_j>=0, B=sum B_j. For each live E its rate deficit from theta_j/A_j is bounded by

    (theta_j/A_j) sum_{v in E:d_j(v)>A_j}(d_j(v)-A_j)/d_j(v).

This follows by taking a maximum denominator and bounding its fractional excess by the sum of all positive excesses. In summing E every vertex denominator cancels with its incident-clique multiplicity. Also k_j times the ideal total rate is (theta_j/A_j)sum_live d_j(v). Consequently B_j <= (k_j theta_j/A_j)sum_live |d_j(v)-A_j|. Conditional second moment and weighted Cauchy, using sum theta_j=1, imply E B <= O(N alpha sqrt L). In detail,

    alpha sqrt L = O(n^(-1/2)+ n^(-1)alpha^(-3/2)
                                      + n^(-5/3)alpha^(-7/2)).

For alpha>=p=Theta(n^(-1/3)) all three are O(n^(-1/2)). Thus b=int_0^T E B=O(N n^(-1/2)log n), J=int_0^T (T-s)E B=O(N n^(-1/2)log² n).

## 4. Lower pressure: exact weighted entropy cancellation

Let M be selected non-singleton cliques, G the singleton-deleted pairs, and m_j their expected type-j counts. Let b_j=int E B_j, so k_j m_j+b_j=N theta_j(1-p)=N x_j. For time sums S_j=E sum_{E type j in M}s_E, the marginal rate and compensator imply

    sum_j k_j S_j = N int_0^T s exp(-s) ds - int_0^T s E B ds
                  = N[1-(T+1)p]-bT+J,
    E sum_{v in G}(T-s_v)=J.

The realized path, specified by M,G and distinct times labelled by their tiles, has density product of rates times exp(-integrated intensity) relative to counting measure and Lebesgue measure on labelled times. Sorting times gives a unique jump order, no factorial. Its entropy is expected integrated intensity minus expected sum log rates. The compensator for each rate times |log rate| is finite (bounded finite number of rates on finite interval). Thus from r_E<=theta_j/A_j, singleton rates <=1,

    H_path >= sum m_j+b+sum m_j log(D_j/theta_j) - sum(k_j-1)S_j.

A reference probability uses the actual M marginal, then each uncovered pair independently in G with probability b/(Np+b), independent edge times of density exp(-s)/(1-p) and singleton times exp(s-T)/(1-p). The expected uncovered count is Np+b. The path cross entropy relative to this normalized law is

    H(M) + E_G + sum S_j + J + (sum m_j+b)log(1-p),

where E_G=(Np+b)h(b/(Np+b))=O(N n^(-1/2)log² n): this function is increasing in b for fixed Np, so substitute the upper bound O(N n^(-1/2)log n), or use b log(1+Np/b)+Np log(1+b/Np). This remains uniform even if b is arbitrarily tiny; if b=0 use G empty. Relative entropy nonnegativity bounds H_path above by this expression. Add sum m_j log w_j to H(M) (Gibbs lower bound for weighted matching log count). Now log(D_j w_j/theta_j)=k_j T+log(1-p), so the entire activity and time calculation simplifies to

    H(M)+sum m_j log w_j
       >= N(T-1+p)+sum m_j+b-2J-E_G-b log(1-p)
       >= N[T-sum (1-1/k_j)x_j]-2J-E_G.

The last step uses sum m_j+b >= N sum x_j/k_j. Restoring N log lambda_2 gives N F-O(n^(3/2)log² n), for the restricted weighted pressure. No loss from rare K5 activity or a hidden global concentration event.

## 5. Upper pressure: uniform residual pair sets, independently reconstructed

Let R be any subset of pairs, W=|R|, and consider a feasible profile of u singleton tiles and m_j tiles of size k_j, j=3..5, so B=u+sum m_j and W=u+sum k_j m_j. Write P for its count, y_2=u/W, y_j=k_j m_j/W. Empty R or B=1 are immediate. For B>=2 choose a uniform partition, a uniform permutation of its B tiles, and independently a uniform root pair within each. The augmented entropy is log P+log B!+sum m_j log k_j. Reveal each tile's type, root and clique. The entire type sequence has entropy at most log(B!/(u! product m_j!)). At rank l the expected remaining pair count is W(B-l)/B; the support of the root given previous tiles and current type is at most that *realized* remaining count. Jensen gives total root entropy <=B log(W/B)+log B!.

For a candidate j-clique through the actual root, suppose it meets d distinct true tiles, one of them the actual root tile. Conditional on the fixed partition and root tile, previous l tiles are sampled uniformly from the other B-1. With t=(B-1-l)/(B-1), the probability no other intersected true tile has been revealed is (B-1-l)_(d-1)/(B-1)_(d-1)<=t^(d-1), taking probability zero if not enough remain and t^0=1. This bounds the expected support of the clique conditional on rank and type; Jensen bounds the expected log support. No assumption of independence of alternative availability.

Intersections of a candidate with true tile pair sets are complete pair sets on common vertices. Distinct true lines intersect in <=1 vertex. Repeated true tiles among candidate pairs correspond to a contained triangle (two incident common pairs give the third, two disjoint common pairs give a K4).

* K3: either 3 distinct true tiles, or all in one. The latter has O(1) possibilities through a root (true lines size <=5). Bound D3 t²+O(1).
* K4: either 6 distinct tiles, a unique contained triangle plus 3 single intersections (4 tiles), or one true tile. Distinct triangles on 4 vertices share a pair; if in same true tile, all 4 vertices are contained. With root ab, contained triangle either contains both endpoints (O(1) choices then O(n) extension) or exactly one endpoint (O(n) triangles in the true lines through that point, then no extension freedom). It cannot avoid both endpoints. Bound D4 t^5+O(n)t³+O(1).
* K5: the Director's O(n²) bad-alternative count suffices for ACCEPT: triangle containing 2/1/0 root endpoints has O(1)/O(n)/O(n²) choices and O(n²)/O(n)/O(1) extensions. Thus D5 t^9+O(n²). A sharper new bound is below.

At equally spaced t-grid endpoints, the monotone log bound differs on average from its integral by O(log n/B), since its range is O(log n). Type j occurs with probability m_j/B at each rank. Factor D_j t^(k_j-1), integrate log t=-1, and bound the log corrections using int_0^1 log(1+z/t^ell) dt=O(z^(1/ell)) for ell>1. To prove this split at z^(1/ell); on the lower piece use log(1+z/t^ell)<=log(2z/t^ell), on the upper piece use log(1+u)<=u. For a sum of corrections, log(1+sum u_i)<=sum log(1+u_i). This proves clique-choice cost <=sum m_j[log D_j-(k_j-1)+e_j]+O(log n), with e3=O(n^(-1/2)), e4=O(n^(-2/5)), e5=O(n^(-1/9)) even with the original crude bound. Subtract augmented overhead, then use log multinomial<=B log B-u log u-sum m_j log m_j (a multinomial probability <=1). We obtain

    log P <= W[-y_2 log y_2
            + sum_j (y_j/k_j)(log(D_j/y_j)-(k_j-1))]
            + sum m_j e_j+O(log n).                           (2)

All bounds uniform in R and profile. Adding u log lambda_2+sum m_j log lambda_j gives the weighted objective Phi. For zero lambda_5 only profiles m5=0 occur. Define d(z,x)=z log(z/x)-z+x, continuous at z=0. Substitution of x_2=lambda_2 q and x_j=lambda_j D_j q^k_j shows exactly

    F-Phi(y)=d(y_2,x_2)+sum_j d(y_j,x_j)/k_j.

For e>=0, maximize ez-d(z,x) at z=x exp(e) to get x(exp(e)-1). Thus

    log Z_{<=5}(R;lambda) <= W[F+epsilon]+O(log n),
    epsilon=sum_j x_j(exp(e_j)-1)/k_j.

At most (N+1)^3 profiles, hence the O(log n) total. Uniform epsilon=O(n^(-2/5)) even with original e5: x5=O(n^(-1/3)), exponent 1/3+1/9=4/9>2/5. This explicit error is o(p). There is no need to prove a typical profile before bounding its error.

For each family L of pair-disjoint large tiles, apply the residual bound to W=N-sum_L k_j. Then sum over all subsets of large cliques, ignoring their compatibility, to get

    Z_n <= exp(N(F+epsilon)+O(log n))
             product_{j>=6}(1+exp(-k_j(F+epsilon)))^binom(n,j).

Since exp(-F-epsilon)<=K n^(-1/3), the log product is O(n): the j=6 term is O(n); each successive ratio is <=n(K n^(-1/3))^j/(j+1)=O(n^-1) for j>=6. This proves upper pressure NF+O(n^(8/5)), including arbitrary large lines. Together with §4 it proves (A).

## 6. Exact expansion and review verdict

Write q0=a n^(-1/3), q=q0(1+delta), z5=lambda_5 a^10 n^(-1/3)/6. Testing the scaled polynomial on constants and its derivative bounded away from zero gives delta=O(n^(-1/3)). Binomial expansions of D3,D4,D5 give

    (3X3+6X4)delta = -lambda_2 q0 - z5 + O(n^(-2/3)).

In F the coefficient of -delta is 1+2X3+5X4=3X3+6X4, so

    F = (log n)/3 - log a - 2X3/3 - 5X4/6
                        + lambda_2 q0+z5/10+O(n^(-2/3)).

Multiply by N=n²/2+O(n). At unit activities b=a³=sqrt(3)-1, b²=2-2b, -3 log a-2b-5b²/4=-log b+sqrt(3)/2-3=log c. This is the literal positive C=a/2+a^10/120. Errors are O(n^(8/5)), which is o(n^(5/3)), and both paving and all matroid counts have this expansion. Every substantive proof step in the frozen manuscript has been independently reconstructed; I found no mathematical gap. ACCEPT exact blob above. The analytic entropy/continuous-time proof is not fully Lean formalized.

## 7. New sharper K5 pattern bound (author-level companion)

For a five-point alternative, the non-singleton intersections with true tiles are a family of vertex subsets size >=3, pairwise intersecting in <=1 point. Possibilities are: K5 (one tile); K4 and four singleton intersections (five tiles); one triangle and seven singleton intersections (eight tiles); two triangles and four singleton intersections (six tiles); or ten singleton intersections. A 4-set intersects every 3-set on 5 points in >=2; three triangles are impossible by inclusion-exclusion (their union would have >=9-3=6 points). Two triangles meet exactly one point.

The numbers of candidates through fixed root ab in these patterns are respectively O(1), O(n), O(n²), O(n), and <=D5. For the two-triangle case, if ab is in one triangle its third point has O(1) choices within the true line through ab, and the other triangle through the shared point has O(n) choices. If ab crosses the two nonshared arms, fix shared point x in O(n) ways, then choose the extra vertex in each of the unique true lines through ax and bx, O(1) choices each. The K4 count is O(n) by the same root-intersection argument as §5. Hence the expected available count is bounded by

    D5 t^9 + O(n²)t^7 + O(n)t^5 + O(n)t^4 + O(1).

The corresponding correction integrals have exponents 1/2, 1/2, 2/5, 1/3, giving e5=O(n^(-1/3)), rather than O(n^(-1/9)). Consequently the K5 contribution to the upper pressure error is O(n^(4/3)), below the lower process error. The remaining rate bottleneck is the K4 diagonal term of O(n^(-2/5)).

The companion Lean file [CliqueOverlap31.lean](../sims/CliqueOverlap31.lean) checks exact finite masks for triangles, quadrangles, full-set intersection, no three triangles, and the integer-scaled exponents. It ran under Lean 4.36.0-rc2, 13 named checks, only propext and Quot.sound or no axioms. The finite masks correspond to actual labelled subsets of five vertices; the combinatorial counting and analytic pressure remain ordinary proof.

## 8. New weighted consequences: typical counts, joint LDP, and suppression of large lines

Let L_j denote line counts of a uniformly random labelled linear space (or simple rank-three matroid; the degenerate partition has negligible mass). For fixed real s,t, put lambda_2=e^s, lambda_5=e^t, lambda_3=lambda_4=1. By (B),

    lim (1/n^(5/3)) log E exp(s L_2+t L_5)
       = A(e^s-1)+B(e^t-1),
    A=a/2, B=a^10/120.

The scaled pair (L_2,L_5)/n^(5/3) satisfies a full large-deviation principle with good rate I(u,v)=d(u,A)+d(v,B) on u,v>=0, infinity otherwise. Indeed the limit log mgf is finite and differentiable on R²; the Gärtner–Ellis theorem applies (domain all R², exponential tightness also follows immediately from positive Chernoff tilts). Alternatively for positive u,v tilt by s=log(u/A), t=log(v/B); convex Chernoff bounds around the tilted mean give concentration, then reverse the density change on a small neighborhood. Approximate zero coordinates by positive ones for lower bounds on open sets. Exponential tightness plus compact finite-cover Chernoff estimates give the closed-set upper bound. This proves, with exponentially small tails on that scale, L_2~A n^(5/3) and L_5~B n^(5/3). It asserts an exponential-scale Poisson rate, NOT distributional Poisson independence or a CLT.

Setting lambda_5=0 in (A)-(B) gives the exact log probability of *no five-point lines*: -B n^(5/3)+O(n^(8/5)). The lower construction simply omits the K5 rate. For no two-point lines we only claim limsup n^(-5/3) log P(L_2=0)<=-A, by fixed negative tilts then s→-infty; the matching construction needs a separate exact completion to get a lower bound with lambda_2=0.

The same weighted formula, with arbitrary positive lambda_3,lambda_4, gives a leading n²-scale pressure for common line counts. Differentiating its variational maximum (or using the exact saddle derivative) gives typical L_3/n²→X3/6 and L_4/n²→X4/12 at unit activities. These are compatible with the earlier leading optimum. No new distinct original counted for any companion.

Large lines: let H=sum_{j>=6} k_j L_j. Modify just the large-line product upper bound by per-pair activity n^(1/30) on large tiles. The first term is now O(n^(1+15/30))=O(n^(3/2)); the successive ratios are O(n^(-4/5)) for j>=6. Therefore log E exp((log n)H/30)=O(n^(8/5)). In particular for every fixed epsilon>0,
    
    P(H>=epsilon n^(5/3)) <= exp(-epsilon n^(5/3)log n/30
                                      +O(n^(8/5))).

Thus larger lines cannot carry a positive fraction of the n^(5/3)-scale pair mass. This is stronger than just their pressure contribution but does not prove a bounded maximum line size.

**Next mathematical question:** Can the K4 diagonal entropy error O(n^(8/5)) be reduced below n^(3/2), or can the lambda_2=0 lower bound be obtained via exact completion of the near-saturated deletion process? A separate proof is needed for either. The original Q9.3 is already fully answered at the candidate level and this independent review accepts it.
